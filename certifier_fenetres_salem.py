"""Vérifie un multiplicateur de Salem à restes < 1/100 et à paires arbitrairement petites."""

from fractions import Fraction
from math import ceil, floor, isqrt


SHIFT = 42
COEFFICIENTS = (609, 2724, 1288)
TRIPLET_FLOOR = Fraction(3, 10_000)


def cubic(x):
    return x**3 - 4 * x - 1


def root_bracket(left, right):
    lo, hi = Fraction(left), Fraction(right)
    sign = cubic(lo)
    if sign * cubic(hi) >= 0:
        raise ArithmeticError("Changement de signe manquant.")
    for _ in range(100):
        middle = (lo + hi) / 2
        value = cubic(middle)
        if value == 0:
            return middle, middle
        if value * sign > 0:
            lo, sign = middle, value
        else:
            hi = middle
    return lo, hi


def point(value):
    return Fraction(value), Fraction(value)


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def subtract(a, b):
    return a[0] - b[1], a[1] - b[0]


def multiply(a, b):
    products = [x * y for x in a for y in b]
    return min(products), max(products)


def divide(a, b):
    if b[0] <= 0:
        raise ArithmeticError("Le diviseur doit être strictement positif.")
    return multiply(a, (1 / b[1], 1 / b[0]))


def square(a):
    endpoints = [a[0] ** 2, a[1] ** 2]
    low = 0 if a[0] <= 0 <= a[1] else min(endpoints)
    return low, max(endpoints)


def absolute(a):
    low = 0 if a[0] <= 0 <= a[1] else min(map(abs, a))
    return low, max(map(abs, a))


def sqrt_bracket(a):
    if a[0] < 0:
        raise ArithmeticError("Racine carrée d'un intervalle non positif.")
    denominator = 10**28
    lo = isqrt(floor(a[0] * denominator**2))
    hi = 1 + isqrt(floor(a[1] * denominator**2))
    return Fraction(lo, denominator), Fraction(hi, denominator)


def polynomial_at(x):
    c0, c1, c2 = COEFFICIENTS
    return add(point(c0), multiply(add(point(c1), multiply(point(c2), x)), x))


def inner_bounds(t, dominant):
    value = polynomial_at(t)
    y = divide(square(value), square(subtract(dominant, t)))
    derivative = absolute(subtract(multiply(point(3), square(t)), point(4)))
    root = sqrt_bracket(subtract(point(4), square(t)))
    return y, divide(absolute(value), multiply(derivative, root))


def multiply_mod_p(a, b):
    coefficients = [0] * 11
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            coefficients[i + j] += x * y
    # X^6 = X^4 + X^3 + X^2 - 1 modulo P.
    for exponent in range(10, 5, -1):
        value = coefficients[exponent]
        for shift in (2, 3, 4):
            coefficients[exponent - shift] += value
        coefficients[exponent - 6] -= value
    return coefficients[:6]


def numerator():
    # t = X + X^(-1) = 2X + X^2 + X^3 - X^5 modulo P.
    t = [0, 2, 1, 1, 0, -1]
    c0, c1, c2 = COEFFICIENTS
    coefficients = [c1 * x + c2 * y for x, y in zip(t, multiply_mod_p(t, t))]
    coefficients[0] += c0
    for _ in range(SHIFT):
        coefficients = multiply_mod_p(coefficients, [0, 1, 0, 0, 0, 0])
    return coefficients


def unitary_triplet_bound(t1, t2, amplitude1, amplitude2):
    """Encadre Δ/K, un minorant du maximum dans tout triplet unitaire."""
    sine1 = divide(sqrt_bracket(subtract(point(4), square(t1))), point(2))
    sine2 = divide(sqrt_bracket(subtract(point(4), square(t2))), point(2))
    difference = absolute(subtract(multiply(amplitude1, sine1), multiply(amplitude2, sine2)))
    # b_2 - t_{3-i}*b_1 + b_0 = 2*(t_i-t_{3-i})*Re(c_i*zeta_i).
    weights = add(
        multiply(sine1, add(point(2), absolute(t2))),
        multiply(sine2, add(point(2), absolute(t1))),
    )
    separation = multiply(point(2), subtract(t2, t1))
    factor = add(point(Fraction(1, 2)), divide(weights, separation))
    return difference, factor, divide(difference, factor)


