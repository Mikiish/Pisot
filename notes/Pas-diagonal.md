# Un test d'arrondi à pas logarithmique

Le problème de Pisot–Vijayaraghavan demande si, pour $\theta>1$ et $\lambda\ne0$, la condition $`\|\lambda\theta^n\|_{\mathbb Z}\to0`$ force $\theta$ à être de Pisot. Par symétrie, on prend $\lambda>0$. Toute orbite candidate donne, après suppression d'un préfixe, une suite d'entiers positifs $a_n$ satisfaisant la récurrence $`a_{n+2}=\lfloor a_{n+1}^2/a_n+1/2\rfloor`$. Dans l'autre sens, une telle suite de rapport limite $\theta>1$ admet un $\lambda>0$ pour lequel $`r_n=\lambda\theta^n-a_n`$ est borné. [Pisot et Boyd, présentation de Boyd, §2](https://www.numdam.org/item/AST_1979__61__35_0.pdf#page=3)

## Calcul du pas et énoncé sur papier

Pour $n\ge1$ et $h\ge1$, posons

$$
e_{n,h}=a_{n+2h}-\frac{a_{n+h}^2}{a_n},\qquad
h_n=1+\min\lbrace k\ge0:a_{n+k}^4\ge n a_n^4\rbrace.
$$

Un succès au pas $h$ signifie $`2|a_na_{n+2h}-a_{n+h}^2|\le a_n`$. Toutes les comparaisons se font sur des entiers. On inclut les demi-entiers dans les succès.

**Proposition.** Soient $\lambda>0$, $\theta>1$ et $a_n$ des entiers positifs tels que $`r_n=\lambda\theta^n-a_n`$ soit borné.

1. $r_n\to0$ si et seulement si, pour tout $h$ fixé, le test réussit pour tout $n$ assez grand (le seuil dépend de $h$). Il suffit même de cette propriété pour un ensemble non borné de pas fixes.
2. Le test au pas $h_n$ réussit pour tout $n$ assez grand si et seulement si $r_n=O(\rho^n)$ pour un $\rho<1$, $\rho>0$. Dans ce cas, $\theta$ est de Pisot et $a_n$ est finalement l'entier le plus proche de $\lambda\theta^n$.

Ainsi, la conjecture de Pisot–Vijayaraghavan équivaut, sur ces suites d'arrondis de rapport limite supérieur à $1$, au passage des succès à tout pas fixe aux succès au pas $h_n$. L'écart entre les deux conditions concerne l'uniformité en $h$. Pour la question de la série de sinus, on dispose en plus de la condition de Cauchy sur les sommes signées.

Plus précisément, pour $s_n=\sin(yx^n)\to0$, prendre les entiers les plus proches de $`|y/\pi|\,|x|^n`$ donne $r_n\to0$. Dans la région $|x|>1$, $y\ne0$, la convergence absolue équivaut alors au succès définitif du pas diagonal. En effet, la convergence absolue implique que les restes sont de carré sommable, puis géométriques par Pisot, et la réciproque suit de la proposition. Pour résoudre le problème de la seule série, il suffit donc d'obtenir ce succès définitif sous l'hypothèse de convergence signée.

## Preuve

Écrivons $b_n=\lambda\theta^n$ et $t=\theta^h$. En développant $`a_ne_{n,h}=a_na_{n+2h}-a_{n+h}^2`$, on obtient l'identité

$$
r_n=2t^{-1}r_{n+h}-t^{-2}r_{n+2h}
-\frac{a_n}{b_n}t^{-2}e_{n,h}
+t^{-2}\frac{r_nr_{n+2h}-r_{n+h}^2}{b_n}.\tag{1}
$$

À pas fixé, elle donne $`e_{n,h}=-(S^h-t)^2r_n+o(1)`$, où $`Sr_n=r_{n+1}`$. Pour toute suite bornée $v$, la quantité $`A(v)=\limsup_n|v_n|`$ vérifie $A((S^h-t)v)\ge(t-1)A(v)$ par l'inégalité triangulaire et l'invariance de $A$ par décalage. Deux applications donnent

$$
(\theta^h-1)^2 A(r)\le\limsup_n|e_{n,h}|\le(\theta^h+1)^2 A(r).
$$

Si $r_n\to0$, chaque écart à pas fixé tend vers zéro. À l'inverse, des succès définitifs à des pas fixes non bornés donnent $A(r)\le1/[2(\theta^h-1)^2]$ pour chacun de ces pas, donc $A(r)=0$.

Pour le pas variable, la relation $`a_{n+k}/a_n=\theta^k(1+O(\theta^{-n}))`$ est uniforme en $k\ge0$, car $r$ est bornée. En appliquant la définition du minimum à $h_n-1$ et à son prédécesseur, on obtient, pour $`t_n=\theta^{h_n}`$,

$$
(1-O(\theta^{-n}))\thinspace\theta n^{1/4}\le t_n
\le (1+O(\theta^{-n}))\thinspace\theta^2 n^{1/4}.
$$

Supposons les succès diagonaux définitifs. Posons $`R_N=\sup_{n\ge N}|r_n|`$ et $`\tau_N=\inf_{n\ge N}t_n`$. Dans (1), $`|e_{n,h_n}|\le1/2`$ et $`a_n/b_n\to1`$. Ainsi

$$
R_N\le (2/\tau_N+\tau_N^{-2})R_N+(1/2+o(1))\tau_N^{-2},
\qquad \limsup_N\sqrt N\thinspace R_N\le\frac{1}{2\theta^2}.
$$

