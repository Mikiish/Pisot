# Combien de restes consécutifs une base de Salem peut-elle rendre arbitrairement petits ?

Soit \(\theta\) un nombre de Salem de degré \(d=2r+2\), avec \(r\ge1\). Posons
\[
 A_\theta(\rho)=\{\mu\in\mathbb R:\sup_{n\ge0}\|\mu\theta^n\|_{\mathbb Z}\le\rho\},
 \qquad D_k(N,\mu)=\max_{0\le j<k}\|\mu\theta^{N+j}\|_{\mathbb Z}.
\]

**Résultat sur papier.** Il existe \(\rho_\theta>0\) tel que, pour \(0<\rho<\rho_\theta\),

1. chaque \(\mu\ne0\) de \(A_\theta(\rho)\) satisfait \(\inf_{N\ge0}D_{r+1}(N,\mu)>0\) ;
2. on peut choisir un même \(\mu\ne0\) de \(A_\theta(\rho)\) tel que \(\liminf_{N\to\infty}D_r(N,\mu)=0\). Pour chaque \(\varepsilon>0\) assez petit, les blocs avec \(D_r(N,\mu)<\varepsilon\) ont une densité inférieure \(\gg_{\theta,\mu}\varepsilon^r\). Chacun des \(2^r\) motifs de signes des sinus à l'ordonnée \(\pi\mu\) admet ce même minorant, pour \(x=\theta\) comme pour \(x=-\theta\), parmi les blocs aussi petits.

La longueur critique est donc \(d/2\) quand le plancher doit valoir pour chaque multiplicateur et peut dépendre de lui. Le résultat concerne de vraies orbites sur tout le demi-axe. Une base transcendante n'a pas les plongements algébriques utilisés ci-dessous.

## Traces et phases

Notons \(P\) le polynôme minimal de \(\theta\), \(K=\mathbb Q(\theta)\), \(O=\mathbb Z[\theta]\), \(\theta^*=\theta^{-1}\), et \(\zeta_i,\bar\zeta_i\) les \(r\) paires unitaires. L'involution \(*\) de \(K\) est la conjugaison complexe aux places unitaires. Posons \(t_0=\theta+\theta^{-1}\), \(t_i=\zeta_i+\bar\zeta_i\), \(g=r+1\), \(V(T)=\prod_{i=0}^r(T-t_i)\) et \(U(X)=\prod_{i=1}^r(X-\zeta_i)(X-\bar\zeta_i)\). Ainsi \(P(X)=X^g V(X+X^{-1})\) et \(F=\mathbb Q(t_0)\) est totalement réel de degré \(g\).

