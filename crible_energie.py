"""Exclut les nombres de Pisot d'un intervalle par une somme bilatère finie."""

import argparse
from fractions import Fraction
from math import ceil, floor

from cribler_pas import terme_suivant


def encadrement_rapport(a, b, rang):
    """Encadrement géométrique propre au germe E(a,b)."""
    rapport = Fraction(b, a)
    minorant = (1 + rapport) / 2
    if minorant <= 1 or rapport - 1 / (2 * a * (minorant - 1)) < minorant:
        raise ValueError("Le minorant géométrique initial est insuffisant.")
    for _ in range(rang):
        a, b = b, terme_suivant(a, b)
    rayon = 1 / (2 * a * (minorant - 1))
    return Fraction(b, a) - rayon, Fraction(b, a) + rayon


def boites_puissances(bas, haut, premier, dernier, unite):
    boites = []
    for n in range(premier, dernier + 1):
        x, y = sorted((bas ** n, haut ** n))
        boites.append((floor(unite * x), ceil(unite * y)))
    return boites


def distance_min(gauche, droite, unite):
    """Distance d'un intervalle d'entiers à un multiple de l'unité."""
    prochain = -(-gauche // unite) * unite
    if prochain <= droite:
        return 0
    return min(gauche % unite, prochain - droite)


def certifier(bas, haut, premier, dernier, profondeur, bits=96):
    if not (1 < bas <= haut and premier <= dernier and 0 <= profondeur < bits):
        raise ValueError("Intervalle, exposants ou profondeur invalides.")
    unite = 1 << bits
    seuil = unite ** 2
    puissances = boites_puissances(bas, haut, premier, dernier, unite)
    pile = [(unite, ceil(unite * haut), 0)]
    visites = 0
    exclus = 0
    profondeur_atteinte = 0
    energie_min = None
    while pile:
        gauche, droite, niveau = pile.pop()
        visites += 1
        profondeur_atteinte = max(profondeur_atteinte, niveau)
        energie = 0
        for x, y in puissances:
            borne_g = gauche * x // unite
            borne_d = -(-droite * y // unite)
            energie += distance_min(borne_g, borne_d, unite) ** 2
        if energie > seuil:
            exclus += 1
            if energie_min is None or energie < energie_min:
                energie_min = energie
            continue
        milieu = (gauche + droite) // 2
        if niveau == profondeur or milieu in (gauche, droite):
            return False, visites, exclus, profondeur_atteinte, None
        pile.append((milieu, droite, niveau + 1))
        pile.append((gauche, milieu, niveau + 1))
    return True, visites, exclus, profondeur_atteinte, Fraction(energie_min, seuil)


def majorer_prefixe(bas, haut, t, dernier, coupure=20):
    """Majore l'énergie aux rangs n <= dernier, y compris toute la queue négative."""
    energie = t ** 2 / (bas ** (2 * coupure) * (bas ** 2 - 1))
    for n in range(-coupure, dernier + 1):
        x, y = sorted((t * bas ** n, t * haut ** n))
        entier = round((x + y) / 2)
        energie += max(abs(x - entier), abs(y - entier)) ** 2
    return energie


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--intervalle", type=Fraction, nargs=2, metavar=("BAS", "HAUT"))
    parser.add_argument("--rangs", type=int, nargs=2, default=(-10, 22),
                        metavar=("PREMIER", "DERNIER"))
    parser.add_argument("--profondeur", type=int, default=32)
    parser.add_argument("--bits", type=int, default=96, help="précision des boîtes dyadiques")
    args = parser.parse_args()
    if args.intervalle:
        bas, haut = args.intervalle
    else:
        bas, haut = Fraction("1.65275789"), Fraction("1.65275790")
        borne_g, borne_d = encadrement_rapport(14, 23, 55)
        if not (bas < borne_g <= borne_d < haut):
            raise ArithmeticError("Le rapport du germe sort de la boîte.")
        print("Le rapport de E(14,23) appartient à cet intervalle (rang 55).")
        temoin = Fraction(412, 365)
        majorant = majorer_prefixe(bas, haut, temoin, 21)
        if not (1 <= temoin <= bas and majorant < Fraction(977, 1000)):
            raise ArithmeticError("Le témoin au rang 21 ne passe pas.")
        print("Pour t = 412/365, l'énergie des rangs n <= 21 est < 0.977.")
    succes, visites, exclus, atteint, masse = certifier(
        bas, haut, *args.rangs, args.profondeur, args.bits)
    print(f"Intervalle [{bas}, {haut}], exposants {tuple(args.rangs)}.")
    print(f"Nœuds visités : {visites}, feuilles exclues : {exclus}, profondeur : {atteint}.")
    if not succes:
        print("Test indécis : il reste un intervalle de multiplicateurs.")
        return 1
    # Arrondi vers le bas d'une borne commune à toutes les feuilles.
    echelle = 10 ** 9
    entier, fraction = divmod(floor(echelle * masse), echelle)
    print(f"Énergie partout au moins {entier}.{fraction:09d} : aucun nombre de Pisot.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
