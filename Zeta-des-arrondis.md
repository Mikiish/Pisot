# Prolongement méromorphe de la série zêta des arrondis

Soient $\theta>1$ et $\lambda\in\mathbb R\setminus\{0\}$. On suppose qu'il existe des entiers $a_n$ tels que
\[
r_n=\lambda\theta^n-a_n\longrightarrow 0.
\]
Les $a_n$ sont alors les entiers les plus proches à partir d'un certain rang. Posons $\Lambda=|\lambda|$ et, pour $n\ge N$ assez grand,
\[
b_n=|a_n|=\operatorname{sgn}(\lambda)a_n>0,
\qquad
\rho_n=\operatorname{sgn}(\lambda)r_n=\Lambda\theta^n-b_n.
\]
Prenons $N$ tel que $|\rho_n|/(\Lambda\theta^n)\le 1/2$ pour tout $n\ge N$. Définissons
\[
Z_N(s)=\sum_{n\ge N} b_n^{-s}\qquad(\operatorname{Re}s>0),
\qquad
R_N(z)=\sum_{n\ge N}\rho_n z^n\qquad(|z|<1).
\]
Augmenter $N$ ne retranche de $Z_N$ qu'une somme finie de fonctions entières et de $R_N$ qu'un polynôme.

**Résultat sur papier.** La fonction $Z_N$ admet un prolongement méromorphe à $\operatorname{Re}s>-1$. Elle admet un prolongement méromorphe local à travers un point de la droite $\operatorname{Re}s=-1$ si et seulement si $\theta$ est de Pisot. Dans ce cas, elle se prolonge à une bande ouverte contenant toute cette droite. Si $\theta$ est transcendante, la droite entière est une frontière naturelle, même pour le prolongement méromorphe.

## Développement de la série de Dirichlet

Pour $n\ge N$, posons $u_n=\rho_n/(\Lambda\theta^n)$. Sur tout compact $K\subset\mathbb C$, le développement de $(1-u)^{-s}$ pour $u\in[-1/2,1/2]$ donne
\[
(1-u_n)^{-s}=1+s u_n+O_K(|u_n|^2)
\qquad(s\in K).
\]
On utilise le logarithme réel de $1-u_n>0$. Après multiplication par $(\Lambda\theta^n)^{-s}$, le reste est $O_K(\theta^{-n(\operatorname{Re}s+2)})$, puisque $\rho_n$ est bornée. La somme de ces restes est donc une fonction $G_N$ holomorphe pour $\operatorname{Re}s>-2$. La somme des deux premiers termes donne
\[
Z_N(s)
=\frac{\Lambda^{-s}\theta^{-Ns}}{1-\theta^{-s}}
+s\Lambda^{-s-1}R_N\bigl(\theta^{-s-1}\bigr)+G_N(s).
\tag{1}
\]
Les exposants de $R_N$ sont les indices originaux $n\ge N$, ce qui donne le terme du premier ordre dans (1) sans facteur supplémentaire dépendant de $N$. L'identité, obtenue pour $\operatorname{Re}s>0$, fournit le prolongement méromorphe à $\operatorname{Re}s>-1$.

Si $\operatorname{Re}s_0=-1$, la fonction $s\mapsto\theta^{-s-1}$ est localement biholomorphe en $s_0$ et envoie $s_0$ sur le cercle unité. Le facteur $s\Lambda^{-s-1}$ est non nul en $s_0$, et les deux autres termes de (1) y sont holomorphes. Un prolongement méromorphe local de $Z_N$ à travers $s_0$ équivaut donc à celui de $R_N$ à travers $\theta^{-s_0-1}$.

## Rationalité et cas de Pisot

