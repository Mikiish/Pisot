"""Exclut des anneaux d'amplitudes pour la base de Boyd E(7,15)."""

import argparse
from fractions import Fraction
from math import ceil
from time import perf_counter

from cribler_pas import terme_suivant


def theta_bracket(bits):
    """Encadrement extérieur dyadique tiré d'un rapport de la suite."""
    denominator = 1 << bits
    previous, current = 7, 15
    if 2 * current - 1 <= 4 * previous:
        raise ArithmeticError("Le germe ne vérifie pas le plancher des rapports.")
    rank = 0
    while previous < 4 * denominator:
        following = terme_suivant(previous, current)
        if following < 2 * current:
            raise ArithmeticError("Plancher des rapports non respecté.")
        previous, current = current, following
        rank += 1

    # |current/previous - theta| <= 1/(2*previous).
    divisor = 2 * previous
    lower = ((2 * current - 1) << bits) // divisor
    upper = -(-((2 * current + 1) << bits) // divisor)
    if not 2 * denominator < lower <= upper < 4 * denominator:
        raise ArithmeticError("La cellule ne certifie pas 2 < theta < 4.")
    return lower, upper, rank


class Propagation:
    def __init__(self, lower, upper, bits):
        self.lower = lower
        self.upper = upper
        self.bits = bits
        self.denominator = 1 << bits
        self.grid = 10 * self.denominator
        self.radius = self.denominator

    def initial(self, h):
        center = h * self.grid
        return center - self.radius, center + self.radius

    def successors(self, lo, hi):
        """Toutes les intersections fermées après multiplication extérieure."""
        lo = (self.lower * lo) >> self.bits
        hi = (self.upper * hi + self.denominator - 1) >> self.bits
        first = -(-(lo - self.radius) // self.grid)
        last = (hi + self.radius) // self.grid
        for center in range(first, last + 1):
            point = center * self.grid
            yield max(lo, point - self.radius), min(hi, point + self.radius), center

    def exclusion(self, h, stop):
        intervals = [self.initial(h)]
        for n in range(1, stop + 1):
            intervals = [
                (next_lo, next_hi)
                for lo, hi in intervals
                for next_lo, next_hi, _ in self.successors(lo, hi)
            ]
            if not intervals:
                return n
        return None

    def witness(self, h, stop):
        """Témoin intérieur valable pour tout theta dans la cellule."""
        paths = [(*self.initial(h), [h])]
        for _ in range(stop):
            paths = [
                (next_lo, next_hi, digits + [center])
                for lo, hi, digits in paths
                for next_lo, next_hi, center in self.successors(lo, hi)
            ]

        theta_lo = Fraction(self.lower, self.denominator)
        theta_hi = Fraction(self.upper, self.denominator)
        for _, _, digits in paths:
            inner_lo = max(Fraction(10 * digit - 1, 10) / theta_lo**n for n, digit in enumerate(digits))
            inner_hi = min(Fraction(10 * digit + 1, 10) / theta_hi**n for n, digit in enumerate(digits))
            if inner_lo <= inner_hi:
                return dyadic_choice(inner_lo, inner_hi), digits
        return None


def dyadic_choice(lo, hi):
    if lo == hi:
        return lo
    denominator = 1
    while True:
        value = Fraction(ceil(lo * denominator), denominator)
        if value <= hi:
            return value
        denominator *= 2


def scan_annulus(propagation, j, stop):
    maximum = 0
    witness = None
    remaining = 0
    first_remaining = None
    for seed in range(1 << j, 1 << (j + 1)):
        rank = propagation.exclusion(seed, stop)
        if rank is None:
            remaining += 1
            if first_remaining is None:
                first_remaining = seed
        elif rank >= maximum:
            if rank > maximum:
                maximum = rank
                witness = None
            if witness is None:
                witness = propagation.witness(seed, maximum - 1)
    return maximum, witness, remaining, first_remaining


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--min-j", type=int, default=10)
    parser.add_argument("--max-j", type=int, default=19)
    parser.add_argument("--max-n", type=int, default=64)
    parser.add_argument("--bits", type=int, default=128)
    args = parser.parse_args()
    if not 0 <= args.min_j <= args.max_j or args.max_n < 1 or args.bits < 8:
        parser.error("Il faut 0 <= min-j <= max-j, max-n >= 1 et bits >= 8.")

    lower, upper, rank = theta_bracket(args.bits)
    propagation = Propagation(lower, upper, args.bits)
    print(f"E(7,15), rho=1/10, theta dans [{lower},{upper}]/2^{args.bits}, rapport m={rank}")
    start = perf_counter()
    any_remaining = False
    for j in range(args.min_j, args.max_j + 1):
        before = perf_counter()
        maximum, witness, remaining, first_remaining = scan_annulus(propagation, j, args.max_n)
        interval = f"j={j}, h=[{1 << j},{1 << (j + 1)}), {perf_counter() - before:.2f} s"
        if remaining:
            any_remaining = True
            print(f"{interval}: {remaining} non-exclus jusqu'à n={args.max_n}, premier h={first_remaining}")
        elif witness is None:
            print(f"{interval}: tous exclus à n={maximum}")
        else:
            amplitude, digits = witness
            print(f"{interval}: horizon minimal L={maximum}")
            print(f"  témoin à L-1: h={digits[0]}, s={amplitude}, arrondis={digits}")
        print(flush=True)
    print(f"Temps total: {perf_counter() - start:.2f} s.")
    return int(any_remaining)


if __name__ == "__main__":
    raise SystemExit(main())
