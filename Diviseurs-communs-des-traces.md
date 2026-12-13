# Diviseurs communs des traces aux indices \(n\) et \(2n\)

Soit \(\theta>1\) un nombre de Pisot de degré \(d\), et soit \(\lambda\in\mathbb R\setminus\{0\}\). On suppose que \(a_n\in\mathbb Z\) et que \(\lambda\theta^n-a_n\to0\). Posons \(F=\mathbb Q(\theta)\) et notons \(D_n\) le dénominateur réduit de \(a_{2n}/a_n\) pour \(n\) assez grand. On a
\[
D_n=\frac{|a_n|}{\gcd(a_n,a_{2n})}.
\]

## Dichotomie

1. Si \(d=1\), alors \(\theta\) est un entier, \(\lambda\in\mathbb Z[1/\theta]\) et \(a_n=\lambda\theta^n\) pour tout \(n\) assez grand.
2. Si \(d=2\) et \(\operatorname{Tr}_{F/\mathbb Q}(\lambda)=0\), alors, en notant \(\theta'\) le conjugué de \(\theta\), on a \(a_n=\lambda(\theta^n-\theta'^n)\) pour tout \(n\) assez grand. Pour chacun de ces \(n\) et tout entier \(k\ge1\), \(a_n\mid a_{kn}\).
3. Dans les autres cas, on a la limite sur tous les indices
   \[
   \lim_{n\to\infty}\frac{\log D_n}{n}
   =\log\theta-\sum_p s_p\log p
   \ \ge\
   \log\theta-\frac1d\log\left|N_{F/\mathbb Q}(\theta)\right|
   \ >\ \left(1-\frac1d\right)\log\theta.
   \]
   Ici \(s_p=\min_i\nu_p(\theta_i)\), où \(\nu_p\) est une valuation de la clôture normale au-dessus de \(p\), normalisée par \(\nu_p(p)=1\). Ce minimum est indépendant de la place choisie, puisque les automorphismes permutent les \(\theta_i\) et agissent transitivement sur les places au-dessus de \(p\). Il est nul si \(p\nmid N_{F/\mathbb Q}(\theta)\). La dernière inégalité utilise \(\left|N_{F/\mathbb Q}(\theta)\right|=\theta\prod_{i=2}^d|\theta_i|<\theta\).

