"""Encadre le bloc [883, 947] à l'ordonnée canonique de E(7,15)."""

from fractions import Fraction
from math import ceil, factorial, floor

from cribler_pas import prolonger


FIRST, LAST = 883, 947
STEP = 40
GRID = 10**12
OUTPUT_SCALE = 10**7


def atan_bounds(denominator):
    partial = sum(
        Fraction((-1) ** k, (2 * k + 1) * denominator ** (2 * k + 1))
        for k in range(14)
    )
    return partial, partial + Fraction(1, 29 * denominator**29)


def check_pi():
    lo_5, hi_5 = atan_bounds(5)
    lo_239, hi_239 = atan_bounds(239)
    pi_0 = Fraction(3141592653589793, 10**15)
    pi_error = Fraction(1, 10**15)
    # Formule de Machin et encadrement par les deux sommes alternées.
    if not pi_0 <= 16 * lo_5 - 4 * hi_239 <= 16 * hi_5 - 4 * lo_239 <= pi_0 + pi_error:
        raise ArithmeticError("Encadrement de pi non vérifié.")
    if not pi_0 + pi_error < Fraction(16, 5):
        raise ArithmeticError("Majoration de pi non vérifiée.")
    return pi_0, pi_error


def check_terms(terms):
    # Avant toute première chute sous 2, a_j >= a_0 * 2**j.
    # La somme des variations des rapports jusqu'à cette chute
    # est au plus 1/(2*a_0), ce qui exclut la chute.
    ratio_floor = Fraction(terms[1], terms[0]) - Fraction(1, 2 * terms[0])
    if ratio_floor <= 2:
        raise ArithmeticError("Le germe ne vérifie pas le plancher des rapports.")
    for previous, current, following in zip(terms, terms[1:], terms[2:]):
        difference = 2 * (current * current - previous * following)
        if not -previous <= difference < previous or current < 2 * previous:
            raise ArithmeticError("L'arrondi ou le plancher échoue sur le préfixe.")
    if terms[-1] < 2 * terms[-2]:
        raise ArithmeticError("Le plancher échoue au dernier rapport.")
    return ratio_floor


def main():
    terms = [7, 15]
    prolonger(terms, LAST + 2 * STEP)
    ratio_floor = check_terms(terms)
    pi_0, pi_error = check_pi()
    angle_bound = Fraction(8, 5)

    # |a_n - lambda*theta**n| <= 1/2 par sommation télescopique.
    # L'estimation a_(n+STEP)**2/a_(n+2*STEP) a donc l'erreur ci-dessous.
    q = Fraction(1, 2**STEP)
    backward_error = q + q * q / 2
    term_error = (
        Fraction(16, 5) * (backward_error + Fraction(1, GRID))
        + pi_error
        + angle_bound**17 / factorial(17)
    )
    if term_error >= Fraction(1, 10**10):
        raise ArithmeticError("La précision annoncée par terme n'est pas atteinte.")

    positive = alternating = Fraction(0)
    for n in range(FIRST, LAST + 1):
        numerator = terms[n + STEP] ** 2 - terms[n] * terms[n + 2 * STEP]
        denominator = terms[n + 2 * STEP]
        rest_on_grid = Fraction(GRID * numerator // denominator, GRID)
        angle = pi_0 * rest_on_grid
        if abs(rest_on_grid) > 1 or abs(angle) > angle_bound:
            raise ArithmeticError(f"Angle hors de la plage certifiée au rang {n}.")
        polynomial = sum(
            (-1) ** k * angle ** (2 * k + 1) / factorial(2 * k + 1) for k in range(8)
        )
        signed = polynomial if terms[n] % 2 == 0 else -polynomial
        positive += signed
        alternating += signed if n % 2 == 0 else -signed

    print(f"E(7,15), bloc inclusif [{FIRST},{LAST}], pas de Boyd={STEP}")
    print(f"Rapports et theta >= {ratio_floor}; erreur par terme < 1/10^10.")
    block_error = (LAST - FIRST + 1) * term_error
    for label, estimate in (("+theta", positive), ("-theta", alternating)):
        lower = floor(OUTPUT_SCALE * (estimate - block_error))
        upper = ceil(OUTPUT_SCALE * (estimate + block_error))
        print(f"x={label}: somme dans [{lower}/{OUTPUT_SCALE}, {upper}/{OUTPUT_SCALE}]")


if __name__ == "__main__":
    main()
