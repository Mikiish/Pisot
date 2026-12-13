"""Certificats rationnels pour la somme des maxima dyadiques d'une convolution."""

from fractions import Fraction
from math import factorial, prod


# Chaque ligne donne les bornes du bloc de q, en unités de 1/(2L), puis ses poids.
PROFIL_COURT = ((4, 8, (21, 32, 36, 46)),)
PROFILS_FINS = (
    (16, 22, (337, 336, 374, 453, 468, 479, 399, 416, 461, 504, 551, 747, 787, 840, 945, 1000)),
    (22, 23, (36844, 39432, 39509, 50414, 50407, 57690, 55285, 43850,
              47906, 52041, 53556, 69744, 84457, 88730, 100360, 100000)),
    (23, 25, (377, 425, 461, 497, 520, 582, 831, 613, 611, 495, 492, 613, 792, 952, 970, 1000)),
    (25, 28, (336, 375, 409, 508, 566, 563, 650, 787, 756, 593, 617, 637, 600, 721, 916, 1000)),
    (28, 32, (403, 468, 485, 467, 556, 540, 586, 729, 830, 899, 1029, 1108, 723, 740, 854, 1000)),
)


def noeuds_convolution(poids):
    taille = len(poids)
    noeuds = [0] * (2 * taille + 1)
    for i, gauche in enumerate(poids):
        for j, droite in enumerate(poids):
            noeuds[i + j + 1] += gauche * droite
    return [Fraction(noeud, taille) for noeud in noeuds]


def interpolation(noeuds, abscisse):
    """Évalue la convolution à y = abscisse/L."""
    k = abscisse.numerator // abscisse.denominator
    if not 0 <= k < len(noeuds) - 1:
        return Fraction(0)
    return noeuds[k] + (abscisse - k) * (noeuds[k + 1] - noeuds[k])


def somme_dyadique(noeuds, poids_initial, q):
    taille = (len(noeuds) - 1) // 2
    # Les intervalles entièrement en dessous de q/L forment la queue géométrique.
    somme = 2 * q * poids_initial ** 2 / taille
    for j in range(1 - taille.bit_length(), 2):
        gauche = taille * q * Fraction(2) ** j
        droite = 2 * gauche
        interieurs = (c for k, c in enumerate(noeuds) if gauche < k < droite)
        somme += max(interpolation(noeuds, gauche), interpolation(noeuds, droite), *interieurs)
    return somme


def certifier(profils, borne):
    taille = len(profils[0][2])
    if taille < 2 or taille & (taille - 1):
        raise ValueError("L doit être une puissance de deux supérieure ou égale à 2")
    position = taille
    print(f"L={taille}, borne K={borne}")
    for debut, fin, poids in profils:
        if not (debut == position < fin <= 2 * taille and len(poids) == taille and min(poids) > 0):
            raise ValueError("Couverture ou profil invalide")
        noeuds = noeuds_convolution(poids)
        # Entre ces q, chaque maximum est le maximum de fonctions affines fixes.
        maximum = max(somme_dyadique(noeuds, poids[0], Fraction(k, 2 * taille))
                      for k in range(debut, fin + 1))
        if maximum ** (taille // 2) >= borne ** (taille // 2) * prod(poids):
            raise ArithmeticError(f"Borne non vérifiée sur le bloc {debut}..{fin}")
        print(f"  q dans [{debut}/{2 * taille}, {fin}/{2 * taille}] : max S = {maximum}")
        position = fin
    if position != 2 * taille:
        raise ValueError("Couverture incomplète")


def certifier_seuil_ponctuel():
    a = Fraction(1, 7)
    b = Fraction(7, 5)
    terme = 1 / (2 * (1 + a))
    somme = Fraction(0)
    for k in range(24):
        somme += terme
        terme *= Fraction(k + 1, 2) / (k + 2 + a)
    majorant_j = Fraction(59165, 100000)
    if somme + Fraction(1, 2 ** 24) / (1 + a) >= majorant_j:
        raise ArithmeticError("Majoration de l'intégrale J insuffisante")

    # I est affine croissante en J après substitution de J(a+1).
    pente = 2 / (2 * a + 1) - 2 * b ** 2 / (2 * a + 3)
    if pente <= 0:
        raise ArithmeticError("La pente de I doit être positive")
    integrale = (pente * majorant_j + 2 * b / ((1 + a) * (2 * a + 2))
                 + 2 * b ** 2 / ((1 + a) * (2 * a + 3)))
    majorant_i = Fraction(233027, 100000)
    if integrale >= majorant_i:
        raise ArithmeticError("Majoration du noyau de Hilbert insuffisante")

    majorant_e = Fraction(2718282, 10 ** 6)
    taylor = sum(Fraction(1, factorial(k)) for k in range(12))
    if taylor + Fraction(13, 12 * factorial(12)) >= majorant_e:
        raise ArithmeticError("Majoration de l'exponentielle insuffisante")
    seuil = Fraction(937, 1000)
    if Fraction(12, 5) ** 24 <= majorant_e ** 16 * (seuil ** 2 * majorant_i) ** 7:
        raise ArithmeticError("Le seuil ponctuel dépasse la borne certifiée")
    print(f"Seuil ponctuel certifié : {seuil}")


if __name__ == "__main__":
    certifier(PROFIL_COURT, Fraction(69, 25))
    certifier(PROFILS_FINS, Fraction(5387, 2000))
    certifier_seuil_ponctuel()