Si \(\rho<\min(1/2,1/\|P\|_1)\) et \(\mu\in A_\theta(\rho)\), ses arrondis vérifient la récurrence de \(P\) dès le premier rang. En particulier \(\mu\in O^\vee=P'(\theta)^{-1}O\) et ces entiers sont \(a_n=\operatorname{Tr}_{K/\mathbb Q}(\mu\theta^n)\). Avec \(\mu_i\) le plongement de \(\mu\) en \(\zeta_i\), on obtient
\[
 a_n-\mu\theta^n=\mu^*\theta^{-n}+2\Re\sum_{i=1}^r\mu_i\zeta_i^n,
 \qquad |\mu^*|+\max_i|\mu_i|\ll_\theta \rho .
\]
La seconde borne résulte du Vandermonde des \(2r+1\) places non principales aux \(2r+1\) premiers rangs. Les rotations \((\zeta_i^n)_i\) sont équidistribuées sur \(\mathbb T^r\), aussi en restriction à toute progression arithmétique. En effet, dans une relation multiplicative égale à une racine de l'unité, on envoie tour à tour \(\zeta_i\) sur \(\theta\) par automorphisme. Les autres facteurs restent unitaires et le module impose l'annulation de chaque exposant. L'indépendance des arguments et la représentation scalaire par cosinus sont publiées. [Traces dès le premier rang dans le projet](Espacement-des-multiplicateurs-persistants.md) · [Akiyama et Tanigawa, §2 et lemme 1](https://publi.math.unideb.hu/paper/940/download/10_5486_PMD_2004_2888.pdf#page=3) · [Zaïmi, lemme 3 et application aux multiplicateurs](https://publi.math.unideb.hu/paper/1669/download/10_5486_PMD_2012_5098.pdf#page=5)

## Un test pour un multiplicateur donné

Pour \(1\le k<2r\), il existe une sous-suite sur laquelle \(D_k(N,\mu)\to0\) si et seulement s'il existe un polynôme réel \(W\) de degré au plus \(2r-k-1\), positif ou nul sur \([-2,2]\), tel que
\[
 W(t_i)=|\mu_i U'(\zeta_i)|^2\qquad (1\le i\le r). \tag{1}
\]
Pour \(k=r\), on teste simplement le signe du polynôme d'interpolation de degré \(<r\). Pour \(k=2r\), le Vandermonde carré est inversible et exclut une telle sous-suite pour \(\mu\ne0\).

En effet, la compacité et la densité des phases ramènent la question à l'existence de \(c_i\) de modules \(|\mu_i|\) tels que \(2\Re\sum_i c_i\zeta_i^j=0\) pour \(0\le j<k\). Le noyau réel de ces \(k\) moments est exactement
\[
 c_i=\frac{A(\zeta_i)}{U'(\zeta_i)},\qquad A\in\mathbb R[X],\quad \deg A\le2r-k-1 . \tag{2}
\]
Pour le voir, le coefficient dominant de l'interpolant de \(X^jA(X)\) sur les \(2r\) zéros de \(U\) est nul dès que \(\deg(X^jA)<2r-1\). La formule de Lagrange exprime ce coefficient par les moments ci-dessus. L'injectivité en \(A\) et le rang \(k\) du Vandermonde donnent la réciproque. Sur le cercle unité, \(|A(z)|^2\) est un polynôme en \(z+z^{-1}\), de degré au plus \(\deg A\), positif ou nul sur \([-2,2]\). Inversement, le théorème de Fejér–Riesz à coefficients réels donne un tel \(A\) pour tout \(W\) de (1). [Fejér–Riesz, version réelle](https://www.math.stonybrook.edu/~aknapp/download/a2-1-realanal-coverandinside.pdf#page=534)

## Le plancher à \(r+1\) termes

Pour \(\mu\ne0\) dans \(O^\vee\), posons
\[
 u=(\mu\mu^*)(4-t_0^2)V'(t_0)\in F,\qquad
 S_0=\sum_{i=1}^r\frac{u_i}{t_i-t_0}\in F,
 \qquad R=\max_{i\ge1}|\mu_i|,\quad T=|\mu\mu^*|.
\]
Ici \(u_i\) est le conjugué de \(u\) en \(t_i\), avec \(u_0=u\). Les conjugués de \(S_0\) sont \(S_j=\sum_{i\ne j}u_i/(t_i-t_j)\). Cela résulte de l'invariance de la somme par le stabilisateur de \(t_0\) dans le corps normal. Les dénominateurs de \(u\) et de \(S_0\) sont bornés par un entier dépendant de \(\theta\) seul. En effet un entier fixe envoie \(O^\vee\) dans les entiers algébriques, et il n'y a qu'un nombre fini d'inverses \(1/(t_i-t_j)\) à traiter.

Le dénominateur peut aussi être rendu explicite. Pour \(\beta=P'(\theta)\mu\), les éléments de \(O\) s'écrivent dans \(\mathbb Z[t_0]+\theta\mathbb Z[t_0]\) par \(\theta^2=t_0\theta-1\). L'unicité sur \(F\) et l'invariance de \(\beta\beta^*\) donnent \(\beta\beta^*=B(t_0)\), avec \(B\in\mathbb Z[T]\) réduit modulo \(V\). On a \(P'(\theta)P'(\theta)^*=(4-t_0^2)V'(t_0)^2\) et donc \(u=B(t_0)/V'(t_0)\). Le terme constant du développement de \(B/V=\sum_i u_i/(T-t_i)\) au pôle \(t_0\), changé de signe, donne
\[
 S_0=\frac{B(t_0)V''(t_0)-2B'(t_0)V'(t_0)}{2V'(t_0)^2}.
\]
Ainsi \(|\operatorname{N}u|\ge1/|\operatorname{disc}V|\), et \(|\operatorname{N}S_0|\ge1/(2^g|\operatorname{disc}V|^2)\) lorsque \(S_0\ne0\).

L'identité
\[
 |U'(\zeta_i)|^2=\frac{(4-t_i^2)V'(t_i)^2}{(t_i-t_0)^2}
\]
vient de \(P(X)=X^g V(X+X^{-1})\) et de \((\zeta_i-\theta)(\zeta_i-\theta^{-1})=\zeta_i(t_i-t_0)\). Le coefficient de degré \(r-1\) de l'interpolant des valeurs \(|\mu_iU'(\zeta_i)|^2\) sur \(t_1,\ldots,t_r\) est donc \(S_0\). Par (2), ce coefficient s'annule pour les modules de tout vecteur du noyau à \(r+1\) moments. Pour \(r=1\), ce noyau est nul, et l'affirmation vaut aussi.

Si \(S_0=0\), tous les \(S_j\) sont nuls. Dans l'équation \(S_1=0\), le coefficient de \(u_0\) est non nul et les autres \(u_i\) vérifient \(|u_i|\ll_\theta R^2\). On obtient \(|u_0|\ll_\theta R^2\), puis \(|\operatorname{N}_{F/\mathbb Q}u|\ll_\theta R^{2g}\). Or \(u\ne0\) et son dénominateur est borné. Ceci est impossible pour \(R\) assez petit, en particulier dès que \(\rho<\rho_\theta\). Si \(S_0\ne0\), sa norme et les bornes \(|S_j|\ll_\theta T+R^2\) pour \(j\ne0\) donnent
\[
 |S_0|\gg_\theta (T+R^2)^{-r}. \tag{3}
\]
À chaque \(N\), projetons le vecteur \(c_i=\mu_i\zeta_i^N\) orthogonalement sur le noyau réel des \(r+1\) moments. Sa distance au noyau est \(\ll_\theta D_{r+1}(N,\mu)+O_\theta(|\mu^*|\theta^{-N})\), par l'inverse sur l'orthogonal du noyau et la formule de trace. Le vecteur et son projeté ont norme \(\ll_\theta R\). La différence de leurs modules au carré, puis de leurs coefficients d'interpolation dominants, est majorée par cette distance fois \(O_\theta(R)\). Le coefficient du projeté est nul. Ainsi
\[
 D_{r+1}(N,\mu)\ \ge\
 \frac{c_\theta}{R(T+R^2)^r}-C_\theta|\mu^*|\theta^{-N}. \tag{4}
\]
Les quantités \(R,T\) sont invariantes quand on multiplie \(\mu\) par une puissance de \(\theta\). Le membre de droite est positif à partir d'un certain rang. Aux rangs restants, \(D_{r+1}(N,\mu)>0\) puisque deux puissances consécutives non nulles et entières auraient un quotient rationnel. Cela établit la première assertion.

## Des blocs de \(r\) restes avec chaque motif de signes

Dans (2) avec \(k=r\), la carte \(A\mapsto (|A(\zeta_i)|^2)_{i=1}^r\), de \(\mathbb R[X]_{<r}\) vers \(\mathbb R^r\), a en \(A=1\) pour différentielle \(B\mapsto(2\Re B(\zeta_i))_i\). Elle est inversible puisque les \(\Re\zeta_i^j\), \(0\le j<r\), sont les valeurs des polynômes de Chebyshev \(T_j(t_i/2)\) de degrés successifs. Les valeurs réalisables contiennent donc tout un voisinage de \((1,\ldots,1)\) où l'on peut garder la différentielle inversible.

La projection de \(O^\vee\) sur le plongement stable et les \(r\) plongements complexes est dense dans \(\mathbb R\times\mathbb C^r\). Un caractère qui s'annulerait sur cette projection donnerait, en lui adjoignant une coordonnée physique nulle, un vecteur du réseau dual pour l'accouplement de trace. Il proviendrait d'un élément de \(O\) de plongement physique nul, donc de zéro. Le critère des caractères d'un sous-groupe fermé de l'espace euclidien donne la densité. Choisissons ainsi \(\mu\) avec \(|\mu_i U'(\zeta_i)|\) tous proches d'un même \(\tau>0\) en erreur relative, et \(|\mu^*|\) petit. On peut rendre \(|\mu^*|+2\sum_i|\mu_i|<\rho\). La trace assure alors que \(\mu\in A_\theta(\rho)\). En multipliant le polynôme issu du voisinage précédent par \(\tau\), on réalise exactement les modules voulus dans (2).

Pour ce choix, l'application des phases aux \(r\) moments a une différentielle inversible en la phase où les moments s'annulent. En effet, dans \(\mathbb C^r\) comme espace réel, le noyau de la différentielle des modules carrés est l'espace tangent du tore des phases, tous les modules étant non nuls. La différentielle des modules est inversible sur le noyau des moments d'après le choix de \(A\). Ces deux sous-espaces de dimension \(r\) sont donc supplémentaires. Le théorème d'inversion locale et l'équidistribution donnent une densité inférieure \(\gg_{\theta,\mu}\varepsilon^r\) pour tout orthant, en prescrivant les modules des moments entre \(\varepsilon/4\) et \(\varepsilon/2\). Le terme stable finit par être \(<\varepsilon/8\), ce qui conserve les signes et le seuil demandé. Enfin \(a_n\bmod2\) est périodique dès \(n=0\), car la récurrence de \(P\) est inversible modulo \(2\). Sur une classe fixée modulo cette période et \(2\), les changements de signes venant de \(a_n\) et de \(x=-\theta\) sont donc prescrits, et l'équidistribution des phases subsiste. Cela prouve l'assertion sur les sinus à l'ordonnée initiale.

## Un témoin exact de degré six

Prenons \(V(T)=T^3-4T-1\) et \(P(X)=X^6-X^4-X^3-X^2+1\). Le cubique est irréductible par le test des racines rationnelles. Il a deux racines dans \(]-2,2[\) et une racine \(t_0>2\), par changement de signe sur \(]-2,-1[\), \(]-1,0[\) et \(]2,3[\). Dans le corps totalement réel \(\mathbb Q(t_0)\), \(t_0^2-4\) ne peut être un carré puisque deux de ses conjugués sont négatifs. Ainsi la grande racine réelle \(\theta\) de \(X^2-t_0X+1\) est de Salem de degré six. Le choix
\[
 C(T)=609+2724T+1288T^2,\qquad
 \mu=\frac{\theta^{42}C(t_0)}{P'(\theta)}
\]
appartient à \(O^\vee\). Le calcul par intervalles rationnels certifie
\[
 |\mu^*|+2\sum_{i=1}^2|\mu_i|<0{,}008765,\qquad
 W(-2)>3{,}3265\cdot10^{-6},\qquad W(2)>3{,}5254\cdot10^{-5}.
\]
Ici \(W\) est l'interpolant affine de (1) aux deux points \(t_1,t_2\). Les deux valeurs de bord donnent sa stricte positivité sur tout \([-2,2]\). Ainsi le même \(\mu\) reste à distance \(<1/100\) des entiers à tout rang et possède des paires consécutives de restes simultanément arbitrairement petits. Le passage aux rangs arbitrairement tardifs utilise la preuve de (1).

Pour ce témoin, on certifie également le plancher explicite
\[
                      D_3(n,\mu)>3/10000\qquad(n\ge0).
\]
En effet, écrivons \(\zeta_i=e^{i\phi_i}\) avec \(0<\phi_i<\pi\), \(c_i=\mu_i\zeta_i^n\), \(b_j=2\Re\sum_i c_i\zeta_i^j\) et \(Z=\max_{0\le j\le2}|b_j|\). En appliquant \(X^2-t_{3-i}X+1\) à la suite \(b_j\), on obtient \(|\Re(c_i\zeta_i)|\le (2+|t_{3-i}|)Z/(2|t_1-t_2|)\). De plus \(b_2-b_0=-4\sum_i\sin\phi_i\,\Im(c_i\zeta_i)\). L'inégalité \(\big||z|-|\Im z|\big|\le|\Re z|\) donne
\[
 Z\ge
 \frac{ \big||\mu_1|\sin\phi_1-|\mu_2|\sin\phi_2\big| }
 {1/2+\displaystyle\sum_{i=1}^{2}\frac{\sin\phi_i(2+|t_{3-i}|)}{2|t_1-t_2|}} .
\]
Le quotient est au moins \(327062182/10^{12}\). Après soustraction de \(|\mu^*|\theta^{-n}\), il reste au moins \(304131872/10^{12}\) pour \(n\ge14\). Pour \(0\le n<14\), le minimum des quatorze maxima est compris entre \(1696469131/10^{12}\) et \(1696469132/10^{12}\). Les traces initiales sont des entiers exacts et l'encadrement du terme principal est rationnel. Ainsi les paires arbitrairement petites et le plancher sur chaque triplet portent sur la même ordonnée, sans valeur non explicitée de \(\rho_\theta\). [Certificat rationnel reproductible](certifier_fenetres_salem.py)

~~~powershell
python -B -X utf8 certifier_fenetres_salem.py
~~~

Ces petits blocs apparaissent le long d'une orbite dont le terme général de la série de sinus fait aussi des excursions arbitrairement tardives. Pour les petits multiplicateurs au sens de \(A_\theta(\rho_\theta)\), (4) donne en outre un plancher sur chaque bloc de \(r+1\) termes. Pour appliquer un crible analogue aux bases transcendantes, il reste à établir un plancher sur chaque germe pertinent par des moyens qui n'utilisent pas la trace algébrique.
