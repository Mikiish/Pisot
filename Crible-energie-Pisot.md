# Un certificat d'exclusion des nombres de Pisot par l'énergie bilatère

Pour \(\theta>1\), écrivons \(\|x\|_{\mathbb Z}=\operatorname{dist}(x,\mathbb Z)\). Sur l'intervalle rationnel
\[
J=[1{,}65275789,\ 1{,}65275790]
\]
qui contient le rapport de \(E(14,23)\), le calcul entier décrit ci-dessous établit
\[
\min_{\theta\in J,\ 1\le t\le\theta}
\sum_{n=-10}^{22}\|t\theta^n\|_{\mathbb Z}^2\ \ge\ 1{,}000079097 .
\]
Cela exclut les nombres de Pisot de tout degré dans \(J\). Pour le rapport de \(E(14,23)\), l'exclusion de Pisot avait déjà été établie par Boyd. Le calcul certifie aussi que \(22\) est le premier exposant terminal qui dépasse le seuil uniforme \(1\), même en utilisant toute la queue des exposants négatifs. [Boyd, 1977, §3](https://matwbn.icm.edu.pl/ksiazki/aa/aa32/aa32110.pdf#page=5) · [Programme du certificat](crible_energie.py)

## Le seuil uniforme

**Déduction sur papier.** Une base réelle \(\theta>1\) est de Pisot si et seulement s'il existe \(t\in[1,\theta]\) tel que
\[
\sum_{n\in\mathbb Z}\|t\theta^n\|_{\mathbb Z}^2\le1. \tag{1}
\]
Si (1) est vérifiée, le théorème quadratique publié de Pisot s'applique à la somme sur \(n\ge0\). Dans l'autre sens, on utilise la fonction rationnelle de module au plus \(1\) associée au polynôme minimal d'un nombre de Pisot. Cette construction figure dans l'algorithme de Dufresnoy, Pisot et Boyd. Nous en donnons le calcul de Fourier pour suivre la constante. [Pisot, 1938, chap. IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf) · [Boyd, 1978, §2](https://doi.org/10.2307/2006349)

Soient \(P\) le polynôme minimal unitaire de \(\theta\) et \(P^*(z)=z^{\deg P}P(1/z)\). Si \(P\) et \(P^*\) sont premiers entre eux, prenons \(f=P/P^*\). Ses coefficients de Taylor en zéro sont entiers, car \(P^*(0)=1\). Sur le cercle unité, \(|f|=1\), et dans le disque fermé \(f\) a exactement un pôle, simple, en \(1/\theta\). Si \(P\) et \(P^*\) ont une racine commune, la réciprocité et l'absence de racines sur le cercle imposent \(\deg P=2\). En effet, tout conjugué intérieur aurait son inverse parmi les conjugués extérieurs, où il n'y a que \(\theta\). Ainsi \(P=X^2-kX+1\), \(k=\theta+1/\theta\in\mathbb Z\), \(k\ge3\). Prenons \(f=1/P\), aux coefficients de Taylor entiers, avec le même pôle et \(|f(e^{iv})|=|2\cos v-k|^{-1}\le1\).

Dans les deux cas, écrivons \(f=c/(1-\theta z)+H\), où \(c\) est réel non nul et \(H\) est holomorphe sur un voisinage du disque fermé. Notons \(b_n\) le coefficient de Taylor de \(f\) pour \(n\ge0\), et posons \(b_n=0\) pour \(n<0\). Sur le cercle,
\[
\frac{c}{1-\theta z}=-\sum_{j\ge1}c\theta^{-j}z^{-j}.
\]
Les coefficients de Fourier de \(f\) sont donc \(e_n=b_n-c\theta^n\) pour tout \(n\in\mathbb Z\). Parseval donne \(\sum_{\mathbb Z}|e_n|^2\le1\), avec égalité pour le quotient de module \(1\). Comme \(b_n\) est entier, cela majore la somme des carrés des distances. En remplaçant \(c\) par \(t=|c|\theta^j\), avec l'unique translation entière \(j\) telle que \(1\le t<\theta\), on obtient (1).

Les mêmes entiers vérifient en outre, pour tout polynôme complexe \(Q=\sum q_jX^j\) et \(S e_n=e_{n+1}\),
\[
\sum_{n\in\mathbb Z}|(Q(S)e)_n|^2
=\int_{\mathbb T}|Q(z^{-1})|^2 |f(z)|^2\,d\sigma(z)
\le \sum_j|q_j|^2 .
\]
Ici \(\sigma\) est la probabilité de Haar. L'égalité a lieu pour tout \(Q\) dans le cas non réciproque. Cette contrainte porte sur les entiers construits à partir de \(f\), qui peuvent différer des plus proches entiers.

Pour une base calculable située hors de l'ensemble de Pisot, il existe toujours un certificat fini pour (1). En effet, pour chaque \(t\in[1,\theta]\) la somme sur les exposants positifs diverge par le théorème quadratique. Les ouverts où les sommes partielles dépassent \(1\) forment un recouvrement croissant du compact \([1,\theta]\). Une même somme finie dépasse donc \(1\) avec une marge strictement positive sur tout le compact. La continuité conserve cette marge sur une boîte en \(\theta\) assez fine, en incluant les multiplicateurs jusqu'à la borne supérieure de la boîte. Une énumération des encadrements, des exposants, des précisions et des subdivisions finit ainsi par certifier l'exclusion. Cet argument ne donne pas de coût uniforme.

## Vérification de l'intervalle de \(E(14,23)\)

Pour une suite \(E(a_0,a_1)\), posons \(v_n=a_{n+1}/a_n\). La règle d'arrondi donne \(|v_{n+1}-v_n|\le 1/(2a_{n+1})\). Si \(R>1\) et \(v_0-1/[2a_0(R-1)]\ge R\), une récurrence par sommation géométrique donne \(v_n\ge R\) pour tout \(n\), puis \(|\theta-v_s|\le 1/[2a_s(R-1)]\). Le programme applique cette borne à \(s=55\), avec \(R=(1+v_0)/2\), et vérifie par fractions exactes que l'encadrement est contenu dans \(J\). [Boyd, 1987, lemme 1 et preuve du lemme 4](https://doi.org/10.4064/aa-48-2-191-195)

Pour chaque \(n\) de \(-10\) à \(22\), on encadre \(\theta^n\) à partir des deux extrémités de \(J\). On subdivise ensuite l'intervalle des multiplicateurs \([1,\sup J]\). Sur chaque morceau on calcule un intervalle contenant \(t\theta^n\), puis sa distance minimale à un entier. Tous les arrondis des bornes d'intervalle se font vers l'extérieur sur la grille \(2^{-96}\mathbb Z\). Une feuille est exclue lorsque la somme des carrés de ces distances minimales est strictement supérieure à \(1\).

Au rang précédent, le rationnel \(t=412/365\) donne, pour tout \(\theta\in J\),
\[
\sum_{n=-\infty}^{21}\|t\theta^n\|_{\mathbb Z}^2<0{,}977.
\]
Pour \(-20\le n\le21\), le programme choisit l'entier le plus proche du milieu de l'intervalle contenant \(t\theta^n\). Sa plus grande distance aux deux bords est un majorant valide. Pour \(n<-20\), la contribution est au plus \(t^2/[(\inf J)^{40}((\inf J)^2-1)]\). On obtient donc les deux sens de l'assertion sur le premier rang \(22\).

**Calcul fini reproduit sous Python**, depuis le dossier du projet.

~~~powershell
python -X utf8 crible_energie.py
~~~

L'arbre a \(1\,595\) nœuds, \(798\) feuilles et atteint la profondeur \(20\). Toutes les feuilles sont exclues. La minoration commune \(1{,}000079097\) est arrondie vers le bas. Avec les exposants \(-10,\ldots,27\), le contrôle à \(3/2\) donne au moins \(1{,}002873596\). Le contrôle à la base de Pisot \(2\) laisse subsister un intervalle de multiplicateurs, conformément à (1). Aucune de ces vérifications n'est formalisée en Lean.

~~~powershell
python -X utf8 crible_energie.py --intervalle 3/2 3/2 --rangs -10 27
python -X utf8 crible_energie.py --intervalle 2 2 --profondeur 8
~~~

## Pourquoi le même test est coûteux pour \(E(10,219)\)

**Déduction sur papier.** Pour le rapport \(\theta\) de ce germe, aucun choix de \(603\,320\) exposants non négatifs ne peut donner une somme strictement supérieure à \(1\) pour tous les \(t\in[1,\theta]\), même en lui adjoignant tous les exposants négatifs.

Prenons \(R=21897/1000\). On vérifie \(v_0-1/[20(R-1)]\ge R\) pour \(v_0=219/10\). La borne sur les rapports donne \(|a_{n+1}-\theta a_n|\le1/[2(R-1)]\). La suite \(a_n/\theta^n\) est donc de Cauchy, et sa limite \(\lambda\) vérifie, en sommant la queue géométrique,
\[
|a_n-\lambda\theta^n|\le\frac{1}{2(R-1)(\theta-1)}
\le\varepsilon:=\frac1{2(R-1)^2}.
\]
À \(n=0\), on obtient \(|\lambda-10|\le\varepsilon\), donc \(1<\lambda<\theta\). Ses exposants négatifs coûtent au plus \(U=(10+\varepsilon)^2/(R^2-1)\) et chaque exposant non négatif au plus \(\varepsilon^2\). Le calcul rationnel donne \(\lfloor(1-U)/\varepsilon^2\rfloor=603\,320\). Le type du rapport de ce germe reste ouvert dans ce test. [Crible de degré et exclusion distincte de Salem](Degre-des-rapports.md)

Enfin, l'exclusion de Pisot pour une base laisse ouverte la possibilité d'une orbite dont les distances tendent vers zéro avec une somme de carrés infinie. La différence entre ces deux conditions est précisément celle du problème de Pisot–Vijayaraghavan dans le cas transcendant.
