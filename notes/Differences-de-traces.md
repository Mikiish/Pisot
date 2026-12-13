# Différences d'ordre supérieur dans le retour des traces

**Déduction sur papier.** Soient $\theta>1$ transcendant, $\lambda\ne0$ algébrique sur $\mathbb Q(\theta)$, $a_n\in\mathbb Z$ et $`r_n=\lambda\theta^n-a_n\to0`$. Les entiers $`m<M`$ sont deux tailles consécutives telles que $`\det(a_{i+j})_{0\le i,j<m}`$ et $`\det(a_{i+j})_{0\le i,j<M}`$ sont non nuls. Alors

$$
\boxed{\ \log M=o\negthinspace\left(\sqrt{m\log(2m)}\right).\ }
$$

Si, de plus, $|r_n|=O((\log(n+2))^{-a})$ pour un $a>0$, alors $\log M=O(\sqrt m)$. Les constantes concernent l'orbite et ses arrondis fixés. Ces bornes sont des restrictions sur la durée d'une récurrence exacte suivie par les arrondis. Elles sont compatibles avec une suite infinie de changements de récurrence.

## Une séparation uniforme pour quatre traces

Sur une suite de lacunes superpolynomiales, notons $\beta$ la racine dominante réciproque du préfixe, $d$ son degré et $\eta$ le multiplicateur correspondant. Ici $d\to\infty$. Pour une relation irréductible $F(\theta,\lambda)=0$, soit $A(X)\ne0$ son coefficient dominant en $Y$. Alors $\nu=A(\beta)\eta$ est un entier algébrique dont tous les conjugués sont uniformément bornés par une constante $B$. En effet la relation exacte $F(\beta,\eta)=0$ donne un polynôme unitaire en $\nu$ à coefficients dans $\mathbb Z[\beta]$, par multiplication par $A(\beta)^{\deg_Y F-1}$. Ses coefficients restent bornés dans tous les plongements. On dispose de $\nu\to u=A(\theta)\lambda\ne0$ et des approximations exponentielles du préfixe pour $\eta$ et $\beta$. La conjugaison $\beta\mapsto1/\beta$ donne un conjugué réel $\nu^-$, de module au plus $B$. [Données du préfixe](Spectre-des-restes.md#les-relations-algébriques-du-multiplicateur-et-la-fibre-au-point-réciproque)

Il existe une constante $\kappa>0$ telle que, pour tout $v\in[-B,B]$,

$$
\max_{0\le n\le3}\Vert u\theta^n+v\theta^{-n}\Vert_{\mathbb Z}\ \ge\ \kappa.
$$

Sinon, par compacité, les quatre valeurs $s_n=u\theta^n+v\theta^{-n}$ seraient entières pour un même $v$. Elles satisfont $`s_{n+2}+s_n=(\theta+\theta^{-1})s_{n+1}`$. Les valeurs $`s_1,s_2`$ ne s'annulent pas simultanément puisque $u\ne0$ et $\theta>1$. L'un des rangs $n=0,1$ impose alors $\theta+\theta^{-1}\in\mathbb Q$, incompatible avec la transcendance. Par continuité, pour $m$ assez grand, $\nu\beta^n+\nu^-\beta^{-n}$ reste à distance au moins $\kappa/2$ de $\mathbb Z$ pour au moins un des quatre rangs.

## Coût du retour selon la vitesse des restes

Posons $`\omega_R=\sup_{j\ge R}|r_j|`$. Sur une suite de lacunes superpolynomiales, pour tout $m$ assez grand et tout entier $R\ge R_0$, on a

$$
\log M\ \ll\ \log(2m)+\log(2R)+d+
\frac{d\log(2d)}{1+\log^+(1/\omega_R)}. \tag{1}
$$

Ici $R_0$ ne dépend que de l'orbite et le dernier quotient vaut zéro si $\omega_R=0$. Nous donnons les choix de paramètres pour distinguer la précision du retour sur le cercle et le coût de la combinaison entière.

Soit $h\ge1$, avec $h\le\lceil\log(2d)\rceil$. Choisissons-le aussi grand que possible sous $`2^h\|A\|_1\omega_R\le\kappa/16`$, où $`\|A\|_1`$ est la somme des modules de ses coefficients. Le choix $h=1$ convient dès que $R_0$ est assez grand. Alors $h$ est minoré par une constante fois $`\min\{\log(2d),1+\log^+(1/\omega_R)\}`$. Choisissons $\rho=(c/d)^{1/h}$ avec $`0<c<1`$ une petite constante de l'orbite. Pour les $d-2$ conjugués secondaires $\gamma$ de $\beta$, Dirichlet simultané, appliqué aux arguments de $(\gamma/|\gamma|)^R$, donne un entier

$$
R\le t\le R\lceil 8\pi/\rho\rceil^{d},\qquad
|(\gamma/|\gamma|)^t-1|\le \rho/4 \quad\text{pour tout }\gamma.
$$

C'est le principe des tiroirs dans des cubes de côté $1/\lceil8\pi/\rho\rceil$. D'autre part la réciprocité et le contrôle de Mahler donnent $|\log|\gamma||\le C m\log(2m)/M$. Si

$$
M>C_1\thinspace h\thinspace m^4 R\lceil8\pi/\rho\rceil^d, \tag{2}
$$

alors $|\gamma^t-1|\le\rho$ pour toutes ces racines et $`3+ht+\deg A<M/3`$ pour $m$ assez grand. Ici $\rho\ge c/d$ et $d\le m$. Si (2) échoue, son logarithme donne directement (1).

Écrivons $`S_n=\sum_{\gamma}\nu_\gamma\gamma^n`$ pour les seuls conjugués secondaires. Pour $n\le3$, la différence finie fournit

$$
\left|S_n+\sum_{j=1}^{h}(-1)^j\binom hj S_{n+jt}\right|
\le\sum_\gamma |\nu_\gamma\gamma^n|\thinspace|1-\gamma^t|^h\le C_2 Bc.
$$

Choisissons $c$ pour que ce dernier majorant soit $<\kappa/16$. Pour $k=n+jt$, $1\le j\le h$, la trace $\mathrm{Tr}(\nu\beta^k)$ et le nombre $`(A(S)a)_k`$ sont des entiers, où $S$ agit par décalage. Le terme $\nu\beta^k$ approche $u\theta^k$ à $O(e^{-c_\theta M})$ près uniformément pour $`k<M/3`$, et $`u\theta^k-(A(S)a)_k=(A(S)r)_k`$. Il en découle

$$
\Vert S_k\Vert_{\mathbb Z}
\le\Vert A\Vert_1\omega_R + C e^{-c_\theta M}+ B\beta^{-k}.
$$

Pour additionner le dernier terme avec les coefficients binomiaux, on peut imposer $t\ge R+\lceil C_3\log(2d)\rceil$ dès le départ, en remplaçant $R$ dans Dirichlet par $R+\lceil C_3\log(2d)\rceil$. Cela ne coûte que $O(\log(2m))$ dans le logarithme de (2), et assure $2^h B\beta^{-t}=o(1)$ uniformément. Le choix de $h$ assure alors $`\|S_n\|_{\mathbb Z}<\kappa/4`$ pour chacun des quatre rangs, car les coefficients binomiaux sont entiers. Comme $\nu\beta^n+\nu^-\beta^{-n}+S_n$ est entier, on contredit la séparation uniforme. En prenant le logarithme du seuil (2) avec ce remplacement, on trouve (1), puisque $\log(1/\rho)=\log(d/c)/h$.

## Conséquences indépendantes du degré

Avec $R=m$, la convergence $\omega_m\to0$ donne sur les suites superpolynomiales $\log M=o(d\log(2d))$. En effet $\log m=o(\log M)$ sur ces suites, donc le terme $O(\log m)$ de (1) s'absorbe. Le résultant cyclotomique donne indépendamment $\log M\ll\sqrt m+m/d$. Si $\log M$ atteignait $c_0\sqrt{m\log(2m)}$ sur une sous-suite pour une constante $c_0>0$, celle-ci serait superpolynomiale et la seconde borne imposerait $d=O(\sqrt{m/\log(2m)})$. La première serait alors contredite. [Construction du multiple cyclotomique](Separation-cyclotomique.md#un-multiple-cyclotomique-de-degré-au-plus-double)

Avec $\omega_R=O((\log(R+2))^{-a})$ et $R=\lceil e^d\rceil$, la borne (1) devient $\log M\ll_a\log(2m)+d$. Sur une suite superpolynomiale cela donne $\log M\ll_a d$. Si $d\le\sqrt m$, cette borne suffit. Si $d>\sqrt m$, on utilise $\log M\ll\sqrt m+m/d$. Ces deux déductions laissent ouverte l'existence d'une orbite transcendante, y compris pour $\lambda=1$.

## Remplacer les différences binomiales par deux sommes de même longueur

Le coût $2^h$ de la différence d'ordre $h$ peut être ramené à $2h$ si l'on choisit ses indices après observation des conjugués. Dans le même cas où $\lambda$ est algébrique sur $\mathbb Q(\theta)$, on obtient sur les lacunes superpolynomiales, pour $R\ge R_0$,

$$
\log M\ll \log(2m)+\log(2R)+d\log(2d)\thinspace\omega_R. \tag{3}
$$

L'adaptation porte sur les valeurs aux conjugués eux-mêmes et permet de se passer d'un retour uniforme sur un arc entier.

Reprenons la constante $\kappa$, la borne $B$ sur les résidus et les traces $S_n$ des paragraphes précédents. Prenons $T=R+\lceil C_0\log(2m)\rceil$, avec $C_0$ assez grand, et un entier $h$ comparable à $\min(d\log(2d),c/\omega_R)$ où $c>0$ est assez petit pour que $`2h\|A\|_1\omega_R<\kappa/16`$. Lorsque $\omega_R=0$, seule la première borne intervient. Soit

$$
L=\left\lceil 2h(C_1dh)^{3d/h}\right\rceil .
$$

Si $M\le C_2m^3 T L$, la majoration de $\log L$ donne immédiatement (3). Dans le cas contraire, toutes les puissances $\gamma^{jT}$, $0\le j\le L$, ont module entre $1/2$ et $2$, par contrôle radial. Parmi les $\binom{L}{h}$ polynômes $V$ à exactement $h$ coefficients $1$ et exposants dans $`\{0,\ldots,L-1\}`$, enregistrons chaque $V(\gamma^T)$ dans un quadrillage de maille $\kappa/(C_3(1+B)d)$. Ces nombres ont module $\le2h$. Ainsi le nombre de listes est au plus $(C_4dh)^{2d}$, inférieur à $\binom{L}{h}\ge(L/h)^h$ si $C_1$ est assez grand. Prenons la différence entre deux polynômes distincts ayant la même liste, divisons par sa plus petite puissance de $X$ et ajustons le signe pour obtenir $`H(X)=1+\sum_{j\ge1}e_j X^j`$. Alors $`e_j\in\{-1,0,1\}`$, $`\sum_j|e_j|\le2h`$ (en incluant $e_0$), et

$$
\left|\sum_\gamma\nu_\gamma\gamma^n H(\gamma^T)\right|<\kappa/16\qquad(0\le n\le3),
$$

si $C_3$ a été choisi assez grand. La division par un monôme amplifie d'un facteur au plus $2$ les différences de valeurs. Pour $k=n+jT$, $j\ge1$ dans le support, la distance de $S_k$ aux entiers est au plus $`\|A\|_1\omega_R+O(e^{-c_\theta M})+B\beta^{-T}`$. Comme $h\le d\log(2d)$, le choix de $T$ absorbe le dernier terme même après sommation sur tout le support. Le terme constant $1$ impose $`\|S_n\|_{\mathbb Z}<\kappa/4`$ aux quatre rangs, ce qui contredit la séparation des traces. Enfin $\log L=O(\log(2m)+d\log(2d)/h)$ donne (3).

En particulier, si $\omega_R=O((\log(R+2))^{-a})$ pour $a>0$, prendre $\log R$ de l'ordre de $(d\log(2d))^{1/(1+a)}$ donne

$$
\log M\ll_a\log(2m)+(d\log(2d))^{1/(1+a)}.
$$

La méthode à coefficients $0,\pm1$ se prolonge à un multiplicateur arbitraire en ajoutant des contraintes de moments pour les facteurs cyclotomiques. Cette application donne une minoration d'énergie pour toute orbite candidate. [Preuve du double logarithme](Energie-double-logarithme.md)
