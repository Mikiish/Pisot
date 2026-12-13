"""Encadre exactement les minima du prédicteur sur des germes d'arrondi."""

import argparse

from cribler_pas import terme_suivant


def prefixe_arrondi(a, b, taille):
    termes = [a, b][:taille]
    while len(termes) < taille:
        suivant = terme_suivant(termes[-2], termes[-1])
        if suivant <= 0:
            raise ValueError(f"E({a},{b}) quitte les entiers positifs au rang {len(termes)}")
        termes.append(suivant)
    return termes


def division_exacte(numerateur, denominateur):
    quotient, reste = divmod(numerateur, denominateur)
    if reste:
        raise ArithmeticError("Division inexacte par un mineur précédent")
    return quotient


def mineurs_predictifs(termes):
    """Produit (N, D_N, D_{N-1}), avec m_N = D_N / D_{N-1}."""
    precedent = 1
    courant = 1 + termes[0] ** 2
    num_b = [1]
    num_c = [termes[0]]
    yield 1, courant, precedent

    for n in range(1, len(termes)):
        erreur = sum(termes[n - j] * b for j, b in enumerate(num_b))
        suivant = division_exacte(courant ** 2 + erreur ** 2, precedent)

        # B_N et C_N ont le dénominateur commun D_{N-1}.
        # z^N B_N(1/z) et z^N C_N(1/z) ont un terme constant nul.
        num_b, num_c = (
            [division_exacte(courant * b - erreur * c_inverse, precedent)
             for b, c_inverse in zip([*num_b, 0], [0, *reversed(num_c)])],
            [division_exacte(courant * c + erreur * b_inverse, precedent)
             for c, b_inverse in zip([*num_c, 0], [0, *reversed(num_b)])],
        )
        precedent, courant = courant, suivant
        yield n + 1, courant, precedent


def determinant_direct(termes):
    """Calcule det(I + T Tᵗ) par Bareiss, avec T triangulaire de Toeplitz."""
    n = len(termes)
    matrice = [
        [int(i == j) + sum(termes[i - k] * termes[j - k] for k in range(min(i, j) + 1))
         for j in range(n)]
        for i in range(n)
    ]
    precedent = 1
    for k in range(n - 1):
        pivot = matrice[k][k]
        if pivot <= 0:
            raise ArithmeticError("Mineur principal non strictement positif")
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerateur = pivot * matrice[i][j] - matrice[i][k] * matrice[k][j]
                matrice[i][j] = division_exacte(numerateur, precedent)
        precedent = pivot
    return matrice[-1][-1]


def decimal_fixe(entier, decimales):
    if decimales == 0:
        return str(entier)
    chiffres = str(entier).zfill(decimales + 1)
    return f"{chiffres[:-decimales]}.{chiffres[-decimales:]}"


def encadrement_decimal(numerateur, denominateur, decimales):
    bas, reste = divmod(numerateur * 10 ** decimales, denominateur)
    haut = bas + (reste != 0)
    return decimal_fixe(bas, decimales), decimal_fixe(haut, decimales)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--germe", nargs=2, type=int, action="append", metavar=("A", "B"),
                        help="germe E(A,B), option répétable (défaut 5 17 et 14 23)")
    parser.add_argument("--rangs", nargs="+", type=int, default=(16, 64, 256),
                        help="tailles des préfixes à afficher (défaut 16 64 256)")
    parser.add_argument("--decimales", type=int, default=12,
                        help="nombre de décimales des bornes certifiées (défaut 12)")
    parser.add_argument("--verifier-jusqua", type=int, default=12, metavar="N",
                        help="dernier contrôle par déterminant direct (défaut 12, 0 pour désactiver)")
    args = parser.parse_args()
    germes = args.germe or ((5, 17), (14, 23))
    rangs = set(args.rangs)
    if any(a <= 0 or b <= 0 for a, b in germes):
        parser.error("les deux entiers de chaque germe doivent être strictement positifs")
    if min(rangs) <= 0 or args.decimales < 0 or args.verifier_jusqua < 0:
        parser.error("les rangs doivent être positifs, les autres paramètres positifs ou nuls")

    taille = max(rangs)
    dernier_controle = min(taille, args.verifier_jusqua)
    for a, b in germes:
        try:
            termes = prefixe_arrondi(a, b, taille)
        except ValueError as erreur:
            parser.error(str(erreur))
        print(f"E({a},{b})")
        for n, numerateur, denominateur in mineurs_predictifs(termes):
            if n <= dernier_controle and determinant_direct(termes[:n]) != numerateur:
                raise ArithmeticError(f"Désaccord sur le déterminant direct en N={n}")
            if n in rangs:
                bas, haut = encadrement_decimal(numerateur, denominateur, args.decimales)
                print(f"  N={n}  m_N dans [{bas}, {haut}]")
        if dernier_controle:
            print(f"  Déterminants directs concordants pour 1 <= N <= {dernier_controle}.")


if __name__ == "__main__":
    main()
