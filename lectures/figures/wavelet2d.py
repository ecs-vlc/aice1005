"""The 2-D wavelet figure for file_compression.tex: a 2-level 2-D Daub4
transform of a photograph (Bran Castle, taken by APB, May 2026), and the
image rebuilt from only the largest coefficients.

castle.jpg is a square crop of the original photo, saved without its
metadata; make it again with
    python wavelet2d.py --crop PXL_20260521_094730227.jpg
Writes castle_grey.png, castle_daub4.png (the transform), castle_rebuilt.png
and castle_data.asy (the numbers quoted on the figure) for wavelet2d.asy.
Run with /opt/miniconda3/bin/python.
"""
import sys
import numpy as np
from PIL import Image

N, LEVELS, KEEP = 1024, 2, 0.10     # image size, levels, fraction kept

if len(sys.argv) == 3 and sys.argv[1] == "--crop":
    im = Image.open(sys.argv[2])
    # the castle, a little sky above and a strip of trees below
    im.crop((340, 40, 3140, 2840)).save("castle.jpg", quality=92)   # no exif
    sys.exit()

s3 = np.sqrt(3)
c = np.array([1 + s3, 3 + s3, 3 - s3, 1 - s3]) / (4 * np.sqrt(2))
g = np.array([c[3], -c[2], c[1], -c[0]])


def step(x):
    """One Daub4 level along the last axis (periodic): carriers then details."""
    n = x.shape[-1]
    idx = (2 * np.arange(n // 2)[:, None] + np.arange(4)[None, :]) % n
    return np.concatenate([x[..., idx] @ c, x[..., idx] @ g], axis=-1)


def istep(y):
    n = y.shape[-1]
    idx = (2 * np.arange(n // 2)[:, None] + np.arange(4)[None, :]) % n
    x = np.zeros_like(y)
    for j in range(4):
        x[..., idx[:, j]] += y[..., :n // 2] * c[j] + y[..., n // 2:] * g[j]
    return x


def transform(a):
    y, m = a.copy(), a.shape[0]
    for _ in range(LEVELS):
        b = step(y[:m, :m])                  # rows
        y[:m, :m] = step(b.T).T              # columns
        m //= 2
    return y


def inverse(y):
    x, m = y.copy(), y.shape[0] >> (LEVELS - 1)
    for _ in range(LEVELS):
        b = istep(x[:m, :m].T).T
        x[:m, :m] = istep(b)
        m *= 2
    return x


img = Image.open("castle.jpg").convert("L").resize((N, N), Image.LANCZOS)
a = np.asarray(img, dtype=float)
y = transform(a)
assert abs((y ** 2).sum() / (a ** 2).sum() - 1) < 1e-9        # energy
assert np.allclose(inverse(y), a)                             # inverse

# energy in the small top-left carrier block
m = N >> LEVELS
carrier = (y[:m, :m] ** 2).sum() / (y ** 2).sum()

# keep the whole carrier block (1/16 of the values with 2 levels) and the
# largest details, KEEP of the values in all; dropping small carriers
# would blacken the dark parts of the picture
det = np.abs(y)
det[:m, :m] = np.inf
t = np.sort(det, axis=None)[::-1][int(KEEP * N * N) - 1]
r = inverse(np.where(det >= t, y, 0))
mse = ((np.clip(r, 0, 255) - a) ** 2).mean()
psnr = 10 * np.log10(255 ** 2 / mse)
print(f"carrier block holds {100 * carrier:.2f}% of the energy; keeping "
      f"{100 * KEEP:.0f}% of coefficients gives PSNR {psnr:.1f} dB")

# display: the carrier block linearly, the details as |d| on a common scale
disp = np.empty_like(y)
disp[:m, :m] = 255 * (y[:m, :m] - y[:m, :m].min()) / np.ptp(y[:m, :m])
det = np.abs(y)
det[:m, :m] = 0
scale = np.quantile(det[det > 0], 0.99)
mask = np.ones_like(y, bool)
mask[:m, :m] = False
disp[mask] = 255 * np.clip(det[mask] / scale, 0, 1) ** 0.6
for k in range(LEVELS):                      # thin lines between the bands
    h = N >> (k + 1)
    disp[h - 1:h + 1, :2 * h] = 255
    disp[:2 * h, h - 1:h + 1] = 255

img.save("castle_grey.png")
Image.fromarray(disp.astype(np.uint8)).save("castle_daub4.png")
Image.fromarray(np.clip(r, 0, 255).astype(np.uint8)).save("castle_rebuilt.png")
with open("castle_data.asy", "w") as f:
    f.write("// written by wavelet2d.py -- do not edit\n")
    f.write(f"real keepPercent = {100 * KEEP:.0f};\n")
    f.write(f"real psnr = {psnr:.1f};\n")
    f.write(f"real carrierPercent = {100 * carrier:.1f};\n")
