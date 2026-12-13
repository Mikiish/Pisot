# Déterminants de Hankel et fréquences des restes d'une orbite

Soient $\theta>1$ transcendant, $\lambda\ne0$ et $`\lambda\theta^n=a_n+r_n`$, où $a_n\in\mathbb Z$ et $r_n\to0$. Écrivons $\sigma$ pour la mesure de Haar de masse $1$ sur le cercle $\mathbb T$. Les résultats ci-dessous sont des déductions sur papier. Les ingrédients publiés utilisés sont le critère de Kronecker et la factorisation scalaire de Fejér–Riesz.

## Une minoration sans hypothèse de sommabilité

Pour chaque taille $m$, définissons

$$
H_m=(a_{i+k})_{0\le i,k<m},\qquad
W_m(z)=\frac1m\sum_{k=0}^{m-1}\left|\sum_{i=0}^{m-1}r_{i+k}z^i\right|^2.
$$

**Proposition.** L'ensemble $`\mathcal H=\{m:\det H_m\ne0\}`$ est infini et

$$
\liminf_{\substack{m\to\infty\\
m\in\mathcal H}}
\exp\negthinspace\int_{\mathbb T}\log W_m\thinspace d\sigma\ \ge\ \theta^{-4}.
$$

Cela contraint la répartition en fréquence même lorsque les énergies $`\sum_{2^j\le n<2^{j+1}}r_n^2`$ ne sont pas bornées. Pour $m\in\mathcal H$, $m\ge2$, $W_m$ est un polynôme trigonométrique positif ou nul qui n'est pas identiquement nul. Son logarithme est intégrable, y compris en présence de zéros isolés.

**Preuve.** La série génératrice des $a_n$ a un pôle en $1/\theta$ dans le disque unité. Une fraction rationnelle sur $\mathbb Q$ ne peut avoir ce pôle transcendant. L'infinité de $\mathcal H$ suit du critère de Kronecker, et $|\det H_m|\ge1$ sur cet ensemble par intégralité. [Critère de Kronecker, théorème 1](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf)

Fixons $0<\eta<\theta^{-4}$. Supposons que la moyenne géométrique de $W_m$ soit inférieure à $\eta$ pour une infinité de $m\in\mathcal H$. Pour chacune de ces tailles, choisissons $0<\varepsilon\le\eta$ de sorte que $`\exp\int\log(W_m+\varepsilon)\,d\sigma=\eta`$. Ce choix vient de la continuité en $\varepsilon$, y compris à droite de zéro par intégrabilité du logarithme. Factorisons $W_m+\varepsilon=|F|^2$ sur le cercle, avec $F$ polynomial sans zéro dans le disque fermé et $F(0)>0$. La formule de la moyenne pour $\log|F|$ donne $F(0)=\sqrt\eta$. Posons $`Q=F(0)/F=\sum_{\ell\ge0}q_\ell z^\ell`$. Ainsi $q_0=1$ et $`\int |Q|^2W_m\,d\sigma\le\eta`$. [Factorisation de Fejér–Riesz, énoncé scalaire](https://uva.theopenscholar.com/files/james-rovnyak/files/p71.pdf#page=2)

Choisissons une fois pour toutes $1/\theta<\rho<1$. Sur $|z|=\rho$, on a $|Q(z)|\le C m^C$ avec $C$ indépendant de la taille. En effet Parseval et la bornitude des restes donnent $`\int |F|^2\,d\sigma\le C_0m+\eta`$. Par concavité du logarithme, $`\int\log^+|F|\,d\sigma\le\tfrac12\log(1+C_0m+\eta)`$. Comme $`\int\log|F|\,d\sigma=\tfrac12\log\eta`$ est fixé, on a aussi $`\int|\log|F||\,d\sigma=O_\eta(\log(m+1))`$. La formule de Poisson sur $|z|=\rho$ donne la borne annoncée, puis Cauchy donne $|q_\ell|\le C m^C\rho^{-\ell}$.

Écrivons $v_i=\theta^i$, $`R_m=(r_{i+k})`$ et $`H_m=\lambda vv^\top-R_m`$. Soit $L$ la matrice triangulaire inférieure de coefficients $`L_{ij}=q_{i-j}`$ pour $j\le i$. Sa diagonale vaut $1$. Chaque colonne de $LR_m$ contient les $m$ premiers coefficients de $`Q(z)\sum_{i<m}r_{i+k}z^i`$. Par Parseval,

$$
\Vert LR_m\Vert_F^2\le m\int |Q|^2W_m\thinspace d\sigma\le m\eta.
$$

De plus $`|(Lv)_i|\le C m^C\theta^i\sum_{\ell\ge0}(\rho\theta)^{-\ell}`$. Ainsi $`\|\lambda(Lv)v^\top\|\le C' m^{C'}\theta^{2m}`$. Un changement unitaire de base des lignes envoie $Lv$ sur la première direction. La première ligne de $LH_m$ dans cette base a une norme au plus $C''m^{C''}\theta^{2m}$. Pour les $m-1$ autres lignes, la somme des carrés des normes est au plus $m\eta$. L'inégalité de Hadamard et l'inégalité arithmético-géométrique donnent

$$
1\le|\det H_m|=|\det(LH_m)|
\le C''m^{C''}\theta^{2m}
\left(\frac{m\eta}{m-1}\right)^{(m-1)/2}.
$$

La racine $m$-ième du membre de droite tend vers $\theta^2\sqrt\eta<1$. Cela exclut l'infinité de tailles supposée.

## Divergence presque partout à énergie de bloc bornée

**Corollaire.** Si $`B=\sup_j\sum_{2^j\le n<2^{j+1}}r_n^2<\infty`$, l'ensemble des $z\in\mathbb T$ pour lesquels $`\sum_n r_nz^n`$ converge est de mesure nulle. Il suffit même que $`\int W_m\,d\sigma`$ reste bornée sur une sous-suite infinie de $\mathcal H$.

En effet $`\int W_m\,d\sigma=m^{-1}\sum_{i,k<m}r_{i+k}^2`$. Le poids de $r_n^2$ dans le numérateur est $\max(0,\min(n+1,2m-1-n))$. Le comptage dyadique borne l'intégrale par $3B+O(1)$ uniformément en $m$. À tout point $z$ de convergence, les queues $`\omega_k(z)=\sup_{v\ge u\ge k}|\sum_{n=u}^v r_nz^n|`$ tendent vers zéro. Alors $`W_m(z)\le m^{-1}\sum_{k<m}\omega_k(z)^2\to0`$. Sur la sous-suite de masses bornées, $`\int\log^+ W_m\,d\sigma\le\log(1+\int W_m\,d\sigma)`$ reste bornée. Un ensemble de convergence de mesure positive ferait tendre $`\int\log^- W_m\,d\sigma`$ vers l'infini par le lemme de Fatou, en contradiction avec la proposition. [Comptage des poids dyadiques](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)

**Application aux sinus.** Sous la même borne dyadique $B<\infty$, pour presque tout $z\in\mathbb T$, toutes les séries

$$
\sum_{n\ge0} z^n\sin\negthinspace\left(2\pi\lambda P(\theta)\theta^{qn+a}\right),
\qquad q\ge1,\quad a\ge0,\quad 0\ne P\in\mathbb Z[X],
$$

divergent. Ici $q,a$ sont entiers. En effet, pour le décalage $S$, les $`d_n=(P(S)r)_{qn+a}`$ sont les restes tendant vers zéro d'une orbite de base transcendante $\theta^q$ et de multiplicateur non nul $\lambda P(\theta)\theta^a$. Leurs énergies dyadiques restent bornées par Cauchy–Schwarz, car chaque intervalle décalé $[qN+a+h,2qN+a+h)$ rencontre un nombre borné de blocs dyadiques. La périodicité entière réduit le sinus à $\sin(2\pi d_n)$. Pour $`e_n=\sin(2\pi d_n)-2\pi d_n`$, on a $`|e_n|\le o(1)|d_n|`$. Les énergies dyadiques de $e$ tendent donc vers zéro. Avec la même formule des poids, cela donne $`\int W_m(e)\,d\sigma\to0`$ en retirant d'abord tout préfixe fixé. Des tailles à déterminant non nul de l'orbite de $d$, on peut extraire une sous-suite sur laquelle $W_m(e)\to0$ presque partout. Si la série de sinus convergeait sur un ensemble de mesure positive, l'inégalité triangulaire $`\sqrt{W_m(2\pi d)}\le\sqrt{W_m(\sin(2\pi d))}+\sqrt{W_m(e)}`$ ferait tendre $W_m(d)$ vers zéro presque partout sur cet ensemble, et la même contradiction de Fatou s'appliquerait. L'intersection dénombrable donne le quantificateur simultané.

Pour le problème initial, les deux signes de la base intéressent les points particuliers $z=1$ et $z=-1$. La conclusion de mesure nulle permet ces deux exceptions. Par exemple, si une telle orbite transcendante vérifiait $r_n=O((n+1)^{-1/2})$, ses énergies dyadiques seraient bornées et ses erreurs seraient dans $\ell^3$. À l'ordonnée $2\pi\lambda(\theta-1)$, la série de base $\theta$ convergerait conditionnellement à $z=1$, tout en divergeant pour presque tout $z$ après modulation. [Changement d'ordonnée](Compensations.md)

**À l'ordonnée initiale.** Si, en plus de $B<\infty$, la parité des $a_n$ est finalement périodique de période $d$, alors $\sum z^n\sin(\pi\lambda\theta^n)$ diverge aussi pour presque tout $z$. Supprimons le préfixe, en remplaçant $\lambda$ par $\lambda\theta^N$. Posons $`p_n=(-1)^{a_n}`$. Les entiers $`p_na_n`$ ont une série génératrice de rayon exactement $1/\theta$. Un rayon fini de fraction rationnelle sur $\mathbb Q$ est le module d'un pôle algébrique, donc un nombre algébrique. Le critère de Kronecker donne ainsi une infinité de nouveaux déterminants non nuls. Le signal $\lambda p_n\theta^n$ est une somme de $d$ progressions géométriques au plus, de raisons $\theta\zeta$ pour $\zeta^d=1$. Dans la première preuve appliquée aux restes $`p_nr_n`$, la même borne sur les coefficients de $Q$ majore l'image par $L$ de chaque vecteur $`((\theta\zeta)^i)_{i<m}`$. On réserve cette fois $d$ lignes au signal. Chacune a une norme $O(m^C\theta^{2m})$ et les autres ont une énergie totale au plus $m\eta$. La contradiction vaut pour $\eta<\theta^{-4d}$. Le raisonnement de Fatou puis le traitement de l'erreur $`p_n(\sin(\pi r_n)-\pi r_n)`$ donnent le résultat. Pour $x=-\theta$, le facteur supplémentaire $(-1)^n$ fait tourner le cercle des $z$.

## Un arc de régularité suffit à imposer une base de Pisot

On peut former la distribution périodique $`T(t)=\sum_{n\ge0}r_ne^{int}`$ dès que les restes sont bornés. Par régularité de $T$ sur un arc, on entend celle de sa restriction en tant que distribution. L'existence de limites radiales ponctuelles y est une autre hypothèse.

