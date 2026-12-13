# Une minoration en double logarithme pour tout multiplicateur

**Déduction sur papier.** Soient $\theta>1$ transcendant, $`\lambda\in\mathbb R\setminus\{0\}`$ et $a_n\in\mathbb Z$ tels que $`r_n=\lambda\theta^n-a_n\to0`$. Pour tout $N$ assez grand,

$$
\boxed{\quad E(N)=\sum_{n<N}r_n^2\ \gg_{\theta,\lambda,(a_n)}\ \log\log N.\quad}
$$

La conclusion vaut aussi, à constante près, pour $`\sum_{n<N}\sin^2(\pi\lambda(\pm\theta)^n)`$. Aucune relation algébrique entre $\theta$ et $\lambda$ ni vitesse de décroissance n'est requise. Le théorème quadratique publié de Pisot donne la divergence de $E(N)$. La vitesse ci-dessus est une déduction de ce projet. [Théorème de Pisot, chap. IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf)

## Traces et partie cyclotomique sur une lacune

Écrivons $`\mathcal H=\{m\ge1:\det(a_{i+j})_{0\le i,j<m}\ne0\}`$. Cet ensemble est infini par le critère de Kronecker et le pôle en $1/\theta$. Si $`m<M`$ sont consécutifs dans $\mathcal H$ et $M\ge m^{25}$ avec $m\to\infty$, les constructions précédentes donnent un polynôme unitaire de récurrence entier

$$
Q=X^v P C,\qquad C=\prod_q\Phi_q^{h_q}.
$$

Ici $P$ est le polynôme minimal réciproque de la racine dominante simple $\beta\to\theta$. Les $\gamma$ désignent ses conjugués autres que $\beta,\beta^{-1}$. Le facteur $C$ peut être constant. Les ordres vérifient $q\le2m^2$ car $\varphi(q)\le m$ et $\varphi(q)^2\ge q/2$. Nous utilisons les bornes déjà démontrées

$$
|\log|\gamma||\ll m\log(2m)/M,\quad
|\beta-\theta|\le e^{O(m)}\theta^{-M},\quad
|\eta-\lambda|\le(M+1)e^{O(m)}\theta^{-M},\quad
d h(\eta)=O(m\log(2m)),
$$

