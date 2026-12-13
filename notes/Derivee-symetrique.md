# La série signée comme dérivée symétrique

Soient $b=|x|>1$, $\chi=\mathrm{sgn}x$ et $s_n=\chi^n\sin(b^ny)$. Introduisons la fonction continue bornée

$$
W(t)=\sum_{n\ge0}\chi^n b^{-n}\cos(b^nt),\qquad
G_y(h)=\frac{W(y+h)-W(y-h)}2,\qquad V_y(h)=G_y(h)/h.
$$

Les propositions ci-dessous sont des déductions sur papier. Le filtrage d'une fréquence isolée par une fonction de Schwartz est utilisé par Johnsen pour la dérivabilité ordinaire des fonctions lacunaires. Ici la dérivée étudiée est symétrique. Par exemple, en $y=0$ le quotient $V_y$ est identiquement nul. [Johnsen, *J. Fourier Anal. Appl.* 16 (2010), §2](https://people.math.aau.dk/~jjohnsen/Articles/WEBfiler/nowhere.pdf)

## Convergence dans l'ordre naturel

**Proposition.** La série $`\sum_n s_n`$ converge si et seulement si $W$ a une dérivée symétrique finie en $y$. Celle-ci vaut $`-\sum_n s_n`$.

Écrivons $\mathrm{sinc}t=\sin(t)/t$, avec $\mathrm{sinc}0=1$. L'identité de différence des cosinus donne $`V_y(h)=-\sum_n s_n\mathrm{sinc}(b^nh)`$, série absolument convergente pour chaque $h\ne0$. Si $`b^{-N-1}<h\le b^{-N}`$, alors

$$
\left|V_y(h)+\sum_{n=0}^N s_n\right|
\le C_b\left(\sum_{n\le N}|s_n|b^{-2(N-n)}
                 +\sum_{n>N}|s_n|b^{-(n-N)}\right).
$$

Le membre de droite tend vers zéro dès que $s_n\to0$, par sommabilité des deux poids géométriques. Cela prouve un sens de l'équivalence et ramène l'autre à l'annulation du terme général.

Pour cette dernière étape, choisissons un noyau de Schwartz réel impair $K$ dont la transformée sinus $`\int_{\mathbb R}K(u)\sin(\xi u)\,du`$ vaut $1$ en $\xi=1$ et a son support, pour $\xi>0$, strictement à l'intérieur de $(b^{-1/2},b^{1/2})$. On le construit par transformation de Fourier inverse d'une bosse lisse et de sa réflexion impaire, avec la normalisation indiquée. Le trou spectral près de $0$ donne $`\int uK(u)\,du=0`$. L'isolation de la fréquence $b^n$ donne exactement

$$
b^n\int_{\mathbb R}K(u)G_y(b^{-n}u)\thinspace du=-s_n.
$$

Si $G_y(h)/h\to D$, les intégrandes multipliés par $b^n$ convergent vers $DuK(u)$. Ils sont dominés en valeur absolue par $C_y|uK(u)|$, car $`|G_y(h)|\le C_y|h|`$ localement et $G_y$ est bornée globalement. Donc $s_n\to0$, puis l'estimation précédente donne la convergence des sommes partielles.

## Oscillation entre deux échelles

Soient $c=\sqrt b$ et $`A_y(h)=V_y(h)-V_y(ch)`$. Il existe deux constantes strictement positives dépendant de $b$ seul telles que

$$
C_1(b)\sum_{n\ge0}|s_n|^2
\ \le\ \int_0^\infty |A_y(h)|^2\frac{dh}{h}
\ \le\ C_2(b)\sum_{n\ge0}|s_n|^2.
$$

**Preuve de la majoration.** On a $`A_y(h)=-\sum_n s_n L(b^nh)`$ pour $L(v)=\mathrm{sinc}(v)-\mathrm{sinc}(cv)$. La borne $|L(v)|\le C_b\min(v^2,v^{-1})$ pour $v>0$ rend finis $`\sup_h\sum_n|L(b^nh)|`$ et $`\int_0^\infty|L(v)|\,dv/v`$. Cauchy–Schwarz pondérée, puis intégration, donnent la majoration.