**Proposition sur papier.** Soit maintenant $\theta>1$ quelconque, $\lambda\ne0$, $a_n\in\mathbb Z$ et $`r_n=\lambda\theta^n-a_n\to0`$. Alors $\theta$ est de Pisot si et seulement si $T$ est $C^\infty$ sur au moins un arc ouvert non vide du cercle. Dans le cas transcendant, pour tout $s>0$, l'ouvert où $T$ est localement dans l'espace de Sobolev $H^s$ a mesure normalisée au plus $1/(1+2s)$. Si les énergies dyadiques sont bornées, $T$ ne peut même appartenir localement à $L^2$ sur un arc non vide.

**Preuve.** Le sens direct découle de la décroissance géométrique des erreurs pour un multiplicateur de Pisot. Réciproquement, le théorème publié pour une base algébrique ramène la question à l'exclusion du cas transcendant. [Kwapisz, théorèmes 1 et 2 et formule (3)](https://doi.org/10.4153/CMB-2006-010-9)

Fixons un entier $p\ge1$. Dans les polynômes définissant $W_m$, multiplions le coefficient de rang $i$ de chaque colonne par

$$
g_i=\left(\frac{(i+1)(m-i)}{m^2}\right)^p,\qquad 0\le i<m,
$$

et notons $W_{m,p}$ le résultat. Pour $`D_m=\mathrm{diag}(g_i)`$, on a $`0<g_i\le1`$ et

$$
|\det D_m|^{1/m}=\left(\frac{(m!)^{1/m}}m\right)^{2p}\longrightarrow e^{-2p}.
$$

La première preuve s'applique à $`D_mH_m=\lambda(D_mv)v^\top-D_mR_m`$. En effet $`|(D_mv)_i|\le\theta^i`$ conserve la même majoration pour $L D_m v$. Le membre de gauche dans Hadamard est désormais au moins $|\det D_m|$. En choisissant $`\eta<e^{-4p}\theta^{-4}`$, on obtient de même

$$
\liminf_{\substack{m\to\infty\\
m\in\mathcal H}}\exp\int\log W_{m,p}\thinspace d\sigma
\ \ge\ e^{-4p}\theta^{-4}.
$$

Soit $J$ une union finie d'arcs fermés à l'intérieur de l'ouvert de régularité locale $H^s$, avec $s\ge0$. Prenons une fonction lisse $\psi$ supportée dans cet ouvert et valant $1$ près de $J$. Pour $f=\psi T$, on a $\sum_{n\in\mathbb Z}(1+|n|)^{2s}|\widehat f(n)|^2<\infty$. Définissons les fenêtres également pour les coefficients de $f$. Si $`p>s`$, Parseval et convergence dominée donnent

$$
m^{2s}\int W_{m,p}(f)\thinspace d\sigma
=\sum_{n\ge0}|\widehat f(n)|^2\frac1m
\sum_{\substack{i+k=n\\
0\le i,k<m}}m^{2s}g_i^2\longrightarrow0.
$$

En effet $m^{2s}g_i^2\le(i+1)^{2s}$ et, à $n=i+k$ fixé, $m^{2s}g_i^2\to0$. Il reste à estimer les fenêtres de $(1-\psi)T$ sur $J$. La distribution $T$ est d'ordre au plus $2$, car ses coefficients de Fourier sont bornés et $`\sum_n|\widehat\varphi(n)|\le C\|\varphi\|_{C^2}`$. Posons $`K_m(u)=\sum_{h=0}^{m-1}g_h e^{\mathrm i h u}`$. Pour $0\le b\le2$, uniformément hors d'un voisinage fixe de $0$ modulo $2\pi$,

$$
|\partial_u^b K_m(u)|=O(m^{b-p}).
$$

En effet, après prolongement des coefficients par zéro, la différence finie d'ordre $p+1$ de la suite $i^b g_i$ a norme $\ell^1$ de taille $O(m^{b-p})$. À l'intérieur, les coefficients sont les valeurs en $i/m$ de $m^b t^b(t+1/m)^p(1-t)^p$, dont les dérivées d'ordre fixé sont $O(m^b)$ sur $[0,1]$. La différence est donc $O(m^{b-p-1})$ en chaque point intérieur. Aux $O_p(1)$ points de bord, chaque coefficient intervenant est $O(m^{b-p})$. Une sommation par parties discrète d'ordre $p+1$ donne la borne sur $K_m$, en divisant par $|1-e^{iu}|^{p+1}$.

Pour $t\in J$, la colonne de rang $k$ provenant de $(1-\psi)T$ résulte de l'application de $T$ à la fonction $(1-\psi(x))e^{-ikx}K_m(t-x)$, avec la convention de Fourier normalisée. Sur le support de cette fonction, $t-x$ reste à distance positive de zéro. Sa norme $C^2$ est $O(m^{2-p})$ pour $`k<m`$. Ainsi, pour $`p>s+2`$,

$$
\int_J W_{m,p}\thinspace d\sigma=o(m^{-2s}).
$$

Sur tout le cercle, la bornitude des restes donne $`\int W_{m,p}\,d\sigma=O(m)`$, et même $o(m)$ puisque $r_n\to0$. Avec $\alpha=\sigma(J)\in(0,1)$, la concavité du logarithme donne

$$
\exp\int\log W_{m,p}\thinspace d\sigma\le
\left(\frac1\alpha\int_J W_{m,p}\thinspace d\sigma\right)^\alpha
\left(\frac1{1-\alpha}\int_{\mathbb T\setminus J}W_{m,p}\thinspace d\sigma\right)^{1-\alpha}.
$$

Ce majorant tend vers zéro si $2s\alpha\ge1-\alpha$, en contradiction avec la minoration aux tailles de $\mathcal H$. L'exhaustion par des unions finies de sous-arcs démontre la borne de mesure annoncée. Un arc $C^\infty$ aurait une mesure positive indépendante de $s$ pour chaque $s$, ce qui est impossible. Enfin, avec les énergies dyadiques bornées, l'intégrale globale de $W_{m,p}$ est $O(1)$ par le comptage précédent. Il suffit alors de prendre $s=0$ et $\alpha>0$ pour obtenir la même contradiction.

Cette condition de régularité concerne la distribution entière des restes d'orbite. Déduire un tel arc de la seule convergence d'une série de sinus à une ordonnée reste une étape ouverte.

## Lacunes des approximants de Padé et énergie cumulée

**Proposition sur papier.** Soient $\theta>1$ transcendant, $`\lambda\in\mathbb R\setminus\{0\}`$ et $a_n\in\mathbb Z$ tels que $`r_n=\lambda\theta^n-a_n`$ soit borné. Pour un polynôme entier non nul $P$, notons $H(P)$ le maximum des valeurs absolues de ses coefficients. Supposons qu'il existe $C>0$ et $A\ge1$ tels que, pour tout $`P\in\mathbb Z[X]\setminus\{0\}`$,

$$
-\log |P(\theta)|\le C\bigl(1+\deg P+\log H(P)\bigr)^A. \tag{1}
$$

Alors, pour tous les entiers $N$ assez grands,

$$
\sum_{0\le n<N}r_n^2\ \ge\ c\log\log N \tag{2}
$$

avec $c>0$ indépendant de $N$. Ainsi, si $r_n\to0$, la même minoration à une constante près vaut pour $`\sum_{n<N}\sin^2(\pi\lambda x^n)`$ aux deux bases $x=\pm\theta$. En particulier, une orbite transcendante dont l'énergie cumulée serait $o(\log\log N)$ fournirait une base qui échappe à toute borne (1). La preuve qui suit est une déduction sur papier.

**1. Où s'arrête la récurrence donnée par une taille de Hankel.** Reprenons $`\mathcal H=\{m\ge1:D_m=\det H_m\ne0\}`$. La preuve par le pôle en $1/\theta$ et le critère de Kronecker vaut toujours pour des restes bornés. Pour $m\in\mathcal H$, définissons $L(X^k)=a_k$ et étendons $L$ par linéarité sur $\mathbb Q[X]$. Il existe un unique $`Q=X^m+\sum_{i<m}q_iX^i`$ tel que $c_k=L(X^kQ)=0$ pour $`0\le k<m`$, car le système en les $q_i$ a pour matrice $H_m$. Si tous les $c_k$ s'annulaient, la suite $(a_k)$ suivrait cette récurrence à tout rang et sa série génératrice serait rationnelle. Soit donc $t\ge m$ le premier indice tel que $c_t\ne0$.

Pour $1\le u\le t-m+1$, écrivons la forme $(f,g)\mapsto L(fg)$ à l'ordre $m+u$ dans la base

$$
1,X,\ldots,X^{m-1},Q,XQ,\ldots,X^{u-1}Q.
$$

Le changement de base est unitriangulaire. Le premier bloc est $H_m$. Le bloc croisé est nul, car ses coefficients sont des $c_{i+j}$ d'indice au plus $`m+u-2<t`$. Dans le dernier bloc, l'entrée $(i,j)$, avec $`0\le i,j<u`$, vaut

$$
c_{i+j+m}+\sum_{\ell<m}q_\ell c_{i+j+\ell}.
$$

Elle est nulle pour $`i+j<t-m`$ et vaut $c_t$ pour $i+j=t-m$. Si $u\le t-m$, la première ligne du dernier bloc est donc nulle. Si $u=t-m+1$, ce bloc est triangulaire après renversement des colonnes, avec $c_t$ sur la diagonale. Ainsi le prochain élément $M$ de $\mathcal H$ après $m$ est exactement $t+1$. La récurrence $L(X^kQ)=0$ est valable pour $0\le k\le M-2$.

**2. Hauteur et valeur en $\theta$.** Posons $`P_m=D_mQ`$. La règle de Cramer exprime chacun de ses coefficients, au signe près, comme le déterminant d'une sous-matrice carrée de

$$
\bigl(a_{i+j}\bigr)_{0\le i<m,\ 0\le j\le m}.
$$

En particulier $P_m\in\mathbb Z[X]$ a degré $m$. Posons $`R=\max(1,\sup_n|r_n|)`$. Dans chaque mineur, la colonne de rang $j$ est la somme du vecteur $`\lambda\theta^j(\theta^i)_{i<m}`$ et d'un vecteur de norme au plus $R\sqrt m$. Les vecteurs géométriques sont colinéaires et ont tous une norme au plus $C_0\theta^{2m}$, avec $C_0$ indépendant de $m,j$. En développant par multilinéarité, seuls le terme sans colonne géométrique et les $m$ termes avec une seule colonne géométrique peuvent contribuer. Hadamard donne donc simultanément

$$
H(P_m)\le (R\sqrt m)^m+m C_0\theta^{2m}(R\sqrt m)^{m-1},
\qquad \log H(P_m)=O(m\log(2m)).
$$

Au dernier rang de la récurrence, $k=M-2$, on a $L(X^kP_m)=0$. En substituant $`a_n=\lambda\theta^n-r_n`$ et en prenant les valeurs absolues, il vient

$$
|\lambda|\theta^{M-2}|P_m(\theta)|\le R(m+1)H(P_m). \tag{3}
$$

La transcendance assure que $P_m(\theta)\ne0$. La combinaison de (1) et (3) donne $M\le C_1(m\log(2m))^A$ pour deux éléments consécutifs de $\mathcal H$. L'estimation (3) reste valable pour une base transcendante quelconque, avant toute hypothèse (1).