où $d=\deg P$ et $\eta\in\mathbb Q(\beta)$ est le coefficient de $\beta^n$. En particulier $\sum_{\sigma}\log^+|\sigma\eta|\ll m\log(2m)$, en comptant tous les plongements de $\mathbb Q(\beta)$. La borne radiale dans les deux sens utilise la réciprocité. [Préfixe et hauteur du multiplicateur](Spectre-des-restes.md#les-relations-algébriques-du-multiplicateur-et-la-fibre-au-point-réciproque) · [Réciprocité](Reciprocite-de-Pade.md)

Le prolongement suivant $Q$ est entier et coïncide avec $a$ jusqu'au rang $M+m-2$. À partir du rang $v$ il suit $PC$, qui a terme constant $\pm1$. Cette queue a donc un prolongement $b$ à tous les rangs entiers, à valeurs entières, en résolvant la récurrence à rebours. Il peut différer du préfixe d'origine aux indices $`n<v`$. Pour tout $n\in\mathbb Z$,

$$
b_n=\eta\beta^n+\eta^-\beta^{-n}
     +\sum_\gamma\eta_\gamma\gamma^n
     +\sum_{q}\sum_{\mathrm{ord}\zeta=q}p_\zeta(n)\zeta^n,\qquad \deg p_\zeta<h_q ,
$$

où $\eta_\gamma$ sont les conjugués de $\eta$ et $\eta^-$ correspond à $\beta^{-1}$. La décomposition s'obtient par les solutions élémentaires de la récurrence. Les coefficients des racines simples de $P$ sont conjugués puisque la suite et la récurrence sont rationnelles. Posons $U_m(n)=\eta\beta^n+\eta^-\beta^{-n}$.

Sur ces lacunes, l'application de Dobrowolski ne demande aucune extraction plus longue : $m\log(2m)/M=O(m^{-24}\log(2m))=o((\log(2m))^{-4})$. C'est la comparaison utilisée pour exclure tout autre facteur irréductible non cyclotomique, hormis $X$.

## Un rang où la paire réelle est loin des entiers

Sur toute suite de ces lacunes on peut extraire une sous-suite et prendre $n=n_m=O(m\log(2m))$ avec

$$
\Vert U_m(n)\Vert_{\mathbb Z}\ge\kappa>0.
$$

Si $\eta^-$ reste borné, extrayons une limite $v$. Parmi les quatre nombres $\lambda\theta^j+v\theta^{-j}$, $0\le j\le3$, l'un est non entier. Sinon leur récurrence imposerait $\theta+\theta^{-1}\in\mathbb Q$, puisque les deux termes médians ne s'annulent pas simultanément. Prenons pour $n$ cet indice fixé. Si $|\eta^-|\to\infty$, prenons le premier $n$ tel que $|\eta^-|\beta^{-n}\le\beta/(1+\beta)$. Alors $n\to\infty$, $n=O(m\log(2m))$ par la hauteur et $|\eta^-|\beta^{-n}\in(1/(1+\beta),\beta/(1+\beta)]$. De plus $\eta\beta^n=\lambda\theta^n+o(1)=a_n+o(1)$. Cette dernière estimation utilise la vraie orbite, même si $`n<v`$. Elle donne la séparation dans ce second cas également.

## Construire un polynôme à coefficients $0,\pm1$

Fixons un entier $R$ avec $m\le R$ et $M\ge R^{25}$. Pour $m$ grand, posons $L=\lceil m^6\rceil$. Pour chaque entier $T\in[R^{14},2R^{14}]$ nous allons construire un polynôme

$$
H(X)=\sum_{j=0}^L e_jX^j,\qquad e_j\in\lbrace-1,0,1\rbrace,\quad e_0=1
$$

qui tue exactement toutes les composantes cyclotomiques au pas $T$, et presque toute la contribution secondaire de $P$ au rang $n=n_m$ au sens suivant :

$$
\sum_{j=0}^{L}e_j p_\zeta(n+jT)\zeta^{n+jT}=0,\qquad
\sum_\gamma |\eta_\gamma\gamma^n H(\gamma^T)|=o(1).
\tag{1}
$$

Le $o(1)$ est uniforme en $T$. Le contrôle radial donne $1/2\le|\gamma|^{jT}\le2$ pour $0\le j\le L$, puisque $2m^6 R^{14}m\log(2m)/M=o(1)$. De même $|\gamma|^n\le2$.

Considérons les $2^{L+1}$ polynômes $`V=\sum_{j=0}^{L}v_jX^j`$ à coefficients $0,1$. Pour tout $q$ présent dans $C$, enregistrons exactement les entiers

$$
\sum_{j\equiv b\bmod q}v_j j^k,\qquad 0\le b<q,\quad 0\le k<h_q ,
$$

avec $j^0=1$. Il y en a au plus $\sum qh_q\le2m^3$, car $\sum h_q\le m$. Chacun a au plus $2(L+1)^{m+1}$ valeurs possibles. Le logarithme du nombre de listes est donc $O(m^4\log(2m))$.

Pour chaque $\gamma$, enregistrons aussi la case d'un quadrillage du plan complexe contenant $V(\gamma^T)$, avec maille $[d^2(1+|\eta_\gamma|)]^{-1}$. Les valeurs ont module au plus $2(L+1)$. Le logarithme du nombre de listes supplémentaires est

$$
O\negthinspace\left(d\log(2Ld)+\sum_\gamma\log^+|\eta_\gamma|\right)=O(m\log(2m)).
$$

Pour $m$ grand le nombre de toutes les listes est strictement inférieur à $2^{L+1}$. Prenons la différence de deux polynômes distincts de même liste. Si son premier terme non nul est d'indice $l$, divisons par $X^l$ et ajustons le signe pour avoir $e_0=1$. Les sommes des moments par classes, nulles avant division, restent nulles par translation des classes et formule du binôme. Chaque polynôme $p_\zeta(n+jT)$ est de degré $`<h_q`$ en $j$ et $\zeta^{jT}$ est constante sur chaque classe de $j\bmod q$, ce qui prouve la première égalité de (1). La division multiplie les petits écarts complexes par au plus $2$ car $|\gamma|^{-lT}\le2$. La seconde somme dans (1) est donc $O(1/d)=o(1)$, le degré $d$ tendant vers l'infini par finitude des polynômes unitaires de degré et mesure de Mahler bornés.

## Énergie entre deux échelles

Nous affirmons que, pour tout $R$ assez grand, l'une des deux propriétés suivantes est satisfaite :

$$
\mathcal H\cap[R,R^{25}]\ne\varnothing,\qquad
\sum_{R\le k<R^{25}}r_k^2\ge1. \tag{2}
$$

Sinon considérons une suite $R\to\infty$ violant les deux propriétés. Les indices consécutifs de $\mathcal H$ qui encadrent cet intervalle satisfont $`m<R`$, $`M>R^{25}`$ et $m\to\infty$. Extrayons le rang séparé $n=n_m$ ci-dessus. Pour tout $T$ dans l'intervalle de construction et $1\le j\le L$, les indices $n+jT$ appartiennent à $[R,R^{25})$. Pour chaque $j$, ils sont distincts lorsque $T$ varie. Ainsi il existe un $T$ tel que

$$
\sum_{j=1}^{L}|r_{n+jT}|^2\le\frac{L}{R^{14}}.
$$

Même si $H$ dépend de ce $T$, Cauchy–Schwarz donne $`\sum_{j=1}^{L}|e_j r_{n+jT}|\le L/R^7=o(1)`$.

Maintenant $`\sum_{j=0}^L e_jb_{n+jT}`$ est entier. La décomposition de $b$ et (1) montrent que $`\sum_{j=0}^L e_jU_m(n+jT)`$ est à distance $o(1)$ d'un entier. Aux indices positivement décalés $k=n+jT$, le terme $\eta^-\beta^{-k}$, même multiplié par $L$, est $o(1)$ car $\log^+|\eta^-|=O(m\log(2m))$ et $T\ge R^{14}$. Le terme $\eta\beta^k$ y diffère de $\lambda\theta^k$ de $O(e^{-c_\theta M})$, puisque $`k<M/3`$. Ces erreurs restent négligeables après sommation sur $L$ indices. La somme sur $j\ge1$ des $`e_jU_m(n+jT)`$ est donc elle aussi à distance $o(1)$ d'un entier, par comparaison avec $`\sum_{j\ge1}e_ja_{n+jT}`$. Comme $e_0=1$, il en résulte $`\|U_m(n)\|_{\mathbb Z}=o(1)`$, ce qui contredit sa séparation. Cela établit (2).

Pour conclure, prenons $R_1$ entier assez grand, $`R_{j+1}=2R_j^{25}`$. Pour chaque $j$ tel que $R_{j+1}\le N$, la seconde possibilité de (2) fait payer au moins une unité d'énergie sur $`[R_j,R_j^{25})`$, ou bien on choisit une taille $`m_j\in\mathcal H\cap[R_j,R_j^{25}]`$. Les intervalles de la première comptabilisation sont disjoints. Les tailles choisies dans la seconde sont au moins doublées d'une fois à l'autre et $2m_j\le N$. Leurs poids triangulaires $`w_{m_j}(k)/m_j`$ ont somme au plus $4$ en chaque $k$, tandis que chaque taille fournit $`\sum_k w_{m_j}(k)r_k^2/m_j\ge\theta^{-4}/2`$. Le nombre des deux types d'étapes est donc $O(E(N))$. Il est d'ordre $\log\log N$ par la récurrence des $R_j$. [Preuve des poids triangulaires](Spectre-des-restes.md#lacunes-des-approximants-de-padé-et-énergie-cumulée)

**Constante et énergie d'une lacune.** Sur les intervalles $[R,R^{25}]$ qui ne contiennent aucune taille de $\mathcal H$, la preuve donne même

$$
\sum_{R\le k<R^{25}}r_k^2\gg R^{14}/m^{12}\ge R^2 ,
$$

où $m$ est la taille précédente. En effet, une suite sur laquelle le quotient par $R^{14}/m^{12}$ tendrait vers zéro donnerait après moyennage $`\sum_{j=1}^{L}|e_jr_{n+jT}|=o(1)`$, et la même contradiction. Ainsi, pour toute constante fixée $K$, les étapes sans taille coûtent au moins $K$ à partir d'un certain rang. Aux étapes avec taille, la minoration de la moyenne triangulaire est $\theta^{-4}-o(1)$ et les poids ont recouvrement total au plus $4$. En notant $J$ le nombre d'étapes complètes, on obtient

$$
J\le O(1)+(K^{-1}+4/(\theta^{-4}-\varepsilon)) E(N).
$$

Comme $J/\log\log N\to1/\log 25$, puis en laissant $K\to\infty$ et $\varepsilon\downarrow0$, on trouve

$$
\liminf_{N\to\infty}\frac{E(N)}{\log\log N}\ge\frac{1}{4\theta^4\log25}.
$$

Le seuil à partir duquel l'estimation est informative peut dépendre du multiplicateur.

**Corollaire sur les récurrences.** Si $r_n=O(n^{-a})$ pour un $a>0$, les indices consécutifs de $\mathcal H$ vérifient $M\le m^{C_a}$ à partir d'un certain rang (l'exposant peut être majoré par une constante dépendant de $a$). En effet sur une suite superpolynomiale, gardons $L=m^6$ et cette fois choisissons directement $T=\lceil m^{15+7/a}\rceil$. Le budget radial et le préfixe restent valides. La somme des erreurs sur les $L$ indices est $O(L T^{-a})=o(1)$, d'où la même contradiction. Plus explicitement, le même raisonnement exclut une infinité de $M\ge m^{25+7/a}$.

