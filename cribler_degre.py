"""Minore le degré du rapport limite d'une E-suite s'il est de Pisot ou de Salem.

Pour une telle base θ de degré d et un premier p, Tr(θ^p) ≡ Tr(θ) mod p.
Les d-1 autres conjugués ont module ≤ 1, donc dist(θ^p-θ, pℤ) ≤ 2(d-1).
Les quotients des termes entiers ci-dessous encadrent cette distance. Le second
test additionne les carrés des distances en utilisant le discriminant.
"""

import argparse
from fractions import Fraction
from math import ceil, floor, isqrt

from cribler_pas import terme_suivant


GERMES = ((5, 17), (14231, 24507), (14, 23), (10, 219))
DEGRES_TEMOINS = {(5, 17): 2, (14231, 24507): 4}


def premiers_jusqua(limite):
    est_premier = bytearray([1]) * (limite + 1)
    for p in range(2, isqrt(limite) + 1):
        if est_premier[p]:
            debut = p * p
            est_premier[debut::p] = bytes((limite - debut) // p + 1)
    return [p for p in range(2, limite + 1) if est_premier[p]]


def borne_agregee(limite, energie_min, poids_millioniemes, theta_plus_un_max):
    if limite < 4:
        return 1
    K = limite ** 2
    r = Fraction(K - 1, K)
    poids_max = Fraction(poids_millioniemes, 10**6)
    # log(x) ≤ ceil(log2(x)) * 7/10 pour x ≥ 1 ; exp(7/10) > 2.
    bits_U = (ceil(theta_plus_un_max) - 1).bit_length()
    bits_K = (K - 1).bit_length()
    cout = Fraction(7 * (2 * bits_U + bits_K), 10) + Fraction(1, 2)
    # Si D=d-1 ≤ K, le discriminant majore l'énergie de Poisson par D*cout.
    min_D = Fraction(limite - 1, limite) * energie_min / ((1 + poids_max / r) * cout)
    return 1 + min(K, ceil(min_D))


def cribler(a, b, limite, premiers, minorant=None):
    if not 0 < a < b:
        raise ValueError("Les deux termes initiaux doivent vérifier 0 < a < b.")
    rapport = Fraction(b, a)
    R = (1 + rapport) / 2 if minorant is None else Fraction(minorant)
    # |v_(i+1)-v_i| ≤ 1/(2a_(i+1)). Par récurrence la somme des pertes
    # depuis l'origine reste ≤ 1/[2a(R-1)] tant que tous les v_i sont ≥ R.
    if R <= 1 or rapport - 1 / (2 * a * (R - 1)) < R:
        raise ValueError(f"E({a},{b}) : le certificat initial ne donne pas R={R}.")

    s = limite + 8
    avant, courant = a, b
    for _ in range(s):
        avant, courant = courant, terme_suivant(avant, courant)
    base, base_suivante = avant, courant
    # Pour v_i=a_(i+1)/a_i, |θ-v_i| ≤ 1/[2a_i(R-1)]. Il en résulte
    # Σ_(i≥s) |θ/v_i-1| ≤ 1/[2a_s(R-1)^2] = δ. Pour δ<1, tout
    # produit fini des θ/v_i à partir de s diffère de 1 d'au plus δ/(1-δ).
    diviseur = 2 * base * (R - 1) ** 2 - 1
    if diviseur <= 0:
        raise ValueError("Rang trop petit pour certifier la borne sur le produit.")
    erreur_rapport = 1 / (2 * (R - 1))
    # Sous ce seuil, l'erreur sur la distance non multipliée est au plus 1.
    seuil_erreur_un = floor((base - erreur_rapport) * diviseur)
    # On parcourt les a_(s+p) en ordre croissant, sans conserver la suite.
    decalage = 1
    meilleure_distance_brute = -1
    energie_min = 0
    poids_millioniemes = 0
    for p in premiers:
        for _ in range(p - decalage):
            avant, courant = courant, terme_suivant(avant, courant)
        decalage = p
        module = p * base
        reste = (courant - base_suivante) % module
        distance = min(reste, module - reste)
        if distance > meilleure_distance_brute:
            meilleure_distance_brute = distance
            temoin = p
        if 4 * p > limite:
            erreur_p = 1
            if courant > seuil_erreur_un:
                erreur_p = ceil((courant / diviseur + erreur_rapport) / base)
            distance_entiere = max(0, distance // base - erreur_p)
            energie_min += distance_entiere ** 2 // p
            poids_millioniemes += (10**6 + p - 1) // p
    # Le dernier terme courant majore tous les a_(s+p). Cette borne d'erreur
    # commune peut être retranchée après avoir trouvé la meilleure distance.
    erreur = ceil(courant / diviseur + erreur_rapport)
    distance_certifiee = Fraction(max(0, meilleure_distance_brute - erreur), base)
    degre = 1 + ceil(distance_certifiee / 2)
    theta_plus_un_max = 1 + rapport + 1 / (2 * a * (R - 1))
    agrege = borne_agregee(limite, energie_min, poids_millioniemes, theta_plus_un_max)
    return R, s, temoin, distance_certifiee, degre, agrege


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--p-max", type=int, default=1024,
                        help="chercher parmi les premiers ne dépassant pas cette borne")
    parser.add_argument("--germe", type=int, nargs=2, action="append", metavar=("A", "B"),
                        help="tester E(A,B) ; l'option peut être répétée")
    parser.add_argument("--minorant", type=Fraction, metavar="R",
                        help="minorant rationnel des rapports (par défaut (1+B/A)/2)")
    args = parser.parse_args()
    if args.p_max < 2:
        parser.error("--p-max doit être au moins égal à 2")
    premiers = premiers_jusqua(args.p_max)
    print("Si le rapport limite est de Pisot ou de Salem, son degré est au moins d.")
    print("germe                 R            s      p   distance min.   un premier    agrégé     maximum")
    for a, b in args.germe or GERMES:
        try:
            R, s, p, distance, simple, agrege = cribler(a, b, args.p_max, premiers, args.minorant)
        except ValueError as exc:
            parser.error(str(exc))
        degre = max(simple, agrege)
        degre_connu = DEGRES_TEMOINS.get((a, b))
        if degre_connu is not None and degre > degre_connu:
            raise ArithmeticError(f"Degré connu {degre_connu} exclu pour E({a},{b})")
        # L'affichage est arrondi par défaut ; le degré utilise la fraction exacte.
        entier, milliemes = divmod(floor(1000 * distance), 1000)
        germe = f"E({a},{b})"
        print(f"{germe:<21} {str(R):>10} {s:6} {p:6}   {entier:7}.{milliemes:03}"
              f" {simple:11} {agrege:9} {degre:11}")


if __name__ == "__main__":
    main()