**3. Énergie portée par des tailles espacées.** Posons

$$
T_m=\int_{\mathbb T}W_m\thinspace d\sigma
=\sum_{n\ge0}\frac{w_m(n)}m\thinspace r_n^2,\qquad
w_m(n)=\max\bigl(0,\min(n+1,2m-1-n)\bigr).
$$

Il existe $m_0$ tel que $T_m\ge\theta^{-4}/2$ pour tout $m\in\mathcal H$ supérieur à $m_0$. En effet, dans $`H_m=\lambda vv^\top-(r_{i+j})_{i,j<m}`$, réservons au vecteur $`v=(\theta^i)_{i<m}`$ la première direction d'une base orthonormée des lignes. La première ligne a norme au plus $C_2\theta^{2m}$ et les $m-1$ autres ont une somme des normes au carré au plus $mT_m$. Cela donne $`1\le C_2\theta^{2m}(mT_m/(m-1))^{(m-1)/2}`$ pour tout $m\ge2$ de $\mathcal H$, puis $`\liminf_{m\in\mathcal H,\,m\to\infty}T_m\ge\theta^{-4}`$.

Choisissons $m_1\in\mathcal H$ grand et, successivement, le premier $m_{j+1}\in\mathcal H$ tel que $`m_{j+1}\ge2m_j`$. Le prédécesseur de $m_{j+1}$ dans $\mathcal H$ appartient à $`[m_j,2m_j)`$. La borne sur $M$ montre donc que, pour tout $B>\max(A,1)$ fixé et $m_1$ assez grand, $`m_{j+1}\le m_j^B`$ pour tout $j$. Pour $n$ fixé, le premier indice $j_0$ susceptible de contribuer à $`w_{m_j}(n)`$ vérifie $`m_{j_0}\ge(n+1)/2`$. La croissance au moins géométrique donne

$$
\sum_{j\ge1}\frac{w_{m_j}(n)}{m_j}
\le\sum_{j\ge j_0}\frac{n+1}{m_j}\le4.
$$

Pour $N\ge2m_1$, soit $J$ le dernier indice vérifiant $2m_J\le N$. Les poids des $J$ premières tailles sont supportés dans $[0,N)$. En sommant leurs minorations on trouve $`J\theta^{-4}/2\le4\sum_{n<N}r_n^2`$. Enfin $`N<2m_{J+1}\le2m_1^{B^J}`$ donne $J\ge(\log\log N-O(1))/\log B$, d'où (2). Pour l'application aux sinus, $\sin^2(\pi\lambda x^n)=\sin^2(\pi r_n)$ et $`\sin^2(\pi r_n)=(\pi^2+o(1))r_n^2`$ lorsque $r_n\to0$.

### Polynôme unitaire entier et mesure de Mahler sur une longue lacune

**Déduction sur papier, sans hypothèse sur les signes.** Conservons les hypothèses de cette section, notamment $\theta>1$ transcendant, $\lambda\ne0$ et $r_n$ borné. La borne diophantienne (1) est inutile ici. Supposons qu'une suite de tailles consécutives $`m<M`$ de $\mathcal H$ vérifie $M/(m\log m)\to\infty$. Pour chacune, soit $`Q_m=X^m+\sum_{i<m}q_iX^i`$ le polynôme de récurrence rationnel défini au point 1. Pour $m$ assez grand, $Q_m\in\mathbb Z[X]$. Il possède une racine simple réelle $\beta_m>1$ strictement dominante. Pour sa mesure de Mahler $`\mathcal M(Q_m)=\prod_{Q_m(\gamma)=0}\max(1,|\gamma|)`$, les racines comptées avec multiplicité, on a

$$
0<|\theta-\beta_m|\le\theta^{-M}\exp(O(m)),\qquad
0\le\log\frac{\mathcal M(Q_m)}{\beta_m}
=O\negthinspace\left(\frac{m\log m}{M-m}\right). \tag{3a}
$$

Les constantes peuvent dépendre de l'orbite fixée. En particulier $\beta_m$ est un entier algébrique de Perron et chacun de ses autres conjugués a module au plus $1+o(1)$. Leur produit de modules supérieurs à $1$ tend lui-même vers $1$.

**Le réseau des états.** Posons $`v_i=(a_i,\ldots,a_{i+m-1})^\top`$. La matrice compagnon rationnelle $T$ de $Q_m$ vérifie $`Tv_i=v_{i+1}`$ pour $0\le i\le M-2$. Pour $j\ge m$, le réseau $`L_j=\sum_{i<j}\mathbb Z v_i`$ a rang $m$, et son indice initial dans $\mathbb Z^m$ est $|D_m|$. Chaque inclusion stricte $`L_j\subsetneq L_{j+1}`$ divise l'indice par au moins deux. Dès que $`M-m>\log_2|D_m|`$, l'un des indices $m\le j\le M-1$ satisfait $`v_j\in L_j`$. Alors $`TL_j\subseteq L_j`$, d'où $Q_m=\det(XI-T)\in\mathbb Z[X]$ en prenant une base entière de $L_j$. La borne $\log|D_m|=O(m\log m)$ du point 2 suffit.

Le seuil strict $`M-m>\log_2|D_m|`$ a un témoin fini à l'égalité. Prenons $a_n=2^{9-n}3^n$ jusqu'à $n=9$, puis $`a_{10}=(3a_9+1)/2`$. Au rang $m=1$, le polynôme vaut $X-3/2$, la première défaillance a lieu au rang de départ $9$ et $M=10$. On a $`M-m=9=\log_2|D_1|`$. Un calcul en rationnels exacts des dix déterminants, après prolongement par des zéros, donne pour seules tailles non singulières $1,10$. Cet exemple contrôle la condition sur le réseau pour des données entières finies.

**Contrôle simultané des produits de racines.** Soit $`H_m(t)=(a_{t+i+j})_{i,j<m}`$. Pour $t=M-m$ on a $`T^t=H_m(t)H_m(0)^{-1}`$. Dans un mineur d'ordre $d$ de $H_m(t)$, les colonnes géométriques sont colinéaires. Le développement selon ces colonnes et Hadamard donnent donc, uniformément pour $1\le d\le m$, un majorant $\theta^t\exp(O(m\log m))$. Pour les mineurs de l'inverse de $H_m(0)$, l'identité de Jacobi les exprime, au signe près, comme les mineurs complémentaires divisés par $D_m$. Leur majorant est $\exp(O(m\log m))$ puisque $|D_m|\ge1$. Les entrées des puissances extérieures étant les mineurs et leur dimension étant au plus $2^m$, on obtient

$$
\Vert\bigwedge^d T^t\Vert\le\theta^t\exp(O(m\log m)).
$$

Pour $d$ égal au nombre de racines de $Q_m$ de module $>1$, la puissance extérieure a pour rayon spectral $\mathcal M(Q_m)^t$ (pour $d=0$, la mesure vaut $1$). Ainsi $\mathcal M(Q_m)\le\theta\exp(O(m\log m/t))$.

**La racine proche de $\theta$.** Au rang $k=M-2$, la récurrence entière donne

$$
0<|\lambda|\theta^{M-2}|Q_m(\theta)|
\le \sup_n|r_n|\thinspace\sum_i|q_i|,
$$

en posant $q_m=1$. Le développement du produit des facteurs linéaires donne $`\sum_i|q_i|\le2^m\mathcal M(Q_m)`$. Une racine $\beta_m$ est donc à distance au plus $|Q_m(\theta)|^{1/m}=o(1)$ de $\theta$. Comme $\mathcal M(Q_m)\le\theta+o(1)$ et $\theta^2>\theta$, elle est unique près de $\theta$, simple et réelle par conjugaison. Chaque autre racine a module au plus $`\mathcal M(Q_m)/\beta_m=1+o(1)`$ et reste à distance au moins $(\theta-1)/2$ de $\theta$. En divisant $|Q_m(\theta)|$ par le produit de ces distances on obtient la première borne de (3a), puis la seconde à partir de la borne sur $\mathcal M(Q_m)$.

**Approximation simultanée du multiplicateur.** Posons $`C_m(X)=Q_m(X)/(X-\beta_m)\in\mathbb Z[\beta_m][X]`$ et

