"""Certificat exact de distance simultanée aux entiers pour le germe E(7,15).

Lancer « python3 src/certifier_motifs_boyd.py » pour les quatre plages inclusives.
D_n est le minimum des distances à Z de somme_i h_i lambda theta^(n+i),
pour les triplets non nuls de {-1,0,1}^3. Ce calcul concerne le multiplicateur
canonique du germe et des plages finies.
"""

from fractions import Fraction
from itertools import product
from math import ceil

from certifier_bloc_signe_boyd import check_terms, prolonger


STARTS = (1024, 2048, 4096, 8192)
STEP = 64
GRID = 2**56
DISPLAY_SCALE = 10**12
THRESHOLD_DENOMINATOR = 100
# Un représentant de chaque paire h,-h suffit pour la distance à Z.
COEFFICIENTS = tuple(
    h for h in product((-1, 0, 1), repeat=3) if h > (0, 0, 0)
)


def remainders_on_grid(terms, first, last):
    approximations = []
    for n in range(first, last + 1):
        terminal = terms[n + 2 * STEP]
        numerator = terms[n + STEP] ** 2 - terms[n] * terminal
        approximations.append((GRID * numerator) // terminal)
    return approximations


def minimum_on_grid(window):
    smallest = GRID
    witness = None
    for h in COEFFICIENTS:
        residue = sum(c * r for c, r in zip(h, window)) % GRID
        distance = min(residue, GRID - residue)
        if distance < smallest:
            smallest = distance
            witness = h
    return smallest, witness


def certify_block(start, approximations, first, error_units):
    minimum = GRID
    count_certain = count_possible = 0
    witness = None
    for n in range(start, 2 * start + 1):
        offset = n - first
        distance, h = minimum_on_grid(approximations[offset : offset + 3])
        if distance < minimum:
            minimum = distance
            witness = (n, h)
        if (distance - error_units) * THRESHOLD_DENOMINATOR > GRID:
            count_certain += 1
        if (distance + error_units) * THRESHOLD_DENOMINATOR > GRID:
            count_possible += 1

    lower = max(0, (minimum - error_units) * DISPLAY_SCALE // GRID)
    upper = -(-((minimum + error_units) * DISPLAY_SCALE) // GRID)
    print(f"[{start},{2 * start}] inclusif, {start + 1} rangs")
    print(f"  min D_n dans [{lower},{upper}]/{DISPLAY_SCALE}")
    print(f"  borne supérieure atteinte ou améliorée avec n={witness[0]}, h={witness[1]}")
    print(f"  nombre de D_n > 1/{THRESHOLD_DENOMINATOR} dans [{count_certain},{count_possible}]")


def main():
    first = STARTS[0]
    last = 2 * STARTS[-1] + 2
    terms = [7, 15]
    prolonger(terms, last + 2 * STEP)
    ratio_floor = check_terms(terms)

    # L'estimation de Boyd utilise le quotient u_(n+T)^2/u_(n+2T).
    # Son erreur est <= 2^-T + 2^(-2T-1). La troncature inférieure
    # ajoute moins de 1/GRID. Soustraire u_n ne change aucune distance à Z.
    q = Fraction(1, 2**STEP)
    error_units = ceil(3 * (GRID * (q + q**2 / 2) + 1))
    # La distance à Z et le minimum d'une famille finie sont 1-lipschitziens
    # (norme du maximum pour la famille). L'erreur ci-dessus vaut pour chaque
    # D_n et pour le minimum sur un bloc, quelle que soit la paire témoin.
    approximations = remainders_on_grid(terms, first, last)
    print(f"E(7,15), plancher des rapports {ratio_floor}, T={STEP}, grille {GRID}")
    print(f"{len(COEFFICIENTS)} triplets à signe près, erreur <= {error_units}/{GRID}")
    for start in STARTS:
        certify_block(start, approximations, first, error_units)


if __name__ == "__main__":
    main()
