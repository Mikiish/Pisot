# Congruences de Dold et valeurs des polynômes de colliers

Pour $n\ge1$, notons $\mu(n)$ la fonction de Möbius et $\tau(n)$ le nombre de diviseurs positifs de $n$. Le $n$-ième polynôme de colliers est

$$
M_n(X)=\frac1n\sum_{d\mid n}\mu(d)X^{n/d}.
$$

Une suite entière $`(t_n)_{n\ge1}`$ satisfait les congruences de Dold si $n$ divise $`\sum_{d\mid n}\mu(d)t_{n/d}`$ pour tout $n$. L'identité $`\sum_{d\mid n}dM_d(X)=X^n`$ découle de l'inversion de Möbius. [Hyde, *Cyclotomic factors of necklace polynomials*, §1](https://pages.vassar.edu/thyde/files/2023/08/Hyde-Cyclotomic-factors-of-necklace-polynomials.pdf) · [Puri et Ward, *Arithmetic and growth of periodic orbits*](https://cs.uwaterloo.ca/journals/JIS/VOL4/WARD/short.html)

## Un critère pour les nombres de Pisot et de Salem

**Proposition sur papier.** Pour tout réel $\theta>1$,

$$
\theta\ \text{est de Pisot ou de Salem}
\quad\Longleftrightarrow\quad
\sum_{n\ge1}\tau(n)\thinspace\Vert M_n(\theta)\Vert_{\mathbb Z}^2<\infty.
$$

**Sens direct.** Si $\theta$ est de Pisot ou de Salem, $`t_n=\mathrm{Tr}_{\mathbb Q(\theta)/\mathbb Q}(\theta^n)`$ est entier et $|t_n-\theta^n|\le [\mathbb Q(\theta):\mathbb Q]-1$. Les $t_n$ satisfont les congruences de Dold. En effet, pour la matrice compagnon entière $A$ du polynôme minimal, on a formellement

$$
\frac1{\det(I-zA)}=\exp\left(\sum_{n\ge1}\frac{t_n}{n}z^n\right)
=\prod_{n\ge1}(1-z^n)^{-b_n}.
$$

Tout élément de $1+z\mathbb Z[[z]]$ admet cet unique développement avec $b_n$ entiers. On supprime successivement le coefficient de degré $n$ par multiplication par $(1-z^n)^{b_n}$. Par dérivation logarithmique et inversion de Möbius, $`nb_n=\sum_{d\mid n}\mu(d)t_{n/d}`$. Il en résulte $`|M_n(\theta)-b_n|\le C\tau(n)/n`$. La série de la proposition converge puisque $\sum_n\tau(n)^3/n^2<\infty$. Cela suit par exemple du produit eulérien dont le facteur en $p$ est $\sum_{j\ge0}(j+1)^3p^{-2j}=1+O(p^{-2})$.

**Sens réciproque.** Choisissons $k_n$ entier le plus proche de $M_n(\theta)$ et posons $`\varepsilon_n=k_n-M_n(\theta)`$. Comme identité de germes à l'origine, l'inversion de Möbius donne

$$
F(z)=\prod_{n\ge1}(1-z^n)^{-k_n}
=\frac{\exp g(z)}{1-\theta z},\qquad
g(z)=\sum_{m\ge1} g_m z^m,\qquad g_m=\sum_{d\mid m}\frac{\varepsilon_{m/d}}{d}.
$$

Les coefficients de Taylor de $F$ sont entiers, chaque coefficient du produit ne faisant intervenir qu'un nombre fini de facteurs. L'identité s'obtient en prenant le logarithme formel à terme constant nul et définit un germe analytique puisque les $M_n(\theta)$ ont croissance au plus exponentielle. Cauchy–Schwarz puis $\tau(kd)\le\tau(k)\tau(d)$ donnent

$$
\sum_{m\ge1}|g_m|^2
\le\sum_{m\ge1}\tau(m)\sum_{d\mid m}\frac{|\varepsilon_{m/d}|^2}{d^2}
\le \left(\sum_{d\ge1}\frac{\tau(d)}{d^2}\right)
\sum_{k\ge1}\tau(k)|\varepsilon_k|^2<\infty.
$$

Ainsi $g\in H^2$ dans le disque unité. Les moyennes circulaires de $\log^+|\exp g|$ sont uniformément bornées par la norme $H^2$ de $g$. Par conséquent $\exp g$ est à caractéristique bornée et $F$ est méromorphe à caractéristique bornée dans le disque. Le théorème publié de Cantor rend $F$ rationnelle. Son unique pôle dans le disque est $1/\theta$, car $\exp g$ y est holomorphe et ne s'annule en aucun point. [Cantor, *Power series with integral coefficients*, théorème 1 et caractérisation en introduction](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf)

Vérifions la conséquence arithmétique de cette rationalité. Soit $u$ la suite des coefficients entiers de $F$, et soit $V$ le $\mathbb Q$-espace engendré par les décalés $S^j u$. Il est de dimension finie $h$, car la rationalité donne un rang de Hankel fini sur $\mathbb C$, et les rangs des sous-matrices à coefficients rationnels sont les mêmes sur $\mathbb Q$. On peut choisir $h$ coordonnées qui donnent une injection $V\to\mathbb Q^h$. Le sous-groupe $V\cap\mathbb Z^{\mathbb N}$ s'injecte alors dans $\mathbb Z^h$, est libre de type fini, engendre $V$ et est stable par $S$. Le polynôme caractéristique de $S$ dans une base de ce groupe est donc unitaire et entier. Il annule la suite $u$. Il s'ensuit que $F\in\mathbb Q(z)$ et que les inverses de ses pôles sont des entiers algébriques. En particulier $\theta$ est entier algébrique, et chaque conjugué de $1/\theta$ est encore un pôle de $F$ car le dénominateur réduit est rationnel. L'unicité du pôle de module $<1$ impose à tous les conjugués de $\theta$ autres que $\theta$ un module $\le1$. S'ils sont tous de module $<1$, $\theta$ est de Pisot. Sinon un conjugué sur le cercle et son conjugué complexe sont inverses l'un de l'autre. Le polynôme minimal et son réciproque ont alors une racine commune, donc sont proportionnels. L'unique conjugué intérieur est $1/\theta$, et $\theta$ est de Salem.

## Test à partir des seuls arrondis d'une orbite

Soient $\lambda\ne0$ et $a_n\in\mathbb Z$ avec $`r_n=\lambda\theta^n-a_n\to0`$. Définissons $c_n$ comme un entier le plus proche de $`a_{2n}/a_n`$ pour $n\ge1$ tel que $a_n\ne0$. On peut choisir arbitrairement $c_n$ aux autres indices, qui sont en nombre fini. Posons

$$
D_n=\mathrm{dist}\negthinspace\left(\sum_{d\mid n}\mu(d)c_{n/d},\thinspace n\mathbb Z\right).
$$

**Corollaire sur papier.** Sous ces hypothèses,

$$
\theta\text{ est de Pisot}\quad\Longleftrightarrow\quad
\sum_{n\ge1}\tau(n)\frac{D_n^2}{n^2}<\infty.
$$

En effet,

$$
\frac{a_{2n}}{a_n}-\theta^n=\frac{\theta^n r_n-r_{2n}}{a_n}\longrightarrow0.
$$

Ainsi $|c_n-\theta^n|$ est borné. La distance à $\mathbb Z$ est $1$-lipschitzienne, d'où $`|D_n/n-\|M_n(\theta)\|_{\mathbb Z}|\le C\tau(n)/n`$. Cette erreur est de carré sommable avec le poids $\tau(n)$. Le critère précédent s'applique. Sous l'hypothèse $r_n\to0$, le théorème publié de Pisot pour une base algébrique exclut le cas de Salem. [Kwapisz, *A dynamical proof of Pisot's theorem*, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

Pour une orbite candidate avec $\theta$ transcendant, la série à termes positifs des défauts ci-dessus doit donc diverger. Prouver sa convergence à partir de la seule hypothèse $r_n\to0$ résoudrait le problème de Pisot–Vijayaraghavan. Pour la série de sinus, il suffirait de la déduire de la convergence signée à l'ordonnée étudiée. Ces implications restent à établir. Les propositions de cette note reposent sur des preuves sur papier.

## Degrés auxiliaires des récurrences lorsque le multiplicateur est rationnel

**Déduction sur papier.** Soient $\theta>1$ transcendant, $\lambda\in\mathbb Q^\times$, $a_n\in\mathbb Z$ et $`r_n=\lambda\theta^n-a_n`$ borné. Considérons toute suite de paires $`m<M`$ de tailles consécutives à déterminant de Hankel non nul telle que $m\to\infty$ et $M/(m\log m)\to\infty$. Pour chaque paire assez grande, écrivons $Q_m$ pour le polynôme unitaire de la récurrence exacte d'ordre $m$, $\beta_m$ pour sa racine dominante et $P_m$ pour le polynôme minimal de $\beta_m$. Alors

$$
\deg(Q_m/P_m)=m-[\mathbb Q(\beta_m):\mathbb Q]\longrightarrow\infty.
$$

Ainsi le nombre de degrés qui complètent le polynôme minimal dans la récurrence doit croître. Un facteur cyclotomique répété contribue avec sa multiplicité. L'assertion vaut encore si, pour un polynôme $A\in\mathbb Z[X]$ et des entiers $p\ne0$, $h\ge0$, on a $\lambda A(\theta)=p\theta^h$. Pour $\lambda=p/q$, il suffit de prendre $A=q$ et $h=0$.

**Preuve.** Sur ces lacunes, $Q_m\in\mathbb Z[X]$, $\beta_m$ est simple, $\beta_m\to\theta$ et $`\mathcal M(Q_m)/\beta_m\to1`$, où $\mathcal M$ est la mesure de Mahler multiplicative. Notons $a^{(m)}$ le prolongement par $Q_m$ des $m$ premiers termes entiers. Ses termes coïncident avec $a_n$ jusqu'à l'indice $m+M-2$. Le coefficient de $\beta_m^n$ dans ce prolongement est $\lambda_m$ et le verrouillage de la relation algébrique sur les longues lacunes donne exactement $`A(\beta_m)\lambda_m=p\beta_m^h`$. [Approximants de Padé et multiplicateur](Spectre-des-restes.md#polynôme-unitaire-entier-et-mesure-de-mahler-sur-une-longue-lacune)

Si le degré auxiliaire ne tendait pas vers l'infini, on pourrait retenir une sous-suite où $`R_m=Q_m/P_m`$ a degré au plus $D$. Comme $`\mathcal M(R_m)\le\mathcal M(Q_m)/\beta_m\to1`$, les $R_m$ appartiennent à un ensemble fini de polynômes unitaires entiers (leurs coefficients sont bornés en fonction de $D$). Sur une sous-suite, $R_m$ est donc un polynôme fixe $R$ de mesure $1$. Le théorème de Kronecker le factorise en une puissance $X^e$ et des puissances de polynômes cyclotomiques. Le cas $R=1$ est inclus avec $e=0$. Écrivons $S$ pour le décalage sur les suites. La suite entière

$$
d_n^{(m)}=(A(S)a^{(m)})_n-p\mathrm{Tr}_{\mathbb Q(\beta_m)/\mathbb Q}(\beta_m^{n+h})
$$

est annulée par $R$. En effet, pour la racine simple $\beta_m$, le coefficient dans la première suite est $`A(\beta_m)\lambda_m`$. Pour chaque racine conjuguée, on obtient par conjugaison le même coefficient que dans la trace correspondante. Les composantes restantes sont toutes annulées par $R$.

Prenons un entier $K\ge e+h+1$, multiple de tous les ordres cyclotomiques présents, et $D_0=\max(1,\deg R)$. Pour chaque $m$ retenu et tout $j\ge1$, $`d^{(m)}_{Kj-h}`$ est un polynôme en $j$ de degré $`<D_0`$. En effet les termes de la partie annulée par $X^e$ ont disparu et chacune des autres composantes est une racine de l'unité élevée à l'indice, multipliée par un polynôme de degré strictement inférieur à sa multiplicité. Après passage à cette progression, les racines de l'unité donnent des constantes. Le polynôme en $j$ peut varier avec $m$.

Choisissons des entiers $`c_1,\ldots,c_{D_0+1}`$ non tous nuls avec $`\sum_{\ell=1}^{D_0+1}c_\ell\ell^t=0`$ pour $`0\le t<D_0`$, par exemple les coefficients de la différence finie d'ordre $D_0$ aux points $1,\ldots,D_0+1$. Alors pour $n\ge1$ la suite entière fixe

$$
t_n=\sum_{\ell=1}^{D_0+1}c_\ell (A(S)a)_{K\ell n-h}
$$

coïncide, sur tout préfixe fixé et pour toute lacune retenue assez grande, avec $`p\sum_\ell c_\ell\mathrm{Tr}((\beta_m^{K\ell})^n)`$. En effet $K,\ell,h$ et $\deg A$ sont fixes, et la somme des termes $`d^{(m)}_{K\ell n-h}`$ est nulle. Chaque suite de traces vérifie les congruences de Dold, d'après l'identité du déterminant en début de note (on peut prendre la matrice entière de multiplication par $\beta_m^{K\ell}$ dans $\mathbb Z[\beta_m]$). La congruence d'un rang donné ne fait intervenir que ses diviseurs. Le passage aux préfixes montre donc que $t$ vérifie toutes ces congruences.

Enfin $`t_n=p\sum_\ell c_\ell\theta^{K\ell n}+O(1)`$ puisque les restes sont bornés. Le germe $`E(z)=\exp(\sum_{n\ge1} t_nz^n/n)`$ est à coefficients de Taylor entiers par les congruences de Dold. Comme dans la première preuve de cette note, il se prolonge en une fonction méromorphe à caractéristique bornée dans le disque, de la forme

$$
E(z)=\prod_\ell(1-\theta^{K\ell}z)^{-pc_\ell}\exp(g(z)),\qquad g\in H^2.
$$

Les points $\theta^{-K\ell}$ sont distincts et $\exp(g)$ n'y est jamais nulle. Le théorème de Cantor rend $E$ rationnelle sur $\mathbb Q$, alors qu'elle possède un zéro ou un pôle transcendant pour chaque $c_\ell\ne0$. Ceci conclut. Tous les tests de congruence commencent à $n=1$ et le choix de $K$ évite les premiers termes du prolongement, même en présence du facteur $X^e$. [Cantor, théorème 1](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf)
