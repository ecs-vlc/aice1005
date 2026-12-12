"""Second order statistics: the mean, the variance and the estimated error
in the mean, updated one value at a time.  The Python version of the Sos
class in the "C++ 101" lecture, with the same method names.

    stats = Sos()
    stats += 3.2              # add one value
    stats += [1.0, 2.5, 4.0]  # or any iterable: a list, a numpy array, ...
    print(stats.mean(), stats.error())
    print(stats)              # prints the mean and the error
"""

import math
import numbers


class Sos:
    def __init__(self):
        self.n = 0        # number of values added
        self.mu = 0.0     # their mean
        self.Q = 0.0      # sum of squared differences from the mean

    def add(self, x):
        """Add one value."""
        x = float(x)
        delta = (x - self.mu) / (self.n + 1.0)
        self.Q += self.n * delta * (x - self.mu)
        self.mu += delta
        self.n += 1

    def combine(self, rhs):
        """Add all the values in another Sos (Chan, Golub and LeVeque)."""
        if rhs.n == 0:
            return
        total = self.n + rhs.n
        diff = rhs.mu - self.mu
        self.mu += rhs.n * diff / total
        self.Q += rhs.Q + self.n * rhs.n * diff * diff / total
        self.n = total

    def __iadd__(self, rhs):
        if isinstance(rhs, Sos):
            self.combine(rhs)
        elif isinstance(rhs, numbers.Real):
            self.add(rhs)
        else:
            # any iterable; multi-dimensional arrays (numpy, torch) are
            # flattened first, which needs no import of either library
            if hasattr(rhs, "ravel"):
                rhs = rhs.ravel()
            for x in rhs:
                self.add(x)
        return self

    def count(self):
        return self.n

    def mean(self):
        return self.mu

    def var(self):
        """Unbiased estimate of the variance (needs at least two values)."""
        if self.n < 2:
            raise ValueError("Sos.var() needs at least two values")
        return self.Q / (self.n - 1.0)

    def sd(self):
        """Estimated standard deviation."""
        return math.sqrt(self.var())

    def error(self):
        """Estimated error in the mean."""
        return math.sqrt(self.var() / self.n)

    def __str__(self):
        return f"{self.mean()} {self.error()}"

    def __repr__(self):
        return f"Sos(n={self.n}, mean={self.mu}, Q={self.Q})"
