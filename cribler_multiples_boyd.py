"""Certifie des distances aux entiers sur un préfixe de E(14,23).

On écrit r_n = a_n - λθ^n pour le multiplicateur canonique. Pour v_n =
a_(n+1)/a_n, l'arrondi donne |v_(n+1)-v_n| <= 1/(2a_(n+1)). Avec R=3/2,
on a v_0 - 1/(2a_0(R-1)) = 11/7 > R, donc v_n >= R par récurrence.
La queue géométrique donne θ >= R et |a_(n+1)-θa_n| <= 1. En sommant
les différences de a_n/θ^n, on obtient λ et |r_n| <= 1/(θ-1) <= 2.

Pour A=a_(n+h), C=a_(n+2h), y=λθ^(n+h), z=λθ^(n+2h),
p=A/C et q=y/z, on a A²/C-y²/z=(p+q)(A-y)-pq(C-z).
Comme p et q sont au plus s=(2/3)^h, a_n-A²/C estime r_n à
2(2s+s²) près. Le test compare la distance estimée à 1/4 après
multiplication par b, avec des produits croisés en entiers exacts.
Pour les cas indécis, il essaie s=(20/33)^h si v_debut-1/a_debut >= 33/20,
ce qui minore tous les rapports de la queue et θ par la même borne de série.
"""

import argparse

from cribler_pas import prolonger


def majorant_erreur(num, den, pas):
    num_s, den_s = num**pas, den**pas
    return 2 * (2 * num_s * den_s + num_s**2), den_s**2


def cribler(debut, fin, pas, multiple_max, largeur):
    termes = [14, 23]
    prolonger(termes, fin - 1 + 2 * pas)
    erreurs = [majorant_erreur(2, 3, pas)]
    if 20 * (termes[debut + 1] - 1) >= 33 * termes[debut]:
        erreurs.append(majorant_erreur(20, 33, pas))

    temoins = [[] for _ in range(multiple_max)]
    indecis = [0] * multiple_max
    fenetres = 0
    exemple = None
    for n in range(debut, fin):
        den = termes[n + 2 * pas]
        # Le terme a_n est entier. Le reste de A² modulo C suffit.
        increment = termes[n + pas] ** 2 % den
        bornes = [
            (den_erreur, den * den_erreur, 4 * den * num_erreur)
            for num_erreur, den_erreur in erreurs
        ]
        reste = 0
        for i, rangs in enumerate(temoins):
            reste += increment
            if reste >= den:
                reste -= den
            distance_quadr = 4 * min(reste, den - reste)
            for den_erreur, seuil, marge_unitaire in bornes:
                distance = distance_quadr * den_erreur
                marge = (i + 1) * marge_unitaire
                if distance > seuil + marge:
                    rangs.append(n)
                    break
                if distance <= seuil - marge:
                    break
            else:
                indecis[i] += 1

        gauche = n + 1 - largeur
        if gauche >= debut and all(rangs and rangs[-1] >= gauche for rangs in temoins):
            fenetres += 1
            if exemple is None:
                exemple = gauche, [rangs[-1] for rangs in temoins]

    return temoins, indecis, fenetres, exemple


def plus_longue_lacune(rangs, debut, fin):
    """Renvoie la longueur et le début du plus long intervalle sans témoin."""
    bornes = [debut - 1, *rangs, fin]
    return max((droite - gauche - 1, gauche + 1) for gauche, droite in zip(bornes, bornes[1:]))


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--debut", type=int, default=512)
    parser.add_argument("--fin", type=int, default=32768, help="borne exclue")
    parser.add_argument("--pas", type=int, choices=(32, 48), default=48)
    parser.add_argument("--multiple-max", type=int, default=32)
    parser.add_argument("--fenetre", type=int, default=32)
    args = parser.parse_args()
    if not 0 <= args.debut < args.fin or not 1 <= args.fenetre <= args.fin - args.debut:
        parser.error("Le domaine doit contenir au moins une fenêtre de la largeur demandée.")
    if args.multiple_max < 1:
        parser.error("--multiple-max doit être strictement positif.")

    temoins, indecis, fenetres, exemple = cribler(
        args.debut, args.fin, args.pas, args.multiple_max, args.fenetre
    )
    print(f"E(14,23), n dans [{args.debut}, {args.fin}), h={args.pas}, b=1..{args.multiple_max}")
    print("  b   certifies   indecis   premier   lacune max   debut lacune")
    lacunes = []
    for b, rangs in enumerate(temoins, 1):
        longueur, gauche = plus_longue_lacune(rangs, args.debut, args.fin)
        lacunes.append((longueur, b, gauche))
        premier = str(rangs[0]) if rangs else "-"
        print(f"{b:3d} {len(rangs):11d} {indecis[b-1]:9d} {premier:>9} {longueur:12d} {gauche:14d}")

    minimum, b_min = min((len(rangs), b) for b, rangs in enumerate(temoins, 1))
    print(f"Minimum de temoins certifies : {minimum} (b={b_min}).")
    total_indecis = sum(indecis)
    print(f"Nombre de tests indecis : {total_indecis}.")
    longueur, b_max, gauche = max(lacunes)
    print(f"Lacune maximale pour un b : {longueur} (b={b_max}, [{gauche}, {gauche+longueur})).")
    nombre_fenetres = args.fin - args.debut - args.fenetre + 1
    print(f"Fenetres de taille {args.fenetre} couvrant tous les b : {fenetres}/{nombre_fenetres}.")
    if exemple is not None:
        gauche, rangs = exemple
        print(f"Exemple [{gauche}, {gauche+args.fenetre}), rangs dans l'ordre b=1..{args.multiple_max} :")
        print(" ".join(map(str, rangs)))


if __name__ == "__main__":
    main()
