"""Certificat du test (5) pour D=2 et T=5, sur un bloc d'une orbite de Pisot.

La base est la racine de X^6 - 4 X^5 - 1 dans (4, 5). Par Rouché,
les cinq autres racines sont de module < 1 : sur le cercle unité,
4 X^5 domine X^6 - 1. Tout facteur unitaire entier ne contenant pas
cette racine aurait un terme constant entier non nul de module < 1.
Cela donne l'irréductibilité et le caractère Pisot de la base.

Les restes du bloc sont des combinaisons entières de différences
entre puissances encadrées et traces entières. Aucun flottant n'intervient,
y compris pour l'affichage décimal dirigé.
"""

import argparse
from fractions import Fraction
from math import ceil, floor


def encadrer_base(echelle):
    """Encadre par dichotomie l'unique zéro de P, croissant sur (4, 5)."""
    bas, haut = 4 * echelle, 5 * echelle
    un = echelle**6
    while haut - bas > 1:
        milieu = (bas + haut) // 2
        # Le signe exact de P(milieu / echelle), multiplié par echelle**6.
        if milieu**5 * (milieu - 4 * echelle) < un:
            bas = milieu
        else:
            haut = milieu
    return bas, haut


def encadrer_puissances_et_restes(base, rang_max, echelle):
    """Les bornes d'intervalle sont des entiers en unités de 1/echelle."""
    bas_base, haut_base = base
    puissances = [(echelle, echelle)]
    for _ in range(rang_max):
        bas, haut = puissances[-1]
        puissances.append(
            (bas * bas_base // echelle, -(-haut * haut_base // echelle))
        )
    # Sommes de Newton, puis récurrence de X^6 - 4 X^5 - 1.
    traces = [6] + [4**n for n in range(1, 6)]
    for n in range(6, rang_max + 1):
        traces.append(4 * traces[n - 1] + traces[n - 6])
    restes = [
        (bas - echelle * trace, haut - echelle * trace)
        for (bas, haut), trace in zip(puissances, traces)
    ]
    return puissances, restes


def choisir_coefficients(restes, cible, decalage, echelle):
    """Résout exactement le système des milieux, puis arrondit les coordonnées."""
    taille = len(cible)
    lignes = [
        [Fraction(sum(restes[decalage + i + j]), 2 * echelle) for j in range(taille)]
        + [cible[i]]
        for i in range(taille)
    ]
    for colonne in range(taille):
        pivot = max(range(colonne, taille), key=lambda i: abs(lignes[i][colonne]))
        if lignes[pivot][colonne] == 0:
            raise ArithmeticError("Matrice des milieux singulière.")
        lignes[colonne], lignes[pivot] = lignes[pivot], lignes[colonne]
        diviseur = lignes[colonne][colonne]
        lignes[colonne] = [valeur / diviseur for valeur in lignes[colonne]]
        for i, ligne in enumerate(lignes):
            if i != colonne:
                multiplicateur = ligne[colonne]
                lignes[i] = [
                    valeur - multiplicateur * terme_pivot
                    for valeur, terme_pivot in zip(ligne, lignes[colonne])
                ]
    return tuple(round(ligne[-1]) for ligne in lignes)


def encadrer_combinaison(coefficients, intervalles, echelle):
    produits = [(c * bas, c * haut) for c, (bas, haut) in zip(coefficients, intervalles)]
    return (
        Fraction(sum(min(a, b) for a, b in produits), echelle),
        Fraction(sum(max(a, b) for a, b in produits), echelle),
    )


def decimal_dirige(valeur, chiffres, majorant):
    echelle = 10**chiffres
    entier = (ceil if majorant else floor)(valeur * echelle)
    signe = "-" if entier < 0 else ""
    avant, apres = divmod(abs(entier), echelle)
    return f"{signe}{avant}.{apres:0{chiffres}d}"


def certifier(decalage, bits):
    echelle = 1 << bits
    cible = [Fraction(0), Fraction(0), Fraction(1, 100), Fraction(0), Fraction(0)]
    tolerance = Fraction(1, 10**12)
    taille = len(cible)
    base = encadrer_base(echelle)
    puissances, erreurs = encadrer_puissances_et_restes(base, decalage + 2 * (taille - 1), echelle)
    coefficients = choisir_coefficients(erreurs, cible, decalage, echelle)
    multiplicateur = encadrer_combinaison(
        coefficients, puissances[decalage : decalage + taille], echelle
    )
    if multiplicateur[0] <= 0 <= multiplicateur[1]:
        raise ArithmeticError("Le multiplicateur n'est pas certifié non nul.")

    restes = [
        encadrer_combinaison(coefficients, erreurs[decalage + i : decalage + i + taille], echelle)
        for i in range(taille)
    ]
    for i, ((bas, haut), valeur) in enumerate(zip(restes, cible)):
        if not valeur - tolerance <= bas <= haut <= valeur + tolerance:
            raise ArithmeticError(f"Le reste r_{i} n'est pas a 10^(-12) de sa cible.")
    modules = [max(abs(bas), abs(haut)) for bas, haut in restes]
    if max(modules) >= Fraction(1, 2):
        raise ArithmeticError("Les traces ne sont pas certifiées comme arrondis.")

    # Sur |r| ≤ 1/2, 2|r| ≤ |sin(πr)| ≤ π|r| < 4|r| si r ≠ 0.
    degre, borne_base = 2, 5
    longueur_max = 2**degre * borne_base
    minimum_cercle = Fraction(
        1, 2**degre * (2 * degre) ** (2 * degre) * borne_base ** (4 * degre - 3)
    )
    omega_max = 4 * sum(modules)
    energie_min = 4 * restes[2][0] ** 2
    energie_bord_max = 16 * sum(modules[n] ** 2 for n in (0, 1, 3, 4))
    seuil_max = 16 * longueur_max**2 * energie_bord_max / (4 * minimum_cercle**2)
    if not (longueur_max * omega_max < 2 and energie_min > seuil_max):
        raise ArithmeticError("Le test (5) ne passe pas.")

    print(f"P = X^6 - 4 X^5 - 1, I = [0, 4], M = {decalage}, precision = {bits} bits")
    print("lambda = sum_j c_j theta^(M+j), j = 0, ..., 4")
    print(f"c = {coefficients}")
    signe = "+" if multiplicateur[0] > 0 else "-"
    print(f"Signe certifie de lambda : {signe}")
    for i, (bas, haut) in enumerate(restes):
        print(f"r_{i} dans [{decimal_dirige(bas, 20, False)}, {decimal_dirige(haut, 20, True)}]")
    print(f"L_D omega_I <= {decimal_dirige(longueur_max * omega_max, 12, True)} < 2")
    print(f"E_s(I) >= {decimal_dirige(energie_min, 20, False)}")
    print(f"E_s(bord_2 I) <= {decimal_dirige(energie_bord_max, 40, True)}")
    print(f"pi^2 L_D^2 E_s(bord_2 I)/(4 b_D(T)^2) <= {decimal_dirige(seuil_max, 20, True)}")
    print("Ce bloc est incompatible avec une base de Pisot de degre <= 2 dans (1, 5].")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--decalage", type=int, default=160)
    parser.add_argument("--bits", type=int, default=1024)
    args = parser.parse_args()
    if args.decalage < 0 or args.bits < 1:
        parser.error("Le décalage doit être non négatif et la précision positive.")
    certifier(args.decalage, args.bits)
