# Périodes des arrondis modulo les puissances d'un premier

On suppose $\theta>1$, $\lambda\ne0$ et $a_n\in\mathbb Z$, avec $`r_n=\lambda\theta^n-a_n\to0`$. Les critères de cette note sont des déductions sur papier.

## Un critère sur un seul premier

**Proposition.** Sous ces hypothèses, les trois propriétés suivantes sont équivalentes.

1. $\theta$ est un nombre de Pisot.
2. Pour tout premier $p$, il existe $C_p>0$ tel que, pour chaque $k\ge1$, la suite $a_n\bmod p^k$ est périodique après un préfixe de longueur $b_k$, de période $t_k\ge1$, avec $`b_k+t_k\le C_p p^k`$.
3. Il existe au moins un premier $p$ pour lequel la même propriété est satisfaite avec $`b_k+t_k\le C_p p^{2k}`$.

Dans la troisième assertion, le premier est fixé pour tous les $k$. Les périodes choisies peuvent être incompatibles d'un niveau au suivant et les préfixes peuvent dépendre de $k$.

**Le sens direct** est élémentaire. Pour le polynôme minimal unitaire $P$, la suite vérifie $P(S)a_n=0$ à partir d'un rang $N$, où $S$ est le décalage. En effet $`P(S)a_n=-P(S)r_n`$ est entier et tend vers zéro. Pour tout premier $p$, les puissances de la matrice compagnon $A$ dans le semi-groupe fini des matrices modulo $p$ sont finalement périodiques. Prenons $M\ge1$ multiple d'une période au-delà du préfixe. Alors $A^{2M}\equiv A^M\bmod p$. Pour deux matrices commutantes $U,V$ congrues modulo $p^j$, avec $j\ge1$, le binôme donne $U^p\equiv V^p\bmod p^{j+1}$. En itérant, $A^{2Mp^{k-1}}\equiv A^{Mp^{k-1}}\bmod p^k$. La suite des états modulo $p^k$ a donc préfixe plus période au plus $N+2Mp^{k-1}$. Cela donne 2, puis 3.

**Le sens réciproque** compare deux estimations sur les mêmes déterminants entiers. Posons $`H_m=(a_{i+j})_{0\le i,j<m}`$ et

$$
T_m=\frac1m\sum_{0\le i,j<m}r_{i+j}^2.
$$

Si $\theta$ est transcendant, il existe une infinité de $m$ pour lesquels $\det H_m\ne0$. Pour ces tailles, Hadamard appliquée après extraction de la matrice de rang un du signal géométrique donne

$$
|\det H_m|\le C\theta^{2m}
\left(\frac{mT_m}{m-1}\right)^{(m-1)/2}.
$$

De plus $T_m=o(m)$, car chaque $r_n^2$ a un poids au plus $1$ dans $T_m$ et $`\sum_{n<2m}r_n^2=o(m)`$. [Preuve de la borne de Hankel et critère de Kronecker](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)

Plus généralement, supposons $`b_k+t_k\le C_p p^{k/\alpha}`$ pour un $\alpha>0$. Pour la ligne $i$, choisissons $`k_i=\max(0,\lfloor\alpha\log_p(i/C_p)\rfloor)`$ si $i\ge1$, et $k_0=0$. Lorsque $k_i\ge1$, soustrayons la ligne $`i-t_{k_i}`$ à la ligne $i$. Comme $`i-t_{k_i}\ge b_{k_i}`$, tous les coefficients obtenus sont divisibles par $p^{k_i}$. En traitant les lignes dans l'ordre décroissant on utilise toujours les lignes initiales. Le déterminant est conservé, donc

$$
v_p(\det H_m)\log p\ge(\log p)\sum_{i<m}k_i
\ge \alpha m\log m-O_p(m) \qquad (\det H_m\ne0).
$$

On a utilisé $\log((m-1)!)=m\log m-O(m)$. Pour $\alpha=1/2$, la minoration impose $|\det H_m|^{2/m}\ge c m$ avec $c>0$. La majoration archimédienne et $T_m=o(m)$ donnent $|\det H_m|^{2/m}=o(m)$, contradiction. Ainsi $\theta$ est algébrique et le théorème de Pisot appliqué à $r_n\to0$ donne 1.