$$
\lambda_m=\frac{(C_m(S)a)_0}{C_m(\beta_m)}
\ \in\ \frac{1}{Q_m'(\beta_m)}\mathbb Z[\beta_m].
$$

Alors $|\lambda-\lambda_m|\le(M+1)\exp(O(m))\theta^{-M}$. En effet $`(S-\beta_m)C_m(S)a=0`$ aux rangs $0,\ldots,M-2$, donc $`(C_m(S)a)_n=\lambda_m C_m(\beta_m)\beta_m^n`$ jusqu'au rang $n=M-1$ inclus. Substituons $`a_j=\lambda\theta^j-r_j`$ à ce dernier rang. Le coût du reste, après division par $`|C_m(\beta_m)|\beta_m^n`$, vaut au plus $\exp(O(m))\theta^{-M}$, car $`\sum_i|[X^i]C_m|\le2^{m-1}\mathcal M(Q_m)`$, les autres racines sont à distance au moins $(\theta-1)/2$ de $\beta_m$ pour $m$ grand et $M|\theta-\beta_m|\to0$. D'autre part, en multipliant les $m-1$ rapports de distances complexes aux autres racines, on a $`C_m(\theta)/C_m(\beta_m)=1+O(m|\theta-\beta_m|)`$ et $`(\theta/\beta_m)^n=1+O(M|\theta-\beta_m|)`$. L'approximation annoncée en découle. Le dénominateur ici utilise le polynôme de récurrence complet, y compris ses éventuels facteurs cyclotomiques, et peut différer de la dérivée du polynôme minimal de $\beta_m$.

**Facteurs cyclotomiques.** Si $M/m$ croît plus vite que toute puissance de $\log m$ sur la suite considérée, le seul facteur irréductible unitaire de $Q_m$ qui puisse différer de $X$ ou d'un polynôme cyclotomique est le polynôme minimal de $\beta_m$, de multiplicité un. En effet, la mesure de tout autre facteur $G$ vérifie $`\log\mathcal M(G)\le\log(\mathcal M(Q_m)/\beta_m)=o((\log m)^{-4})`$. Le théorème de Dobrowolski donne pour tout entier algébrique non nul de degré $d$ suffisamment grand, qui n'est pas une racine de l'unité, $\log\mathcal M(G)\gg(\log\log d/\log d)^3$. Pour $d\le m$ cette borne contredit la précédente, et en degré borné la finitude des polynômes unitaires de mesure bornée suffit. La possibilité de conjugués de $\beta_m$ de module légèrement supérieur à $1$ subsiste. [Dobrowolski, *Acta Arithmetica* 34 (1979)](https://doi.org/10.4064/aa-34-4-391-401)

**Deux hypothèses qui donnent de telles lacunes.** Les distances décroissantes avec signes codés par une rotation donnent une sous-suite où $M/(m(\log m)^A)\to\infty$ pour chaque $A>0$, par extraction diagonale. La même conclusion vaut sans restriction sur les signes si

$$
\liminf_{N\to\infty}\frac{\log\log N}{\log N}\sum_{n<N}r_n^2=0.
$$

En effet, si $M\le m(\log m)^A$ pour toutes les paires consécutives assez grandes, sélectionnons comme au point 3 des tailles $m_j$ en prenant la première taille $\ge2m_{j-1}$. On a $`\log(m_{j+1}/m_j)\le C_A\log\log m_j`$ pour $m_j$ assez grand. Si $`2m_J\le N<2m_{J+1}`$, il faut donc $J\gg_A\log N/\log\log N$ étapes pour couvrir cet intervalle d'échelles depuis $m_1$. Le comptage du point 3 donne $`\sum_{n<N}r_n^2\gg_\theta J`$, contradiction. Dans les deux cas (3a) implique que pour tout $A>0$ on rencontre une infinité de ces entiers algébriques $\beta_m$ avec $|\theta-\beta_m|<\exp(-m(\log m)^A)$ et $\deg\beta_m\le m$. Le lien à l'orbite est fourni par l'exactitude sur les préfixes des récurrences dont ils sont les racines. [Lacunes pour un codage de rotation](Compensations.md#lacunes-imposées-aux-déterminants-entiers-par-un-module-décroissant)

### Les relations algébriques du multiplicateur et la fibre au point réciproque

**Déduction sur papier.** Sous les hypothèses de (3a), considérons une suite de lacunes telles que $M/(m\log m)\to\infty$, et les approximants simultanés $`(\beta_m,\lambda_m)`$ définis ci-dessus. Pour tout polynôme fixé $F\in\mathbb Z[X,Y]$ tel que $F(\theta,\lambda)=0$, on a

$$
F(\beta_m,\lambda_m)=0\quad\text{pour tout }m\text{ assez grand sur cette suite}. \tag{3b}
$$

Par exemple, si $\lambda=B(\theta)/A(\theta)$ pour des polynômes entiers $A,B$ avec $A(\theta)\ne0$, alors $`\lambda_m=B(\beta_m)/A(\beta_m)`$ exactement. Si $\lambda$ est un nombre algébrique réel, alors $\lambda_m=\lambda$ finalement, par séparation entre ses différents conjugués.

**Le déterminant qui contrôle la hauteur.** Écrivons $Q=Q_m$, $\beta=\beta_m$, $\eta=\lambda_m$, $D=[\mathbb Q(\beta):\mathbb Q]$. Prolongeons par $Q$ les $m$ premiers termes des arrondis pour obtenir une suite $a^{(m)}$. Elle est entière et coïncide avec $a$ au moins jusqu'au rang $2m-2$. Posons $t_n=\mathrm{Tr}(T^n)$ pour la matrice compagnon entière de $Q$, avec $t_0=m$. Formons le polynôme entier

$$
G(Y)=\det(a_{i+j}-Yt_{i+j})_{0\le i,j<m}.
$$

Il est non nul car $G(0)=D_m\ne0$. Pour toute racine $\gamma$ conjuguée à $\beta$, posons $C_\gamma=Q/(X-\gamma)$ et $`\eta_\gamma=(C_\gamma(S)a^{(m)})_0/C_\gamma(\gamma)`$. Cette expression est l'image de $\eta$ dans le plongement qui envoie $\beta$ sur $\gamma$. Les identités

$$
(C_\gamma(S)a^{(m)})_n=\eta_\gamma C_\gamma(\gamma)\gamma^n,\qquad
(C_\gamma(S)t)_n=C_\gamma(\gamma)\gamma^n
$$

viennent respectivement de la récurrence et de la somme des puissances des racines avec multiplicité. Ainsi le vecteur des coefficients de $C_\gamma$ est dans le noyau de la matrice du déterminant en $Y=\eta_\gamma$. Ces vecteurs sont indépendants pour des $\gamma$ distincts, par évaluation en ces racines simples. Si plusieurs plongements donnent la même valeur de $\eta$, la dimension du noyau donne au moins la multiplicité correspondante de cette valeur dans $G$. Cela se voit en prenant ces vecteurs comme premières colonnes d'un changement de base constant. Par conséquent, si $P_\eta$ est le polynôme minimal entier primitif de $\eta$, alors $P_\eta^{[\mathbb Q(\beta):\mathbb Q(\eta)]}$ divise $G$ dans $\mathbb Z[Y]$, par le lemme de Gauss.

Pour tout $|Y|=1$, on a $|G(Y)|\le \exp(O(m\log m))$. En effet, tous les mineurs de $H_m(a)$ satisfont cette borne par la décomposition en une matrice de rang un et une matrice à entrées bornées. Pour $H_m(t)$, écrivons $H_m(t)=VV^\top$, avec $V_{i,\gamma}=\gamma^i$ et une colonne par racine de $Q$ comptée avec multiplicité. Par Cauchy–Binet et Hadamard, chaque mineur d'ordre $k$ est de module au plus $\binom mk m^k\mathcal M(Q)^{2m}$, et $\mathcal M(Q)$ reste bornée. La multilinéarité dans les colonnes puis le développement par les groupes de lignes donnent le majorant annoncé pour $G$ avec au plus $4^m$ termes.

Pour la hauteur logarithmique absolue $h$, la définition par la mesure de Mahler donne donc

$$
D h(\eta)\le\log\mathcal M(G)=O(m\log m),\qquad D h(\beta)=O(1).
$$

Le quotient entier dans la divisibilité précédente a mesure de Mahler au moins $1$. Si $\xi=F(\beta,\eta)\ne0$, l'inégalité de Liouville donne $|\xi|\ge\exp(-D h(\xi))$. Les estimations de hauteur se déduisent par la formule du produit, en majorant $`|F(\beta,\eta)|_v`$ à chaque place par les puissances de $`\max(1,|\beta|_v)`$ et de $`\max(1,|\eta|_v)`$ et par la longueur de $F$ aux places archimédiennes. Cela donne $|\xi|\ge \exp(-O_F(m\log m))$. En revanche (3a) et l'approximation du multiplicateur donnent $|\xi|\le C_F(M+1)\exp(O(m))\theta^{-M}$ par régularité de $F$ près de $(\theta,\lambda)$. Ces bornes sont incompatibles sur la suite choisie, ce qui établit (3b).

**Contrôle fini du crayon.** Prenons $b=1+\sqrt2$, $`u_n=\mathrm{Tr}_{\mathbb Q(\sqrt2)/\mathbb Q}(b^n)`$ et $Q=(X^2-2X-1)(X-1)^2$. Alors $`t_n=u_n+2`$, avec $`u_0=u_1=2`$ et $`u_{n+2}=2u_{n+1}+u_n`$. Pour $`a_n=u_{n+1}+n`$, le coefficient du mode $b^n$ vaut $b$ et le déterminant $4\times4$ vaut $-128(Y^2-2Y-1)$. Pour $`a_n=u_n/2+n`$, le coefficient vaut $1/2$ et le même déterminant vaut $-32(2Y-1)^2$. Ces deux calculs en rationnels exacts, par évaluation en cinq entiers distincts d'un polynôme de degré au plus quatre, testent le facteur auxiliaire répété et la multiplicité due aux plongements.

**Conséquence réelle.** Supposons que $\lambda$ soit algébrique sur $\mathbb Q(\theta)$ et soit $F(X,Y)$ une équation minimale primitive, de degré positif en $Y$. Pour $\theta$ transcendant, les $\beta_m$ ci-dessus sont finalement des unités réciproques. La substitution $`\beta_m\mapsto1/\beta_m`$ définit un automorphisme de $\mathbb Q(\beta_m)$, dont l'image dans le plongement considéré est réelle. Elle fournit ainsi un réel $`\eta'_m`$ vérifiant $`F(1/\beta_m,\eta'_m)=0`$. Le coefficient dominant de $F$ en $Y$ ne s'annule pas en $1/\theta$ puisque ce nombre est transcendant. Par la borne de Cauchy pour les racines, les $`\eta'_m`$ restent donc bornés. Toute valeur d'adhérence est une racine réelle de $F(1/\theta,Y)$. [Preuve de la réciprocité](Reciprocite-de-Pade.md)

Ainsi, si $F(1/\theta,Y)$ n'a aucune racine réelle, les tailles consécutives non singulières vérifient $M=O(m\log m)$. Sinon on en extrairait une suite comme dans (3b). Le comptage d'énergie aux tailles espacées donne pour tous les grands $N$

$$
\sum_{n<N}|\lambda\theta^n-a_n|^2\ \gg_{\theta,\lambda}\ \frac{\log N}{\log\log N}.
\tag{3c}
$$

Cette implication vaut pour des restes bornés. Pour les arrondis au plus proche, elle s'applique en particulier à chaque $\theta>1$ transcendant avec $\lambda=\pm\sqrt{\theta-1}$, car $Y^2=1/\theta-1$ est sans solution réelle. Si les restes tendent vers zéro, la même minoration à une constante près vaut pour la somme des carrés des sinus à $x=\pm\theta$, $y=\pi\lambda$. Cette croissance de la somme des carrés laisse ouverte la convergence ordinaire de la série signée.

**Exclusion pour des distances décroissantes et des signes de rotation.** Sous cette même obstruction réelle sur $F$, il ne peut exister d'orbite transcendante dont les distances décroissent vers zéro et dont les signes sont finalement codés par une rotation du cercle et une partition finie en intervalles. En effet ces deux dernières propriétés imposent des tailles consécutives non singulières avec $`M>m(\log m)^2`$ pour des $m$ arbitrairement grands, ce qui contredit $M=O(m\log m)$. En particulier cette exclusion vaut pour $\lambda=\pm\sqrt{\theta-1}$, même avec un profil décroissant non convexe et sans borne de vitesse. [Lacunes imposées par les signes](Compensations.md#lacunes-imposées-aux-déterminants-entiers-par-un-module-décroissant)

### Un multiplicateur algébrique ayant un conjugué non réel

**Déduction sur papier.** Si $\theta>1$ est transcendant, si $\lambda$ est un réel algébrique ayant un conjugué non réel et si $`r_n=\lambda\theta^n-a_n`$ est borné, alors pour tout $N$ assez grand

$$
\sum_{n<N}r_n^2\gg_{\theta,\lambda}\log\log N.
$$

Les signes et la monotonie des restes sont libres. En particulier l'assertion vaut pour $\lambda=\sqrt[3]{2}$. L'hypothèse porte sur le corps du multiplicateur.

Il suffit de borner par une puissance fixe de $m$ la taille non singulière $M$ qui suit $m$, en vertu du comptage du point 3. Supposons le contraire et choisissons une suite sur laquelle $M$ dépasse $m^j$ à la $j$-ième étape. Sur cette suite, écrivons $P$ pour le polynôme minimal de l'approximant $\beta_m$, $d=\deg P$, $K=\mathbb Q(\beta_m)$ et $s=[\mathbb Q(\lambda):\mathbb Q]$. Alors $\lambda_m=\lambda\in K$ par (3b), et $`\tau:\beta_m\mapsto1/\beta_m`$ est un automorphisme de $K$. On a $d\to\infty$, car les $P$ de mesure de Mahler bornée et de degré borné appartiennent à un ensemble fini, tandis que $\beta_m$ tend vers un transcendant.

**Une proportion de racines hors du cercle.** Pour tout plongement $\sigma:K\to\mathbb C$ tel que $|\sigma(\beta_m)|=1$, les deux plongements $\sigma\circ\tau$ et $\overline{\sigma}$ coïncident sur le générateur $\beta_m$. Par conséquent $\sigma(\tau\lambda)=\overline{\sigma(\lambda)}$. Si $\tau\lambda=\lambda$, tous les plongements qui envoient $\lambda$ sur un conjugué non réel donnent donc une racine de $P$ hors du cercle, soit une proportion d'au moins $1/s$. Si $\tau\lambda\ne\lambda$, le corps $\mathbb Q(\lambda,\tau\lambda)$ est contenu dans $\mathbb R$ dans le plongement initial et a degré au plus $s^2$. Tous les prolongements à $K$ de ce plongement donnent encore des racines hors du cercle, car $\lambda$ et $\tau\lambda$ y gardent deux valeurs réelles distinctes. Dans les deux cas, au moins $d/s^2$ racines sont hors du cercle.

**Écart radial.** La réciprocité et la conjugaison complexe groupent ces racines en paires disjointes $`\{\gamma,1/\bar\gamma\}`$ avec $|\gamma|>1$. Écartons la paire de $\beta_m$. Il reste $k\ge d/(2s^2)-1$ paires. Posons $E=\log(\mathcal M(P)/\beta_m)$. Puisque $\mathcal M(P)$ est uniformément bornée, on a $\rho-1/\rho\le C\log\rho$ pour $1\le\rho\le\mathcal M(P)$, donc la somme des distances dans les $k$ paires est au plus $CE$.

D'autre part, le déterminant de Vandermonde sur toutes les racines a module au moins $1$, car son carré au signe près est le discriminant entier non nul de $P$. Dans chaque paire, soustrayons à la colonne de la racine de plus grand module celle de la racine de plus petit module. Par la différence de puissances, la norme de la nouvelle colonne est au plus $d^{3/2}|\gamma-1/\bar\gamma|\max(1,|\gamma|)^{d-1}$. Les colonnes non modifiées ont norme au plus $`\sqrt d\,\max(1,|\alpha|)^{d-1}`$. Hadamard et la moyenne arithmético-géométrique donnent

$$
1\le d^{d/2+k}\mathcal M(P)^{d-1}
\prod_{\rm paires}|\gamma-1/\bar\gamma|
\le d^{d/2+k}\mathcal M(P)^{d-1}(CE/k)^k .
$$

C'est le cas de paires disjointes de la minoration de Davenport–Mahler. Pour $d$ assez grand, $k\ge d/(4s^2)$, d'où $E\gg_{\theta,s}d^{-2s^2}$. Mais (3a) donne $E\le C m\log m/(M-m)$ et $d\le m$, en contradiction avec la suite choisie. La borne polynomiale sur les lacunes et la minoration d'énergie en découlent. [Minoration de Davenport–Mahler et généralisations](https://arxiv.org/abs/1606.06572)

### Degré du facteur dominant et longueur d'un préfixe exact

**Déduction sur papier.** Supposons maintenant $r_n\to0$, $\theta>1$ transcendant et $\lambda\ne0$ algébrique sur $\mathbb Q(\theta)$. Sur toute suite de lacunes $M/(m\log m)\to\infty$, notons $d=[\mathbb Q(\beta_m):\mathbb Q]$. Alors

$$
d\thinspace\log M=O(m\log(2m)). \tag{3d}
$$

En particulier, si $M$ dépasse toute puissance fixe de $m$ sur une sous-suite, on a $d/m\to0$ sur cette sous-suite. Pour tous les couples de tailles consécutives on a $\log M=o(m\log m)$ lorsque $m\to\infty$. Cela donne, pour tout $N$ assez grand,

$$
\sum_{n<N}r_n^2\gg\log^\ast N,
$$

où $`\log^*N`$ est le nombre d'itérations du logarithme naturel nécessaires pour obtenir une valeur au plus $1$. Ces conclusions s'appliquent notamment au multiplicateur $\lambda=1$.

**Choix d'un conjugué.** Raisonnons par contradiction sur une suite où $d\log M/(m\log(2m))\to\infty$. En particulier $M$ dépasse toute puissance fixe de $m$, puisque $d\le m$. Le polynôme minimal $P$ de $\beta_m$ est réciproque, $d\to\infty$, et (3b) s'applique à une relation irréductible $F(X,Y)$ de notre couple. Comme $\lambda\ne0$, $A(X)=F(X,0)$ est non nul. Pour $d>\deg A$, la norme de l'entier algébrique $A(\beta_m)$ est un entier non nul. Chaque racine $\gamma$ de $P$ vérifie $|A(\gamma)|\le C_A$ avec $C_A\ge2$ fixe, car $\mathcal M(Q_m)$ reste bornée. Le produit des $|A(\gamma)|$ est au moins $1$. Il y a donc au moins $p d$ racines vérifiant $|A(\gamma)|\ge1/2$, avec $p=\log2/\log(2C_A)>0$. Pour ces $\gamma$, l'image $\eta_\gamma$ de $\lambda_m$ vérifie $`|\eta_\gamma|\ge c_F>0`$. En effet $F(\gamma,\eta_\gamma)=0$ et, pour $|w|\le1$, $`|F(\gamma,w)-F(\gamma,0)|\le C'_F|w|`$ uniformément sur le disque qui contient les racines.

Notons $R$ la partie sans facteur carré de $Q_m$, prise unitaire dans $\mathbb Z[X]$. On a $\deg R\le m$ et $\mathcal M(R)\le\mathcal M(Q_m)=O(1)$. Pour $0<\varepsilon<1$, le nombre de racines distinctes de $R$ qui ont un voisin distinct à distance $<\varepsilon$ est

$$
O\left(\frac{m\log(2m)}{\log(1/\varepsilon)}\right).
$$

En effet un appariement maximal de $k$ paires à distance $<\varepsilon$ satisfait $\varepsilon^k\ge\exp(-C m\log(2m))$ par la borne de Vandermonde pour les paires disjointes de la section précédente. Les points non appariés sont distants entre eux d'au moins $\varepsilon$. Chaque disque de rayon $\varepsilon$ autour d'un point apparié en contient au plus neuf, en comparant les aires des disques de rayon $\varepsilon/2$. Par maximalité tout point non apparié qui a un voisin proche se trouve dans un tel disque. Le nombre cherché est donc au plus $20k$.

Prenons $\varepsilon=\exp(-C_1 m\log(2m)/d)$ avec $C_1$ fixé assez grand pour que cette borne soit $`<pd/2`$. On peut choisir une racine $\gamma$ de $P$, différente de $\beta_m$ et $1/\beta_m$, avec $`|\eta_\gamma|\ge c_F`$ et tous les autres zéros distincts de $Q_m$ à distance au moins $\varepsilon$. On a $|\gamma|=1$. Sinon la réciprocité et la conjugaison complexe fournissent la racine distincte $1/\bar\gamma$ de $P$. La plus grande des deux valeurs $|\gamma|,|\gamma|^{-1}$ est au plus $`\mathcal M(Q_m)/\beta_m`$. Par (3a), la distance entre les deux racines est donc $O(m\log m/(M-m))=o(\varepsilon)$ sur la suite supposée. La racine $\gamma$ est simple dans $Q_m$ parce que $\beta_m$ l'est.

**Isolation de son coefficient dans le préfixe.** Pour toute autre racine $\xi$ de $Q_m$, construisons un polynôme complexe $H_\xi$ avec $H_\xi(\gamma)=1$, $H_\xi(\xi)=0$, une somme des modules des coefficients au plus $1+1/m$ et un degré $O(\log(2m)/\varepsilon)$. Si $\big||\xi|-1\big|\ge\varepsilon/4$, prenons

$$
H_\xi(X)=\frac{X^k-\xi^k}{\gamma^k-\xi^k}
$$

avec $k=\lceil C_2\log(2m)/\varepsilon\rceil$. En prenant $C_2$ absolu assez grand, $|\xi|^k$ est au plus $1/(4m)$ ou au moins $4m$. Comme $|\gamma|=1$, la somme des modules est au plus $(1+|\xi|^k)/|1-|\xi|^k|\le1+1/m$. Cette formule inclut $\xi=0$.

Dans l'autre cas, l'angle principal en module entre $\xi$ et $\gamma$ est un $t\in[c\varepsilon,\pi]$, par $|\xi-\gamma|\ge\varepsilon$. Les directions des $(\xi/\gamma)^j$ pour $0\le j\le\lceil\pi/t\rceil$ ne sont contenues dans aucun demi-cercle ouvert : les angles successifs ont des écarts au plus $\pi$, y compris au raccordement. Leur enveloppe convexe contient donc $0$, même avec les modules réels des puissances. Des poids $w_j\ge0$ de somme $1$ tels que $`\sum_jw_j(\xi/\gamma)^j=0`$ fournissent $`H_\xi(X)=\sum_j w_j(X/\gamma)^j`$. La somme des modules vaut alors $1$.

Multiplions ces facteurs avec les multiplicités des autres racines et ajoutons le facteur $(X-\theta)/(\gamma-\theta)$ pour annuler la vraie suite géométrique. Le produit $H$ satisfait

$$
H(\gamma)=1,\quad H(\theta)=0,\quad
\sum_j|[X^j]H|\le e\thinspace\frac{1+\theta}{\theta-1},\qquad
\deg H\le1+C m\log(2m)/\varepsilon=o(M).
$$

Le prolongement par la récurrence $a^{(m)}$ vérifie $`(H(S)a^{(m)})_n=\eta_\gamma\gamma^n`$ : les facteurs imposés annulent toutes les autres composantes, y compris les composantes à racines multiples ou nulles. Prenons $n=\lfloor M/2\rfloor$. Tous les termes utilisés sont dans le préfixe exact, donc $`(H(S)a^{(m)})_n=-(H(S)r)_n`$. Le membre de droite a module au plus $`e(1+\theta)(\theta-1)^{-1}\sup_{t\ge n}|r_t|`$, qui tend vers zéro. Le membre de gauche a module au moins $c_F$, contradiction.

**Énergie.** Si $\log M\ge c m\log m$ sur une infinité de paires pour un $c>0$, on y aurait $M/(m\log m)\to\infty$ et $d\to\infty$, ce qui contredirait (3d). Ainsi $\log M=o(m\log m)$ sur l'ensemble des paires. Les tailles espacées $m_j$ du point 3 vérifient alors $`m_{j+1}\le\exp(\exp(m_j))`$ pour $j$ assez grand, puisque le prédécesseur de $m_{j+1}$ est inférieur à $2m_j$. Si $`2m_J\le N<2m_{J+1}`$, il en découle $`\log^*N\le2J+O(1)`$. La minoration d'énergie à chacune des $J$ tailles espacées conclut.

**Rôle des facteurs auxiliaires.** Soit $`s_m=\deg(\mathrm{rad} Q_m)`$, le nombre de racines distinctes du polynôme de récurrence. Le même argument donne plus précisément

$$
\log M=O\left(\log(2m)+\frac{s_m\log(2s_m)}{d}\right).
$$

En effet la majoration du nombre de racines mal séparées utilise seulement $s_m$ dans le déterminant de Vandermonde. Dans une preuve par contradiction pour cette borne renforcée, on prend donc $`\varepsilon=\exp(-C_1s_m\log(2s_m)/d)`$. L'hypothèse sur $\log M$ assure simultanément $m\log m/M=o(\varepsilon)$ et $m\log m/\varepsilon=o(M)$, les deux conditions requises dans la preuve. Ainsi une lacune plus grande que toute puissance de $m$ impose $s_m/d\to\infty$, même si les multiplicités dans $Q_m$ sont élevées.

Sur une telle suite de lacunes, une proportion positive (dépendant de $F$) des racines de $P$ appartient au cercle unité et se trouve à distance au plus $C m\log(2m)/M$ de racines de l'unité distinctes qui sont des zéros de $Q_m/P$. Pour le voir, posons $\delta=C m\log(2m)/M$ avec $C$ assez grand pour que le projecteur construit avec séparation $\delta$ ait degré au plus $M/4$. Parmi les seules racines du polynôme minimal $P$, le comptage par paires disjointes écarte au plus $O(d\log(2d)/\log(1/(2\delta)))=o(d)$ racines ayant un voisin à distance $<2\delta$. Pour les racines restantes avec $`|\eta_\gamma|\ge c_F`$, après suppression de la paire dominante, la réciprocité assure $|\gamma|=1$ dès que $C$ est supérieur à la constante de (3a) pour les distances radiales. Si l'une de ces racines n'avait aucun voisin distinct dans $Q_m$ à distance $<\delta$, le projecteur contredirait $r_n\to0$. Les disques ouverts de rayon $\delta$ autour des racines retenues sont disjoints. Leurs voisins sont des racines auxiliaires non nulles, donc des racines de l'unité par le résultat de Dobrowolski appliqué plus haut. Leurs ordres $\ell$ satisfont $\varphi(\ell)\le m$. Cette conclusion concerne les approximants issus du même préfixe entier.

### Séparation locale selon la multiplicité de la racine auxiliaire

**Déduction sur papier.** Sous les hypothèses du paragraphe précédent, sur une suite où $\log M/\log m\to\infty$, il existe $c d$ paires distinctes $(\gamma,\zeta)$ au moins, avec $`|\eta_\gamma|\ge c_F`$ et $|\gamma|=|\zeta|=1$, qui vérifient la borne plus locale

$$
\frac{M|\gamma-\zeta|}{h_\zeta}
\le C\thinspace\omega_M^{\thinspace1/h_\zeta},\qquad
\omega_M=\sup_{j\ge\lfloor M/3\rfloor}|r_j|,
$$

où $h_\zeta$ est la multiplicité de $\zeta$ dans $Q_m$. Les constantes sont indépendantes de la paire et de $m$. Ainsi pour toute multiplicité bornée on obtient $M|\gamma-\zeta|=o(1)$. En sommant sur les paires, on obtient aussi $\sum M|\gamma-\zeta|=O(m)$.

**Filtrer toutes les autres racines.** Fixons un entier $A>5$ assez grand. Appliqué à $P$ seul, le comptage par paires disjointes donne au plus $C d\log(2d)/(A\log m)$ racines dont un autre conjugué est à distance $`<m^{-A}`$. Choisissons $A$ pour que cette perte soit inférieure à la moitié de la proportion déjà obtenue. Pour deux racines de l'unité distinctes dont les ordres $q,q'$ vérifient $\varphi(q),\varphi(q')\le m$, la distance est au moins $4/(qq')\ge m^{-4}$, la dernière borne venant de $q,q'\le2m^2$. La distance de $\gamma$ à sa voisine $\zeta$ étant superpolynomialement petite, toutes les autres racines distinctes de $Q_m$, hormis $\gamma,\zeta$, sont à distance au moins $m^{-A}/2$ de $\gamma$ pour $m$ grand.

Utilisons le projecteur $H$ du paragraphe d'isolation en omettant le facteur pour $\zeta$ et en conservant celui pour $\theta$. Alors $H(\gamma)=1$, $`\|H\|_1\le C_\theta`$, $\deg H=O(m^{A+1}\log m)=o(M)$. Pour les entiers de l'intervalle $[N,2N]$, $N=\lfloor M/3\rfloor$, le filtrage des arrondis a donc la forme

$$
\big|\eta_\gamma(\gamma/\zeta)^n+p(n)\big|\le C_\theta\omega_M,\qquad
\deg p<h=h_\zeta .
$$

En effet la seule autre composante qui survit au filtrage est une suite $\zeta^n p(n)$. La composante géométrique véritable est tuée et tous les termes restent dans le préfixe exact.

**Différences à pas variable.** Posons $\gamma/\zeta=e^{i\alpha}$ avec $|\alpha|\le\pi$. La localisation précédente donne $\alpha=o(1)$ uniformément. Pour tout entier $1\le b\le L=\lfloor N/h\rfloor$, la différence d'ordre $h$ et de pas $b$, prise à partir de $N$, tue $p$. La somme des modules de ses coefficients vaut $2^h$. Ainsi

$$
|\sin(b\alpha/2)|^h\le C_\theta\omega_M/c_F.
$$

Pour écarter simultanément les retours de phase même si $h$ augmente, utilisons d'abord le degré de $p$. Pour chaque multiple de $\pi$ atteint par $n\alpha+\arg\eta_\gamma$ entre les indices $N+1$ et $2N-1$, choisissons l'entier le plus proche de l'indice réel correspondant. À ces entiers distincts, les parties réelles de $\eta_\gamma e^{in\alpha}$ alternent, de module au moins $c_F\cos(|\alpha|/2)$. Comme $\omega_M\to0$, les valeurs de $\mathrm{Re}p$ y alternent aussi en signe. Le théorème des valeurs intermédiaires borne le nombre d'alternances par $h-1$ dès qu'il y en a une. Il en résulte $N|\alpha|\le C_2 h$, avec constante absolue. Prenons enfin $b=\lfloor N/(K h)\rfloor$ pour une constante fixe $K>2C_2$. Comme $h\le m=o(N)$, ce pas est comparable à $N/h$, et $b|\alpha|\le1$. La minoration $|\sin(b\alpha/2)|\ge b|\alpha|/\pi$ dans la borne par différences donne l'inégalité annoncée. Les $\zeta$ étant distincts, la somme de leurs multiplicités est au plus $m$.

## Une minoration des queues à chaque rang

**Conséquence d'un théorème publié.** Soit $\theta>1$ transcendant et soit $\lambda\ne0$. Écrivons $`\lambda\theta^n=a_n+r_n`$ où $a_n$ est un entier le plus proche. Pour tout réel $p>1$, il existe $b_{p,\theta}>0$, indépendant de $\lambda$, tel que

$$
\liminf_{N\to\infty} N^{p-1}\sum_{k\ge N}|r_k|^{2p}\ \ge\ b_{p,\theta}.\tag{4}
$$

La somme peut être infinie. Dans le cas cubique, même lorsque $\sum |r_k|^3<\infty$, sa queue est minorée par $c/\sqrt N$ à **tout** rang assez grand. Le rang initial peut dépendre de $\lambda$.

Pour obtenir (4) directement du corollaire 5.1 de Decomps-Guilloux et Grandet-Hugot, posons $\sigma=1-1/p$ et $`B(t)=\sum_{j\ge0}\|t\theta^j\|_{\mathbb Z}^{2p}`$. Pour $t>1$ et $B(t)<\infty$, Hölder majore chaque somme de carrés de longueur $h$, quel que soit son rang de départ, par $B(t)^{1/p}h^\sigma$. Si $B(t)^{1/p}$ était strictement inférieur au seuil (5.4) de cet article, on pourrait choisir $A$ strictement entre les deux. L'hypothèse (5.3) serait satisfaite et le corollaire publié donnerait $\theta$ de Pisot ou de Salem. Ainsi, pour une base transcendante,

$$
B(t)\ge \left(\frac{\sigma}{2e}\right)^{p-1}
\frac{1}{(1+\theta)^{4p}\bigl(2+(\log t)^{\sigma/2}\bigr)^{2p}}\qquad(t>1).
$$

En prenant $t=|\lambda|\theta^N$, on en déduit (4) avec $b_{p,\theta}=(1+\theta)^{-4p}(\sigma/(2e\log\theta))^{p-1}$. Pour $0<|t|\le1$, choisir le premier $j$ vérifiant $|t|\theta^j>1$ donne $1<|t|\theta^j\le\theta$ et $B(t)\ge B(|t|\theta^j)$, donc un minorant positif uniforme sur cette plage. [Decomps-Guilloux et Grandet-Hugot, 1988, corollaire 5.1, p. 166](https://matwbn.icm.edu.pl/ksiazki/aa/aa50/aa5026.pdf#page=13)

La preuve par entropie ci-dessous est une déduction autonome sur papier. Elle conserve le dernier rang $T_m$ utilisé pour distinguer deux mots, ce qui permet la localisation (6) puis l'application aux petites valeurs de polynômes. [Séparation des décalages](Compensations.md#séparation-des-décalages-dune-orbite-homocline)

**Deux mots distincts doivent être distingués à un rang tardif.** Fixons un entier $M$ tel que $M+1>\theta$ et un réel $s>0$ vérifiant $(1+s)\log\theta<\log(M+1)$. Un mot $`x=(x_0,\ldots,x_{m-1})\in\{0,\ldots,M\}^m`$ détermine le réel $`z(x)=\lambda\sum_{i<m}x_i\theta^i`$. Posons $c=1/(1+\theta)$, $N_m=\lceil sm\rceil$ et découpons la droite en intervalles semi-ouverts de longueur $c\theta^{-N_m}$. Les $z(x)$ occupent $`O_{\lambda,\theta,M}(\theta^{m+N_m})`$ de ces intervalles. Si deux mots distincts appartiennent à la même case, leur différence $d=z(x)-z(x')$ est non nulle par transcendance et $`|d|\theta^{N_m}<c`$. Au premier $n$ tel que $|d|\theta^n\ge c$, on a $`n>N_m`$, $c\le |d|\theta^n<1-c$ et donc $`\|d\theta^n\|_{\mathbb Z}\ge c`$. Pour $m$ fixé il existe un dernier rang $T_m$ parmi ces rangs de distinction, car il n'y a qu'un nombre fini de paires. On peut prendre $`T_m=N_m`$ si aucune paire ne partage une case.

Choisissons une partition du cercle en $D$ intervalles de longueur $`1/D<c`$, l'un centré en zéro, les points de bord affectés arbitrairement à l'une des deux cases voisines. Pour $`N_m\le n\le T_m`$, enregistrons la case de

$$
Y_n(x)=\sum_{i<m}(x_i-M/2)\thinspace r_{n+i}\pmod1.
$$

La différence $`Y_n(x)-Y_n(x')`$ est congrue à $d\theta^n$ modulo $1$ grâce aux entiers $a_{n+i}$. La case de $z(x)$ sur la droite et les cases de $Y_n(x)$ sur le cercle déterminent donc le mot. Cette assertion n'impose encore aucune borne sur $T_m$.

**Coût en entropie.** Prenons maintenant les $x_i$ indépendants uniformes sur $`\{0,\ldots,M\}`$. Avec les logarithmes naturels, l'entropie du mot vaut $m\log(M+1)$. Par sous-additivité, si $H_n$ est l'entropie de la case de $Y_n$, on a

$$
\sum_{n=N_m}^{T_m}H_n\ \ge\ m\bigl(\log(M+1)-(1+s)\log\theta\bigr)-O_{\lambda,\theta,M,s}(1).\tag{5}
$$

Pour $`V_n=\sum_{i<m}|r_{n+i}|^2`$, l'inégalité de Hoeffding sur la somme réelle centrée donne une probabilité d'être hors de la case centrale au plus $2\exp(-1/(2D^2M^2V_n))$ lorsque $V_n>0$. Les variables sont indépendantes et la longueur de l'intervalle de valeurs du terme de rang $i$ est $M|r_{n+i}|$. Si $V_n=0$, $H_n=0$. Pour une probabilité $v$ de quitter la case centrale, $H_n\le -v\log v-(1-v)\log(1-v)+v\log(D-1)$. Ainsi, pour tout $p\ge1$, $`H_n\le C_{p,M,D}V_n^p`$ : près de zéro l'exponentielle domine toute puissance et ailleurs $H_n\le\log D$. [Hoeffding, 1963, théorème 2](https://doi.org/10.1080/01621459.1963.10500830)

Par convexité, $`V_n^p\le m^{p-1}\sum_{i<m}|r_{n+i}|^{2p}`$. En sommant sur $n$, chaque terme apparaît au plus $m$ fois. Il en résulte, pour $m$ assez grand,

$$
\sum_{k=N_m}^{T_m+m-1}|r_k|^{2p}\ \ge\ c_{p,\theta,M,s}\thinspace m^{1-p}.\tag{6}
$$

Pour $N$ donné, prendre $m=\lceil N/s\rceil$ donne $N_m\ge N$ et $m=N/s+O(1)$. Élargir la somme jusqu'à l'infini prouve (4). En particulier, la preuve ne requiert aucune mesure de transcendance pour $\theta$.

**Version uniforme en le multiplicateur.** Pour $\theta>1$ transcendant, tout $p>1$ et tout $t\ne0$, le même raisonnement donne

$$
\sum_{n\ge0}\Vert t\theta^n\Vert_{\mathbb Z}^{2p}\ \ge\thinspace
 c_{p,\theta}(1+\log^+|t|)^{1-p}.
$$

En effet, prenons la largeur $c$ pour les cases de $z(x)$ et commençons les enregistrements au rang $0$. Le nombre de cases scalaires est au plus $C_{\theta,M}\max(1,|t|)\theta^m$. Il reste donc un déficit d'entropie au moins égal à $m(\log(M+1)-\log\theta)-\log^+|t|-\log C_{\theta,M}$. Prendre $m=\lceil A_\theta (1+\log^+|t|)\rceil$ avec $A_\theta$ assez grand rend ce déficit minoré par une constante positive fois $m$. Les mêmes sommes de probabilités donnent l'inégalité. Le changement $t=\lambda\theta^N$ traite même un multiplicateur qui varie avec $N$. À titre de comparaison, Pisot donne pour $t\ge1$ un critère publié en norme du supremum, avec un seuil proportionnel à $(1+\log t)^{-1}$. [Pisot et Salem, 1964, problème II et référence à Pisot 1946](https://archive.numdam.org/item/CM_1964__16__164_0.pdf#page=5)

En particulier, pour une base réelle $\theta>1$, l'existence de $p>1$ et de $\lambda\ne0$ tels que la limite inférieure du membre de gauche de (4) soit nulle caractérise les nombres de Pisot. La borne exclut la transcendance. La finitude de la queue à un rang assure $r_n\to0$, d'où le théorème de Pisot dans le cas algébrique. Pour une base de Pisot, la formule de trace avec $\lambda=1$ donne des erreurs géométriques. [Kwapisz, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

Par exemple, une suite abstraite égale à $N_j^{-1/2}$ sur les blocs $`[N_j,2N_j)`$, avec $N_j=2^{2^j}$, et nulle ailleurs, porte une énergie quadratique égale à $1$ sur chacun de ces blocs. Pourtant, au rang $N=2N_j$, la quantité de (4) est $`O((N_j/N_{j+1})^{p-1})`$ pour chaque $p>1$. La condition (4) exclut ainsi une concentration de toute l'énergie sur de tels blocs espacés, même si les maxima de $`\sqrt n\,|r_n|`$ et les énergies de certains blocs dyadiques restent séparés de zéro.

**Application aux restes de la série signée.** Si pour $|x|=\theta$ transcendant et $y\ne0$ la série converge, posons $`U_n=\sum_{k\ge n}\sin(yx^k)`$ et prenons $\lambda=y/\pi$. Puisque $`2|r_n|\le|\sin(yx^n)|=|U_n-U_{n+1}|`$, la convexité donne $`\sum_{k\ge N}|r_k|^{2p}\le\sum_{k\ge N}|U_k|^{2p}`$. La borne (4) vaut donc aussi pour ces restes de la série. En conséquence, une convergence ordinaire dont les restes vérifient $`\liminf_N N^{p-1}\sum_{k\ge N}|U_k|^{2p}=0`$ pour un seul $p>1$ est absolue, par la classification pour les bases algébriques et pour $|x|\le1$. [Classification](https://doi.org/10.4153/CMB-2006-010-9)

**Au taux critique.** Si $|r_k|\le A/\sqrt{k}$ pour $k$ assez grand, alors, pour un $K>1$ assez grand dépendant de $\theta,A$, on a $`\liminf_N\sum_{N\le k\le KN}r_k^2>0`$. En effet, appliquer (4) avec $p=2$, puis majorer $`\sum_{k>KN}|r_k|^4`$ par $O(A^4/(KN))$. Sur la partie restante $`|r_k|^4\le A^2|r_k|^2/N`$. Dans chaque tel intervalle, une proportion minorée de ses indices vérifie même $`\sqrt k\,|r_k|\ge\eta`$ pour un $\eta>0$ fixe. Cela suit en majorant séparément $r_k^2$ par $\eta^2/N$ sur les petits termes et par $A^2/N$ sur les autres.

## Petites valeurs de polynômes à chiffres bornés

**Déduction sur papier.** Pour $M$ fixé comme ci-dessus notons $\Delta_m=\min |P(\theta)|$ sur les polynômes entiers non nuls de degré $`<m`$ et de hauteur au plus $M$. Chaque différence de deux mots est de cette forme après division par $\lambda$. Si, pour un $C>0$ et pour **tout** $m$ assez grand, $\Delta_m\ge\theta^{-Cm}$, alors $`T_m\le\max(N_m,Cm+O_{\lambda,\theta}(1))`$. En effet, le premier rang où $|d|\theta^n\ge c$ est au plus $`\lceil\log_\theta(c/(|\lambda|\Delta_m))\rceil`$ pour les paires considérées. La borne (6) avec $p=1$ donne donc, pour un $K>1$ fixé,

$$
\liminf_N\sum_{N\le k\le KN}r_k^2>0,\qquad
\sum_{k<N}r_k^2\gg_{\theta,M,C}\log N.
$$

La seconde assertion s'obtient en prenant des intervalles géométriques disjoints de rapport légèrement supérieur à $K$. En particulier, si $`\liminf_N (\log N)^{-1}\sum_{k<N}r_k^2=0`$, alors, pour chaque entier $M$ avec $M+1>\theta$, tout $C>0$ admet une infinité de $m$ et de polynômes non nuls $P_m$ de degré $`<m`$, de hauteur au plus $M$, avec $|P_m(\theta)|<\theta^{-Cm}$. C'est une contrainte diophantienne à hauteur bornée sur une telle base.

La densité dans $\mathbb R$ des valeurs des polynômes à chiffres dans $[-M,M]$ lorsque $`\theta<M+1`$ et $\theta$ n'est pas de Pisot est le théorème de Feng. Ce résultat qualitatif ne donne pas la minoration de $\Delta_m$ utilisée ici. La « séparation exponentielle » usuelle des systèmes de similitudes demande une minoration seulement pour une infinité de tailles. Avec cette hypothèse, (6) s'applique aux tailles où elle est disponible et ne fournit pas la minoration sur chaque intervalle $[N,KN]$. [Feng, théorème 1.2](https://ems.press/journals/jems/articles/13505) · [Hochman, 2014](https://doi.org/10.4007/annals.2014.180.2.7)

## Un codage par rotation et des modules convexes, sans hypothèse de vitesse

**Proposition sur papier.** Soient $\theta>1$, $\lambda\ne0$, $a_n\in\mathbb Z$ et $`r_n=\lambda\theta^n-a_n`$. Supposons qu'il existe $g\in L^1(\mathbb T)$, une fonction $f:\mathbb R/\mathbb Z\to\mathbb C$ de variation totale finie sur le cercle, et $s,\alpha\in\mathbb R$ tels que, à partir d'un certain rang,

$$
r_n=\widehat g(n) f(s+n\alpha). \tag{7}
$$

Alors $\theta$ est de Pisot. On prend les valeurs ponctuelles de $f$, y compris aux éventuels sauts, et la mesure de Haar normalisée pour $\widehat g$. En particulier, la conclusion vaut si $`u_n=|r_n|\to0`$ est finalement convexe au sens discret et si les signes sont donnés par une partition finie en intervalles d'une rotation du cercle. Aucune vitesse de décroissance de $u_n$ et aucune condition diophantienne sur $\alpha$ ne sont requises.

**Preuve.** Fixons $\varepsilon>0$. Approchons $g$ dans $L^1$ à $\varepsilon$ près par un polynôme trigonométrique $h$. Choisissons $N$ au-delà de la dernière fréquence de $h$ et du début de (7). Pour tous les entiers $i,j\ge0$, la matrice $G_{ij}=\widehat g(N+i+j)$ est représentée par des produits scalaires entre deux familles de vecteurs de normes au plus $\sqrt{\varepsilon}$. En effet on écrit son entrée comme intégrale de $e^{-2\pi i(N+i+j)t}$ contre $`(g-h)(t)\,dt`$. Les facteurs de module un et la phase du poids se répartissent entre le vecteur de ligne et celui de colonne dans $`L^2(|g-h|\,dt)`$.

Pour un mineur d'ordre $d$ de $`R_{ij}=r_{N+i+j}`$, ordonnons les indices de ligne $i$ par phase $s+(N+i)\alpha$ sur le cercle coupé en $0$. Dans chaque colonne, les valeurs $f(s+(N+i+j)\alpha)$ ont alors une variation totale au plus $`\mathrm{Var}_{\mathbb T}f`$. Elles s'écrivent, pour des coefficients $b_{kj}$ dépendant de la colonne, comme

$$
\sum_{k=1}^d b_{kj}\thinspace\mathbf1_{\mathrm{rang}(i)\ge k},
\qquad \sum_k|b_{kj}|\le D:=\Vert f\Vert_\infty+\mathrm{Var}_{\mathbb T}f.
$$

Les ex æquo donnent des valeurs identiques et ne changent pas la borne. Pour tout choix d'un seuil $k_j$ par colonne, le théorème de Pedra et Salmhofer sur les déterminants de Gram ordonnés donne

$$
\left|\det\left(G_{ij}\thinspace\mathbf1_{\mathrm{rang}(i)\ge k_j}\right)\right|
\le\varepsilon^d.
$$

Il s'agit du cas à un terme de leur théorème 1.3, le coefficient de Gram valant $\sqrt{\varepsilon}$. En développant par multilinéarité dans les colonnes et en sommant les modules, on majore donc **tout** mineur d'ordre $d$ de $R$ par $(D\varepsilon)^d$. [Pedra et Salmhofer, théorème 1.3 et définition 1.2](https://arxiv.org/pdf/0707.2810#page=3)

Posons $v_i=\theta^i$, $`0\le i<m`$. La matrice entière $`H_m=(a_{N+i+j})_{i,j<m}`$ vaut $\lambda\theta^Nvv^\top-R_m$. Dans le développement du déterminant, la partie géométrique de rang un ne contribue qu'une seule fois au plus. La borne précédente, aux ordres $m$ et $m-1$, donne

$$
|\det H_m|\le(D\varepsilon)^m+
|\lambda|\theta^N m^2\theta^{2m-2}(D\varepsilon)^{m-1}.
$$

Choisissons $\varepsilon$ assez petit pour que $\theta^2D\varepsilon<1$, et fixons ensuite le rang $N$ correspondant. Les déterminants entiers sont nuls pour tout $m$ assez grand. Le critère de Kronecker rend rationnelle sur $\mathbb Q$ la série des $a_{N+n}$. Comme $r_n\to0$ par le lemme de Riemann–Lebesgue, cette série a un pôle en $1/\theta$, d'où l'algébricité de $\theta$, puis le théorème de Pisot conclut. [Critère de Kronecker](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf) · [Kwapisz, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

**Cas des modules convexes.** On peut supprimer le préfixe fini, quitte à changer $\lambda$ et la phase $s$. Supposons donc les $u_n$ positifs ou nuls, de limite nulle, avec $`\Delta^2u_n=u_n-2u_{n+1}+u_{n+2}\ge0`$. Les différences $`d_n=u_n-u_{n+1}`$ sont décroissantes, positives ou nulles et sommables. Soit $F_{k+1}$ le noyau de Fejér de masse $1$ et de coefficients $`(1-|n|/(k+1))_+`$. La fonction

$$
g=\sum_{k\ge0}(k+1)\Delta^2u_k\thinspace F_{k+1}
$$

est positive et intégrable. En effet $`\sum_{k\ge n}(k+1-n)(d_k-d_{k+1})=\sum_{k\ge n}d_k=u_n`$, par sommation des termes positifs. À $n=0$ cela donne la somme des masses, égale à $u_0$, et pour tout $n\ge0$ cela donne $\widehat g(n)=u_n$. La proposition s'applique donc avec la fonction de signes de la rotation. Par exemple, les profils $u_n=(\log(n+c))^{-\gamma}$ avec $c>1$ et $\gamma>0$ sont décroissants, convexes et tendent vers zéro. Dans une véritable orbite de Pisot les erreurs décroissent géométriquement ; ces profils exacts avec signes de rotation sont donc impossibles même pour une base algébrique.

## Distance quadratique à un codage par rotation

**Proposition sur papier.** Supposons $\theta>1$ transcendant et $`r_n=\lambda\theta^n-a_n\to0`$, avec $\lambda\ne0$ et $a_n\in\mathbb Z$. Pour toute somme finie $b_n$ de profils de la forme $\widehat g(n)f(s+n\alpha)$ de (7), posons $`e_n=r_n-b_n`$. Les fonctions, les phases et les angles peuvent différer d'un terme à l'autre. Alors

$$
\limsup_{j\to\infty}\ \sum_{2^j\le n<2^{j+1}}|e_n|^2\ \ge\ \frac{1}{3\theta^4},
\qquad
\limsup_{L\to\infty}\ \sum_{L\le n<2L}|e_n|^2\ \ge\ \frac{1}{2\theta^4}. \tag{8}
$$

La première limite porte sur la grille dyadique fixée, la seconde sur tous les entiers $L$. Les constantes sont indépendantes des profils et du nombre de termes dans leur somme.

**Preuve.** Pour tout $\delta>0$, un décalage fixe $N$ assez grand assure que tous les mineurs de taille $d$ de la matrice $`(b_{N+i+j})_{i,j\ge0}`$ sont au plus $\delta^d$ en module. Pour un terme, cela vient de la preuve de (7). Pour une somme de $q\ge1$ termes, on vise d'abord la borne $(\delta/q^2)^d$ pour chaque terme. Dans un mineur de la somme, on affecte chaque colonne à un terme par multilinéarité, puis on développe selon les groupes de colonnes par Laplace. Il y a au plus $q^d$ affectations des colonnes et $q^d$ affectations des lignes. Chaque produit est au plus $(\delta/q^2)^d$.

Posons $`E_m=(e_{N+i+j})_{0\le i,j<m}`$. Pour $d=m$ ou $m-1$ et $m\ge2$, écrivons $`\eta_d=\|E_m\|_F/\sqrt d`$. Dans un mineur d'ordre $d$ de la matrice des restes, prenons $k$ colonnes de la perturbation $E_m$, puis choisissons $k$ lignes pour développer suivant ces colonnes. Leurs mineurs sont au plus $(d/k)^{k/2}\eta_d^k$ par Hadamard et moyenne quadratique. Comme $(d/k)^k\le\binom dk$ pour $1\le k\le d$, le module du mineur des restes est au plus

$$
\sum_{k=0}^d\binom dk^{5/2}\delta^{d-k}\eta_d^k
\ \le\ (\delta^{2/5}+\eta_d^{2/5})^{5d/2}.
$$

La dernière inégalité applique $`\sum t_k^{5/2}\le(\sum t_k)^{5/2}`$ aux termes du binôme. Pour chaque $N$ fixé, le critère de Kronecker donne une infinité de déterminants entiers $`\det(a_{N+i+j})_{i,j<m}`$ non nuls, car la série génératrice a un pôle transcendant en $1/\theta$. Le développement de rang un employé dans (7) impose donc

$$
\theta^{-2}\le
\bigl(\delta^{2/5}+(\limsup_m\Vert E_m\Vert_F/\sqrt m)^{2/5}\bigr)^{5/2}.
$$

En effet, si le membre de droite était strictement plus petit, on bornerait tous les mineurs d'ordre $d=m,m-1$ par $c^d$ pour $m$ assez grand, avec $c<\theta^{-2}$. Le développement entier serait alors de module strictement inférieur à $1$.

Notons $B$ et $`B_*`$ les deux membres de gauche de (8). Pour chaque $N$ fixé, $`\limsup_m\|E_m\|_F^2/m\le3B`$ par le comptage des poids triangulaires sur la grille dyadique. Le décalage $N$ conserve le limsup des énergies de blocs car $e_n\to0$. Pour la seconde estimation, le poids $w_m(k)=\max(0,\min(k+1,2m-1-k))$ vérifie

$$
w_m(k)=2\sum_{\ell=1}^m \mathbf1_{\ell\le k<2\ell}+O(1)
\quad(0\le k<2m).
$$

Cela se voit en comptant les entiers $\ell$ tels que $k/2<\ell\le\min(k,m)$. En sommant contre $|e_{N+k}|^2/m$, l'erreur tend vers zéro par Cesàro puisque $e_n\to0$. La moyenne des énergies des blocs $[\ell,2\ell)$ translatés a pour limite supérieure au plus $`B_*`$. On obtient donc $`\limsup_m\|E_m\|_F^2/m\le2B_*`$. Ces deux estimations sont uniformes en valeur limite pour tout décalage fixé. En faisant tendre $\delta$ vers zéro, on obtient (8). [Comptage dyadique](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)

**Application aux erreurs de signe.** Supposons $`u_n=|r_n|`$ finalement convexe. Pour tout codage fixé $`\tau_n\in\{-1,1\}`$ d'une rotation par une partition finie en intervalles, désignons par $A$ les indices où $`r_n\ne u_n\tau_n`$. En supprimant un préfixe fini, la construction avec les noyaux de Fejér permet de prendre $`b_n=u_n\tau_n`$. On peut aussi prolonger la queue convexe en arrière par des accroissements constants pour obtenir un profil convexe dès le rang zéro. Ainsi

$$
\limsup_j\sum_{\substack{2^j\le n<2^{j+1}\\
n\in A}}u_n^2
\ \ge\ \frac{1}{12\theta^4}.
$$

La borne sur les blocs $[L,2L)$ vaut $1/(8\theta^4)$. Si de plus $u_n\le C/\sqrt n$ à partir d'un certain rang, il en découle que $`\limsup_j 2^{-j}\#(A\cap[2^j,2^{j+1}))\ge1/(12C^2\theta^4)`$. Une orbite transcendante de ce type devrait donc contredire chaque codage fixé sur une proportion positive d'une infinité de blocs.

### Énergie après application d'un polynôme de décalage

Avec les mêmes hypothèses, écrivons $`S e_n=e_{n+1}`$. Pour tous polynômes unitaires complexes $P,Q$, posons $`k=\mathbf1_{P(\theta)\ne0}+\mathbf1_{Q(\theta)\ne0}`$ et $h=P(S)Q(S)e$. Les estimations sur les deux familles de blocs deviennent

$$
\limsup_{j\to\infty}\sum_{2^j\le n<2^{j+1}}|h_n|^2\ge\frac{1}{3\theta^{2k}},\qquad
\limsup_{L\to\infty}\sum_{L\le n<2L}|h_n|^2\ge\frac{1}{2\theta^{2k}}.
$$

En particulier, pour $P=Q=X-\theta$, la seconde borne vaut $1/2$ indépendamment de la base. Les coefficients de ces polynômes peuvent être réels ou complexes car les opérations suivantes préservent exactement la valeur du déterminant entier.

**Preuve sur papier.** Écrivons $`P=\sum_{t=0}^p c_t X^t`$, $c_p=1$. À gauche du Hankel entier $`H_m=(a_{N+i+j})_{i,j<m}`$, appliquons la matrice triangulaire inférieure $T_P$ donnée par $`(T_P v)_i=\sum_{t=0}^p c_t v_{i-p+t}`$, avec la convention $v_\ell=0$ si $\ell<0$. À droite, multiplions par $T_Q^\top$. Les deux matrices sont à diagonale unité. La partie géométrique est de rang au plus un, et pour $v_i=\theta^i$ on a $`(T_Pv)_i=\theta^{i-p}P(\theta)`$ dès que $i\ge p$. Les entrées de cette partie sont donc $O_{P,Q,N}(\theta^{km})$. Chaque mineur d'ordre $d$ du modèle transformé se développe par multilinéarité en lignes puis en colonnes. Une borne $\delta^d$ pour les mineurs du modèle initial donne ainsi $`(\delta\|P\|_1\|Q\|_1)^d`$, où $`\|P\|_1=\sum_t|c_t|`$.

En dehors des $p$ premières lignes et des $\deg Q$ premières colonnes, la perturbation transformée a pour entrées $h_{N+i+j-p-\deg Q}$. On prend $N\ge p+\deg Q$. À $N$ fixé, la contribution des lignes et colonnes du bord à sa norme de Frobenius au carré divisée par $m$ tend vers zéro. Chacune contient une combinaison fixe de translatés de la suite $e_n\to0$, dont la moyenne des carrés tend vers zéro. La même propriété vaut pour le bord du Hankel de $h$ décalé. On peut donc reprendre la preuve de (8) avec la norme du Hankel de $h$ et le facteur géométrique $\theta^{km}$ au lieu de $\theta^{2m}$. Le déterminant calculé reste $\det H_m$ à chaque taille.
