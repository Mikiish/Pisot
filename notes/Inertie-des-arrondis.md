# Inertie des matrices de Hankel des arrondis

Soient $\theta>1$, $`\lambda\in\mathbb R\setminus\{0\}`$ et $a_n\in\mathbb Z$ avec $`r_n=\lambda\theta^n-a_n\to0`$. Pour $m\ge1$, posons

$$
H_m=(a_{i+j})_{0\le i,j<m},\qquad R_m=(r_{i+j})_{0\le i,j<m},\qquad D_m=\det H_m.
$$

On note $n_+(M)$ et $n_-(M)$ les nombres de valeurs propres strictement positives et strictement négatives d'une matrice réelle symétrique, comptées avec multiplicité. La norme $`\|M\|_1`$ est la somme des valeurs singulières et $`\|M\|_F`$ leur norme euclidienne. Toutes les estimations de cette note sont des déductions sur papier.

## Norme trace et indices d'inertie

**Proposition.** Si $\theta$ est transcendant, l'ensemble $`\mathcal H=\{m\ge2:D_m\ne0\}`$ est infini et

$$
\liminf_{\substack{m\to\infty\\
m\in\mathcal H}}\frac{\Vert R_m\Vert_1}{m}\ge\theta^{-2}.
$$

Pour chacun des deux signes, on a

$$
\liminf_{\substack{m\to\infty\\
m\in\mathcal H}}
\frac{n_\pm(R_m)\thinspace\Vert R_m\Vert_F^2}{m^2}\ge\frac{1}{4\theta^4}.
$$

La même borne vaut avec $`n_\pm(H_m)`$ à la place de $`n_\pm(R_m)`$. En particulier, si pour l'un des signes $`n_\pm(R_m)\|R_m\|_F^2=o(m^2)`$, alors $\theta$ est de Pisot. Il suffit que cette condition soit vérifiée aux tailles non singulières. Elle est automatique si l'un des deux indices reste borné.

**Preuve.** La série génératrice à coefficients entiers $`\sum_n a_nz^n`$ vaut $`\lambda/(1-\theta z)-\sum_n r_nz^n`$. La seconde série est holomorphe dans le disque unité, donc le pôle en $1/\theta$ est présent. Si $\theta$ est transcendant, la génératrice ne peut être une fraction rationnelle sur $\mathbb Q$. Le critère de Kronecker assure alors l'infinité de $\mathcal H$. Le théorème de Pisot–Vijayaraghavan donne la dernière conclusion de la proposition si l'on exclut la transcendance sous l'hypothèse $r_n\to0$. [Critère de Kronecker, théorème 1](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf#page=2) · [Théorème de Pisot–Vijayaraghavan pour les bases algébriques](https://doi.org/10.4153/CMB-2006-010-9)

Écrivons $v=(1,\theta,\ldots,\theta^{m-1})^\top$ et $`H_m=\lambda vv^\top-R_m`$. Soient $`\sigma_1(M)\ge\cdots\ge\sigma_m(M)`$ les valeurs singulières. Pour $`1\le j<m`$,

$$
\sigma_{j+1}(H_m)\le\sigma_j(R_m).
$$

En effet, l'espace engendré par les $m-j+1$ derniers vecteurs singuliers droits de $R_m$, intersecté avec $v^\perp$, a dimension au moins $m-j$. Sur cet espace $`H_m=-R_m`$ et l'inégalité suit du principe min-max. D'autre part $`\sigma_1(H_m)\le C\theta^{2m}`$, avec $C$ indépendant de $m$, puisque $`\|v\|^2=(\theta^{2m}-1)/(\theta^2-1)`$ et que $`\|R_m\|_F=O(m)`$. Pour $m\in\mathcal H$, l'intégralité et l'inégalité arithmético-géométrique donnent

$$
1\le |D_m|\le \sigma_1(H_m)
\left(\frac{\Vert R_m\Vert_1}{m-1}\right)^{m-1}.
$$

Cela donne la borne en norme trace après extraction de la racine d'ordre $m-1$.

Comme $r_n\to0$, on a $`\mathrm{tr}R_m=\sum_{i<m}r_{2i}=o(m)`$ et $`\|R_m\|_F=o(m)`$. Pour cette dernière estimation, les quelques anti-diagonales d'indice borné donnent une contribution bornée au carré de la norme et toutes les autres entrées sont uniformément petites. Si $P_m$ et $N_m$ sont les sommes des modules des valeurs propres de chaque signe, alors

