"""Complexités linéaires finies des suites de Boyd et mineurs témoins sur F_p."""

import argparse
from hashlib import sha256
from math import gcd, prod

import numpy as np

from cribler_pas import prolonger
from verifier_periodes_innovations_boyd import boyd_residues


PRIMES = (2, 3, 5, 7, 11, 13, 31, 127)
STARTS = (0, 128, 1024)
DEGREE = 64


def minimal_connection(values, prime):
    """Berlekamp–Massey. Coefficients [1,c1,...,cL] dans l'ordre des retards."""
    data = np.asarray(values, dtype=np.int64)
    if len(data) * (prime - 1)**2 >= 2**63:
        raise ValueError("Produit scalaire hors borne int64.")
    reverse = data[::-1].copy()
    current = np.zeros(len(data) + 1, dtype=np.int64)
    current[0] = 1
    fallback = current[:1].copy()
    order, last, last_gap = 0, -1, 1
    for n in range(len(data)):
        start = len(data) - n - 1
        gap = int(current[:order + 1] @ reverse[start:start + order + 1]) % prime
        if gap == 0:
            continue
        grows = 2 * order <= n
        if grows:
            previous = current[:order + 1].copy()
        shift = n - last
        segment = current[shift:shift + len(fallback)]
        factor = gap * pow(last_gap, -1, prime) % prime
        segment[:] = (segment - factor * fallback) % prime
        if grows:
            fallback, last, last_gap = previous, n, gap
            order = n + 1 - order
    return current[:order + 1]


def check_relation(values, connection, prime):
    if len(connection) > len(values):
        return True
    windows = np.lib.stride_tricks.sliding_window_view(values, len(connection))
    return bool(np.all((windows @ connection[::-1]) % prime == 0))


def determinant(matrix, prime):
    work = matrix.copy()
    result = 1
    for col in range(len(work)):
        candidates = np.flatnonzero(work[col:, col])
        if not len(candidates):
            return 0
        row = col + int(candidates[0])
        if row != col:
            work[[row, col]] = work[[col, row]]
            result = -result
        pivot = int(work[col, col])
        result = result * pivot % prime
        factors = work[col + 1:, col] * pow(pivot, -1, prime) % prime
        block = work[col + 1:, col:]
        block[:] = (block - factors[:, None] * work[col, col:]) % prime
    return result % prime


def first_minor(values, prime):
    size = DEGREE + 1
    rows = np.lib.stride_tricks.sliding_window_view(values, size)
    for offset in range(min(32, len(rows) - size + 1)):
        residue = determinant(rows[offset:offset + size], prime)
        if residue:
            return offset, residue
    return None


def consecutive_determinants(terms, start, size, count):
    """Identité de Desnanot–Jacobi sur des mineurs de Hankel successifs."""
    layer = terms[start:start + 2 * (size - 1) + count]
    previous = [1] * (len(layer) + 2)
    for _ in range(2, size + 1):
        following = []
        for i in range(len(layer) - 2):
            numerator = layer[i] * layer[i + 2] - layer[i + 1]**2
            quotient, remainder = divmod(numerator, previous[i + 2])
            if remainder:
                raise ArithmeticError("Division inexacte dans la condensation.")
            following.append(quotient)
        previous, layer = layer, following
    return layer


def integral_certificates():
    # Pour ces positions, tous les dénominateurs de la condensation sont non nuls.
    blocks = ((3, 2), (128, 3), (1024, 4))
    terms = [7, 15]
    prolonger(terms, max(start + count - 1 + 2 * DEGREE for start, count in blocks))
    for start, count in blocks:
        minors = consecutive_determinants(terms, start, DEGREE + 1, count)
        print(f"E(7,15), indices {start}..{start + count - 1}, "
              f"premier mineur {minors[0]}, PGCD successifs "
              f"{[gcd(*minors[:i]) for i in range(2, count + 1)]}")
        assert gcd(*minors) == 1