def first_triplets(tail_start, theta, principal, coefficients):
    """Encadre le minimum des maxima des triplets avant tail_start."""
    if tail_start == 0:
        return None

    shift = [0, 1, 0, 0, 0, 0]
    magnitudes = []
    for _ in range(tail_start + 2):
        # Tr(F(theta)/P'(theta)) est le coefficient de X^5 de F modulo P.
        magnitudes.append(absolute(subtract(principal, point(coefficients[-1]))))
        principal = multiply(principal, theta)
        coefficients = multiply_mod_p(coefficients, shift)

    return tuple(
        min(max(magnitudes[n + j][side] for j in range(3)) for n in range(tail_start))
        for side in range(2)
    )


def show_interval(label, interval, digits=12):
    scale = 10**digits
    low = floor(scale * interval[0])
    high = ceil(scale * interval[1])
    print(f"{label} dans [{low}, {high}] / {scale}")


def main():
    t1 = root_bracket(-2, -1)
    t2 = root_bracket(-1, 0)
    t0 = root_bracket(2, 3)
    y1, amplitude1 = inner_bounds(t1, t0)
    y2, amplitude2 = inner_bounds(t2, t0)
    slope = divide(subtract(y2, y1), subtract(t2, t1))
    w_minus = add(y1, multiply(slope, subtract(point(-2), t1)))
    w_plus = add(y1, multiply(slope, subtract(point(2), t1)))

    root = sqrt_bracket(subtract(square(t0), point(4)))
    theta = divide(add(t0, root), point(2))
    derivative = subtract(multiply(point(3), square(t0)), point(4))
    trace_factor = divide(polynomial_at(t0), multiply(derivative, root))
    reciprocal = multiply(absolute(trace_factor), (theta[1] ** (2 - SHIFT), theta[0] ** (2 - SHIFT)))
    uniform_bound = add(reciprocal, multiply(point(2), add(amplitude1, amplitude2)))

    if min(w_minus[0], w_plus[0]) <= 0:
        raise ArithmeticError("Positivité de W non certifiée.")
    if uniform_bound[1] >= Fraction(1, 100):
        raise ArithmeticError("La borne uniforme demandée n'est pas certifiée.")

    difference, factor, unitary = unitary_triplet_bound(t1, t2, amplitude1, amplitude2)
    if unitary[0] <= TRIPLET_FLOOR or theta[0] <= 1:
        raise ArithmeticError("Plancher des triplets unitaires insuffisant.")
    tail_start = 0
    tail_reciprocal = reciprocal[1]
    while unitary[0] - tail_reciprocal <= TRIPLET_FLOOR:
        tail_start += 1
        tail_reciprocal /= theta[0]
    tail_bound = unitary[0] - tail_reciprocal

    coefficients = numerator()
    principal = multiply(trace_factor, (theta[0] ** (SHIFT - 2), theta[1] ** (SHIFT - 2)))
    initial = first_triplets(tail_start, theta, principal, coefficients)
    if initial is not None and initial[0] <= TRIPLET_FLOOR:
        raise ArithmeticError("Le plancher ne couvre pas tous les triplets initiaux.")

    print(f"mu = theta^{SHIFT} C(theta+theta^(-1)) / P'(theta)")
    print(f"Coefficients croissants de C : {list(COEFFICIENTS)}")
    print(f"Coefficients croissants du numérateur réduit modulo P : {coefficients}")
    show_interval("theta", theta)
    show_interval("W(-2)", w_minus)
    show_interval("W(2)", w_plus)
    show_interval("|mu_1|", amplitude1)
    show_interval("|mu_2|", amplitude2)
    show_interval("|mu*|", reciprocal)
    show_interval("|mu*| + 2(|mu_1|+|mu_2|)", uniform_bound)
    show_interval("Delta", difference)
    show_interval("K", factor)
    show_interval("Delta/K", unitary)
    print(f"Pour n >= {tail_start}, borne par le spectre et le conjugué réciproque.")
    show_interval("Minorant dans la queue", point(tail_bound))
    if initial is not None:
        show_interval(f"Minimum des maxima pour 0 <= n < {tail_start}", initial)
    print(f"max(|r_n|, |r_(n+1)|, |r_(n+2)|) > {TRIPLET_FLOOR} pour tout n >= 0.")


if __name__ == "__main__":
    main()