$$
P_m+N_m=\Vert R_m\Vert_1,\qquad P_m-N_m=\mathrm{tr}R_m.
$$

Chacune des deux sommes a donc une limite inférieure, après division par $m$ le long de $\mathcal H$, d'au moins $1/(2\theta^2)$. Cauchy–Schwarz borne le carré de chacune par $`n_\pm(R_m)\|R_m\|_F^2`$. Une perturbation symétrique de rang un change chaque indice d'au plus une unité, en restreignant tout sous-espace défini à l'hyperplan $v^\perp$. Comme $`\|R_m\|_F^2/m^2\to0`$, l'échange des signes dû au passage de $R_m$ à $-R_m$ conserve les deux minorations annoncées pour $H_m$.

## Énergie dyadique

Pour $I_j=[2^j,2^{j+1})\cap\mathbb N$, posons

$$
B=\limsup_{j\to\infty}\sum_{n\in I_j}r_n^2.
$$

Si une orbite transcendante vérifie $B<\infty$, alors $B\ge1/(3\theta^4)$ et, pour chacun des deux signes,

$$
\liminf_{\substack{m\to\infty\\
m\in\mathcal H}}\frac{n_\pm(H_m)}{m}
\ge \frac{1}{12B\theta^4},\qquad
\liminf_{\substack{m\to\infty\\
m\in\mathcal H}}\frac{n_\pm(R_m)}{m}
\ge \frac{1}{12B\theta^4}.
$$

Le poids de $r_n^2$ dans $`\|R_m\|_F^2`$ est $w_m(n)=\max(0,\min(n+1,2m-1-n))$. Si $K$ est la puissance de deux telle que $K\le m<2K$, la somme des maxima de $w_m$ sur les blocs sous $K$ est au plus $2K$. Sur $[K,2K)$, le maximum est au plus $m$. Sur $[2K,4K)$, il est au plus $2m-2K$. La somme de ces trois bornes est $3m$. En écartant d'abord un préfixe fixe, dont la contribution après division par $m$ tend vers zéro, on obtient $`\limsup_m\|R_m\|_F^2/m\le3B`$. La borne sur $B$ suit alors de $`\|R_m\|_1^2\le m\|R_m\|_F^2`$. Les deux minorations d'inertie suivent de la proposition.

## Test à partir des seuls arrondis entiers

Pour $m\in\mathcal H$, choisissons une valeur propre $\mu_m$ de $H_m$ de module maximal. Parmi les autres valeurs propres, posons $p_m$ et $q_m$ égaux au nombre de valeurs propres positives et négatives, respectivement, et écrivons

$$
T_m=\mathrm{tr}H_m-\mu_m,\qquad
W_m=\mathrm{tr}(H_m^2)-\mu_m^2.
$$

Ces nombres se calculent à partir du polynôme caractéristique de la seule matrice entière $H_m$. La borne suivante est finie et exacte, sans fournir de valeur de $\theta$ au calcul. En notant $x_+=\max(x,0)$,

$$
\min(p_m,q_m)\thinspace W_m
\ge \frac14\left((m-1)\left(\frac{|D_m|}{|\mu_m|}\right)^{1/(m-1)}-|T_m|\right)_+^2.
$$

En effet, la somme des modules des valeurs propres restantes est minorée par leur moyenne géométrique multipliée par $m-1$. Leurs sommes positive et négative en module diffèrent de $T_m$. La plus petite des deux sommes est donc au moins le demi-excès indiqué dans la parenthèse, et Cauchy–Schwarz la majore par $`\sqrt{\min(p_m,q_m)W_m}`$ en utilisant le groupe de cardinal minimal.

Pour une orbite telle que $r_n\to0$, le signe de $\mu_m$ est finalement celui de $\lambda$. En effet, le quotient de Rayleigh dans la direction $v$ diffère de $`\lambda\|v\|^2`$ d'au plus $`\|R_m\|_{\mathrm{op}}`$, tandis que les valeurs propres du signe opposé ont module au plus $`\|R_m\|_{\mathrm{op}}`$. L'inégalité triangulaire pour la norme opérateur donne alors $`|\mu_m-\lambda\|v\|^2|\le\|R_m\|_{\mathrm{op}}`$. Par conséquent $T_m=o(m)$ et $|\mu_m|^{1/(m-1)}\to\theta^2$. Ainsi la condition $`\min(p_m,q_m)W_m=o(m^2)`$ aux tailles non singulières force la base d'une telle orbite à être de Pisot. De plus $`W_m=\sum_{j=2}^m\sigma_j(H_m)^2\le\|R_m\|_F^2`$ par la comparaison des valeurs singulières.

