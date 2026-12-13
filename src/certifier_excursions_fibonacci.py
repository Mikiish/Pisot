"""Certificat entier pour gamma=0, d_0=1 et le seuil 1/10."""

import argparse
from fractions import Fraction
from math import ceil, isqrt


def rotation_floor(index):
    """Partie entière de index * (sqrt(5) - 1) / 2."""
    return (isqrt(5 * index * index) - index) // 2


def dyadic_bracket(bits):
    """Deux réduites consécutives dans la même cellule dyadique."""
    previous_p, p = 0, 1
    previous_q, q = 1, 0
    index = -1
    while True:
        digit = 1 if index == -1 else 1 + rotation_floor(index + 1) - rotation_floor(index)
        previous_p, p = p, digit * p + previous_p
        previous_q, q = q, digit * q + previous_q
        if previous_q:
            cell = (p << bits) // q
            if (previous_p << bits) // previous_q == cell:
                # Contrôle de l'identité de déterminant des réduites.
                if abs(p * previous_q - q * previous_p) != 1:
                    raise ArithmeticError("Déterminant des réduites incorrect.")
                return cell, index + 2, (previous_p, previous_q), (p, q)
        index += 1


def seeds(start, lower, bits):
    """Entiers possibles au rang start pour t dans [1, 2]."""
    denominator = 1 << (bits * start)
    lower_endpoint = 10 * pow(lower, start) - denominator
    upper_endpoint = 20 * pow(lower + 1, start) + denominator
    divisor = 10 * denominator
    return range(-(-lower_endpoint // divisor), upper_endpoint // divisor + 1)


def empty_intersection(seed, lower, bits, max_k, powers, start_bounds):
    """Premier intervalle extérieur vide pour la variable 10*t*theta**J."""
    bound_denominator, start_lo, start_hi = start_bounds
    lo = max((10 * seed - 1) * bound_denominator, start_lo)
    hi = min((10 * seed + 1) * bound_denominator, start_hi)
    lo_denominator = hi_denominator = bound_denominator
    if lo > hi:
        return 0

    current = seed
    half_denominator = 1 << (bits - 1)
    lower_powers, upper_powers = powers
    for offset in range(1, max_k + 1):
        current = (lower * current + half_denominator) >> bits
        exponent = bits * offset
        next_lo = (10 * current - 1) << exponent
        next_hi = (10 * current + 1) << exponent
        next_lo_denominator = upper_powers[offset]
        next_hi_denominator = lower_powers[offset]

        if next_lo * lo_denominator > lo * next_lo_denominator:
            lo, lo_denominator = next_lo, next_lo_denominator
        if next_hi * hi_denominator < hi * next_hi_denominator:
            hi, hi_denominator = next_hi, next_hi_denominator
        if lo * hi_denominator > hi * lo_denominator:
            return offset
    return None


def certify(start, lower, bits, max_k, powers=None):
    candidates = seeds(start, lower, bits)
    denominator = 1 << bits
    half_denominator = denominator // 2
    tolerance = denominator + lower + 1
    worst_k = 0
    transitions = 0
    intersections = 0
    start_bounds = (1 << (bits * start), 10 * pow(lower, start), 20 * pow(lower + 1, start))

    for seed in candidates:
        current = seed
        for offset in range(1, max_k + 1):
            product = lower * current
            following = (product + half_denominator) >> bits
            defect = 10 * ((following << bits) - product)
            transitions += 1
            if defect < -tolerance or defect > tolerance + 10 * current:
                worst_k = max(worst_k, offset)
                break
            current = following
        else:
            horizon = None
            if powers is not None:
                intersections += 1
                horizon = empty_intersection(seed, lower, bits, max_k, powers, start_bounds)
            if horizon is None:
                return None, len(candidates), transitions, intersections, seed
            worst_k = max(worst_k, horizon)
    return worst_k, len(candidates), transitions, intersections, None


def multiplier_witness(start, seed, lower, bits, max_k, convergents):
    """Un t rationnel qui satisfait toutes les contraintes pour les deux réduites."""
    cf_lower, cf_upper = sorted(Fraction(*pair) for pair in convergents)
    power_lo = cf_lower**start
    power_hi = cf_upper**start
    lo, hi = Fraction(1), Fraction(2)
    current = seed
    half_denominator = 1 << (bits - 1)
    states = []
    for _ in range(max_k + 1):
        states.append(current)
        lo = max(lo, Fraction(10 * current - 1, 10) / power_lo)
        hi = min(hi, Fraction(10 * current + 1, 10) / power_hi)
        if lo > hi:
            return None
        power_lo *= cf_lower
        power_hi *= cf_upper
        current = (lower * current + half_denominator) >> bits

    if lo == hi:
        return lo, states
    denominator = 1
    while True:
        multiplier = Fraction(ceil(lo * denominator), denominator)
        if multiplier <= hi:
            return multiplier, states
        denominator *= 2


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--min-j", type=int, default=0)
    parser.add_argument("--max-j", type=int, default=24)
    parser.add_argument("--max-k", type=int, default=64)
    parser.add_argument(
        "--intersections",
        action="store_true",
        help="Vérifier l'intersection des contraintes en t pour les graines encore possibles à max-k.",
    )
    parser.add_argument("--scan-all", action="store_true", help="Continuer après un J non certifié.")
    args = parser.parse_args()
    if not 0 <= args.min_j <= args.max_j or args.max_k < 1:
        parser.error("Il faut 0 <= min-j <= max-j et max-k >= 1.")

    # Chaque graine est <= 2**(J+1) et le successeur choisi est <= 2*u.
    # Cette précision garantit 10*u < 2**bits avant chaque transition.
    bits = args.max_j + args.max_k + 8
    lower, digits, previous, following = dyadic_bracket(bits)
    if not (1 << bits) < lower < lower + 1 < (2 << bits):
        raise ArithmeticError("La cellule dyadique doit être dans ]1,2[.")
    print(f"bits={bits} A={lower} quotients_partiels={digits}")
    print(f"reduites={previous[0]}/{previous[1]} et {following[0]}/{following[1]}")

    powers = None
    if args.intersections:
        powers = (
            [pow(lower, offset) for offset in range(args.max_k + 1)],
            [pow(lower + 1, offset) for offset in range(args.max_k + 1)],
        )
    worst_j = []
    largest_k = 0
    total_seeds = 0
    total_transitions = 0
    total_intersections = 0
    failures = []
    for start in range(args.min_j, args.max_j + 1):
        horizon, count, transitions, intersections, unresolved = certify(
            start, lower, bits, args.max_k, powers
        )
        if horizon is None:
            print(f"J={start} non certifie, graine restante={unresolved}")
            witness = multiplier_witness(
                start, unresolved, lower, bits, args.max_k, (previous, following)
            )
            if witness is not None:
                multiplier, states = witness
                print(f"J={start} K={args.max_k} temoin t={multiplier} arrondis={states}")
            failures.append(start)
            if not args.scan_all:
                break
            continue
        print(
            f"J={start} K={horizon} graines={count} transitions={transitions}"
            f" intersections={intersections}",
            flush=True,
        )
        total_seeds += count
        total_transitions += transitions
        total_intersections += intersections
        if horizon > largest_k:
            largest_k = horizon
            worst_j = [start]
        elif horizon == largest_k:
            worst_j.append(start)

    if failures:
        print(f"J non certifies={failures}")
        if failures[0] == args.min_j:
            print("Aucun J certifie avant le premier echec.")
        else:
            print(f"Dernier J entierement certifie avant le premier echec={failures[0] - 1}")
        return 1

    print(
        f"K={largest_k} pires_J={worst_j} graines={total_seeds}"
        f" transitions={total_transitions} intersections={total_intersections}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
