"""Minore |P(theta)|/theta^deg(P) pour E(14,23), sans borner le degré."""

import argparse
from math import ceil, floor

from crible_energie import encadrement_rapport


def certifier(poids, exposant, bits=192, rang=288):
    """Certifie la borne 2^-exposant, ou signale le premier préfixe indécis."""
    if not (poids >= 1 and 0 <= exposant < bits and rang >= 1):
        raise ValueError("Poids, exposant, précision ou rang invalide.")
    bas, haut = encadrement_rapport(14, 23, rang)
    if bas <= 1:
        raise ValueError("Le rapport doit être strictement supérieur à 1.")
    unite = 1 << bits
    cible = 1 << (bits - exposant)
    z_min, z_max = floor(unite / haut), ceil(unite / bas)
    puissances = [(unite, unite)]

    def puissance(j):
        while len(puissances) <= j:
            gauche, droite = puissances[-1]
            puissances.append((gauche * z_min // unite,
                               -(-droite * z_max // unite)))
        return puissances[j]

    visites = 0
    chemin = []

    def parcourir(i, gauche, droite, reste):
        # Le préfixe Q(z), z=1/theta, s'arrête au degré i. L'arrêt y est libre.
        nonlocal visites
        visites += 1
        distance = max(0, gauche, -droite)
        if distance < cible:
            if max(abs(gauche), abs(droite)) < cible:
                raise ArithmeticError(
                    f"Borne 2^-{exposant} réfutée pour Q (degré, coefficient) : {chemin}"
                )
            raise ArithmeticError(f"Préfixe indécis (degré, coefficient) : {chemin}")
        if reste == 0:
            return
        j = i + 1
        while True:
            p_min, p_max = puissance(j)
            # S'il reste des termes aux degrés >=j, leur norme est <= reste*z^j.
            if distance - reste * p_max >= cible:
                return
            if j > 1 and p_max == puissances[j - 1][1]:
                raise ArithmeticError(f"Précision insuffisante au préfixe {chemin}")
            for c in range(1, reste + 1):
                chemin.append((j, c))
                parcourir(j, gauche + c * p_min, droite + c * p_max, reste - c)
                chemin[-1] = (j, -c)
                parcourir(j, gauche - c * p_max, droite - c * p_min, reste - c)
                chemin.pop()
            j += 1

    # Q(Y) = ±Y^deg(P) P(1/Y) est orienté par Q(0)>0. Le poids résiduel
    # décroît à chaque coefficient. À préfixe fixé, la boucle sur j se termine
    # par la coupure de queue ou par le constat que la grille est trop grossière.
    for c in range(1, poids + 1):
        chemin.append((0, c))
        parcourir(0, c * unite, c * unite, poids - c)
        chemin.pop()
    return visites, len(puissances) - 1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--poids", type=int, default=14)
    parser.add_argument("--exposant", type=int, default=62, help="borne demandée 2^(-exposant)")
    parser.add_argument("--bits", type=int, default=192)
    parser.add_argument("--rang", type=int, default=288, help="rang de l'encadrement de Boyd")
    args = parser.parse_args()
    try:
        visites, degre_coupure = certifier(args.poids, args.exposant, args.bits, args.rang)
    except ArithmeticError as erreur:
        print(erreur)
        return 1
    print(f"E(14,23), rang {args.rang}, grille 2^-{args.bits}, poids <= {args.poids}.")
    print(f"Borne certifiée : |P(theta)|/theta^deg(P) >= 2^-{args.exposant}.")
    print(f"{visites} préfixes visités. Plus grand exposant utilisé pour les coupures : {degre_coupure}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