## Spectre lorsque l'énergie est de l'ordre du double logarithme

**Déduction sur papier.** Soit $\sigma$ la mesure de Haar de masse $1$ du cercle $\mathbb T$. Supposons que, le long d'une sous-suite $N_j\to\infty$, $`E(N_j)/\log\log N_j`$ reste borné. Prenons une limite faible $\nu$ des mesures

$$
\frac{1}{\log\log N_j}\left|\sum_{n<N_j}r_nz^n\right|^2\thinspace d\sigma(z).
$$

Écrivons $\nu=w\sigma+\nu_s$. Alors

$$
\boxed{\qquad \exp\int_{\mathbb T}\log w\thinspace d\sigma\ \ge\ c_\theta,\qquad
c_\theta=\frac{1}{\theta^4\log25}.\qquad} \tag{3}
$$

En particulier $w>0$ presque partout. Cette conclusion s'applique à chaque limite faible finie, sans supposer l'existence de corrélations asymptotiques sur la suite entière. Le cas du polynôme constant améliore du même facteur $4$ le coefficient de la minoration scalaire précédente.

**Du déterminant aux filtres complexes.** Fixons $`P(z)=\sum_{h=0}^s p_hz^h`$ complexe avec $p_0=1$. Posons $`v_n=\sum_{h=0}^s p_h r_{n-h}`$, en prolongeant $r$ par zéro à gauche. Pour chaque taille $m\in\mathcal H$, la minoration géométrique des fenêtres

