# Le quotient doublé pour un multiplicateur algébrique

Soient \(\theta>1\), \(\lambda\ne0\) réel algébrique de degré \(d\), et \(a_n\in\mathbb Z\) avec \(r_n=\lambda\theta^n-a_n=O(1)\). Sur la queue, posons
\[
 q_n=\frac{a_{2n}}{a_n},\qquad D_n=\operatorname{den}(q_n),
\]
où le dénominateur est pris sous forme réduite et positive. On peut tester les quotients sur une seule progression \(n\equiv v\pmod h\), avec \(h\ge1\) et \(0\le v<h\). Toutes les déductions ci-dessous sont sur papier.

## Critère d'algébricité et dénominateurs exponentiels

Pour \(k>d+1\), posons
\[
 L_{n,k,h}=\operatorname{ppcm}_{0\le j\le 2k-2}D_{n+jh},
 \qquad
 A_{n,k,h}=\prod_{0\le i,j<k}D_{n+(i+j)h}.
\]
Il suffit, pour l'algébricité de \(\theta\), que l'une des deux conditions suivantes soit satisfaite sur la progression choisie :
\[
 \limsup_{\substack{n\to\infty\\n\equiv v\!\!\!\pmod h}}
 \frac{\log L_{n,k,h}}{n}
 <\frac{k-d-1}{dk}\log\theta,
 \qquad\text{ou}\qquad
 \limsup_{\substack{n\to\infty\\n\equiv v\!\!\!\pmod h}}
 \frac{\log A_{n,k,h}}{n}
 <\frac{k-d-1}{d}\log\theta .
\]
En particulier, \(D_n=\exp(o(n))\) sur cette progression suffit. Pour des bornes individuelles \(D_n\le \exp((c+o(1))n)\), la seconde condition donne
\[
 c<\gamma_d\log\theta,\qquad
 \gamma_d=\frac{1}{4d(d+1)}.
\]
En effet, le maximum de \((k-d-1)/(dk^2)\) pour \(k>d+1\) est atteint en \(k=2(d+1)\).

**Preuve.** Écrivons \(K=\mathbb Q(\lambda)\), \(u=\theta^n\) et \(e_n=r_n/\lambda\). La division exacte donne
\[
 q_n=u+e_n+\frac{e_n^2-e_{2n}}{u-e_n},\qquad
 b_n:=q_n+\frac{a_n}{\lambda}
     =2u+\frac{e_n^2-e_{2n}}{u-e_n}.
\]
Le reste dans \(b_n=2\theta^n+O(\theta^{-n})\) est \(o(\theta^{-n})\) si \(r_n\to0\). Pour chacun des \(d-1\) autres plongements \(\sigma:K\to\mathbb C\), la rationalité de \(q_n\) et de \(a_n\) donne
\[
 \sigma(b_n)=\left(1+\frac{\lambda}{\sigma(\lambda)}\right)\theta^n+O(1).
\]
On conserve ainsi le même corps \(K\) sur chaque progression d'indices de \(q_n\).

Soit \(\Delta_{n,k,h}=\det(b_{n+(i+j)h})_{0\le i,j<k}\). Dans chaque plongement la partie géométrique est de rang au plus un. Par multilinéarité, un terme non nul contient au plus une ligne géométrique. Comme \(h,k\) sont fixés, au plongement donné on a \(\Delta_{n,k,h}=O(\theta^{-(k-2)n})\), tandis que dans chacun des autres on a \(\sigma(\Delta_{n,k,h})=O(\theta^n)\). D'où
\[
 \big|N_{K/\mathbb Q}(\Delta_{n,k,h})\big|
     = O(\theta^{(d+1-k)n}).
\]
Lorsque \(r_n\to0\), on obtient \(o(\theta^{(d+1-k)n})\).

