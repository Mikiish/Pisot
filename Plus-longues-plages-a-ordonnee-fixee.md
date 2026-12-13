# Plus longues plages consécutives à une ordonnée fixée

Fixons \(\lambda\ne0\) et \(0<\rho<1/2\). Notons \(L_N(\theta,\lambda,\rho)\) le nombre de termes dans la plus longue plage d'indices consécutifs de \([N,2N]\) où \(\|\lambda\theta^n\|_{\mathbb Z}\le\rho\). Pour presque toute base \(\theta>1\), au sens de Lebesgue,
\[
 \lim_{N\to\infty}\frac{L_N(\theta,\lambda,\rho)}{\log N}
 =\frac{1}{\log(1/(2\rho))}. \tag{1}
\]
Un même ensemble de mesure pleine convient à tous les \(\rho\) et à toute famille **dénombrable prescrite** de multiplicateurs. Si le multiplicateur peut varier librement avec \(N\) dans \([1,\theta]\), des plages de longueur proportionnelle à \(N\) existent à des départs arbitrairement tardifs pour chaque base. [Fenêtres uniformes en le multiplicateur et construction de Minkowski](Fenetres-metriques-des-excursions.md)

**Statut.** La répartition uniforme complète à multiplicateur fixé est publiée, ainsi que les corrélations poissoniennes de tout ordre fixé pour les puissances. Ces résultats portent respectivement sur les mots de taille fixe et sur les corrélations entre positions modulo un. La preuve sur papier de (1) ci-dessous contrôle jusqu'à \(O(\log N)\) positions temporelles prescrites. Elle reprend la minoration des dérivées par un système de Vandermonde, avec la dépendance en l'ordre explicitée. [Niederreiter et Tichy, théorème 2](https://www.numdam.org/item/AST_1987__147-148__319_0.pdf#page=5) · [Aistleitner, Baker, Technau et Yesha, lemmes 4.1 et 4.2](https://arxiv.org/pdf/2010.10355#page=6)

## Estimation de la probabilité d'un mot

Munissons \([a,b]\subset(1,\infty)\), \(a<b\), de sa mesure de Lebesgue normalisée. Soient \(n_1,\ldots,n_d\) des indices distincts dans \([N,3N]\), \(d\le K\log N\). Pour tous arcs \(I_i\) du cercle, uniformément dans ces choix et pour tout \(B>0\),
\[
 \mathbb P\bigl(\lambda\theta^{n_i}\bmod 1\in I_i,\ 1\le i\le d\bigr)
 =\prod_{i=1}^d |I_i|+O_{a,b,\lambda,K,B}(N^{-B}). \tag{2}
\]

Voici une preuve avec des constantes suffisantes à cet ordre. Après le changement \(\theta=e^u\), un caractère non constant a pour phase
\[
 \phi(u)=\lambda\sum_{i=1}^k h_i e^{n_i u},\qquad h_i\in\mathbb Z\setminus\{0\},\quad
 N\le n_1<\cdots<n_k\le3N,\quad k\le d .
\]
Posons \(g=\phi'\). L'opérateur \(\prod_{i<k}(\partial_u-n_i)\) appliqué à \(g\) donne \(\lambda h_k n_k e^{n_k u}\prod_{i<k}(n_k-n_i)\). Le module vaut au moins \(|\lambda|N a^N\) et la somme des modules des coefficients de l'opérateur est au plus \((1+3N)^{k-1}\). En tout point, pour \(N\) assez grand, au moins une des dérivées \(g^{(j)}\), \(0\le j<k\), a donc un module supérieur à \(T=a^{2N/3}\).

Un polynôme exponentiel réel à \(m\) exposants distincts a au plus \(m-1\) zéros distincts s'il est non nul, par division par l'exponentielle de plus petit exposant, dérivation et théorème de Rolle. En coupant aux solutions de \(g^{(j)}=\pm T\) on obtient \(O(k^2+1)\) intervalles. Sur chacun, un ordre \(j<k\) reste supérieur à \(T\) en module. Posons \(E=a^{N/3}\). Si \(j=0\), le sous-niveau \(|g|\le E\) est vide sur cet intervalle. Si \(j\ge1\) et que ce sous-niveau a mesure \(l>0\), on peut y choisir \(j+1\) points séparés d'au moins \(l/(4j)\), en supprimant un intervalle de longueur \(l/(2j)\) après chaque choix. La formule des différences divisées en ces points, dans l'ordre croissant, donne
\[
 T/j! \ \le\ E(4j/l)^j \sum_{i=0}^j\frac1{i!(j-i)!}.
\]
Par conséquent \(l\le8j(E/T)^{1/j}\). Le sous-niveau total a mesure \(O((1+k)^3 a^{-N/(3k)})\). Sur \(|g|>E\), les équations \(g=\pm E\) et \(g'=0\) découpent \(O(1+k)\) intervalles de monotonie de \(g\). L'intégration par parties contre la densité \(e^u/(b-a)\) donne un total \(O_{a,b}((1+k)/E)\). Ainsi tout caractère non constant a une intégrale de module \(O(\exp(-cN/\log N))\), uniformément dans les entiers \(h_i\).

Pour passer aux arcs, encadrons leurs indicatrices par des fonctions continues entre \(0\) et \(1\), affines dans des bandes de largeur \(\eta=N^{-B-3}\) aux extrémités, avec des intégrales \(|I_i|+O(\eta)\). On peut prendre la borne inférieure nulle pour un arc plus court que \(2\eta\), et la borne supérieure constante pour un complément aussi court. Chaque fonction a une série de Fourier absolument convergente de norme \(\ell^1\) au plus \(C\log(2/\eta)\), par les bornes \(O(1/|h|)\) et \(O(1/(\eta h^2))\) sur ses coefficients non constants. Le poids total du produit est donc au plus \((C\log(2/\eta))^d\), absorbé par la décroissance des intégrales des caractères. Le terme constant diffère de \(\prod |I_i|\) de \(O(d\eta)\). Cela prouve (2).

## Plages extrêmes et sommes de sinus

Plus généralement, fixons un arc \(I_n\) pour chaque indice, tous de même longueur \(0<p<1\). La plus longue plage de \([N,2N]\) satisfaisant \(\lambda\theta^n\bmod1\in I_n\) a presque sûrement la longueur asymptotique \(\log N/\log(1/p)\). Pour préciser le passage à tous les \(N\), prenons \(X=\lfloor(3/2)^m\rfloor\) et \(Y=\lfloor(3/2)^{m+1}\rfloor\). Pour \(X\le N\le Y\), on a \([Y,2X]\subset[N,2N]\subset[X,2Y]\). La borne (2) s'applique également avec \(3N\) remplacé par \(4N\), par la même preuve.

Fixons \(0<e<1\) et \(l_\pm\) égaux à \((1\pm e)\log X/\log(1/p)\) arrondis respectivement vers le haut et vers le bas pour \(l_+\) et \(l_-\). Dans la fenêtre extérieure, la probabilité qu'une plage contienne \(l_+\) termes est \(O(Xp^{l_+}+X^{1-B})\), par union sur les départs. Dans la fenêtre intérieure, prenons \(m_X\asymp X/\log X\) blocs disjoints de \(l_-\) termes. Leur nombre de succès \(S\) vérifie
\[
 \mathbb ES=m_X(p^{l_-}+O(X^{-B})),\qquad
 \operatorname{Var}S\le\mathbb ES+O(m_X^2 X^{-B}).
\]
En effet, deux blocs demandent \(2l_-\) positions distinctes dans (2). Pour \(B>4\), la probabilité que \(S=0\) est \(O(X^{-e}\log X+X^{2-B})\) par l'inégalité de Bienaymé–Tchebychev. Les deux probabilités d'échec sont sommables sur la grille géométrique. Borel–Cantelli, puis \(e\downarrow0\) sur une suite dénombrable, donnent l'asymptotique. Prendre l'arc \(\|t\|_{\mathbb Z}\le\rho\) donne (1). Un encadrement par les \(\rho\) rationnels donne la simultanéité annoncée.

Fixons maintenant l'ordonnée **initiale** \(y\ne0\) et \(0\le s<1\). À presque toute base \(\theta>1\), pour chacun des deux signes de \(x=\pm\theta\), la plus longue plage de \([N,2N]\) sur laquelle tous les \(\sin(yx^n)\ge s\) vérifie
\[
 L_N^+ \ \sim\ \frac{\log N}{\log(\pi/\arccos s)} .
\]
La même loi vaut avec \(\sin(yx^n)\le-s\). Prendre \(\lambda=y/(2\pi)\) et les arcs définis par \(\chi^n\sin(2\pi t)\ge s\), pour \(\chi=\operatorname{sgn}x\). Leur longueur est \(\arccos(s)/\pi\), indépendamment de \(n\). Pour \(s>0\), on obtient des accroissements des sommes partielles des deux signes et de module au moins \(s(1-o(1))\log N/\log(\pi/\arccos s)\) sur ces fenêtres. Le résultat concerne la variation des sommes partielles entre deux extrémités d'une plage. Le cas d'une base transcendante exceptionnelle prescrite reste ouvert.

## Distribution aux longueurs critiques

Toujours pour la mesure de Lebesgue normalisée sur \([a,b]\), soient \(N\to\infty\) et des entiers \(l=l(N)\) tels que \(Np^l\to\tau\in(0,\infty)\) le long de la sous-suite considérée. Alors
\[
 \mathbb P(L_N<l)\longrightarrow \exp(-(1-p)\tau).
\]
Ici \(L_N\) désigne le maximum pour les arcs prescrits de longueur \(p\). Comptons les départs intérieurs \(N<n\le2N-l+1\) de \(l\) succès immédiatement précédés d'un échec. Pour un ordre fixé \(r\), leurs \(r\)-uplets ordonnés distincts comportant deux départs à distance \(\le l\) sont incompatibles. Les autres, au nombre de \(N^r+O_r(lN^{r-1})\), portent sur \(r(l+1)\) positions toutes distinctes. Par (2) la probabilité conjointe vaut \(((1-p)p^l)^r+O_r(N^{-r-2})\). Tous les moments factoriels du nombre de départs convergent donc vers ceux de la loi de Poisson de moyenne \((1-p)\tau\). Cette loi est déterminée par ses moments. Le bloc débutant exactement au bord gauche a une probabilité \(p^l+O(N^{-2})\) de réussir, ce qui tend vers zéro. On obtient la probabilité annoncée.

## Calcul fini à l'ordonnée canonique de Boyd

Soient \(\theta,\lambda\) le rapport et le multiplicateur du germe \(E(7,15)\), et \(r_n=\lambda\theta^n-u_n\). Dans les fenêtres \([2^j,2^{j+1}-1]\), les trois colonnes centrales comptent les termes consécutifs de la plus longue plage répondant au critère indiqué. La dernière donne le minimum du nombre de distances \(>1/10\) sur tous les sous-blocs de 64 termes contenus dans la fenêtre.

| \(j\) | \(\lvert r_n\rvert\le1/10\) | \(\sin(\pi\lambda\theta^n)\ge1/2\) | \(\sin(\pi\lambda(-\theta)^n)\ge1/2\) | Minimum sur 64 |
|---:|---:|---:|---:|---:|
| 8 | 18 | 3 | 2 | 13 |
| 9 | 14 | 4 | 2 | 11 |
| 10 | 27 | 3 | 3 | 10 |
| 11 | 32 | 3 | 5 | 4 |
| 12 | 23 | 4 | 4 | 8 |
| 13 | 34 | 5 | 4 | 8 |
| 14 | 28 | 5 | 5 | 8 |
| 15 | 34 | 5 | 6 | 5 |

Le calcul s'est achevé en 85 secondes sur 65 280 rangs avec les entiers de Python. Pour \(H=32\), le quotient \(u_{n+H}^2/u_{n+2H}\) approche \(\lambda\theta^n\) à \(2^{-H}+2^{-2H-1}\) près. Comme \(|r_n|\le1/2\), le critère signé se ramène au franchissement de \(1/6\) par \(r_n\) muni du signe de parité approprié. Les encadrements rationnels ont décidé les trois comparaisons à chaque rang. Par exemple la plage de 34 petits restes dans le dernier bloc commence à \(42146\), celle de six sinus \(\ge1/2\) pour la base négative commence à \(42780\). Ces observations portent sur une base déterminée dont l'appartenance à l'ensemble de mesure pleine de (1) reste inconnue. [Preuve de l'encadrement](Sommes-signees-sur-un-chemin-d-arrondis.md#un-test-à-valeurs-algébriques-pour-le-germe-de-boyd) · [Calcul et premiers rangs témoins](certifier_plages_boyd.py)

~~~powershell
python -B -X utf8 certifier_plages_boyd.py --min-j 8 --max-j 15
~~~
