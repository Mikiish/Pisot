"""Compte exactement les n tels que |I_(n+t) - I_n| dépasse 1/4 ou 1/2 dans E(7,15)."""

import argparse

from certifier_plages_boyd import Run, samples


GRID = 2**32
DENOMINATORS = (4, 2)


def innovations(first, stop):
    """Renvoie le plancher de GRID*I_n et la fraction exacte pour first <= n < stop."""
    values = []
    for denominator, square, following in samples(first, stop - 1, step=1):
        numerator = denominator * following - square
        values.append((GRID * numerator // denominator, numerator, denominator))
    return values


def compare(left, right, threshold_denominator):
    """Signe exact de |right-left| - 1/threshold_denominator."""
    grid_gap = abs(left[0] - right[0]) - GRID // threshold_denominator
    # L'écart entre les deux parties fractionnaires est strictement inférieur à 1 en module.
    if grid_gap:
        return 1 if grid_gap > 0 else -1
    difference = abs(left[1] * right[2] - right[1] * left[2])
    gap = threshold_denominator * difference - left[2] * right[2]
    return (gap > 0) - (gap < 0)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--debut", type=int, default=512)
    parser.add_argument("--fin-exclue", type=int, default=16384)
    parser.add_argument("--pas-max", type=int, default=32)
    args = parser.parse_args()
    if not 0 <= args.debut < args.fin_exclue or args.pas_max < 1:
        parser.error("Il faut 0 <= debut < fin-exclue et pas-max >= 1.")

    values = innovations(args.debut, args.fin_exclue + args.pas_max)
    print(f"E(7,15), {args.debut} <= n < {args.fin_exclue}, 1 <= t <= {args.pas_max}")
    print("seuil  t  temoins_stricts  egalites  longueur_sans_temoin  premier_debut")
    for denominator in DENOMINATORS:
        counts = []
        gaps = []
        for lag in range(1, args.pas_max + 1):
            witnesses = ties = 0
            gap = Run()
            for offset, n in enumerate(range(args.debut, args.fin_exclue)):
                decision = compare(values[offset], values[offset + lag], denominator)
                witnesses += decision > 0
                ties += decision == 0
                gap.update(n, decision <= 0)
            print(f"1/{denominator} {lag:2} {witnesses:9} {ties:9} {gap.longest:15} {gap.start}")
            counts.append(witnesses)
            gaps.append(gap.longest)
        least, longest = min(counts), max(gaps)
        least_lags = [i for i, count in enumerate(counts, 1) if count == least]
        longest_lags = [i for i, length in enumerate(gaps, 1) if length == longest]
        print(f"1/{denominator} : minimum {least} aux pas {least_lags}, "
              f"plage maximale {longest} aux pas {longest_lags}")


if __name__ == "__main__":
    main()