En particulier $r_n\to0$ et l'énergie des restes sur $I_j=[2^j,2^{j+1})\cap\mathbb N$ a une limite supérieure au plus $\log(2)/(4\theta^4)$. Or la borne de Hankel est $1/(3\theta^4)$ pour une base transcendante, et $3\log2<4$. Donc $\theta$ est algébrique. Le théorème de Pisot puis la classification des multiplicateurs donnent la décroissance géométrique de $r_n$. Réciproquement, si $r_n=O(\rho^n)$, (1) et $t_n^2=O(\sqrt n)$ donnent $`e_{n,h_n}=O(\sqrt n\,\rho^n)\to0`$. [Preuve sur papier de la borne de Hankel](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe) · [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

## Énergie portée par les échecs

**Corollaire sur papier.** Si $\theta$ est transcendant et $r_n\to0$, l'ensemble $`F=\{n:|e_{n,h_n}|>1/2\}`$ vérifie

$$
\limsup_j\sum_{n\in I_j\cap F}r_n^2
\ \ge\ \frac1{\theta^4}\left(\frac13-\frac{\log2}{4}\right)>0.
$$

En particulier, le nombre d'échecs par bloc est non borné, bien que chaque pas fixé réussisse définitivement.

Pour la preuve, on peut supposer les énergies sur $I_j\cap F$ bornées. Pour $n\notin F$, posons $m=n+h_n$. La formule (1) et $r_n\to0$ donnent, avec $c=1/(2\theta^2)$,

$$
|r_n|\le (c+o(1))n^{-1/2}+O(n^{-1/4})|r_m|.
$$

On en déduit $r_n=o(n^{-1/4})$ sur les indices de succès. Si $m$ est aussi un succès, le second terme est donc $o(n^{-1/2})$. Sur $I_j=[N,2N)$, les indices $m$ qui restent appartiennent à $`F\cap(I_j\cup I_{j+1})`$ pour $j$ grand. Chacun a un nombre borné d'antécédents, car les $h_n=(\log n)/(4\log\theta)+O(1)$ de ce bloc occupent un intervalle de longueur bornée. La norme $\ell^2$ du second terme restreint à ces indices est donc $O(N^{-1/4})$. L'inégalité triangulaire dans $\ell^2(I_j)$ montre que la limite supérieure de l'énergie sur les succès est au plus $c^2\log 2$. La borne globale de Hankel donne le corollaire.

## Vérification formelle et expérience finie

Lean vérifie l'identité algébrique de l'écart sous une forme équivalente et l'implication $`r_n\to0\Rightarrow e_{n,h}\to0`$ pour tout $h$ fixé. La proposition à pas variable et le corollaire sur les échecs sont démontrés sur papier. [Code Lean](../src/Pisot.lean#L354)

Sur les 4 096 indices $4096\le n<8192$, le crible donne les nombres d'échecs stricts suivants.

| Germe | Pas 1 | Pas 2 | Pas 4 | Pas 8 | Pas diagonal | Plus grand pas diagonal du bloc |
|---|---:|---:|---:|---:|---:|---:|
| $E(5,17)$ | 0 | 0 | 0 | 0 | 0 | 3 |
| $E(14,23)$ | 0 | 2 904 | 3 963 | 4 092 | 4 073 | 6 |
| $E(10,219)$ | 0 | 4 088 | 4 096 | 4 096 | 4 088 | 2 |

Pour le témoin $E(5,17)$, **les seuls échecs diagonaux sur tous les rangs $n\ge1$ sont $n=2,3$**. La récurrence publiée est $`a_{n+2}=4a_{n+1}-2a_n`$, de racines $\alpha=2+\sqrt2$, $\beta=2-\sqrt2$. Sa formule à deux racines donne $`a_na_{n+2h}-a_{n+h}^2=2^n U_h^2`$, où $U_h=(\alpha^h-\beta^h)/(2\sqrt2)$. En effet, dans $a_n=A\alpha^n+B\beta^n$, les valeurs initiales donnent $AB=1/8$. [Ekhad, Sloane et Zeilberger sur les récurrences des suites de Pisot](https://arxiv.org/abs/1609.05570)

Les rapports $`a_{n+1}/a_n`$ restent supérieurs à $3$ par la récurrence. Ainsi $a_n/2^n\ge5(3/2)^n$ et $h_n\le2+\log(n)/(4\log3)$. Comme $\alpha<4$, on a $`2U_{h_n}^2<64n`$ ; pour $n\ge16$, $64n<5(3/2)^n$, donc le test réussit. Pour $2\le n<16$, le pas vaut $2$, et $2U_2^2=32$. On lit $a_2/2^2=58/4<32$, $a_3/2^3=198/8<32$, $a_4/2^4=676/16>32$, puis $a_n/2^n$ croît. Enfin $h_1=1$ donne un succès.

Sur les deux autres germes, les comptages portent sur un préfixe fini. Un moyen d'exclure un germe serait de prouver qu'un même pas **fixe** échoue infiniment souvent. Exclure un germe porte sur les arrondis et le multiplicateur associés à ce germe.

Depuis le dossier du projet, la commande `python3 src/cribler_pas.py --j-max 12` reproduit les blocs $j=0,\ldots,12$. Le programme vérifie les premiers indices par un second calcul en fractions exactes. [Crible en arithmétique entière](../src/cribler_pas.py)
