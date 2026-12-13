"""Calcule exactement l'inertie des matrices de Hankel d'un germe d'arrondi."""

import argparse

from crible_predictif import division_exacte, prefixe_arrondi


def hankel(termes, taille):
    return [termes[i:i + taille] for i in range(taille)]


def choisir_pivot(matrice, premier):
    """Crée un pivot diagonal par congruence si seule l'hors-diagonale subsiste."""
    indices = range(premier, len(matrice))
    for i in indices:
        if matrice[i][i]:
            return i

    for i in indices:
        for j in range(i + 1, len(matrice)):
            croise = matrice[i][j]
            if croise:
                # Remplace e_i par e_i + e_j. Les deux diagonales étaient nulles.
                for k in indices:
                    if k != i:
                        matrice[k][i] += matrice[k][j]
                        matrice[i][k] = matrice[k][i]
                matrice[i][i] = 2 * croise
                return i
    return None


def inertie_congruence(matrice):
    """Retourne les nombres de signes +, - et 0 par élimination sans fractions."""
    matrice = [ligne[:] for ligne in matrice]
    taille = len(matrice)
    precedent = 1
    positifs = negatifs = 0
    for k in range(taille):
        i_pivot = choisir_pivot(matrice, k)
        if i_pivot is None:
            return positifs, negatifs, taille - k
        if i_pivot != k:
            matrice[k], matrice[i_pivot] = matrice[i_pivot], matrice[k]
            for ligne in matrice:
                ligne[k], ligne[i_pivot] = ligne[i_pivot], ligne[k]

        pivot = matrice[k][k]
        # Le bloc restant est le complément de Schur multiplié par precedent.
        if (pivot > 0) == (precedent > 0):
            positifs += 1
        else:
            negatifs += 1
        for i in range(k + 1, taille):
            croise = matrice[i][k]
            for j in range(i, taille):
                numerateur = pivot * matrice[i][j] - croise * matrice[j][k]
                matrice[i][j] = matrice[j][i] = division_exacte(numerateur, precedent)
        precedent = pivot
    return positifs, negatifs, 0


def coefficients_caracteristiques(matrice):
    """Calcule les coefficients par les traces des puissances et les identités de Newton."""
    taille = len(matrice)
    colonnes = list(zip(*matrice))
    puissance = matrice
    traces = []
    coefficients = [1]
    for k in range(1, taille + 1):
        traces.append(sum(puissance[i][i] for i in range(taille)))
        numerateur = -sum(coefficients[j] * traces[k - 1 - j] for j in range(k))
        coefficient, reste = divmod(numerateur, k)
        if reste:
            raise ArithmeticError("Division inexacte dans les identités de Newton")
        coefficients.append(coefficient)
        if k < taille:
            puissance = [[sum(x * y for x, y in zip(ligne, colonne)) for colonne in colonnes]
                         for ligne in puissance]
    return coefficients


def variations_signes(coefficients):
    signes = [c > 0 for c in coefficients if c != 0]
    return sum(a != b for a, b in zip(signes, signes[1:]))


def inertie_caracteristique(matrice):
    """Contrôle indépendant via Descartes, exact car toutes les racines sont réelles."""
    coefficients = coefficients_caracteristiques(matrice)
    while coefficients[-1] == 0:
        coefficients.pop()
    opposes = [c if j % 2 == 0 else -c for j, c in enumerate(coefficients)]
    positifs = variations_signes(coefficients)
    negatifs = variations_signes(opposes)
    nuls = len(matrice) + 1 - len(coefficients)
    if positifs + negatifs + nuls != len(matrice):
        raise ArithmeticError("Le comptage des signes ne couvre pas toutes les racines")
    return positifs, negatifs, nuls


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--germe", nargs=2, type=int, action="append", metavar=("A", "B"),
                        help="germe E(A,B), option répétable (défaut 5 17 et 14 23)")
    parser.add_argument("--tailles", nargs="+", type=int, default=(8, 16, 32, 64, 128),
                        help="ordres des matrices H_n=(a_(i+j)) (défaut 8 16 32 64 128)")
    parser.add_argument("--verifier-jusqua", type=int, default=32, metavar="N",
                        help="contrôle par polynôme caractéristique aux tailles demandées <= N")
    args = parser.parse_args()
    germes = args.germe or ((5, 17), (14, 23))
    tailles = sorted(set(args.tailles))
    if any(a <= 0 or b <= 0 for a, b in germes):
        parser.error("les deux entiers de chaque germe doivent être strictement positifs")
    if tailles[0] <= 0 or args.verifier_jusqua < 0:
        parser.error("les tailles doivent être positives et le seuil de contrôle positif ou nul")

    for a, b in germes:
        try:
            termes = prefixe_arrondi(a, b, 2 * tailles[-1] - 1)
        except ValueError as erreur:
            parser.error(str(erreur))
        print(f"E({a},{b})")
        for taille in tailles:
            matrice = hankel(termes, taille)
            signes = inertie_congruence(matrice)
            controle = taille <= args.verifier_jusqua
            if controle and inertie_caracteristique(matrice) != signes:
                raise ArithmeticError(f"Désaccord sur l'inertie à la taille {taille}")
            positifs, negatifs, nuls = signes
            print(f"  N={taille}  +{positifs}  -{negatifs}  nuls={nuls}"
                  f"  rang={positifs + negatifs}"
                  + ("  (polynome caracteristique concordant)" if controle else ""))


if __name__ == "__main__":
    main()