En particulier, une borne \(D_n=O(\theta^{\gamma n})\) sur une progression, avec \(\gamma\le 1/2\), impose l'une des deux premières formes lorsque \(\theta\) est déjà de Pisot. Pour une base réelle quelconque avec \(r_n\to0\), le critère de Hankel établit en premier lieu l'algébricité dès que \(\gamma<1/16\). La dichotomie ci-dessus est une déduction sur papier. [Étape d'algébricité pour un multiplicateur réel quelconque](Hankel-du-quotient-double.md)

## Réduction aux traces

Les théorèmes 1 et 2 de Kwapisz donnent \(\lambda\in\mathbb Z[\theta^{-1}]\cdot\mathbb Z[\theta]^*\subset F\), où l'étoile désigne le dual pour l'accouplement de trace. Pour \(n\) assez grand, \(\operatorname{Tr}_{F/\mathbb Q}(\lambda\theta^n)\in\mathbb Z\). Ses termes conjugués autres que \(\lambda\theta^n\) tendent vers zéro. La différence de cette trace et de \(a_n\) est donc un entier qui tend vers zéro. [J. Kwapisz, *A dynamical proof of Pisot's theorem*, Canad. Math. Bull. 49 (2006), 108–112](https://doi.org/10.4153/CMB-2006-010-9)

Dans la suite, \(\theta_1=\theta,\ldots,\theta_d\) désignent les conjugués et \(\lambda_i\) les images correspondantes de \(\lambda\), dans la clôture normale \(K\) de \(F\). On a donc sur une queue
\[
a_n=\sum_{i=1}^d\lambda_i\theta_i^n.
\]
En degré un, le module dual vaut \(\mathbb Z\) et donne la première forme. Pour \(d=2\) et \(\lambda_2=-\lambda_1\), le quotient \(a_{kn}/a_n\) est
\[
\sum_{j=0}^{k-1}(\theta^n)^{k-1-j}(\theta'^n)^j.
\]
Cette somme est un entier algébrique invariant par conjugaison, donc un entier rationnel.

## Rapports de conjugués et coprimalité

Supposons \(d\ge2\) et posons \(b_i=\theta_i/\theta_d\) pour \(i<d\). Les \(b_i\) sont multiplicativement indépendants modulo les racines de l'unité. En effet, une relation donnerait des \(m_i\in\mathbb Z\) de somme nulle tels que \(\prod_i\theta_i^{m_i}\) soit une racine de l'unité. Si le vecteur est non nul, son maximum \(M\) est positif. Appliquons un automorphisme de \(K\) qui envoie un conjugué d'exposant \(M\) sur \(\theta\). En notant \(m'_i\) les exposants ainsi réordonnés, on obtient
\[
0=\sum_i m'_i\log|\theta_i|
  > M\sum_i\log|\theta_i|
  = M\log|N_{F/\mathbb Q}(\theta)|\ge0.
\]
L'inégalité stricte vient de \(\log|\theta_i|<0\) pour \(i\ge2\) et de \(m'_i<M\) pour au moins l'un de ces indices.

L'orbite \(\mathbf x(n)=(b_i^n)_{i<d}\) est Zariski dense dans \(\mathbb G_m^{d-1}\) sur toute progression et sur toute queue de celle-ci. Pour un polynôme de Laurent non nul, ses monômes évalués sur \(n=v+hk\) donnent des puissances en \(k\) de bases distinctes, avec des coefficients non nuls. Le déterminant de Vandermonde interdit leur annulation sur toute queue. Tout translaté d'un sous-groupe algébrique propre du tore est contenu dans une équation \(\mathbf X^\nu=c\), avec \(\nu\in\mathbb Z^{d-1}\setminus\{0\}\). Il contient au plus un point de l'orbite, puisque \(\mathbf b^\nu\) est sans torsion.

Prenons les deux polynômes
\[
f(\mathbf X)=\lambda_d+\sum_{i<d}\lambda_i X_i,\qquad
g(\mathbf X)=\lambda_d+\sum_{i<d}\lambda_i X_i^2.
\]
Ils vérifient \(a_n=\theta_d^n f(\mathbf x(n))\) et \(a_{2n}=\theta_d^{2n}g(\mathbf x(n))\). Si \(f,g\) ont un facteur commun, \(f\mid g\) puisque \(f\) est de degré un. Le terme constant et les coefficients de \(X_i^2\) imposent alors \(g=f(1+\sum_{i<d}X_i)\). L'annulation des coefficients de \(X_i\) et de \(X_iX_j\) équivaut à \(\lambda_i+\lambda_j=0\) pour toute paire distincte \(i,j\le d\). Comme tous les \(\lambda_i\) sont non nuls, cela est impossible pour \(d\ge3\), et équivaut à \(\operatorname{Tr}_{F/\mathbb Q}(\lambda)=0\) pour \(d=2\). Cette vérification vaut pour les unités de norme \(-1\) et sur les progressions impaires. En degré deux, on a aussi l'identité directe
\[
a_n(\theta^n+\theta'^n)-a_{2n}
=\operatorname{Tr}_{F/\mathbb Q}(\lambda)(\theta\theta')^n.
\]
En particulier, si \(\theta\) est une unité quadratique et si la trace de \(\lambda\) est non nulle, celle-ci est entière par l'identité et le PGCD divise sa valeur absolue.

## Contribution des premiers hors d'un ensemble fini

Choisissons un ensemble fini \(S_{\mathbb Q}\) de premiers rationnels tel que, pour \(S\) constitué des places archimédiennes de \(K\) et de toutes les places au-dessus de \(S_{\mathbb Q}\), chaque \(\theta_i\) et chaque \(\lambda_i\) soit une \(S\)-unité. Dans les cas où \(f,g\) sont premiers entre eux, on va obtenir
\[
\sum_{p\notin S_{\mathbb Q}}v_p(\gcd(a_n,a_{2n}))\log p=o(n).
\]
Pour \(d=2\), l'identité de Bézout dans \(K[X]\) donne \(A f+B g=1\). On agrandit \(S_{\mathbb Q}\) pour rendre \(A,B\) entiers hors de \(S\). Aux places restantes, les évaluations de \(f\) et \(g\) ne peuvent avoir simultanément des valuations positives. La somme hors de \(S_{\mathbb Q}\) est alors nulle.

Pour \(d\ge3\), on utilise le résultat suivant. Si \(f,g\in K[\mathbf X]\) sont premiers entre eux et \(S\) contient les places archimédiennes, alors, pour tout \(\varepsilon>0\), les points \(\mathbf u\in(\mathcal O_{K,S}^{\times})^{d-1}\) satisfont
\[
-\sum_{w\notin S}\log\min(1,\max(|f(\mathbf u)|_w,|g(\mathbf u)|_w))
 < \varepsilon\max_i h(u_i)
\]
en dehors d'une réunion finie de translatés de sous-groupes algébriques propres du tore. Les valeurs absolues portent les poids usuels pour la hauteur de Weil absolue. La formule et la description de l'ensemble exceptionnel figurent au théorème 1.13(a), p. 82, de Levin et Wang, qui les attribuent à Corvaja–Zannier en dimension deux et à Levin en dimension supérieure. En dimension deux, le théorème 1 de Corvaja–Zannier borne la somme sur toutes les places sous l'hypothèse supplémentaire que les deux polynômes ne s'annulent pas simultanément à l'origine. Elle est satisfaite ici puisque \(f(0)=g(0)=\lambda_d\ne0\). Pour l'article de Levin, la référence originale a été contrôlée sur la notice de l'éditeur et l'énoncé utilisé dans le texte de Levin et Wang. [A. Levin et J. T.-Y. Wang, J. Reine Angew. Math. 767 (2020), 77–107, théorème 1.13(a)](https://www.degruyterbrill.com/document/doi/10.1515/crelle-2019-0033/pdf#page=6) · [P. Corvaja et U. Zannier, Monatsh. Math. 144 (2005), 203–224, théorème 1](https://arxiv.org/pdf/math/0311030#page=1) · [A. Levin, Invent. Math. 215 (2019), 493–533](https://doi.org/10.1007/s00222-018-0831-z)

À chaque place \(w\notin S\), \(\theta_d\) est une unité. Les valeurs absolues de \(f(\mathbf x(n))\) et \(g(\mathbf x(n))\) à cette place sont donc celles de \(a_n\) et \(a_{2n}\). En regroupant les places au-dessus de chaque \(p\notin S_{\mathbb Q}\), le membre de gauche est la somme annoncée. Les hauteurs \(h(b_i^n)=n h(b_i)\) sont linéaires en \(n\). Chaque réunion exceptionnelle rencontre l'orbite en un ensemble fini, ce qui donne \(o(n)\).

## Contribution des premiers de \(S_{\mathbb Q}\)

Pour chaque \(p\in S_{\mathbb Q}\), on a
\[
v_p(a_n)=n s_p+o(n).
\]
Fixons une place \(w\) au-dessus de \(p\). Choisissons \(C\in\mathbb Z_{>0}\) tel que chaque \(C\lambda_i\) soit un entier algébrique, et agrandissons \(S\) aux places au-dessus des premiers divisant \(C\). Les \(y_i=C\lambda_i\theta_i^n\) sont alors des entiers algébriques et des \(S\)-unités. Toute sous-somme non vide est finalement non nulle. En effet, pour une sous-somme fixée, un automorphisme envoie l'une de ses bases sur \(\theta\), dont le terme domine strictement l'image de la sous-somme. Il y a un nombre fini de sous-sommes.

On applique le théorème 2 d'Evertse avec \(T=\{w\}\). Dans ce cas, l'énoncé pour les entiers algébriques \(S\)-unités sans sous-somme nulle donne, pour tout \(\varepsilon>0\),
\[
\Big|\sum_i y_i\Big|_w
\ \ge\ c_{\varepsilon}\max_i|y_i|_w\,\|\mathbf y\|_\infty^{-\varepsilon},
\]
où \(\|\mathbf y\|_\infty=\max_{i,\sigma:K\hookrightarrow\mathbb C}|\sigma(y_i)|\). Le facteur \(\prod_i\prod_{\nu\in S}|y_i|_\nu\) de l'énoncé général vaut \(1\) par la formule du produit. On a \(\log\|\mathbf y\|_\infty=O(n)\). La borne inverse \(\left|\sum_i y_i\right|_w\le\max_i|y_i|_w\) vient de l'inégalité ultramétrique. En passant aux valuations puis en faisant tendre \(\varepsilon\) vers zéro, on obtient \(v_p(a_n)=\min_i\nu_p(C\lambda_i\theta_i^n)-v_p(C)+o(n)=n s_p+o(n)\). [J.-H. Evertse, Compos. Math. 53 (1984), 225–244, théorème 2, p. 228](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf#page=5) · [Énoncé reproduit par C. Fuchs et S. Heintze, théorème 5](https://link.springer.com/article/10.1007/s00013-022-01775-5#Sec3)

On peut aussi lire cette estimation directement dans le théorème 1.1 de Bugeaud et Evertse pour la récurrence entière \(u_m=a_{m+N}\), où \(N\) est choisi dans la queue des traces. La récurrence est non dégénérée par l'indépendance des rapports de conjugués. Pour l'ensemble de premiers \(\{p\}\), leur paramètre (1.4) vaut \(s_p\log p/\log\theta\). [Y. Bugeaud et J.-H. Evertse, *S-parts of terms of integer linear recurrence sequences*, théorème 1.1 et (1.4)](https://pub.math.leidenuniv.nl/~evertsejh/16-LinRecBuEv.pdf#page=3)

Les mêmes estimations à \(2n\) et le fait que \(s_p\ge0\) donnent
\[
v_p(\gcd(a_n,a_{2n}))=\min(v_p(a_n),v_p(a_{2n}))=n s_p+o(n).
\]
Comme \(s_p=0\) hors de \(S_{\mathbb Q}\), la borne hors de \(S_{\mathbb Q}\) et \(\log|a_n|=n\log\theta+O(1)\) donnent la limite annoncée. On a \(d s_p\le\sum_i\nu_p(\theta_i)=v_p(N_{F/\mathbb Q}(\theta))\), d'où la borne par la norme. En particulier, pour une unité, la limite vaut \(\log\theta\).

## Optimalité du seuil uniforme

Soit \(p\) un premier impair et \(\theta=p+\sqrt{p^2-p}\). Son conjugué est \(\theta'=p/\theta\in(0,1)\). Le polynôme minimal \(X^2-2pX+p\) est d'Eisenstein en \(p\) et ses deux racines ont valuation \(1/2\) en \(p\). Pour \(\lambda=1\), la trace du multiplicateur vaut \(2\) et la suite \(a_n=\theta^n+\theta'^n\) est entière. La formule donne
\[
\lim_{n\to\infty}\frac{\log D_n}{n\log\theta}
=1-\frac{\log p}{2\log\theta}\ \longrightarrow\ \frac12
\qquad(p\to\infty).
\]
Pour chaque \(\gamma>1/2\), un premier assez grand fournit donc \(D_n=O(\theta^{\gamma n})\) hors des formes géométrique et de Lucas. Plus généralement, pour un polynôme minimal \(X^d+c_{d-1}X^{d-1}+\cdots+c_0\), le premier segment en partant du terme dominant dans le polygone de Newton donne \(s_p=\min_{1\le j\le d} v_p(c_{d-j})/j\), avec \(v_p(0)=+\infty\).

## Variante élémentaire pour la borne de limsup

Fixons une progression \(n\equiv v\pmod h\). Pour chaque \(p\in S_{\mathbb Q}\), choisissons une valuation \(\nu_p\) sur \(K\) au-dessus de \(p\), normalisée par \(\nu_p(p)=1\). Soient
\[
s_p=\min_i\nu_p(\theta_i),\qquad I_p=\{i:\nu_p(\theta_i)=s_p\},\qquad j_p\in I_p .
\]
On a
\[
\frac{a_n}{\theta_{j_p}^n}
= U_p(n)+V_p(n),\qquad
U_p(n)=\sum_{i\in I_p}\lambda_i(\theta_i/\theta_{j_p})^n,\qquad
\nu_p(V_p(n))\longrightarrow+\infty .
\]
Chaque \(U_p\) est l'évaluation sur \(\mathbf x(n)\) d'un polynôme de Laurent non nul à monômes distincts. On peut choisir \(n_0\equiv v\pmod h\), aussi grand que voulu, tel que tous les \(U_p(n_0)\ne0\), en appliquant la densité de Zariski au produit de ces polynômes.

Chaque \(\theta_i/\theta_{j_p}\) pour \(i\in I_p\) est une unité locale au-dessus de \(p\). La finitude des groupes d'unités des anneaux résiduels modulo une puissance de l'idéal maximal permet de choisir un même pas \(L\) divisible par \(h\), qui met toutes ces unités à la puissance \(L\) congrues à \(1\) avec une précision arbitrairement grande. On choisit cette précision de sorte que
\[
\nu_p\big(U_p(n_0+\ell L)-U_p(n_0)\big)>\nu_p(U_p(n_0))
\quad\text{pour tous }p\in S_{\mathbb Q},\ \ell\ge0.
\]
Sur cette sous-progression, pour \(n\) assez grand, la valuation du terme \(V_p(n)\) dépasse également celle de \(U_p(n_0)\). Comme \(a_n\) est rationnel, on obtient
\[
v_p(a_n)=n s_p+\nu_p(U_p(n_0)).
\]
Par ailleurs, \(d s_p\le\sum_i\nu_p(\theta_i)=v_p(N_{F/\mathbb Q}(\theta))\). Ainsi, sur cette sous-progression,
\[
\begin{aligned}
\log\gcd(a_n,a_{2n})
&\le o(n)+\sum_{p\in S_{\mathbb Q}}v_p(a_n)\log p\\
&\le \frac{n}{d}\log|N_{F/\mathbb Q}(\theta)|+o(n).
\end{aligned}
\]
Comme \(\log|a_n|=n\log\theta+O(1)\), cela donne la borne de limsup par la norme sur la progression initiale. En utilisant \(\min(v_p(a_n),v_p(a_{2n}))\le n s_p+O(1)\) sur la sous-progression, la même preuve donne le limsup exact \(\log\theta-\sum_p s_p\log p\), l'inégalité opposée suivant de \(v_p(a_n)\ge n s_p+O(1)\) sur tous les indices par l'inégalité ultramétrique, et de la même borne à \(2n\).