La série génératrice des arrondis positifs vérifie près de zéro
\[
B_N(z)=\sum_{n\ge N} b_n z^n
=\frac{\Lambda(\theta z)^N}{1-\theta z}-R_N(z).
\tag{2}
\]
Cette expression prolonge le germe à coefficients entiers $B_N$ en une fonction méromorphe dans le disque unité, dont l'unique pôle y est $1/\theta$. Si $R_N$ se prolonge méromorphiquement au voisinage d'un point du cercle, les pôles isolés laissent un point voisin du cercle où le prolongement est holomorphe. Le théorème de Carlson pour les germes à coefficients entiers, à continuation univalente dans le disque unité avec un nombre fini de singularités, rend alors $B_N$ rationnelle. Cette version autorise le pôle intérieur de (2), donc un rayon de Taylor strictement inférieur à un. [Carlson, *Über Potenzreihen mit ganzzahligen Koeffizienten*, Math. Z. 9 (1921), 1–13, traduction de l'énoncé](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf#page=13)

D'après (2), $R_N$ est rationnelle. Elle est holomorphe dans le disque unité. Pour chaque $|\zeta|=1$, on a
\[
\lim_{t\uparrow1}(1-t)R_N(t\zeta)=0.
\]
En effet, une somme finie de termes tend vers zéro après multiplication par $1-t$, et la contribution de toute queue où $|\rho_n|\le\varepsilon$ est majorée par $\varepsilon$. Cette limite exclut un pôle de n'importe quel ordre en $\zeta$. Ainsi $R_N$ est holomorphe dans un disque de rayon strictement supérieur à un. Les inégalités de Cauchy donnent $|\rho_n|=O(q^n)$ pour un $0<q<1$. Le critère de sommabilité quadratique de Pisot conclut que $\theta$ est de Pisot et $\lambda\in\mathbb Q(\theta)$. [Pisot, *La répartition modulo 1 et les nombres algébriques* (1938), chap. IV, p. 238](https://www.numdam.org/item/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

Réciproquement, supposons que $\theta$ est de Pisot et conservons l'hypothèse $r_n\to0$. Soit $P\in\mathbb Z[X]$ le polynôme minimal unitaire de $\theta$ et $S$ l'opérateur de décalage. On a
\[
(P(S)b)_n=-(P(S)\rho)_n\longrightarrow0.
\]
Le membre de gauche est entier et s'annule donc finalement. Les deux suites $b$ et $\rho$ vérifient ainsi la récurrence linéaire de polynôme caractéristique $P$ sur une queue. Les racines de $P$ sont simples. La composante de $\rho$ sur la racine $\theta>1$ est nulle puisque $\rho_n\to0$, et les autres racines ont un module strictement inférieur à un. Cela donne encore $|\rho_n|=O(q^n)$ pour un $0<q<1$, y compris si $\rho$ est finalement nulle. L'identité (1) prolonge alors $Z_N$ à $\operatorname{Re}s>\max(-2,-1+\log q/\log\theta)$, ce qui contient la droite $\operatorname{Re}s=-1$ dans son intérieur.

Le prolongement global de la série zêta d'une récurrence entière à racine dominante réelle fait l'objet du théorème 4.1 de Serrano Holgado et Navas Vicente. Le critère local ci-dessus se déduit de Carlson directement à partir de l'arrondi géométrique perturbé. [Serrano Holgado et Navas Vicente, *The Zeta Function of a Recurrence Sequence of Arbitrary Degree* (2023), §4](https://link.springer.com/article/10.1007/s00009-023-02427-w#Sec4)

## Sous-séries associées aux classes de parité

Fixons $j\in\{0,1\}$ et gardons les notations précédentes. Posons
\[
c_n=\mathbf{1}_{b_n\equiv j\pmod 2},\qquad
C_N(z)=\sum_{n\ge N}c_nz^n,\qquad
Z_c(s)=\sum_{n\ge N}c_nb_n^{-s}\quad(\operatorname{Re}s>0).
\]
La parité de $b_n=|a_n|$ est celle de $a_n$, quel que soit le signe de $\lambda$. Le développement $(1-u_n)^{-s}=1+O_K(|u_n|)$ conduit à
\[
Z_c(s)=\Lambda^{-s}C_N(\theta^{-s})+F_c(s),
\qquad F_c\text{ holomorphe pour }\operatorname{Re}s>-1.
\tag{3}
\]
En effet, $0\le c_n\le1$ et la différence terme à terme est $O_K(\theta^{-n(\operatorname{Re}s+1)})$.

**Parité apériodique sur toute queue.** Pour chacune des deux classes, $c_n$ n'est pas finalement périodique et prend la valeur $1$ une infinité de fois. Le rayon de convergence de $C_N$ est donc exactement un. Si $C_N$ était rationnelle, ses coefficients vérifieraient une récurrence linéaire à partir d'un certain rang. Chaque état de cette récurrence est une fenêtre de longueur fixe de symboles dans $\{0,1\}$, et détermine l'état suivant. Un état se répète, ce qui impose la périodicité finale. Le théorème de Pólya–Carlson rend donc le cercle unité frontière naturelle de $C_N$. Un prolongement méromorphe à travers un point fournirait un prolongement holomorphe à travers un point voisin qui n'est pas un pôle. Comme $s\mapsto\theta^{-s}$ est localement biholomorphe et envoie la droite $\operatorname{Re}s=0$ sur le cercle unité, (3) fait de cette droite une **frontière naturelle méromorphe pour les deux sous-séries**. [Carlson, version pour le rayon de convergence un](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf#page=14)

**Parité finalement périodique.** Quitte à augmenter $N$, supposons que $c_n$ est $p$-périodique pour $n\ge N$. Si la classe est finie, $Z_c$ est une somme finie de fonctions entières. Si elle est infinie, on a
\[
C_N(z)=\frac{z^N Q(z)}{1-z^p},
\qquad Q(z)=\sum_{k=0}^{p-1} c_{N+k}z^k,
\qquad Q(1)>0.
\]
La formule (3) prolonge alors $Z_c$ méromorphiquement à $\operatorname{Re}s>-1$. En reprenant le développement jusqu'au terme linéaire en $u_n$, on obtient
\[
Z_c(s)=\Lambda^{-s}C_N(\theta^{-s})
    +s\Lambda^{-s-1}R_c(\theta^{-s-1})+G_c(s),
\qquad R_c(z)=\sum_{n\ge N}c_n\rho_n z^n,
\tag{4}
\]
où $G_c$ est holomorphe pour $\operatorname{Re}s>-2$. Près de chaque point de $\operatorname{Re}s=-1$, le premier terme est holomorphe, puisque $|\theta^{-s}|=\theta>1$ sur cette droite et que les pôles de $C_N$ sont sur le cercle unité. Le facteur $s\Lambda^{-s-1}$ y est non nul. Comme dans (1), franchir méromorphiquement cette droite équivaut donc à prolonger méromorphiquement $R_c$ à travers un point du cercle unité.

Supposons maintenant $\theta$ transcendante. Le germe
\[
B_c(z)=\sum_{n\ge N}c_n b_n z^n
=\Lambda C_N(\theta z)-R_c(z)
\]
a des coefficients entiers. Il se prolonge méromorphiquement dans le disque unité avec au plus $p$ pôles, situés sur $|z|=1/\theta$. En $z=1/\theta$, le numérateur de $C_N(\theta z)$ vaut $Q(1)>0$, donc $B_c$ y a un pôle. Si $R_c$ se prolongeait méromorphiquement à travers un point du cercle, la version de Carlson qui autorise un nombre fini de singularités intérieures rendrait $B_c$ rationnelle. Une série rationnelle à coefficients entiers appartient à $\mathbb Q(z)$, car les équations linéaires qui déterminent une récurrence à partir de ses coefficients sont rationnelles. Son pôle en $1/\theta$ contredirait donc la transcendance de $\theta$. Ainsi, pour une orbite transcendante à parité finalement périodique, **chaque classe infinie a pour frontière naturelle méromorphe $\operatorname{Re}s=-1$**. [Carlson, version avec un nombre fini de singularités intérieures](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf#page=13)

## Rapport avec la série de sinus

Pour $y=\pi\lambda$, on a $\sin(y\theta^n)=(-1)^{a_n}\sin(\pi r_n)$. Si $Z_N$ franchit la droite $\operatorname{Re}s=-1$, la décroissance exponentielle des restes entraîne la convergence absolue de la série de sinus. La convergence ordinaire de cette série concerne les sommes partielles des sinus, avec le signe de parité. Même la convergence de $\sum_n r_n$ donnerait par le théorème d'Abel une limite radiale de $R_N$ en $1$. Le passage d'une telle information au prolongement local requis dans (1) reste à établir pour l'orbite considérée. La série de Dirichlet ordinaire des restes $\sum_{n\ge 1}r_n n^{-s}$ est un autre objet. La formule (1) est propre à la série de Dirichlet d'exposants $\log |a_n|$ et de coefficients égaux à un.
