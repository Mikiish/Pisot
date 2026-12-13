"""Volume de l'intersection d'un zonotope et de son translaté."""

import argparse
from fractions import Fraction
from math import ceil, floor, prod


def pi_bounds():
    """Encadrement rationnel par la formule de Machin et les séries alternées."""
    bounds = []
    for denominator in (5, 239):
        partial = sum(
            Fraction((-1) ** k, (2 * k + 1) * denominator ** (2 * k + 1))
            for k in range(18)
        )
        bounds.append((partial, partial + Fraction(1, 37 * denominator**37)))
    (first_lo, first_hi), (second_lo, second_hi) = bounds
    scale = 10**20
    lower = Fraction(floor(scale * (16 * first_lo - 4 * second_hi)), scale)
    upper = Fraction(ceil(scale * (16 * first_hi - 4 * second_lo)), scale)
    return lower, upper


def window_digits(lower, upper, rho, h, length):
    """Entiers possibles pour l'amplitude de différence s près de h."""
    tolerance = 2 * rho
    s_lo, s_hi = h - tolerance, h + tolerance
    digits = [h]
    for index in range(1, length + 1):
        power_lo, power_hi = lower**index, upper**index
        first = ceil(s_lo * power_lo - tolerance)
        last = floor(s_hi * power_hi + tolerance)
        if first > last:
            return None
        if first != last:
            raise ArithmeticError("L'encadrement ne sépare pas les entiers possibles.")
        s_lo = max(s_lo, (first - tolerance) / power_hi)
        s_hi = min(s_hi, (first + tolerance) / power_lo)
        if s_lo > s_hi:
            return None
        digits.append(first)
    return digits


def tent(value, center, width):
    return max(0, width - abs(value - center)) / width


def tent_integral(left, right, tents):
    if right <= left:
        return Fraction(0)
    cuts = {left, right}
    for center, width in tents:
        cuts.update(point for point in (center - width, center, center + width) if left < point < right)
    ordered = sorted(cuts)
    integral = Fraction(0)
    for start, end in zip(ordered, ordered[1:]):
        polynomial = [Fraction(1)]
        for center, width in tents:
            start_value = tent(start, center, width)
            end_value = tent(end, center, width)
            if start_value == end_value == 0:
                polynomial = []
                break
            slope = end_value - start_value
            coefficients = [Fraction(0)] * (len(polynomial) + 1)
            for index, coefficient in enumerate(polynomial):
                coefficients[index] += coefficient * start_value
                coefficients[index + 1] += coefficient * slope
            polynomial = coefficients
        integral += (end - start) * sum(
            coefficient / (index + 1) for index, coefficient in enumerate(polynomial)
        )
    return integral


def zonotope_volume(widths):
    return sum(prod(widths[:j] + widths[j + 1 :]) for j in range(len(widths)))


def polygon_area(widths, shifts):
    """Calcul indépendant en dimension deux par retrait des deux coins."""
    a, b, c = (
        (widths[i] + widths[j] - abs(shifts[i] - shifts[j])) / 2
        for i, j in ((0, 1), (0, 2), (1, 2))
    )
    if min(a, b, c) < 0:
        return Fraction(0)
    cut = a + b - c
    removed = (
        max(0, cut) ** 2
        - max(0, cut - 2 * a) ** 2
        - max(0, cut - 2 * b) ** 2
        + max(0, cut - 2 * a - 2 * b) ** 2
    )
    return 4 * a * b - removed


def common_volume(widths, shifts):
    """Partition du zonotope par les projections des faces inférieures."""
    volume = Fraction(0)
    for j, (center, width) in enumerate(zip(shifts, widths)):
        face_volume = prod(widths[:j] + widths[j + 1 :])
        proportion = prod(
            tent(center, shifts[i], widths[i]) for i in range(len(widths)) if i != j
        )
        for i, (other_center, other_width) in enumerate(zip(shifts, widths)):
            if i == j:
                continue
            left = max(center, other_center - other_width)
            right = min(center + width, other_center)
            tents = [(shifts[k], widths[k]) for k in range(len(widths)) if k not in (i, j)]
            proportion += tent_integral(left, right, tents) / other_width
        volume += face_volume * proportion
    if len(widths) == 3 and volume != polygon_area(widths, shifts):
        raise ArithmeticError("Désaccord avec l'aire du polygone.")
    return volume


def volume_ratio(lower, upper, rho, h, digits):
    small_widths = [2 * rho / upper**i for i in range(len(digits))]
    large_widths = [2 * rho / lower**i for i in range(len(digits))]
    shift_lows = [digit / upper**i - h for i, digit in enumerate(digits)]
    shift_highs = [digit / lower**i - h for i, digit in enumerate(digits)]
    shifts = [(lo + hi) / 2 for lo, hi in zip(shift_lows, shift_highs)]
    # La moitié du padding majore le déplacement de chaque centre.
    # On peut l'absorber dans les demi-largeurs de la boîte projetée.
    padding = [hi - lo for lo, hi in zip(shift_lows, shift_highs)]
    inner_widths = [width - extra for width, extra in zip(small_widths, padding)]
    outer_widths = [width + extra for width, extra in zip(large_widths, padding)]

    inner = common_volume(inner_widths, shifts) if min(inner_widths) > 0 else Fraction(0)
    outer = inner if lower == upper else common_volume(outer_widths, shifts)
    return inner / zonotope_volume(large_widths), outer / zonotope_volume(small_widths)


def decimal_bounds(lower, upper, digits=15):
    scale = 10**digits
    return Fraction(floor(scale * lower), scale), Fraction(ceil(scale * upper), scale)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--theta", default="pi", help="pi ou un rationnel tel que 22/7.")
    parser.add_argument("--rho", type=Fraction, default=Fraction(1, 25))
    parser.add_argument("--h", type=int, default=2)
    parser.add_argument("--length", type=int, default=3, help="Dernier indice L.")
    args = parser.parse_args()
    if args.theta == "pi":
        lower, upper = pi_bounds()
    else:
        try:
            lower = upper = Fraction(args.theta)
        except (ValueError, ZeroDivisionError):
            parser.error("theta doit être pi ou un rationnel.")
    if lower <= 1 or args.rho <= 0 or 4 * args.rho * (1 + upper) >= 1:
        parser.error("Il faut theta > 1 et 0 < 4*rho*(1+theta) < 1.")
    if args.h < 1 or args.length < 1:
        parser.error("Il faut h >= 1 et L >= 1.")

    print(f"theta dans [{lower}, {upper}], rho={args.rho}, h={args.h}, L={args.length}")
    digits = window_digits(lower, upper, args.rho, args.h, args.length)
    label = "R_L" if args.theta == "pi" else "rapport de volumes geometrie auxiliaire"
    if digits is None:
        print(f"{label} = 0 (aucune suite d'entiers)")
        return
    print(f"entiers={digits}")
    ratio_lo, ratio_hi = volume_ratio(lower, upper, args.rho, args.h, digits)
    if lower == upper:
        print(f"{label} = {ratio_lo}")
    bound_lo, bound_hi = decimal_bounds(ratio_lo, ratio_hi)
    print(f"{label} dans [{bound_lo}, {bound_hi}]")
    if args.length == 2:
        print("Aire du polygone et calcul par facettes concordants.")


if __name__ == "__main__":
    main()
