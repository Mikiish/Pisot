"""Crible les annulateurs de faible poids du rapport de E(14,23).

Les degrés testés sont <= 233 pour les réciproques ou antiréciproques
de poids <= 33 et <= 116 pour les polynômes ordinaires de poids <= 17.
Le calcul donne la borne |P(1/theta)| > 2^-1600 dans ces plages.
Installer python-flint puis lancer python3 src/cribler_reciproques_boyd.py.
La réduction de réseau propose une base. Toutes les vérifications sont
entières, y compris les comparaisons des longueurs de Gram-Schmidt.
"""

from fractions import Fraction
from math import ceil, floor

from flint import fmpz_mat

from crible_energie import encadrement_rapport


def puissances_encadrees(degre, bits):
    """Retourne les bornes entières de 2^bits z^j, pour z = 1/theta."""
    bas, haut = encadrement_rapport(14, 23, 4200)
    unite = 1 << bits
    z_min, z_max = floor(unite / haut), ceil(unite / bas)
    puissances = [(unite, unite)]
    for _ in range(degre):
        gauche, droite = puissances[-1]
        puissances.append((gauche * z_min // unite, -(-droite * z_max // unite)))
    return puissances


def colonnes_evaluation(intervalles, garde):
    """Convertit les intervalles en approximations entières par défaut."""
    colonnes = []
    for gauche, droite in intervalles:
        colonne = gauche >> garde
        if droite > ((colonne + 2) << garde):
            raise ArithmeticError("Encadrement trop large pour une colonne.")
        colonnes.append(colonne)
    return colonnes


def intervalles_apparies(demi_degre, parite, signe, puissances):
    """Combine les puissances symétriques autour de demi_degre + parite/2."""
    for j in range(demi_degre + 1):
        premier, second = demi_degre - j, demi_degre + j + parite
        gauche, droite = puissances[premier]
        if premier == second:
            if signe == 1:
                yield gauche, droite
        else:
            autre_gauche, autre_droite = puissances[second]
            if signe == 1:
                yield gauche + autre_gauche, droite + autre_droite
            else:
                yield gauche - autre_droite, droite - autre_gauche


def minimum_gram_schmidt_carre(gram):
    """Calcule min_k det(G_{k+1})/det(G_k) par élimination de Bareiss."""
    taille = gram.nrows()
    matrice = [[int(gram[i, j]) for j in range(i + 1)] for i in range(taille)]
    precedent = 1
    minimum = None
    for k in range(taille):
        pivot = matrice[k][k]
        if pivot <= 0:
            raise ArithmeticError("Mineur principal non strictement positif.")
        longueur = Fraction(pivot, precedent)
        minimum = longueur if minimum is None else min(minimum, longueur)
        for i in range(k + 1, taille):
            facteur = matrice[i][k]
            for j in range(k + 1, i + 1):
                numerateur = pivot * matrice[i][j] - facteur * matrice[j][k]
                quotient, reste = divmod(numerateur, precedent)
                if reste:
                    raise ArithmeticError("Division inexacte dans l'élimination.")
                matrice[i][j] = quotient
        precedent = pivot
    return minimum


def certifier_reseau(colonnes, poids, description):
    """Exclut un polynôme dont l'évaluation mise à l'échelle vaut au plus 1."""
    taille = len(colonnes)
    # La dernière coordonnée diffère de l'évaluation d'au plus 2*poids.
    seuil = poids**2 + (2 * poids + 1)**2
    base = fmpz_mat([
        [int(i == j) for j in range(taille)] + [colonnes[i]]
        for i in range(taille)
    ])
    reduite = base.lll()
    transformation = fmpz_mat([
        [reduite[i, j] for j in range(taille)] for i in range(taille)
    ])
    if abs(transformation.det()) != 1 or transformation * base != reduite:
        raise ArithmeticError("La base candidate n'engendre pas le réseau.")
    minimum = minimum_gram_schmidt_carre(reduite * reduite.transpose())
    if minimum <= seuil:
        raise ArithmeticError("Longueur de Gram-Schmidt insuffisante.")
    print(f"{description} : minimum des carrés de Gram-Schmidt "
          f">= {floor(minimum):_d}, seuil {seuil:_d}.")


def certifier(demi_degre=116, bits=1600, garde=20):
    """Vérifie les réseaux des troncatures, sans hypothèse sur le rapport."""
    puissances = puissances_encadrees(2 * demi_degre + 1, bits + garde)
    for parite in (0, 1):
        for signe, nom in ((1, "Réciproque"), (-1, "Antiréciproque")):
            intervalles = intervalles_apparies(demi_degre, parite, signe, puissances)
            colonnes = colonnes_evaluation(intervalles, garde)
            certifier_reseau(colonnes, 33, f"{nom}, degré {2 * demi_degre + parite}")
    colonnes = colonnes_evaluation(puissances[: demi_degre + 1], garde)
    certifier_reseau(colonnes, 17, f"Ordinaire, degré au plus {demi_degre}")


if __name__ == "__main__":
    certifier()
