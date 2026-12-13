"""Vérifie les remontées forcées des restes de E(14,23), en entiers exacts."""

from fractions import Fraction

from cribler_pas import prolonger


def main():
    termes = [14, 23]
    prolonger(termes, 32767 + 8)
    borne_theta = Fraction(165275789, 10**8)
    rapport_min = Fraction(273, 100)
    assert borne_theta**2 > rapport_min
    assert rapport_min**2 / (2 * rapport_min + 1) > Fraction(23, 20)

    assert Fraction(165275790, 10**8) < Fraction(5, 3)
    total = 0
    total_avec_marge = 0
    print("debut   fin exclue   remontees   premier   marge 1/100   premier")
    for j in range(9, 15):
        debut, fin = 2**j, 2 ** (j + 1)
        nombre, premier = 0, None
        avec_marge, premier_avec_marge = 0, None
        for n in range(debut, fin):
            a, b, c, z = (termes[n + k] for k in (0, 2, 4, 8))
            assert 100 * min(b, c) > 273 * a
            mineur_2, mineur_4 = a * c - b * b, a * z - c * c
            if mineur_2 < 0 < mineur_4 or mineur_4 < 0 < mineur_2:
                nombre += 1
                if premier is None:
                    premier = n
                if 100 * abs(mineur_2) > 4 * a + b and 100 * abs(mineur_4) > 9 * a + c:
                    avec_marge += 1
                    if premier_avec_marge is None:
                        premier_avec_marge = n
        total += nombre
        total_avec_marge += avec_marge
        print(f"{debut:5}   {fin:10}   {nombre:9}   {premier:7}   {avec_marge:11}   {premier_avec_marge}")
    print(f"Totaux : {total} et {total_avec_marge}")


if __name__ == "__main__":
    main()