La division du déterminant par le produit des puissances extraites des lignes est vérifiée par `Pisot.pow_sum_dvd_det_of_subEarlierRows` et ses deux lemmes de matrice. L'estimation asymptotique et l'équivalence ci-dessus sont sur papier. [Fichier Lean](../src/Pisot.lean#L888) · [Théorème de Pisot pour une base algébrique](https://doi.org/10.4153/CMB-2006-010-9)

**Variantes.** Pour plusieurs premiers distincts, on peut sommer les exposants $\alpha_p$ puisque les divisibilités de $\det H_m$ se multiplient. Si $T_m=o(m^\gamma)$ pour $\gamma>0$, la condition $`\sum_p\alpha_p\ge\gamma/2`$ suffit, sur un ensemble fini de premiers. Avec seulement $T_m=O(m^\gamma)$, une inégalité stricte suffit. En particulier, pour $s>2$ et $r\in\ell^s$, on a $T_m=o(m^{1-2/s})$ par Hölder après retrait d'un préfixe fixé. Pour $s=3$, l'exposant $1/6$ suffit sur un seul premier, soit $`b_k+t_k=O(p^{6k})`$. Une extension $\alpha$-höldérienne de $n\mapsto a_n$ sur une queue pour la distance $p$-adique fournit la condition de période correspondante en prenant comme période une puissance de $p$.

## Ce que doit vérifier le rang modulo les premiers

Soit $`d_p\in\mathbb N\cup\{\infty\}`$ le rang, sur $\mathbb F_p$, de la matrice infinie $`(a_{i+j})_{i,j\ge0}`$, défini comme le supremum des rangs de ses sous-matrices finies. Supposons $\theta$ transcendant et $T_m=O(m^\gamma)$, avec $0\le\gamma\le1$. Pour tout $c>0$,

$$
\limsup_{X\to\infty}\frac1X\sum_{\substack{p\le X\\
d_p>\exp(cp)}}\log p
\ \ge\ \max(0,1-\gamma c/2).
$$

En effet, à chaque taille non singulière la forme normale de Smith de $H_m$ donne $`v_p(\det H_m)\ge(m-d_p)_+`$. Sa borne archimédienne donne $\log|\det H_m|/m\le(\gamma/2)\log m+O(1)$. Pour $X_m=(\log m-\sqrt{\log m})/c$, chaque $p\le X_m$ avec $d_p\le e^{cp}$ contribue donc au moins $(1-e^{-\sqrt{\log m}})\log p$ à cette dernière quantité. Le théorème des nombres premiers sous la forme $\sum_{p\le X}\log p\sim X$ donne l'assertion en suivant les tailles non singulières. La preuve fournit une limite supérieure pour les grands rangs. Les lacunes entre les tailles non singulières restent libres.

## Ce que des calculs à taille fixée peuvent exclure

Même des orbites à convergence absolue peuvent avoir des matrices de Hankel inversibles simultanément modulo **tous** les premiers à une taille prescrite $d\ge2$, arbitrairement grande. Prenons $P_d(X)=X^d-3X^{d-1}-1$. Sur $|z|=1$, le terme $-3z^{d-1}$ domine $z^d-1$, donc Rouché donne exactement $d-1$ racines dans le disque. L'unique racine extérieure est réelle entre $3$ et $4$. Ce polynôme unitaire est irréductible car un éventuel facteur unitaire sans cette racine aurait un terme constant entier non nul de module strictement inférieur à $1$.

Pour la récurrence $`a_{n+d}=3a_{n+d-1}+a_n`$, initialisons par $(0,\ldots,0,1)$. Le premier déterminant de Hankel de taille $d$ vaut $\pm1$ par son antidiagonale de $1$ précédée de zéros. Le passage d'une matrice à la suivante utilise la matrice compagnon de déterminant $\pm1$. Ainsi $`\det(a_{n+i+j})_{0\le i,j<d}=\pm1`$ pour tout $n$. La formule par les racines simples de $P_d$ donne $a_n=\lambda\theta^n+O(\rho^n)$ pour un $\rho<1$. La suite est positive et croissante à partir de $d-1$, donc $\lambda>0$. À toute profondeur dans la queue de vrais arrondis, le rang modulo chaque premier vaut encore $d$. Ce contrôle distingue une complexité élevée à taille fixée de la croissance des périodes pour une même orbite et un même premier quand $k\to\infty$.

## Retours locaux aux différentes profondeurs

Pour $m\ge1$ et $q\ge2$, notons $C_q(m)$ le nombre de mots distincts $`(a_i,\ldots,a_{i+m-1})\bmod q`$ parmi les départs $`0\le i<m`$. À chaque taille $m$ telle que $\det H_m\ne0$, on a

$$
v_p(\det H_m)\ \ge\ \sum_{k\ge1}\bigl(m-C_{p^k}(m)\bigr)
\qquad(p\text{ premier}). \tag{1}
$$

En effet, pour chaque ligne $i>0$, soit $\kappa_i$ la profondeur maximale à laquelle elle coïncide avec une ligne antérieure, avec $\kappa_i=0$ si elle est nouvelle modulo $p$. Cette profondeur est finie puisque les lignes entières sont distinctes. En ordre décroissant des indices, on soustrait à chaque ligne une ligne antérieure réalisant son maximum. Le déterminant est alors divisible par $`p^{\sum_{i>0}\kappa_i}`$. À profondeur $k$, exactement $C_{p^k}(m)$ lignes sont premières dans leur classe. En comptant les autres à chaque profondeur, on obtient (1).

Ainsi, si pour tout $m$ assez grand le membre droit de (1), multiplié par $\log p$ et sommé sur les premiers, atteint $\tfrac12 m\log m-O(m)$, alors $\theta$ est de Pisot. Il suffit que cette borne soit satisfaite à une infinité de tailles **non singulières** dans l'hypothèse transcendante. En effet, sur ces tailles, la borne archimédienne du début de la note donne $|\det H_m|^{2/m}/m\to0$. Par exemple, pour un premier fixe $p$, supposons que pour tout $m$ assez grand au moins $\eta m$ lignes répètent une ligne antérieure modulo $p^{\lfloor c\log_p m\rfloor}$, avec $0<\eta\le1$ et $c>0$. Le seuil $\eta c\ge1/2$ suffit, y compris à l'égalité, car le passage à l'entier inférieur coûte au plus $m\log p$.

**Une paire sur une fenêtre longue.** Soient $N\ge1$, $q\ge2$ et $`0\le u<v`$. Supposons que

$$
a_{u+t}\equiv a_{v+t}\pmod q\qquad (0\le t<2N).
$$

Alors, pour chaque $1\le m\le N$,

$$
q^{(m-v)_+}\mid\det H_m. \tag{2}
$$

En posant $h=v-u$, on soustrait, pour $i=m-1,\ldots,v$, la ligne $i-h$ à la ligne $i$. À la colonne $`0\le j<m`$ on utilise $t=i-v+j$, qui satisfait $0\le t\le 2m-2-v<2N$. La ligne source a un indice au moins $u$ et n'a encore subi aucune opération. Si $v\ge m$, l'exposant dans (2) est nul.

## Deux retours modulaires à des tailles sporadiques

**Proposition.** Supposons qu'il existe une suite d'entiers $N\to\infty$ et une constante $c>0$ avec la propriété suivante. Pour chaque $N$ de cette suite, posons $L=\log N$ et considérons deux modules entiers $q_1\ge c L$ et $q_2\ge c\sqrt N$. Pour chacun des deux modules, deux mots de longueur $2N$ coïncident, aux départs $`0\le u_i<v_i`$. Si, le long de la suite testée,

$$
v_1=o(L/\log L),\qquad v_2=o(L^2), \tag{3}
$$

alors $\theta$ est de Pisot. Les modules, les deux paires de départs et leurs écarts peuvent dépendre de $N$. Les fenêtres testées peuvent être arbitrairement espacées.

**Preuve.** Supposons $\theta$ transcendant. Soit $m$ la dernière taille non singulière au plus égale à $N$, et $M$ la suivante. Pour $N$ assez grand elles existent, $m\to\infty$ et $`m\le N<M`$, même si $H_N$ est inversible. La borne $\log M=O(m\log(2m))$ donne $m\gg L/\log L$ car $\log(2m)\le\log(2L)$ lorsque $`m<L`$. En particulier $v_1=o(m)$. [Borne de chaque lacune](Energie-double-logarithme.md#avec-la-seule-convergence-des-restes-une-borne-pour-chaque-lacune)

Par (2), $`\log|\det H_m|\ge (m-v_i)_+\log q_i`$. Il suffit d'utiliser les minorants $\log L-O(1)$ et $\tfrac12\log N-O(1)$ de $\log q_1$ et $\log q_2$, même si les modules effectivement proposés sont beaucoup plus grands. Dans chacun des intervalles ci-dessous, on obtient $\log|\det H_m|\ge\tfrac12 m\log m-O(m)$.

| Taille $m$ | Module et vérification |
|---|---|
| $m\le L$ | Pour $q_1$, $m-v_1\ge m/2$ à partir d'un rang et $\log m\le\log L$. |
| $`L<m\le L^2`$ | Pour $q_1$, $v_1\log L=o(L)=o(m)$ et $\tfrac12\log m\le\log L$. |
| $`L^2<m\le\sqrt N`$ | Pour $q_2$, $m-v_2\ge m/2$ à partir d'un rang et $\log m\le\tfrac12\log N$. |
| $`\sqrt N<m\le N`$ | Pour $q_2$, $v_2\log N=o(L^3)=o(m)$ et $\log m\le\log N$. |

La borne archimédienne contredit cette minoration. Le théorème de Pisot pour une base algébrique conclut. La suite $a_n=p^n$ satisfait effectivement le test avec $`q_i=p^{k_i}`$, en arrondissant chaque profondeur vers le haut et en prenant $`(u_i,v_i)=(k_i,k_i+1)`$.

La petite échelle évite une condition impossible à la grande. Pour $q\ge c\sqrt N$, il y a déjà $\gg_{\theta,\lambda}\log N$ **lettres** distinctes modulo $q$ parmi les premiers termes. En effet, à partir d'un rang fixe, les $a_n$ sont de même signe et leurs valeurs absolues sont strictement croissantes. Pour $n\le(\log N)/(4\log\theta)$ elles sont $`O(N^{1/4})<q/2`$. Cela exclut en particulier une condition demandant $o(\log N/\log\log N)$ mots distincts de longueur $N$ parmi les $N$ premiers départs à ce module.

**Avec une vitesse de convergence.** Si $r_n=O(n^{-a})$ pour un $a>0$, un seul retour au module $q\ge c\sqrt N$ suffit sur une suite $N\to\infty$, dès que son second départ vérifie $v=o(N^{1/D})$ avec $D=25+7/a$ et que la longueur commune est $2N$. En effet les tailles successives vérifient finalement $`M<m^D`$, donc $`m>N^{1/D}`$. Pour $m\le\sqrt N$, on a $m-v\ge m/2$. Pour $m>\sqrt N$, on a $v\log N=o(m)$ puisque $D>2$. Les deux dernières comparaisons du tableau s'appliquent. [Borne polynomiale des lacunes](Energie-double-logarithme.md#traces-et-partie-cyclotomique-sur-une-lacune)

**Des désaccords isolés peuvent annuler toute divisibilité.** À chaque taille prescrite $m\ge2$, prenons $q=p^k\ge3$, $\theta=q$ et $\lambda=q^{1-m}$. Les entiers les plus proches sont $a_n=0$ pour $`n<m-1`$ et $a_n=q^{n-m+1}$ ensuite. Modulo $q$, la matrice $H_m$ n'a que son antidiagonale de $1$. Deux lignes voisines coïncident sur $m-2$ colonnes, mais $\det H_m=\pm1$ sur les entiers, en renversant l'ordre des colonnes. Une borne sur la seule proportion de lettres en désaccord ne permet donc pas l'extraction d'un facteur $p$, même sur de vrais arrondis à une taille fixée.

## Congruences des pseudo-polynômes primaires

Supposons qu'il existe $b\ge0$ et un ensemble de premiers $\mathcal P$ de densité pondérée inférieure positive, au sens où $`\sum_{p\in\mathcal P,\,p\le x}\log p\ge\delta x`$ pour tout $x$ assez grand et un $\delta>0$. Alors aucune suite d'entiers $a_n=\lambda\theta^n+o(1)$ avec $\lambda\ne0$ et $\theta>1$ ne satisfait

$$
a_{n+p}\equiv a_n\pmod p\qquad (n\ge b,\ p\in\mathcal P). \tag{4}
$$

Le rang $b$ est commun aux premiers.

En effet, par soustraction des lignes à distance $p$, chaque $p\le A\log m$ de $\mathcal P$ fournit $`v_p(\det H_m)\ge(m-b-p)_+`$ à toute taille non singulière. En sommant, on obtient $\log|\det H_m|\ge(m-b-A\log m)\delta A\log m$ pour $m$ assez grand. Prenons $A>1/(2\delta)$. La comparaison archimédienne exclut $\theta$ transcendant. Si $\theta$ est algébrique, il est de Pisot et son polynôme minimal unitaire $P$ annule une queue des $a_n$. Avançons l'origine de cette queue au-delà de $b$. Le polynôme minimal de la récurrence de cette queue est $P$ sur $\mathbb Q$ par irréductibilité et parce que la queue est non nulle. Avec $d=\deg P$, son premier Hankel d'ordre $d$ est inversible sur $\mathbb Q$. En effet une relation entre ses colonnes donnerait une combinaison des $d$ premiers décalages nulle sur ses $d$ premières valeurs. Cette combinaison, elle aussi annulée par $P$, serait identiquement nulle.

Hors des premiers divisant ce déterminant, la récurrence réduite a donc encore pour polynôme minimal $P\bmod p$. Pour chacun de ces premiers dans $\mathcal P$, (4) impose que $P\bmod p$ divise $X^p-1=(X-1)^p$ dans $\mathbb F_p[X]$. Ainsi $P\bmod p=(X-1)^d\bmod p$ pour une infinité de premiers, d'où $P=(X-1)^d$ sur $\mathbb Z$, en contradiction avec $P(\theta)=0$.

Pour tous les premiers après une translation commune, (4) est la condition de pseudo-polynôme primaire. Le théorème de type Pólya de Delaygue et Rivoal suppose en outre une interpolation analytique exacte sur les grands entiers et un contrôle de croissance dans un demi-plan. Ici l'hypothèse analytique porte directement sur l'asymptotique aux entiers. [Delaygue–Rivoal, *On primary pseudo-polynomials*](https://arxiv.org/abs/2102.01534)

## Parité nulle et périodes arbitraires modulo 4

Pour toute suite binaire $b_n$ de période $L\ge2$, il existe un nombre de Pisot $\theta\in(4,5)$ et un $\lambda>0$ tels que l'entier le plus proche $a_n$ de $\lambda\theta^n$ vérifie $`a_n\equiv2b_n\bmod4`$ pour tout $n\ge0$. La base dépend seulement de $L$. Une suite constante peut être traitée avec $L=2$.

Prenons la racine $\theta$ de $P_L(X)=X^L-4X^{L-1}-1$ dans $(4,5)$. Sur le cercle unité, $-4z^{L-1}$ domine $z^L-1$, donc Rouché donne $L-1$ racines à l'intérieur. Tout facteur unitaire entier qui ne contient pas $\theta$ aurait un terme constant entier non nul de module strictement inférieur à $1$. Ainsi $P_L$ est irréductible et $\theta$ est de Pisot.

Posons $`Q(X)=\sum_{j=0}^{L-1}b_jX^{L-1-j}`$, avec $Q=2$ si le mot est nul, et

$$
c_n=\mathrm{Tr}_{\mathbb Q(\theta)/\mathbb Q}\negthinspace\left(\frac{\theta^nQ(\theta)}{P_L'(\theta)}\right).
$$

Par interpolation de Lagrange aux racines de $P_L$, $c_n$ est le coefficient de $X^{L-1}$ du reste de $X^nQ(X)$ modulo $P_L$. Ce reste est entier car $P_L$ est unitaire. Modulo $2$, le reste se calcule par $X^L-1$, d'où $`c_n\equiv b_n\bmod2`$. Avec $A=Q(\theta)/P_L'(\theta)>0$, la formule de trace donne $c_n=A\theta^n+O(\rho^n)$ pour un $\rho<1$. Choisissons un multiple $M$ de $L$ assez grand pour que $|2c_m-2A\theta^m|<1/2$ pour tout $m\ge M$. Alors $\lambda=2A\theta^M$ donne $`a_n=2c_{n+M}`$ dès $n=0$, ce qui réalise le mot prescrit. La majoration $O(\rho^n)$ des restes donne la convergence absolue de la série de sinus à l'ordonnée $\pi\lambda$.

Pour tout $L$ impair, choisissons $`b_n=\mathbf 1_{n\equiv0\bmod L}`$, en utilisant le cas constant si $L=1$. La période minimale modulo $4$ vaut $L$. Comme $2^e$ est inversible modulo $L$, chaque suite décimée $`(a_{2^en+i}\bmod4)_{n\ge0}`$ est deux fois l'indicatrice d'une classe modulo $L$. Les $L$ classes figurent toutes dès que $2^e\ge L$. Le $2$-noyau a donc exactement $L$ éléments et engendre un module isomorphe à $(2\mathbb Z/4\mathbb Z)^L$. Chaque indicatrice se lit sur une classe distincte, et ce module, annihilé par $2$, nécessite exactement $L$ générateurs sur $\mathbb Z/4\mathbb Z$. Le rang mesuré par les mineurs inversibles modulo $4$ est nul, car toutes les entrées sont paires. Après division par $2$, tout bloc de Hankel d'ordre $L$ de $`(a_n/2\bmod2)_n`$ est une matrice de permutation et donne le rang $L$ sur $\mathbb F_2$.