Choisissons un entier fixe \(C\ge1\) tel que \(C/\lambda\) soit entier algébrique. Les deux nombres \(C^k L_{n,k,h}^k\Delta_{n,k,h}\) et \(C^k A_{n,k,h}\Delta_{n,k,h}\) sont entiers algébriques. Pour le second, on multiplie le développement par permutations par le produit des dénominateurs de **toutes les entrées**. Dans chaque monôme, les \(k\) facteurs nécessaires sont présents, avec leur multiplicité. La norme absolue de l'entier algébrique correspondant est \(O((C^k L^k)^d\theta^{(d+1-k)n})\) ou \(O((C^k A)^d\theta^{(d+1-k)n})\). Sous l'une des conditions annoncées elle tend vers zéro et, étant entière, elle est finalement nulle.

Pour transformer l'annulation des Hankel contigus en récurrence, appliquons Desnanot–Jacobi à la suite \(c_m=b_{hm+v}\). Si les mineurs contigus d'ordre \(j+1\) sont nuls sur la queue, ceux d'ordre \(j\) vérifient \(H_j(m)H_j(m+2)=H_j(m+1)^2\). Un terme non nul à un rang intérieur impose que ses deux voisins soient non nuls. Ils sont donc soit tous nuls, soit tous non nuls sur une queue. En descendant jusqu'à un ordre \(\ell\ge1\) non nul sur la queue, on obtient \(H_{\ell+1}(m)=0\) et \(H_\ell(m)\ne0\). La dernière colonne d'un Hankel contigu d'ordre \(\ell+1\) est une combinaison unique des \(\ell\) premières colonnes. Le recouvrement par les \(\ell\) lignes communes à deux Hankel successifs rend les coefficients indépendants de \(m\). La suite \(c_m\) vérifie donc une récurrence linéaire sur \(K\), d'ordre au plus \(k-1\). Comme \(c_m\sim2\theta^v(\theta^h)^m\), le passage à la limite dans la récurrence donne un polynôme non nul de \(K[X]\) qui s'annule en \(\theta^h\). [Même passage des mineurs contigus à une récurrence](Facteurs-des-arrondis.md#un-seuil-de-divisibilité-qui-borne-le-degré-de-la-base)

**Minoration sur chaque progression.** Supposons \(r_n\to0\) et \(\theta\) transcendant. Pour tous \(h,v\) comme ci-dessus,
\[
 \limsup_{\substack{n\to\infty\\n\equiv v\!\!\!\pmod h}}
 D_n\,\theta^{-\gamma_d n}=+\infty .
\]
En effet, si \(D_n=O(\theta^{\gamma_dn})\) sur cette progression, prenons \(k=2(d+1)\). À taille fixe, \(A_{n,k,h}=O(\theta^{\gamma_d k^2 n})\), les décalages contribuant un facteur constant. La norme de l'entier algébrique est alors \(o(1)\), y compris au seuil, ce qui contredit la transcendance. Plus généralement, pour un \(k>d+1\) fixé, on peut autoriser \(L_{n,k,h}=O(\theta^{(k-d-1)n/(dk)})\) lorsque \(r_n\to0\).

## Classification avec dénominateurs subexponentiels

Supposons \(r_n\to0\). Les conditions suivantes sont équivalentes.

1. Sur une progression d'indices, \(D_n=\exp(o(n))\).
2. Sur toute la queue, \(a_n\mid a_{kn}\) pour tous les entiers \(k\ge1\).
3. Sur la queue, soit \(\theta\) est un entier et \(a_n=\lambda\theta^n\) avec \(\lambda\in\mathbb Z[1/\theta]\), soit \(\theta\) est de Pisot quadratique de conjugué \(\beta\) et \(a_n=\lambda(\theta^n-\beta^n)\), avec \(\lambda\in\mathbb Q(\theta)\) de trace nulle.

Sous 1, le critère précédent rend \(\theta\) algébrique. Le théorème de Pisot–Vijayaraghavan donne alors \(\theta\) de Pisot, \(\lambda\in F=\mathbb Q(\theta)\) et, sur toute la queue, \(a_n=\operatorname{Tr}_{F/\mathbb Q}(\lambda\theta^n)\). Pour déduire cette dernière égalité du théorème sur le module des multiplicateurs, on prend \(N\) tel que \(\lambda\theta^N\) appartienne au module dual de \(\mathbb Z[\theta]\) pour la trace. Les traces sont alors entières pour \(n\ge N\), et la différence avec \(a_n\) tend vers zéro. [Kwapisz, *A Dynamical Proof of Pisot's Theorem*, théorèmes 1 et 2, formule (3)](https://doi.org/10.4153/CMB-2006-010-9)

Notons \(\theta_1=\theta,\theta_2,\ldots,\theta_D\) les conjugués de \(\theta\), et \(\lambda_i\) les images correspondantes de \(\lambda\). Choisissons \(0<\rho<1\) avec \(\max_{i\ge2}|\theta_i|\le\rho\). Alors \(r_n=O(\rho^n)\), donc par la formule de division \(q_n=\theta^n+O(\rho^n)\). On a aussi \(\operatorname{Tr}_{F/\mathbb Q}(\theta^n)=\theta^n+O(\rho^n)\). Cette trace est entière. Sur la progression de 1, un rationnel non nul de dénominateur au plus \(D_n\) a un module au moins \(1/D_n\), donc finalement
\[
 q_n=\operatorname{Tr}_{F/\mathbb Q}(\theta^n).
\]
Cette étape vaut également sous une borne exponentielle si \(\limsup (\log D_n)/n<-\log\rho\) sur la progression. Ce seuil dépend des conjugués et s'ajoute au seuil qui assure l'algébricité.

En multipliant par \(a_n\) et en soustrayant \(a_{2n}\), on obtient, sur la même progression,
\[
 \sum_{1\le i<j\le D}(\lambda_i+\lambda_j)(\theta_i\theta_j)^n=0.
\]
Les produits \(\theta_i\theta_j\) pour \(i<j\) sont distincts même modulo les racines de l'unité. Si deux paires disjointes donnaient le même produit à une racine d'unité près, chaque automorphisme de la clôture normale enverrait au moins une des deux paires sur deux conjugués de module inférieur à \(1\), puisque \(\theta\) est l'unique conjugué de module supérieur ou égal à \(1\). Le produit, entier algébrique non nul, aurait alors tous ses conjugués de module inférieur à \(1\), impossible par la norme. Pour deux paires ayant un indice commun, l'égalité ferait du quotient de deux conjugués distincts une racine de l'unité. Un automorphisme envoyant l'un sur \(\theta\) donne à nouveau une contradiction de modules.

Par conséquent, après reparamétrage \(n=hm+v\), les bases \((\theta_i\theta_j)^h\) sont distinctes et non nulles. Le déterminant de Vandermonde implique \(\lambda_i+\lambda_j=0\) pour chaque paire. Si \(D\ge3\), trois paires imposeraient \(\lambda_i=0\), ce qui est impossible. En degré deux on a donc \(\lambda_2=-\lambda\), d'où la forme de Lucas. En degré un, les traces donnent directement \(a_n=\lambda\theta^n\) sur la queue, et l'intégralité équivaut à \(\lambda\in\mathbb Z[1/\theta]\).

Dans le cas quadratique, le quotient \(a_{kn}/a_n\) vaut \(\sum_{j=0}^{k-1}(\theta^n)^{k-1-j}(\beta^n)^j\). Il est entier algébrique et fixé par conjugaison, donc entier. En degré un il vaut \(\theta^{(k-1)n}\). Ainsi 3 entraîne 2, puis 1. [Forme explicite des multiplicateurs de Lucas](Dilatations-et-suites-de-Lucas.md#les-racines-se-mettent-au-carré)

## Portée

La norme dans \(\mathbb Q(\lambda)\) donne ici un seuil dépendant du degré du multiplicateur, avec une minoration au seuil lui-même lorsque \(r_n\to0\). Une autre preuve, par les relations rationnelles entre les deux suites \(a_n,q_n\), donne le seuil individuel strict \(1/16\) pour tout multiplicateur réel non nul. Pour une orbite homocline hypothétique de base transcendante, les minorations s'appliquent sur chaque progression. La convergence de la série signée à l'ordonnée considérée reste une condition supplémentaire. [Preuve pour un multiplicateur quelconque](Hankel-du-quotient-double.md) · [Critère à deux quotients sur une chaîne](Dilatations-et-suites-de-Lucas.md)
