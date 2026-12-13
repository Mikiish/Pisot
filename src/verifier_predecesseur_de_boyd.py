"""Certificat rationnel du mode stable dans notes/Temoin-fini-de-predecesseur-de-Boyd.md."""

from fractions import Fraction
from math import comb


POLYNOMIAL = (1, -2, 0, -1, 0, 1, -1, 1, -1, 0, 0, -1, 0, -1, 1)
CENTER_DENOMINATOR = 10**10
WEIGHT_DENOMINATOR = 10**5
DOMINANT_CENTER = (21_816_285_443, 0)
DISK_RADIUS = Fraction(1, 10**8)
STABLE_RADIUS = Fraction(399, 400)
THETA_LOWER = Fraction(21816, 10000)
THETA_UPPER = Fraction(21817, 10000)
LAST_RANK = 1000
FINITE_BOUND = Fraction(491, 1000)

# Real and imaginary parts of the center, then weights for Re(gamma**n)
# and Im(gamma**n). One row represents a pair if the imaginary part is nonzero.
MODES = (
    (-9_700_661_534, 1_649_231_349, 20_371, -11_503),
    (-5_794_022_535, 7_146_404_243, 85_268, -33_819),
    (-3_636_609_553, 9_245_155_553, 9_625, 2_398),
    (539_031_220, 9_872_739_820, 28_330, -10_507),
    (5_150_669_510, 7_875_956_706, 48_245, -36_278),
    (6_585_261_716, 0, 237_353, 0),
    (9_240_819_312, 3_742_125_030, 8_877, -17_163),
)


def gaussian_product(left, right):
    a, b = left
    c, d = right
    return a * c - b * d, a * d + b * c


def evaluate_at_center(coefficients, center):
    numerator = (coefficients[0], 0)
    denominator = 1
    for coefficient in coefficients[1:]:
        denominator *= CENTER_DENOMINATOR
        real, imaginary = gaussian_product(numerator, center)
        numerator = (real + coefficient * denominator, imaginary)
    return numerator, denominator


def taylor_coefficients(order):
    degree = len(POLYNOMIAL) - 1
    return tuple(
        coefficient * comb(degree - index, order)
        for index, coefficient in enumerate(POLYNOMIAL[: degree - order + 1])
    )


def certify_root_disks():
    stable_centers = []
    for real, imaginary, _, _ in MODES:
        stable_centers.append((real, imaginary))
        if imaginary:
            stable_centers.append((real, -imaginary))
    centers = [DOMINANT_CENTER, *stable_centers]
    degree = len(POLYNOMIAL) - 1
    assert len(centers) == degree

    for index, center in enumerate(centers):
        real, imaginary = center
        for other_real, other_imaginary in centers[:index]:
            squared_distance = (real - other_real) ** 2 + (imaginary - other_imaginary) ** 2
            assert squared_distance > (2 * CENTER_DENOMINATOR * DISK_RADIUS) ** 2

        evaluations = [
            evaluate_at_center(taylor_coefficients(order), center)
            for order in range(degree + 1)
        ]
        remainder = sum(
            Fraction(abs(value_real) + abs(value_imaginary), denominator)
            * DISK_RADIUS**order
            for order, ((value_real, value_imaginary), denominator) in enumerate(evaluations)
            if order != 1
        )
        (derivative_real, derivative_imaginary), denominator = evaluations[1]
        linear_term = (
            Fraction(max(abs(derivative_real), abs(derivative_imaginary)), denominator)
            * DISK_RADIUS
        )
        assert remainder < linear_term

    for real, imaginary in stable_centers:
        assert real**2 + imaginary**2 < (CENTER_DENOMINATOR * (STABLE_RADIUS - DISK_RADIUS)) ** 2
    dominant = Fraction(DOMINANT_CENTER[0], CENTER_DENOMINATOR)
    assert THETA_LOWER < dominant - DISK_RADIUS
    assert dominant + DISK_RADIUS < THETA_UPPER
    print(f"Disques de racines : {len(centers)}, dont {len(stable_centers)} de module < {STABLE_RADIUS}")


def certify_mode():
    weights = Fraction(sum(abs(a) + abs(b) for _, _, a, b in MODES), WEIGHT_DENOMINATOR)
    assert weights < Fraction(11, 2)
    uniform_error = weights * DISK_RADIUS / (1 - STABLE_RADIUS)
    assert uniform_error < Fraction(1, 10000)
    assert weights * STABLE_RADIUS ** (LAST_RANK + 1) < FINITE_BOUND

    powers = [(1, 0)] * len(MODES)
    denominator_power = 1
    for rank in range(1, LAST_RANK + 1):
        denominator_power *= CENTER_DENOMINATOR
        numerator = 0
        for index, (real, imaginary, a, b) in enumerate(MODES):
            value = gaussian_product(powers[index], (real, imaginary))
            powers[index] = value
            numerator += a * value[0] + b * value[1]
        assert abs(numerator) * FINITE_BOUND.denominator < (
            FINITE_BOUND.numerator * WEIGHT_DENOMINATOR * denominator_power
        ), rank

    first_value = Fraction(sum(a for _, _, a, _ in MODES), WEIGHT_DENOMINATOR)
    assert first_value == Fraction(438069, 100000)
    assert THETA_UPPER**2 - Fraction(2, 5) < first_value < THETA_LOWER**2 + Fraction(2, 5)
    assert FINITE_BOUND + uniform_error < Fraction(492, 1000)
    print(f"Mode initial : {first_value}, écart à theta^2 < 2/5")
    print(f"Rangs 1 à {LAST_RANK} : majorant aux centres {FINITE_BOUND}, erreur {uniform_error}")
    print("Borne stricte du mode sur la queue entière : 492/1000")


if __name__ == "__main__":
    certify_root_disks()
    certify_mode()