$$
W_m(z)=\frac1m\sum_{k<m}\left|\sum_{i<m}r_{k+i}z^i\right|^2
$$

et la formule de Jensen donnent $`\liminf_{m\in\mathcal H}\int|P|^2W_m\,d\sigma\ge\theta^{-4}`$. En effet $`\int\log|P|\,d\sigma\ge\log|P(0)|=0`$. Par Parseval sur chaque fenêtre, on a

$$
\int |P|^2W_m\thinspace d\sigma=
\frac1m\sum_{i,k<m}|v_{i+k}|^2+o_P(1).
$$

Les coefficients intérieurs du produit de polynômes coïncident pour $`s\le i<m`$. Les $s$ coefficients à chaque bord contribuent au plus $`C_P\,m^{-1}\sum_{l<2m+s}|r_l|^2=o(1)`$ après sommation sur $k$, pour $P$ fixé, puisque $r_l\to0$. [Minoration géométrique des fenêtres](Spectre-des-restes.md#une-minoration-sans-hypothèse-de-sommabilité)

**Comptage.** Fixons un entier $K\ge2$ et prenons $`R_{i+1}=K R_i^{25}`$. Les $J$ étapes achevées, $`R_{i+1}\le N_j`$, vérifient $J/\log\log N_j\to1/\log25$. Les étapes dont l'intervalle $`[R_i,R_i^{25}]`$ ne contient aucune taille coûtent chacune au moins $A$ en énergie à partir d'un rang dépendant de $A$, pour tout $A$ fixé, par le renforcement local. Leurs intervalles sont disjoints et $E(N_j)=O(J)$. Leur proportion tend donc vers zéro en faisant d'abord tendre $j$, puis $A$. Choisissons une taille dans chacune des autres étapes. Pour les tailles retenues, $2m\le N_j$ et deux tailles successives sont dans un rapport au moins $K$. Pour un indice $l$ fixé, le premier poids $w_m(l)/m$ non nul est au plus $1$ et vérifie $l+1\le2m$. La somme des poids suivants est au plus $2/(K-1)$. Ainsi

$$
\liminf_{j\to\infty}\frac{\sum_{n<N_j}|v_n|^2}{\log\log N_j}
\ge \frac{\theta^{-4}}{(1+2/(K-1))\log25}.
$$

La convolution du préfixe tronqué a au plus $s$ termes supplémentaires au bord droit, d'énergie $o(1)$, et ses premiers $N_j$ termes sont les $v_n$. Par convergence faible, puis en faisant tendre $K$ vers l'infini, on obtient $\int|P|^2d\nu\ge c_\theta$. Le théorème publié de prédiction de Szegő–Kolmogorov identifie l'infimum de ces intégrales sur les polynômes complexes $P(0)=1$ à $`\exp\int\log w\,d\sigma`$, même si $\nu$ a une partie singulière. Cela prouve (3). [Kolmogoroff, *Interpolation und Extrapolation von stationären zufälligen Folgen*, 1941](https://www.mathnet.ru/eng/im3775)

**Effet d'une congruence des arrondis.** Posons $\ell=\liminf_N E(N)/\log\log N$. Pour tout $`Q\in\mathbb Z[X]\setminus\{0\}`$ et tout entier $q\ge1$ tels que $`q\mid (Q(S)a)_n`$ à partir d'un certain rang, on a

$$
\boxed{\quad \ell\ \ge\ c_\theta\thinspace\frac{q^2}{\mathcal M(Q)^2},\qquad
\mathcal M(Q)=\exp\int_{\mathbb T}\log|Q|\thinspace d\sigma .\quad} \tag{4}
$$

Si $\ell$ est fini, choisissons une sous-suite de masse limite $\ell$ puis une limite spectrale $\nu$. Sur la queue, les $`(Q(S)r)_n/q`$ sont les restes d'une orbite de même base et de multiplicateur non nul $\lambda Q(\theta)/q$. La somme des carrés de ces restes est aussi $O(\log\log N_j)$, par Cauchy–Schwarz pour le filtre fixé. Un changement fini d'entiers initiaux est négligeable après normalisation. Les mesures spectrales de cette orbite tendent, le long de la même sous-suite, vers $|Q(z^{-1})|^2\nu/q^2$. En effet les erreurs de troncature du filtre portent sur un nombre fixé d'indices, leur norme $L^2$ est bornée, et la norme du polynôme non normalisé est $O(\sqrt{\log\log N_j})$. La borne (3) pour ce nouveau multiplicateur et la formule de Mahler donnent

$$
c_\theta\le\frac{\mathcal M(Q)^2}{q^2}\exp\int\log w\thinspace d\sigma
\le\frac{\mathcal M(Q)^2}{q^2}\thinspace\nu(\mathbb T).
$$

Cela donne (4). Si les arrondis sont finalement périodiques modulo $q$, on peut prendre $Q=X^h-1$ où $h$ est une période. Sa mesure de Mahler vaut $1$, indépendamment de $h$. Ainsi une périodicité finale pour des modules non bornés impose $E(N)/\log\log N\to\infty$. La même conclusion vaut si les rapports $q/\mathcal M(Q)$ dans (4) sont non bornés.

Plus précisément, si $\ell<\infty$, il existe un entier $`Q_0\le\sqrt{\ell/c_\theta}`$ tel que les modules de périodicité finale soient exactement les diviseurs de $Q_0$. En effet, ces modules incluent $1$, sont bornés par (4) et sont stables par diviseurs et par ppcm (prendre une période commune sur la queue). Pour tout premier $p\nmid Q_0$, la série formelle $\sum a_n X^n$ réduite modulo $p$ est donc irrationnelle sur $\mathbb F_p(X)$. Sur un corps fini, une récurrence linéaire pour la queue donne la périodicité finale par répétition d'un état, et toute queue périodique a une série génératrice rationnelle.

**Sinus et parité.** Pour $x=\chi\theta$, $\chi=\pm1$, à l'ordonnée $2\pi\lambda$ la suite des sinus s'écrit $\chi^n\sin(2\pi r_n)$. Sur une sous-suite d'énergie $O(\log\log N_j)$, la différence avec $2\pi\chi^nr_n$ a une énergie $o(\log\log N_j)$. Cela suit de $|\sin u-u|\le |u|^3/6$ et $r_n\to0$. Ses limites spectrales sont donc celles ci-dessus, multipliées par $4\pi^2$ et tournées selon $\chi$. À l'ordonnée initiale $\pi\lambda$, le facteur de parité $(-1)^{a_n}$ intervient. La minoration scalaire vaut pourtant directement pour toute cette série, car les carrés éliminent la parité et $`\sin^2(\pi r_n)\sim\pi^2r_n^2`$ sur les indices non nuls.

## Avec la seule convergence des restes, une borne pour chaque lacune

Sous les mêmes hypothèses et sans relation algébrique sur le multiplicateur, on a également

$$
\log M=O(m\log(2m)).
$$

L'argument d'énergie précédent contrôle les indices auxquels se voit un écart. Celui-ci borne la longueur de la récurrence elle-même, même si l'énergie sur l'intervalle est élevée.

Raisonnons sur une suite contraire telle que $\log M/(m\log(2m))\to\infty$. Reprenons la décomposition bilatérale $b$. Posons $`p_n=\mathrm{Tr}_{\mathbb Q(\beta)/\mathbb Q}(\eta\beta^n)`$ et $`c_n=b_n-p_n`$. Si $D\ge1$ est le coefficient dominant du polynôme minimal primitif de $\eta$ choisi positif, alors $D\eta$ est un entier algébrique et $\log D\le d h(\eta)\ll m\log(2m)$. Puisque $\beta$ est une unité, $D c_n\in\mathbb Z$ à tous les rangs. La suite $c$ est annulée par $`C=\prod_q\Phi_q^{h_q}`$.

Posons $`B=\mathrm{ppcm}\{q:h_q>0\}`$, avec $B=1$ dans le cas vide. Alors $\log B\le2m\log(2m)$ et $(S^B-1)^m c=0$. Si $K=Dm!$, tous les $\binom K j$ pour $1\le j\le m$ sont divisibles par $D$, car $\binom K j=(K/j)\binom{K-1}{j-1}$. Par la formule du binôme pour $S^{BK}$, appliquée à la suite entière $Dc$, on trouve $`c_{n+BK}-c_n\in\mathbb Z`$ pour tout $n$. Cet argument inclut les racines multiples.

Prenons $T_0=m^2 BK$. Sur le cercle unité, appliquons le principe des tiroirs aux phases $(\gamma/|\gamma|)^{T_0}$, avec une subdivision en $\lceil 10d^2(1+|\eta_\gamma|)\rceil$ intervalles pour la coordonnée $\gamma$. On obtient un multiple $t\ge T_0$ de $T_0$ tel que

$$
\log t\le\log T_0+O(d\log(2d))+\sum_\gamma\log^+|\eta_\gamma|
=O(m\log(2m)),\qquad
\sum_\gamma|\eta_\gamma|\thinspace|(\gamma/|\gamma|)^t-1|=O(1/d).
$$

Ainsi $t\le M^{o(1)}$. Pour le rang séparé $n=O(m\log(2m))$, on a $|\gamma|^n\le2$ et $`\sum_\gamma|\eta_\gamma|\le\exp(O(m\log(2m)))`$. La borne $|\log|\gamma||\ll m\log(2m)/M$ donne donc

$$
\sum_\gamma |\eta_\gamma\gamma^n(\gamma^t-1)|=o(1).
$$

Or $`b_{n+t}-b_n`$ et $`c_{n+t}-c_n`$ sont entiers. Il vient $`\|U_m(n+t)-U_m(n)\|_{\mathbb Z}=o(1)`$. Enfin $n+t\ge m^2$, $`n+t<M/3`$, donc $\eta^-\beta^{-n-t}=o(1)$ et $\eta\beta^{n+t}=\lambda\theta^{n+t}+o(1)=a_{n+t}+o(1)$. Ceci contredit la séparation de $U_m(n)$.