**Preuve de la minoration.** Le signal $`hA_y(h)=G_y(h)-c^{-1}G_y(ch)`$ comporte deux familles de fréquences, $b^k$ et $b^{k+1/2}$. Le même noyau $K$ isole une seule fréquence de la première famille et élimine toute la seconde. Ainsi

$$
s_n=-\int_{\mathbb R}uK(u)\thinspace A_y(b^{-n}u)\thinspace du.
$$

Par Cauchy–Schwarz pondérée, $`|s_n|^2\le C_K\int_0^\infty w(b^nh)|A_y(h)|^2\,dh/h`$, où $w(v)=v^2|K(v)|$. La borne $w(v)\le C_K'\min(v^2,v^{-2})$ donne $`\sup_h\sum_n w(b^nh)<\infty`$. La minoration suit en sommant en $n$.

**Conséquence arithmétique.** Pour la série de sinus, l'intégrale est finie exactement sur $D_{\rm abs}$. En effet, la convergence absolue entraîne celle des carrés. Dans l'autre sens, l'inégalité $`2\|yb^n/\pi\|_{\mathbb Z}\le|s_n|`$, le critère de Pisot et la classification des multiplicateurs donnent la décroissance géométrique dès que $y\ne0$. La partie de l'intégrale où $h\ge1$ est toujours finie car $W$ est bornée. [Pisot, chap. IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

En particulier, la condition de Cauchy sur les sommes signées équivaut à l'existence d'une limite finie de $V_y(h)$ lorsque $h\to0$. Un point de convergence conditionnelle aurait cette limite et une intégrale d'oscillation infinie. Cela exige une **2-variation infinie** sur tout voisinage droit de $0$. En effet, soit $M$ le supremum des sommes $`\sum_i|V_y(h_{i+1})-V_y(h_i)|^2`$ sur les suites finies croissantes dans $(0,\delta]$. Pour $u\in(\delta/c,\delta]$, les points $u,c^{-1}u,c^{-2}u,\ldots$ donnent $`\sum_{k\ge1}|A_y(c^{-k}u)|^2\le M`$. L'intégration en $du/u$ sur cet intervalle donne $`\int_0^{\delta/c}|A_y(h)|^2\,dh/h\le M\log c`$. Une 2-variation finie, en particulier une variation totale finie, entraîne donc la convergence absolue.

## Seuil sur les blocs

Supposons $s_n\to0$ et posons $J_N=[b^{-2N},b^{-N}]$, $N=2^j$. Alors $A_y(h)\to0$ lorsque $h\to0$, par la majoration géométrique de $L$ et l'annulation des $s_n$. Dans la preuve de la minoration, le poids $\sum_{N\le n<2N}w(b^nh)$ est uniformément borné sur $J_N$. En dehors de $J_N$, son intégrale est uniformément bornée : pour $`h<b^{-2N}`$ il est $O((b^{2N}h)^2)$ et pour $`h>b^{-N}`$ il est $O((b^Nh)^{-2})$. L'intégrale sur $h\ge b^{-N/2}$ de cette dernière borne est $O(b^{-N})$. Comme $A_y$ est bornée sur $(0,\infty)$ et tend vers zéro en $0$, la contribution extérieure est $o(1)$. On obtient

$$
\sum_{N\le n<2N}s_n^2
\le C_b\int_{J_N}|A_y(h)|^2\frac{dh}{h}+o(1).
$$

Ainsi, si $y\ne0$ et $b$ est transcendant, la borne de Hankel impose une limite supérieure strictement positive à ces intégrales de bloc, même lorsque la dérivée symétrique existe. Une disparition de l'énergie de bloc suffit à écarter la convergence conditionnelle. [Preuve de la borne de Hankel](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)

La lacunarité seule permet de tester la limite de cette approche. Prenons les coefficients abstraits $s_n=(-1)^n/\sqrt{n+1}$ et le signal impair $`G(h)=-\sum_n b^{-n}s_n\sin(b^nh)`$. Les mêmes calculs donnent une dérivée finie en zéro et une intégrale d'oscillation infinie puisque $`\sum_n s_n^2=\infty`$. Pour conclure à la non-existence dans notre problème, il faut exploiter que les coefficients réels étudiés sont précisément $\chi^n\sin(yb^n)$.

## Deux modules d'une transformée de Poisson

Posons $q=b^{-1}$ et fixons $\tau>0$. La loi de $`\sum_{j\ge0}q^j Z_j`$, où les $Z_j$ sont indépendantes de loi de Poisson de paramètre $\tau$, a pour transformée, avec la convention $e^{2\pi itx}$,

$$
\Psi(t)=\exp\left(\tau\sum_{j\ge0}(e^{2\pi i q^jt}-1)\right).
$$

La série aléatoire converge presque sûrement puisque son espérance est finie. La série dans l'exposant converge normalement sur les compacts complexes, donc $\Psi$ est entière et ne s'annule pas. Sur l'axe réel, écrivons $\ell(t)=\log|\Psi(t)|$.

**Test par deux modules.** Pour $`T_n=t_0b^n`$ et $`u_n=\sin(2\pi T_n)`$, définis pour tout $n\in\mathbb Z$, supposons seulement $u_n\to0$ à droite. Fixons $`0<h\le1/4`$. La série $`\sum_{n\ge0}\chi^n u_n`$ converge dans son ordre naturel si et seulement si

$$
\prod_{N=0}^M\left(\frac{|\Psi(T_N+h)|}{|\Psi(T_N-h)|}\right)^{\chi^N}
$$

admet une limite finie strictement positive. Pour la série initiale à $y=\pi\lambda$, il faut prendre $t_0=\lambda/2$. L'homoclinicité de $\lambda b^n$ suffit alors pour que $u_n\to0$, même si $T_n$ s'approche d'un demi-entier plutôt que d'un entier.

En effet, l'identité de différence des cosinus donne

$$
\ell(T_N+h)-\ell(T_N-h)=-2\tau\sum_{j\ge0}c_j u_{N-j},
\qquad c_j=\sin(2\pi hq^j).
$$

Après sommation en $N$ avec le poids $\chi^N$, le logarithme du produit est $`-2\tau K_\chi\sum_{n=0}^M\chi^n u_n+C+o(1)`$, où $`K_\chi=\sum_{j\ge0}\chi^j c_j`$. En effet, pour chaque $j$ le décalage ajoute les termes de rangs $-j,\ldots,-1$ et retranche les $j$ derniers termes. Les premiers donnent une constante, tandis que les derniers tendent vers zéro pour $j$ fixé. On peut sommer ces corrections car $`\sum_j j|c_j|<\infty`$. Le facteur $K_\chi$ est strictement positif, par positivité pour $\chi=1$ et par alternance strictement décroissante pour $\chi=-1$.

**Quasi-période du profil normalisé.** Pour $`T_N=t_0b^N`$, on a

$$
\Vert T_N\Vert_{\mathbb Z}\longrightarrow0
\quad\Longleftrightarrow\quad
\frac{\Psi(T_N+v)}{\Psi(T_N)}\longrightarrow\Psi(v)
\quad\text{localement uniformément en }v\in\mathbb C.
$$

Ce critère porte sur $T_N$ lui-même. Pour l'orbite initiale à restes tendant vers zéro, on prend ici $t_0=\lambda$.

Posons $`E_N=\sum_{j\ge0}q^j(1-\cos(2\pi q^jT_N))`$. L'homoclinicité entraîne $E_N\to0$ par convergence dominée, et le terme $j=0$ donne la réciproque. L'exposant de $`\Psi(T_N+v)/(\Psi(T_N)\Psi(v))`$ est

$$
\tau\sum_{j\ge0}(e^{2\pi i q^j T_N}-1)(e^{2\pi i q^j v}-1),
$$

de module $O(\sqrt{E_N})$ uniformément sur tout compact en $v$, par Cauchy–Schwarz. Inversement, la convergence locale uniforme donne la convergence des dérivées en zéro, donc de $`\Psi'(T_N)/\Psi(T_N)`$ vers $\Psi'(0)$. Le déficit de sa partie imaginaire par rapport à celle de $\Psi'(0)$ vaut $2\pi\tau E_N$, ce qui conclut.

Le premier test utilise des rapports de modules en deux fréquences voisines, sans choisir de branche d'argument. Le second décrit un profil après division par $\Psi(T_N)$ et reste valable si ce dénominateur tend vers zéro. Une borne de décroissance sur $|\Psi(T_N)|$ seul ne contrôle pas les contrastes du premier test.
