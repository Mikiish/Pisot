"""Coût minimal prépériode + période du mot des innovations G_c modulo p^k."""

import argparse
from math import prod

from cribler_pas import terme_suivant


PRIMES = (2, 3, 5)
EXPONENTS = range(1, 5)


def boyd_residues(seed, length, modulus):
    a, b = seed
    terms = [a % modulus, b % modulus]
    while len(terms) < length:
        # Pour (5,17), cette récurrence est certifiée pour tout n dans src/Pisot.lean.
        following = (4 * b - 2 * a) % modulus if seed == (5, 17) else terme_suivant(a, b)
        a, b = b, following
        terms.append(b % modulus)
    return terms


def innovation_word(terms, coefficient, modulus):
    word = []
    for a, b, c in zip(terms, terms[1:], terms[2:]):
        inverse = pow(1 + coefficient * a, -1, modulus)
        word.append((c - 2 * b + a - coefficient * (b - a)**2 * inverse) % modulus)
    return word


def cheapest_tail(word):
    """Renvoie (b+T,T,b), à T minimal en cas d'égalité, pour un mot non vide."""
    rev = word[::-1]
    n = len(rev)
    z = [0] * n
    left = right = 0
    best = (n, n, 0)
    for period in range(1, n):
        if period < right:
            z[period] = min(right - period, z[period - left])
        while period + z[period] < n and rev[z[period]] == rev[period + z[period]]:
            z[period] += 1
        if period + z[period] > right:
            left, right = period, period + z[period]
        # Les z[period] comparaisons terminales réussissent pour ce décalage.
        cost = n - z[period]
        best = min(best, (cost, period, cost - period))
    return best


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--longueur", type=int, default=16384)
    parser.add_argument("--coefficient", type=int,
                        help="coefficient commun multiple de 30 (par défaut c=p pour chaque premier)")
    args = parser.parse_args()
    size = args.longueur
    if size < 1:
        parser.error("Le mot doit être non vide.")
    if args.coefficient is not None and args.coefficient % prod(PRIMES):
        parser.error("Le coefficient commun doit être divisible par 2, 3 et 5.")
    common_modulus = prod(p ** max(EXPONENTS) for p in PRIMES)
    label = "p" if args.coefficient is None else str(args.coefficient)
    print(f"G_{label}(n), 0 <= n < {size}, plus petit T en cas d'égalité.")
    print("germe     p k   b+T      b      T   retour_etat_recurrent")
    for seed in ((7, 15), (5, 17)):
        terms = boyd_residues(seed, size + 2, common_modulus)
        for prime in PRIMES:
            coefficient = prime if args.coefficient is None else args.coefficient
            full = innovation_word(terms, coefficient, prime ** max(EXPONENTS))
            for exponent in EXPONENTS:
                modulus = prime**exponent
                cost, period, start = cheapest_tail([v % modulus for v in full])
                state_check = "-"
                if seed == (5, 17):
                    same = all((terms[start+i] - terms[start+period+i]) % modulus == 0
                               for i in (0, 1))
                    state_check = "oui" if same else "non"
                print(f"{str(seed):8} {prime} {exponent} {cost:5} {start:6} {period:6}   {state_check}")


if __name__ == "__main__":
    main()