## Signes des déterminants principaux

Posons $D_0=1$. Si $`D_1,\ldots,D_m`$ sont non nuls, la règle de Jacobi compte $`n_-(H_m)`$ par les changements de signe consécutifs de $`(D_0,\ldots,D_m)`$. Elle compte $`n_+(H_m)`$ par les conservations de signe. Plus généralement, dans toute plage de tailles consécutives sans zéro, les incréments d'inertie se lisent par le signe de $`D_j/D_{j-1}`$. Cela vient de l'élimination symétrique et du complément de Schur scalaire quand $H_{j-1}$ est inversible. [Règle de Jacobi et extension de Frobenius, Gantmacher, *The Theory of Matrices*, vol. II, chap. X, §§9–10](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/gantmacher1.pdf#page=176)

Si tous les déterminants sont finalement non nuls et de signe finalement constant, l'indice négatif est borné. Si leurs signes alternent finalement, c'est l'indice positif qui est borné. Dans les deux cas, la proposition impose une base de Pisot. La formule de trace donne alors une récurrence linéaire pour la queue des $a_n$, d'où l'annulation finale des déterminants. Ces deux configurations sont donc impossibles pour une orbite à restes tendant vers zéro. Lorsque des tailles singulières s'intercalent, la règle de Jacobi s'applique seulement aux transitions entre tailles consécutives non singulières. Pour calculer l'inertie à partir de la liste complète des signes et des zéros, on peut employer la règle de Frobenius. [Kwapisz, formule (3)](https://doi.org/10.4153/CMB-2006-010-9) · [Frobenius, *Über das Trägheitsgesetz der quadratischen Formen*](https://doi.org/10.1515/crll.1895.114.187)

## Proportion simultanée des deux signes

On peut préciser la borne de proportion en appliquant Cauchy–Schwarz séparément à chaque moitié de la norme trace. Si $B<\infty$ et si $\theta$ est transcendant, toute valeur d'adhérence $h$ de $`n_+(R_m)/m`$ ou de $`n_-(R_m)/m`$ le long de $\mathcal H$ satisfait

$$
h(1-h)\ \ge\ \frac{1}{12B\theta^4}.
$$

En effet, quitte à extraire, soient $p,q$ les limites des deux proportions. Elles sont strictement positives d'après la première borne et $p+q\le1$. En écrivant l'énergie de Frobenius comme somme des deux énergies de signes opposés, on obtient

$$
3B\ge\liminf\frac{\Vert R_m\Vert_F^2}{m}
 \ge\frac{1}{4\theta^4}\left(\frac1p+\frac1q\right)
 \ge\frac{1}{4\theta^4p(1-p)}.
$$

L'argument est symétrique en $p,q$. Les valeurs d'adhérence de chaque proportion pour $H_m$ obéissent à la même contrainte par perturbation de rang un.

## Calcul sur deux germes

Le calcul donne les triplets $`(n_+,n_-,n_0)`$ du Hankel entier par élimination symétrique sans fractions. Un contrôle indépendant calcule le polynôme caractéristique par les traces de puissances et les identités de Newton. Comme ses racines sont réelles, les variations de signes du polynôme et de son transformé en $-X$ comptent les deux inerties après retrait des racines nulles. [Programme de calcul exact](../src/crible_inertie.py)

| Taille | $E(14,23)$ | $E(5,17)$ |
|---:|---:|---:|
| 8 | $(4,4,0)$ | $(2,0,6)$ |
| 16 | $(8,8,0)$ | $(2,0,14)$ |
| 32 | $(16,16,0)$ | $(2,0,30)$ |
| 64 | $(33,31,0)$ | $(2,0,62)$ |
| 128 | $(64,64,0)$ | $(2,0,126)$ |

Entre les tailles 1 et 128 incluses, $E(14,23)$ a trois tailles singulières, $9,11,12$, avec inerties $(4,4,1),(5,5,1),(5,6,1)$. Le rang et les signes sont exacts pour chaque taille calculée. L'hypothèse asymptotique $r_n\to0$ ne se déduit pas de ces données.

~~~sh
python3 -X utf8 -B src/crible_inertie.py --tailles 8 9 11 12 16 32 64 128 --verifier-jusqua 64
python3 -X utf8 -B src/crible_inertie.py --germe 14 23 --tailles $(seq 1 128) --verifier-jusqua 16
~~~
