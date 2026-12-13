"""Certifie des plages contiguës à l'ordonnée canonique de E(7,15)."""

import argparse
from collections import deque
from time import perf_counter

try:
    from gmpy2 import mpz as integer
except ImportError:
    integer = int


SEED = (7, 15)


def samples(first, last, step):
    """Donne a_n, a_(n+step)**2 et a_(n+2*step) sans stocker le préfixe."""
    window = deque(
        ((integer(value), integer(value * value)) for value in SEED),
        maxlen=2 * step + 1,
    )
    for index in range(2, last + 2 * step + 1):
        previous = window[-2][0]
        current, current_square = window[-1]
        quotient, remainder = divmod(current_square, previous)
        following = quotient + (2 * remainder >= previous)
        if following < 2 * current:
            raise ArithmeticError(f"Plancher des rapports non respecté à l'indice {index}.")
        window.append((following, following * following))
        n = index - 2 * step
        if n >= first:
            yield window[0][0], window[step][1], following


def decisions(n, current, square, future, step):
    """Certifie les trois inégalités ou indique qu'une borne touche le seuil."""
    # L'erreur q+q²/2, q=2^(-step), vaut (2^(step+1)+1)/2^(2*step+1).
    bits = 2 * step + 1
    center = (square - current * future) << bits
    denominator = future << bits
    error = ((1 << (step + 1)) + 1) * future

    absolute_defect = 10 * abs(center) - denominator
    if absolute_defect <= -10 * error:
        small = True
    elif absolute_defect > 10 * error:
        small = False
    else:
        small = None

    # Sur toute l'orbite, |lambda*theta**n-a_n| <= 1/2.
    # Sur cette plage, sin(pi*e) >= 1/2 équivaut à e >= 1/6.
    positive_center = -center if current % 2 else center
    negative_center = -positive_center if n % 2 else positive_center
    return (
        small,
        sine_decision(positive_center, denominator, error),
        sine_decision(negative_center, denominator, error),
    )


def sine_decision(center, denominator, error):
    defect = 6 * center - denominator
    if defect >= 6 * error:
        return True
    if defect < -6 * error:
        return False
    return None


class Run:
    def __init__(self):
        self.current = 0
        self.longest = 0
        self.start = None

    def update(self, n, continues):
        self.current = self.current + 1 if continues else 0
        if self.current > self.longest:
            self.longest = self.current
            self.start = n - self.longest + 1


class SlidingExcursions:
    def __init__(self, width):
        self.width = width
        self.recent = deque()
        self.lower_count = self.upper_count = 0
        self.minimum_lower = self.minimum_upper = width + 1
        self.start = None

    def update(self, n, small):
        # Une excursion est la négation de |r_n| <= 1/10.
        lower = small is False
        upper = small is not True
        self.recent.append((lower, upper))
        self.lower_count += lower
        self.upper_count += upper
        if len(self.recent) > self.width:
            old_lower, old_upper = self.recent.popleft()
            self.lower_count -= old_lower
            self.upper_count -= old_upper
        if len(self.recent) == self.width:
            self.minimum_lower = min(self.minimum_lower, self.lower_count)
            if self.upper_count < self.minimum_upper:
                self.minimum_upper = self.upper_count
                self.start = n - self.width + 1


def show_count(lower, upper, start):
    count = str(lower) if lower == upper else f"[{lower},{upper}]"
    return count if start is None else f"{count} (debut temoin {start})"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--min-j", type=int, default=8)
    parser.add_argument("--max-j", type=int, default=14)
    parser.add_argument("--pas", type=int, choices=(32, 40), default=32)
    parser.add_argument("--sous-bloc", type=int, default=64)
    args = parser.parse_args()
    if not 0 <= args.min_j <= args.max_j or args.sous_bloc < 1:
        parser.error("Il faut 0 <= min-j <= max-j et sous-bloc >= 1.")

    # Si un rapport passait sous 2 pour la première fois, la somme
    # des variations jusqu'à cette chute serait au plus 1/(2*a_0).
    # Le plancher est ainsi au moins 15/7-1/14=29/14>2.
    if 2 * SEED[1] - 1 <= 4 * SEED[0]:
        raise ArithmeticError("Le germe ne vérifie pas le plancher des rapports.")

    backend = "Python int" if integer is int else "gmpy2"
    print(f"E(7,15), {backend}, pas={args.pas}, file={2 * args.pas + 1} termes.", flush=True)
    first, last = 1 << args.min_j, (1 << (args.max_j + 1)) - 1
    source = samples(first, last, args.pas)
    begin = perf_counter()
    for j in range(args.min_j, args.max_j + 1):
        low, high = 1 << j, (1 << (j + 1)) - 1
        certain = [Run() for _ in range(3)]
        possible = [Run() for _ in range(3)]
        undecided = [0, 0, 0]
        excursions = SlidingExcursions(args.sous_bloc)
        window_begin = perf_counter()
        for n in range(low, high + 1):
            statuses = decisions(n, *next(source), args.pas)
            for index, value in enumerate(statuses):
                certain[index].update(n, value is True)
                possible[index].update(n, value is not False)
                undecided[index] += value is None
            excursions.update(n, statuses[0])

        print(f"j={j}, [{low},{high}], {perf_counter() - window_begin:.2f} s")
        labels = ("|r_n| <= 1/10", "sinus +theta >= 1/2", "sinus -theta >= 1/2")
        for label, good, maybe in zip(labels, certain, possible):
            print(f"  {label}: {show_count(good.longest, maybe.longest, good.start)}")
        if excursions.start is not None:
            count = show_count(excursions.minimum_lower, excursions.minimum_upper, excursions.start)
            print(f"  min excursions / {args.sous_bloc} rangs: {count}")
        print(f"  indécis (ordre ci-dessus): {undecided}", flush=True)
    print(f"Temps total: {perf_counter() - begin:.2f} s")


if __name__ == "__main__":
    main()
