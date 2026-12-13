"""Certifie une excursion pour tout 0 < |lambda| <= H, après décalage si nécessaire."""

import argparse
from fractions import Fraction
from importlib.util import find_spec
from math import ceil, floor
from pathlib import Path
import sys
from tempfile import gettempdir
from time import perf_counter

from certifier_annuli_multiplicateurs_boyd import theta_bracket

if find_spec("flint") is None:
    local_flint = Path(gettempdir()) / "codex-boyd-llldeps"
    if local_flint.is_dir():
        sys.path.insert(0, str(local_flint))

from flint import fmpz_mat
from cribler_reciproques_boyd import minimum_gram_schmidt_carre


def rational_bracket(bits):
    lower, upper, _ = theta_bracket(bits)
    denominator = 1 << bits
    return Fraction(lower, denominator), Fraction(upper, denominator)


def prepare_lattice(height, degree, rho, extra):
    coarse_lo, coarse_hi = rational_bracket(48)
    coarse_bound = floor(height * coarse_hi**degree + rho)
    scale_requirement = ceil(Fraction(coarse_bound << extra) / rho)
    bits = (scale_requirement - 1).bit_length()
    scale = 1 << bits

    tight_lo, tight_hi = rational_bracket(bits + 16)
    theta_lo, theta_hi = max(coarse_lo, tight_lo), min(coarse_hi, tight_hi)
    qmax = floor(height * theta_hi**degree + rho)
    if not 2 < theta_lo <= theta_hi < 4:
        raise ArithmeticError("Encadrement de theta non valide.")
    if scale * rho < (qmax << extra):
        raise ArithmeticError("Mise à l'échelle insuffisante.")

    first = [1]
    radius_squared = qmax**2
    inverse_lo = inverse_hi = Fraction(1)
    for _ in range(degree):
        inverse_lo /= theta_hi
        inverse_hi /= theta_lo
        lower, upper = scale * inverse_lo, scale * inverse_hi
        coefficient = floor((lower + upper + 1) / 2)
        coefficient_error = max(abs(coefficient - lower), abs(coefficient - upper))
        if coefficient_error > 1:
            raise ArithmeticError("Encadrement trop large pour un coefficient.")
        first.append(coefficient)
        # La coordonnée entière vaut q*c_j - B*a_(d-j).
        coordinate_bound = floor(scale * rho * (1 + inverse_hi) + qmax * coefficient_error)
        radius_squared += coordinate_bound**2

    rows = [first] + [
        [0] + [scale if i == j else 0 for j in range(degree)] for i in range(degree)
    ]
    return fmpz_mat(rows), qmax, bits, radius_squared


def check_lattice(basis, radius_squared):
    reduced, transformation = basis.lll(transform=True, delta=0.999, eta=0.501)
    if abs(transformation.det()) != 1 or transformation * basis != reduced:
        raise ArithmeticError("La base proposée n'engendre pas le réseau de départ.")
    gs_squared = minimum_gram_schmidt_carre(reduced * reduced.transpose())
    return gs_squared > radius_squared, gs_squared


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--height-bits", type=int, default=72, help="H = 2 à cet exposant.")
    parser.add_argument("--degree", type=int, nargs="+", default=[42], help="Indices terminaux à essayer.")
    parser.add_argument("--rho", type=Fraction, default=Fraction(1, 100))
    parser.add_argument("--scale-extra", type=int, default=5, help="Impose B*rho >= 2^extra*Q.")
    args = parser.parse_args()
    if args.height_bits < 0 or min(args.degree) < 1 or args.scale_extra < 0:
        parser.error("Il faut un exposant et une marge positifs ou nuls, et un degré >= 1.")
    if not 0 < args.rho < Fraction(1, 2):
        parser.error("Il faut 0 < rho < 1/2.")

    height = 1 << args.height_bits
    print(f"E(7,15), H=2^{args.height_bits}, rho={args.rho}")
    proved = False
    start = perf_counter()
    for degree in args.degree:
        basis, qmax, bits, radius_squared = prepare_lattice(
            height, degree, args.rho, args.scale_extra
        )
        certified, gs_squared = check_lattice(basis, radius_squared)
        print(f"d={degree}, Q={qmax}, B=2^{bits}")
        print(f"  rayon² <= {radius_squared}")
        print(f"  min GS² >= {floor(gs_squared)} (partie entière)")
        if certified:
            print(f"  Certificat obtenu aux rangs 0..{degree} après normalisation.")
        else:
            print("  Critère de Gram-Schmidt non concluant.")
        proved |= certified
    print(f"Temps total: {perf_counter() - start:.2f} s.")
    return int(not proved)


if __name__ == "__main__":
    raise SystemExit(main())