def sparse_control(prime, raw_connection):
    """Premier degré <=64, puis moindre poids l1 <=4, sur le contrôle."""
    # Réduction des monômes dans F_p[X]/(P), P minimal sur ce préfixe.
    connection = list(map(int, raw_connection))
    degree = len(connection) - 1
    if degree == 0:
        return (0,)
    powers = [(1,) + (0,) * (degree - 1)]
    for _ in range(DEGREE):
        x = powers[-1]
        shifted = (0,) + x[:-1]
        powers.append(tuple((a - x[-1] * c) % prime
                            for a, c in zip(shifted, connection[:0:-1])))
    singles = {}
    pairs = {}
    for d in range(1, DEGREE + 1):
        for sign in (-1, 1):
            term = tuple(sign * a % prime for a in powers[d - 1])
            singles.setdefault(term, (sign * d,))
            for other, witness in singles.items():
                key = tuple((a + b) % prime for a, b in zip(term, other))
                pairs.setdefault(key, (sign * d,) + witness)
        # k désigne le monôme signé sign(k) X^(|k|-1).
        target = tuple(-a % prime for a in powers[d])
        if not any(target):
            return (d,)
        if target in singles:
            return (d,) + singles[target]
        if target in pairs:
            return (d,) + pairs[target]
        for term, witness in singles.items():
            rest = tuple((a - b) % prime for a, b in zip(target, term))
            if rest in pairs:
                return (d,) + witness + pairs[rest]
    return None


def odd_hankel(word, start, size):
    """Teste det H mod 2 par Euclide dans F₂[X], un bit par coefficient."""
    end = start + 2 * size - 1
    if start < 0 or size < 1 or end > len(word):
        raise ValueError("Fenêtre de Hankel hors du mot.")
    polynomial = int(word[start:end][::-1], 2)
    previous, current = 1 << (2 * size - 1), polynomial
    previous_factor, factor = 0, 1
    # current = factor * polynomial modulo X^(2*size-1).
    while current.bit_length() >= size:
        while previous.bit_length() >= current.bit_length():
            shift = previous.bit_length() - current.bit_length()
            previous ^= current << shift
            previous_factor ^= factor << shift
        previous, current = current, previous
        previous_factor, factor = factor, previous_factor
    return factor.bit_length() == size + 1


def binary_cost_certificate(bound):
    """Certifie N + 3 t_{1,N} > bound pour tout N sur E(7,15)."""
    length = bound + 65
    residues = boyd_residues((7, 15), length, 2)
    word = "".join(map(str, residues))
    print(f"{length} parités, SHA-256 des octets 0/1 : {sha256(bytes(residues)).hexdigest()}")
    first = 0
    print("Premier départ couvert | dernier départ couvert | ordre du mineur impair")
    while first <= bound:
        size = (bound - first) // 3 + 1
        last_start = length - 2 * size + 1
        for start in range(last_start, first - 1, -1):
            if odd_hankel(word, start, size):
                print(first, start, size, sep=" | ")
                first = start + 1
                break
        else:
            raise ArithmeticError(f"Aucun témoin de taille {size} à partir de {first}.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cout-binaire", type=int, metavar="BORNE",
                        help="certifier N + 3 t₁(N) > BORNE pour tous les départs de E(7,15)")
    parser.add_argument("--length", type=int, default=4096,
                        help="nombre de termes dans chacune des trois fenêtres")
    args = parser.parse_args()
    if args.cout_binaire is not None:
        if args.cout_binaire < 0:
            parser.error("La borne de coût doit être positive ou nulle.")
        binary_cost_certificate(args.cout_binaire)
        return
    if args.length < 2 * DEGREE + 5:
        parser.error("Les mineurs sélectionnés demandent au moins 133 termes.")
    integral_certificates()
    for seed in ((7, 15), (5, 17)):
        residues = boyd_residues(seed, args.length + max(STARTS), prod(PRIMES))
        print(f"E{seed}, fenêtres [b,b+{args.length}), b={STARTS}")
        print("p | L | (décalage, det mod p) pour les mineurs 65x65"
              if seed == (7, 15) else "p | L | (degré, indices signés des monômes)")
        for prime in PRIMES:
            complexities, witnesses = [], []
            data = np.array([x % prime for x in residues], dtype=np.int64)
            for start in STARTS:
                values = data[start:start + args.length]
                connection = minimal_connection(values, prime)
                order = len(connection) - 1
                assert check_relation(values, connection, prime)
                complexities.append(order)
                if seed == (7, 15):
                    witnesses.append(first_minor(values, prime))
                else:
                    sparse = sparse_control(prime, connection)
                    if sparse is not None:
                        poly = np.zeros(sparse[0] + 1, dtype=np.int64)
                        poly[-1] = 1
                        for k in sparse[1:]:
                            poly[abs(k) - 1] += 1 if k > 0 else -1
                        assert sum(abs(poly)) <= 4 and check_relation(values, poly[::-1], prime)
                    witnesses.append(sparse)
            print(prime, complexities, witnesses, sep=" | ")


if __name__ == "__main__":
    main()
