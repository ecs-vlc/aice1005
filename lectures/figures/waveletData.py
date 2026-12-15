"""Data for signal.asy (file_compression.tex): wavelet transforms of
made-up smooth signals, all computed here.
  * Haar: one and two levels on a 64-point signal (haar, haar2)
  * Daub4: two levels on a 640-point signal (daub4)
  * Daub6 compression: four levels on a 1024-point signal, coefficients
    below a threshold set to 0, then the inverse transform (daub6-N)
  * noise reduction: the same with Gaussian noise added (noiseReduction-N)
The transforms wrap round at the end of the signal (periodic), so each is
orthogonal: the checks below confirm energy conservation and exact inverses.
Writes wavelet_data.asy.  Run with /opt/miniconda3/bin/python.
"""
import numpy as np

rng = np.random.default_rng(2026)        # the noise in noiseReduction
out = ["// written by waveletData.py -- do not edit"]


def arr(name, x, fmt="{:.3f}"):
    out.append(f"real[] {name} = {{" + ", ".join(fmt.format(v) for v in x) + "};")


def step(x, c):
    """One level of the wavelet with coefficients c: the first half of the
    result is the carrier a_i = sum_j c_j x_{2i+j}, the second the
    differences d_i = sum_j (-1)^j c_{k-1-j} x_{2i+j} (indices mod n)."""
    n, k = len(x), len(c)
    g = np.array([(-1) ** j * c[k - 1 - j] for j in range(k)])
    idx = (2 * np.arange(n // 2)[:, None] + np.arange(k)[None, :]) % n
    return np.concatenate([x[idx] @ c, x[idx] @ g])


def istep(y, c):
    n, k = len(y), len(c)
    g = np.array([(-1) ** j * c[k - 1 - j] for j in range(k)])
    idx = (2 * np.arange(n // 2)[:, None] + np.arange(k)[None, :]) % n
    x = np.zeros(n)
    np.add.at(x, idx, y[:n // 2, None] * c + y[n // 2:, None] * g)
    return x


def transform(x, c, levels):
    y, m = x.copy(), len(x)
    for _ in range(levels):
        y[:m] = step(y[:m], c)
        m //= 2
    return y


def inverse(y, c, levels):
    x, m = y.copy(), len(y) >> (levels - 1)
    for _ in range(levels):
        x[:m] = istep(x[:m], c)
        m *= 2
    return x


s3 = np.sqrt(3)
haar = np.array([1, 1]) / np.sqrt(2)
daub4 = np.array([1 + s3, 3 + s3, 3 - s3, 1 - s3]) / (4 * np.sqrt(2))
r10 = np.sqrt(10)
rc = np.sqrt(5 + 2 * r10)
daub6 = np.array([1 + r10 + rc, 5 + r10 + 3 * rc, 10 - 2 * r10 + 2 * rc,
                  10 - 2 * r10 - 2 * rc, 5 + r10 - 3 * rc, 1 + r10 - rc]) / (16 * np.sqrt(2))

# the properties claimed on the slides
for c in (haar, daub4, daub6):
    assert abs(c.sum() - np.sqrt(2)) < 1e-12
    x = np.random.default_rng(1).normal(size=64)
    y = transform(x, c, 3)
    assert abs((y ** 2).sum() - (x ** 2).sum()) < 1e-9       # energy
    assert np.allclose(inverse(y, c, 3), x)                  # inverse
lin = 2.0 + 0.7 * np.arange(64)
assert np.allclose(step(lin, daub4)[32:-1], 0)     # d_i = 0 for a linear signal
                                                   # (except where it wraps)

# ---- Haar on a short signal --------------------------------------------------
i = np.arange(64)
x = 5 * np.sin(0.3 * i) * np.exp(-0.02 * (i - 10) ** 2) \
    + 4 * np.sin(0.5 * i) * np.exp(-0.005 * (i - 50) ** 2)
arr("haarX", x)
arr("haar1", transform(x, haar, 1))
arr("haar2", transform(x, haar, 2))

# ---- Daub4, two levels -------------------------------------------------------
i = np.arange(640)
x = 50 * np.sin(0.03 * i) * np.exp(-0.0002 * (i - 100) ** 2) \
    + 40 * np.sin(0.05 * i + (i >= 551)) * np.exp(-0.00005 * (i - 500) ** 2)
arr("d4X", x, "{:.2f}")
arr("d4Y1", transform(x, daub4, 1), "{:.2f}")
arr("d4Y2", transform(x, daub4, 2), "{:.2f}")

# ---- Daub6 compression and noise reduction -----------------------------------
i = np.arange(1024)
clean = 50 * np.sin(0.03 * i) * np.exp(-0.0001 * (i - 100) ** 2) \
    + 40 * np.sin(16 * np.pi * i / 1023) * np.exp(-0.00002 * (i - 700) ** 2)
LEVELS, THRESH = 4, 10.0
for name, x in (("comp", clean), ("noise", clean + 3 * rng.normal(size=1024))):
    y = transform(x, daub6, LEVELS)
    keep = np.abs(y) >= THRESH
    yk = np.where(keep, y, 0)
    xr = inverse(yk, daub6, LEVELS)
    arr(name + "X", x, "{:.2f}")
    arr(name + "Y", y, "{:.2f}")
    arr(name + "R", xr, "{:.2f}")
    out.append(f"real {name}Kept = {100 * keep.mean():.1f};")
    # energy of the error, as a fraction of the signal's (or, for the noisy
    # signal, the error against the clean signal before and after)
    lost = ((x - xr) ** 2).sum() / (x ** 2).sum()
    print(f"{name}: kept {keep.sum()} of 1024 = {100 * keep.mean():.1f}%, "
          f"energy lost {100 * lost:.2f}%")
    if name == "noise":
        before = np.sqrt(((x - clean) ** 2).mean())
        after = np.sqrt(((xr - clean) ** 2).mean())
        print(f"  rms error against the clean signal: {before:.2f} -> {after:.2f}")
out.append(f"real thresh = {THRESH};")

with open("wavelet_data.asy", "w") as f:
    f.write("\n".join(out) + "\n")
