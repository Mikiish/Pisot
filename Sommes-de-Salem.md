# Sommes partielles à une base de Salem

Soient $\theta$ un nombre de Salem, $`\chi\in\{-1,1\}`$, $x=\chi\theta$, et $\lambda\in K=\mathbb Q(\theta)$. On prend $y=\pi\lambda$ et $`S_N=\sum_{n=0}^{N-1}\sin(yx^n)`$. Les conjugués de $\theta$ sont $\theta,\theta^{-1}$ et $s\ge1$ paires $`\zeta_j,\bar\zeta_j`$ sur le cercle unité. Écrivons $\lambda_-$ et $\lambda_j$ pour les images de $\lambda$ par les plongements qui envoient $\theta$ sur $\theta^{-1}$ et $\zeta_j$.

La représentation par les conjugués et l'équidistribution des rotations associées sont classiques. Les conclusions ci-dessous sur les sommes partielles et leurs valeurs d'adhérence sont des déductions sur papier, sans vérification Lean. [Salem, *Algebraic Numbers and Fourier Analysis*, chap. III](https://cuhkfractal.github.io/assets/refs/Salem1963_AlgNumAndFourier.pdf) · [Akiyama et Tanigawa, *Salem numbers and uniform distribution modulo 1*, §2](https://math.tsukuba.ac.jp/~akiyama/papers/Salem8.pdf)

## Dérive et erreur bornée

Posons $`t_n=\mathrm{Tr}_{K/\mathbb Q}(\lambda\theta^n)`$. Choisissons $D\ge1$ avec $D\lambda$ entier algébrique. Les entiers $Dt_n$ obéissent à la récurrence du polynôme minimal de $\theta$. Son terme constant vaut $1$, donc la transformation des états modulo $2D$ est une permutation. Prenons $L$ pair et multiple de la période. Alors $`t_{n+L}\equiv t_n\bmod 2`$.

**Proposition.** On a $S_N=Nm+O(1)$, avec

$$
m=\left(\frac1L\sum_{r=0}^{L-1}\chi^r\sin(\pi t_r)\right)
       \prod_{j=1}^s J_0(2\pi|\lambda_j|),\qquad
J_0(u)=\frac1{2\pi}\int_0^{2\pi}\cos(u\cos v)\thinspace dv .
$$

**Preuve.** Écrivons $`\zeta_j=e^{i\alpha_j}`$, $`\alpha=(\alpha_1,\ldots,\alpha_s)`$ et $\mathbb T=\mathbb R/(2\pi\mathbb Z)$. La formule de trace et le caractère lipschitzien du sinus donnent

$$
\sin(yx^n)=F(n\bmod L,n\alpha)+O(\theta^{-n}),\qquad
F(r,u)=\chi^r\sin\negthinspace\left(\pi t_r-2\pi\sum_j\Re(\lambda_j e^{iu_j})\right).
$$

Sur $G=(\mathbb Z/L\mathbb Z)\times\mathbb T^s$, la moyenne de $F$ pour la mesure de Haar de masse $1$ vaut $m$. Cela résulte de l'intégration de l'exponentielle complexe variable par variable.

Pour la translation $U(r,u)=(r+1,u+\alpha)$, le caractère d'indice $(b,k)\in(\mathbb Z/L\mathbb Z)\times\mathbb Z^s$ a pour multiplicateur $`\beta=e^{2\pi ib/L}\prod_j\zeta_j^{k_j}`$. Seul le caractère constant donne $\beta=1$. En effet, un automorphisme du corps de décomposition qui envoie $\zeta_j$ sur $\theta$ envoie $\zeta_j^{-1}$ sur $\theta^{-1}$. Toutes les autres $\zeta_i$ choisies ont donc une image de module $1$. Appliquer cet automorphisme à une relation dont le produit est une racine de l'unité impose $\theta^{k_j}=1$ pour chaque $j$.

Si $\beta\ne1$, c'est une unité du corps de décomposition augmenté des racines $L$-ièmes de l'unité. Notons $d$ le degré de ce corps. L'entier $|N(1-\beta)|$ est au moins $1$ et chaque conjugué de $\beta$ a pour module au plus $`\theta^{\|k\|_1}`$. On obtient

$$
|1-\beta|\ \ge\ (1+\theta^{\Vert k\Vert_1})^{-(d-1)}.
$$

Or $F(r,u)$ est entière en les angles complexes, car chaque partie réelle s'écrit sur le tore $`(\lambda_j e^{iu_j}+\bar\lambda_j e^{-iu_j})/2`$. Par translation du contour dans chaque variable, $`|\widehat F(b,k)|\le C_Ae^{-A\|k\|_1}`$ pour tout $A>0$. Diviser les coefficients non constants par $\beta-1$ donne donc une fonction réelle analytique $g$ telle que $F-m=g\circ U-g$. La somme télescope et la queue des erreurs géométriques donne une constante réelle $C$ telle que

$$
S_N-Nm=C+g(N\bmod L,N\alpha)+O(\theta^{-N}).
$$

## Valeurs d'adhérence

Si $\lambda\ne0$, sur chaque classe $N\equiv r\bmod L$, les valeurs d'adhérence de $S_N-Nm$ forment le segment non dégénéré $C+[\min g(r,\cdot),\max g(r,\cdot)]$. En effet, les moyennes de chaque caractère non constant de la rotation de pas $L\alpha$ tendent vers zéro par la formule géométrique. Cela donne l'équidistribution sur le tore, qui est connexe.

Pour la non-dégénérescence, si $g(r,\cdot)$ était constante, la somme $\sum_{\ell=0}^{L-1}F(r+\ell,u+\ell\alpha)$ vaudrait identiquement $Lm$. Fixons tous les angles sauf le premier et posons $z=e^{iu_1}$. Après développement des sinus en exponentielles, cette somme est de la forme $`\sum_h A_h\exp(b_hz+c_h/z)`$, avec $A_h\ne0$. Les $2L$ coefficients $b_h$ sont les nombres $`\pm i\pi\lambda_1\zeta_1^\ell`$. Ils ont même module non nul et sont distincts puisque $\zeta_1$ est d'ordre infini. Une identité sur le cercle se prolongerait à $`\mathbb C^*`$. Sur le rayon $`z=R\bar b_h/|b_h|`$, le terme d'indice $h$ domine exponentiellement tous les autres lorsque $R\to\infty$. Cela exclut une somme constante.

## Deux comportements pour le même quartique

Prenons $P=X^4-4X^3+X^2-4X+1$ et sa plus grande racine $\theta$. En posant $t=X+X^{-1}$, l'équation devient $t^2-4t-1=0$. La valeur $2+\sqrt5$ donne $\theta,\theta^{-1}$ et $t_-=2-\sqrt5\in(-1/2,0)$ donne $\zeta,\bar\zeta$ sur le cercle. Le discriminant $(2+\sqrt5)^2-4$ a un conjugué négatif et ne peut donc être un carré dans $\mathbb Q(\sqrt5)$. Ainsi $P$ est irréductible et $\theta$ est de Salem.

- Pour $\lambda=1$, comme pour tout entier algébrique non nul de $K$, les $t_n$ sont entiers. La dérive vaut zéro. Les sommes sont bornées et admettent plusieurs valeurs d'adhérence pour les deux signes de $x$.
- Pour $\lambda=2/[(\theta-\chi)P'(\theta)]$, les différences $`t_{n+1}-\chi t_n=2\mathrm{Tr}(\theta^n/P'(\theta))`$ appartiennent à $2\mathbb Z$. En effet, la trace à droite avant multiplication par $2$ est le coefficient de $X^3$ du reste de $X^n$ modulo $P$, par interpolation de Lagrange. Les fractions simples de $1/P$ donnent $t_0=-2/P(\chi)$. Ainsi $\chi^n\sin(\pi t_n)=\sin(-2\pi/P(\chi))$. On a $P(1)=-5$ et $P(-1)=11$. Enfin $|\zeta-\chi|>\sqrt{3/2}$ et $|P'(\zeta)|=|\zeta^2-1|\sqrt{20}>\sqrt{60}$, donc $|\lambda_1|<1/4$. L'intégrande définissant $`J_0(2\pi|\lambda_1|)`$ est partout positif. La dérive est strictement positive pour $x=\theta$ et strictement négative pour $x=-\theta$, avec l'ordonnée indiquée pour chaque signe.
