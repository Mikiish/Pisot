"""Compte les violations strictes de l'arrondi à plusieurs pas d'une suite de Pisot."""

import argparse
from bisect import bisect_left
from fractions import Fraction
from math import floor, isqrt


GERMES = ((5, 17), (14, 23), (10, 219))
PAS = (1, 2, 4, 8)


def terme_suivant(avant, courant):
    quotient, reste = divmod(courant * courant, avant)
    return quotient + (2 * reste >= avant)


def prolonger(termes, dernier):
    while len(termes) <= dernier:
        termes.append(terme_suivant(termes[-2], termes[-1]))


def violation(termes, n, h):
    a, b, c = termes[n], termes[n + h], termes[n + 2 * h]
    return 2 * abs(a * c - b * b) > a


def pas_diagonaux(termes, fin):
    """h_n = 1 + min{k >= 0 : a_(n+k)^4 >= n a_n^4}, pour 1 <= n < fin."""
    puissances = [a ** 4 for a in termes]
    pas = [0]  # Les blocs commencent à n = 1.
    for n in range(1, fin):
        seuil = n * puissances[n]
        while puissances[-1] < seuil:
            prolonger(termes, len(puissances))
            puissances.append(termes[-1] ** 4)
        indice = bisect_left(puissances, seuil, lo=n)
        pas.append(1 + indice - n)
    prolonger(termes, max(n + 2 * pas[n] for n in range(1, fin)))
    return pas


def verifier_petits_blocs(termes, diagonaux, j_max):
    """Recalcule la suite et les écarts rationnels des premiers blocs."""
    j_test = min(4, j_max)
    fin = 2 ** (j_test + 1)
    temoin = termes[:2]
    dernier = max(fin - 1 + 2 * max(PAS), max(n + 2 * diagonaux[n] for n in range(1, fin)))
    for n in range(2, dernier + 1):
        temoin.append(floor(Fraction(temoin[-1] ** 2, temoin[-2]) + Fraction(1, 2)))
    if termes[:len(temoin)] != temoin:
        raise ArithmeticError("Désaccord sur l'arrondi d'un terme")
    for n in range(1, fin):
        cible = n * temoin[n] ** 4
        racine = isqrt(isqrt(cible))
        plafond = racine + (racine ** 4 < cible)
        k = 0
        while temoin[n + k] < plafond:
            k += 1
        if 1 + k != diagonaux[n]:
            raise ArithmeticError(f"Désaccord sur le pas diagonal en n={n}")
        for h in (*PAS, 1 + k):
            ecart = abs(temoin[n + 2 * h] - Fraction(temoin[n + h] ** 2, temoin[n]))
            if (ecart > Fraction(1, 2)) != violation(termes, n, h):
                raise ArithmeticError(f"Désaccord sur la violation en n={n}, h={h}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--j-max", type=int, default=12,
                        help="dernier bloc [2^j, 2^(j+1)) inclus (défaut 12)")
    args = parser.parse_args()
    if args.j_max < 0:
        parser.error("--j-max doit être positif ou nul")

    fin = 2 ** (args.j_max + 1)
    for a, b in GERMES:
        termes = [a, b]
        prolonger(termes, fin - 1 + 2 * max(PAS))
        diagonaux = pas_diagonaux(termes, fin)
        verifier_petits_blocs(termes, diagonaux, args.j_max)
        if (a, b) == (5, 17) and any(
            termes[n] != 4 * termes[n - 1] - 2 * termes[n - 2]
            for n in range(2, len(termes))
        ):
            raise ArithmeticError("Le témoin E(5,17) diffère de sa récurrence linéaire")
        print(f"E({a},{b})")
        print(" j   debut      fin     h=1     h=2     h=4     h=8    diag   max_h")
        for j in range(args.j_max + 1):
            debut = 2 ** j
            bloc = range(debut, 2 * debut)
            comptes = [sum(violation(termes, n, h) for n in bloc) for h in PAS]
            if comptes[0] != 0:
                raise ArithmeticError(f"Violation au pas 1 dans le bloc j={j}")
            comptes.extend((sum(violation(termes, n, diagonaux[n]) for n in bloc),
                            max(diagonaux[n] for n in bloc)))
            print(f"{j:2} {debut:7} {2 * debut:8}" + "".join(f"{c:8}" for c in comptes))
        print()


if __name__ == "__main__":
    main()
