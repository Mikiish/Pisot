# Énergie locale de plusieurs progressions de restes

Soient \(\theta>1\) transcendante, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\), \(a_n\in\mathbb Z\). Fixons \(h\) couples **distincts** d'entiers \((p_i,j_i)\), avec \(p_i\ge1,\ j_i\ge0\), et posons \(V_m=(r_{p_im+j_i})_{i=1}^h\).

**Théorème sur papier.** Si \(|r_n|\le A/\sqrt n\) sur une queue, il existe un entier \(B>1\), un \(\delta>0\) et un \(M_0\) tels que
\[
 \sum_{M\le m<BM}|\langle c,V_m\rangle|^2
          \ \ge\ \delta\|c\|_\infty^2
       \qquad(M\ge M_0,\ c\in\mathbb R^h). \tag{1}
\]
Le choix des coefficients peut dépendre de toutes les observations de l'intervalle. La minoration vaut aussi sous l'hypothèse plus générale qu'il existe \(A>0,\ 0<\alpha\le1\) tels que, pour tout \(N\) assez grand et tout \(1\le L\le N\),
\[
                    \sum_{N\le n<N+L}r_n^2\le A^2(L/N)^\alpha . \tag{2}
\]
Le taux ponctuel donne (2) avec \(\alpha=1\). Pour des suites abstraites, \(r_n=n^{-1/4}\) aux carrés positifs et zéro ailleurs vérifie (2) avec \(\alpha=1/2\), car l'intervalle contient au plus \(1+L/\sqrt N\) carrés. La preuve antérieure d'indépendance modulo les suites dont l'énergie dyadique tend vers zéro porte sur des coefficients fixés et un limsup sur les blocs. [Indépendance simultanée à plusieurs pas](Decimations-des-restes.md#indépendance-simultanée-à-plusieurs-pas)

## Un déterminant pour une combinaison entière

Une hypothèse directement mesurable qui donne (2) est la borne \(\sum_{N\le n<2N}|r_n|^q\le C N^{1-q/2}\) pour un exposant \(q>2\), par Hölder avec \(\alpha=1-2/q\). Sous (2), \(r\in\ell^{2+\varepsilon}\) pour chaque \(\varepsilon>0\). En effet, sur un bloc dyadique son énergie est bornée et son maximum est \(O(N^{-\alpha/2})\) par le cas \(L=1\).

Pour \(k\in\mathbb Z^h\setminus\{0\}\), posons \(v_m=\langle k,V_m\rangle\) et \(u_m=\sum_i k_i a_{p_im+j_i}\). En regroupant les termes de même pas et en supprimant les groupes de coefficients tous nuls, on a
\[
                u_m+v_m=\sum_{\ell=1}^s b_\ell\beta_\ell^m,
       \qquad \beta_\ell=\theta^{p_\ell}>1,\quad 1\le s\le h .
\]
Les \(\beta_\ell\) actifs sont distincts et les \(b_\ell\) sont non nuls. En effet, pour un pas donné, \(b_\ell/\lambda\) est la valeur en \(\theta\) d'un polynôme entier non nul puisque les exposants \(j_i\) y sont distincts.

Prenons une largeur \(D=M\) et les lignes \(W_n=(u_{M+n+j})_{0\le j<D}\), \(n\ge0\). Elles engendrent \(\mathbb R^D\). Dans le cas contraire, du fait que les lignes sont entières, un polynôme rationnel non nul de degré \(<D\) annihilerait \(u\) sur la queue. En divisant l'identité par la plus grande base active à la puissance \(n\) et en passant à la limite, ce polynôme s'annulerait sur cette base transcendante. Pour \(M\) assez grand, les \(s\) premières lignes sont déjà indépendantes. Sur leurs \(s\) premières coordonnées, la matrice du signal est \(V\operatorname{diag}(b_\ell\beta_\ell^M)V^{\mathsf T}\), avec \(V\) de Vandermonde fixe et inversible. Son inverse tend vers zéro en norme et la perturbation due aux erreurs est bornée pour \(k\) fixé.

Partant de ces \(s\) lignes, choisissons à chaque étape la première ligne hors de leur espace. Ses \(s\) prédécesseurs appartiennent à l'espace courant. Pour \(L(X)=\prod_{\ell=1}^s(X-\beta_\ell)\), l'identité \(L(S)u=-L(S)v\) majore donc la distance de cette nouvelle ligne à l'espace par \(K Q_M\), où
\[
 \beta_*=\max_i\theta^{p_i},\qquad K=(1+\beta_*)^h,\qquad
 Q_M=\sup_{n\ge M}\bigg(\sum_{n\le m<n+M}|v_m|^2\bigg)^{1/2}.
\]
En effet \(L\) est unitaire et la somme des modules de ses coefficients est au plus \(K\). Chaque terme du filtre porte sur une fenêtre d'origine au moins \(M\). La norme de chacune des \(s\) premières lignes est \(\le C_k\beta_*^{2M}\), en sommant la progression géométrique de ses coordonnées et en absorbant la perturbation \(O_k(\sqrt M)\). Le déterminant entier non nul sélectionné par ces lignes vérifie alors
\[
                  1\le (C_k\beta_*^{2M})^s (K Q_M)^{M-s}.
\]
Il s'ensuit que \(\liminf Q_M^2\ge H_0=\beta_*^{-4h} K^{-2}\), **indépendamment des coefficients entiers**. Le rang de départ de l'estimation peut dépendre de \(k\). [Argument des premières sorties pour un seul pôle](Indice-des-lignes-d-arrondis.md)

## Localisation et coefficients réels

Posons \(H=H_0/2\). Pour \(\|k\|_\infty\le T\), une fenêtre de longueur \(M\) qui dépasse \(BM\) commence à un \(n\ge (B-1)M\). Chaque composante y prélève des indices dans un intervalle de longueur \(p_iM\) à partir de \(p_in+j_i\). Par (2) et l'inégalité triangulaire, son énergie après combinaison est au plus
\[
                A^2h^2T^2/(B-1)^\alpha .
\]
On choisit \(B\ge3\) assez grand pour que ce majorant soit \(<H/2\), avec \(B=O(1+T^{2/\alpha})\). Le minorant de \(Q_M\) force alors une énergie \(\ge H\) à l'intérieur de \([M,BM)\), pour \(M\) assez grand. On peut prendre le même rang pour les \(k\ne0\) d'une boîte finie.

Soit \(D_0\ge2\) entier et \(\|c\|_\infty=1\). Une coordonnée de \(c\) vaut \(\pm1\). L'approximation simultanée de Dirichlet sur les \(h-1\) autres coordonnées donne
\[
   1\le q\le D_0^{h-1},\qquad k\in\mathbb Z^h,\qquad
             \|qc-k\|_\infty\le 1/D_0 .
\]
Cela suit en plaçant les parties fractionnaires des \(D_0^{h-1}+1\) premiers multiples, zéro inclus, dans \(D_0^{h-1}\) cubes. La coordonnée entière est approchée exactement, donc \(k\ne0\). Pour \(h=1\) on prend \(q=1\) directement. Prenons \(T=D_0^{h-1}+1\), puis \(B\) comme ci-dessus. Chaque progression a sur \([M,BM)\) une énergie \(O(A^2\log(2B))\) en décomposant ses indices en intervalles dyadiques. Ainsi
\[
 \|\,\langle qc-k,V_m\rangle\,\|_{\ell^2([M,BM))}
       \le C_{h,p,j}A\sqrt{\log(2B)}/D_0 .
\]
Le majorant tend vers zéro quand \(D_0\) augmente, car \(B\) croît au plus polynomialement en \(D_0\). Fixons \(D_0\) pour lequel il est \(<\sqrt H/2\). L'inégalité triangulaire et \(q\le D_0^{h-1}\) donnent (1), par exemple avec \(\delta=H/(4D_0^{2h-2})\).

En juxtaposition d'intervalles, (1) et (2) donnent, pour toute direction fixe \(c\ne0\), une énergie cumulée d'ordre \(\log N\). En particulier
\[
                    \sum_{n<N}(a_{n+1}-\theta a_n)^2\asymp\log N .
\]
Ici \(a_{n+1}-\theta a_n=\theta r_n-r_{n+1}\) et la direction réelle choisie annule exactement le signal géométrique. Plus généralement, sous (2), une seule sous-suite de blocs de rapports \(B_M\to\infty\) et de directions unitaires \(c_M\) sur laquelle l'énergie de la combinaison tend vers zéro exclut une base transcendante. La classification aux bases algébriques force alors une base de Pisot. [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

## Sommes de sinus sur les blocs de parité récurrents

Un premier test porte sur le double de l'ordonnée, sans condition sur les parités. Pour \(v_n=\sin(2\pi\lambda(\chi\theta)^n)\), le tableau \(v_{p_i m+j_i}\) vérifie encore (1), avec des constantes adaptées sous (2). Sur les seuls \(m\) pairs, les facteurs \(\chi^{p_i m+j_i}\) sont constants pour chaque \(i\). Appliquer (1) aux couples \((2p_i,j_i)\) sur une plage contenue dans le bloc initial, en augmentant au besoin son rapport fixe \(B\). L'erreur de linéarisation \(O(|r|^3)\) a sur ce bloc une norme \(\ell^2\) tendant vers zéro, puisque les énergies sont bornées et les restes tendent vers zéro. Ainsi, par exemple, si le terme initial tend vers zéro et vérifie (2) en module, une relation
\[
        \sum_{M\le n<B_M M}
        |\sin(2yx^{2n})-t_M\sin(2yx^n)|^2\longrightarrow0
\]
sur des départs \(M\to\infty\), avec \(B_M\to\infty\) et des \(t_M\) réels arbitraires, impose que \(|x|>1\) soit de Pisot lorsque \(y\ne0\). La majoration et la minoration entre \(|s_n|\) et \(|r_n|\) sur la queue permettent d'appliquer (2) aux observations. On n'a besoin d'aucune hypothèse sur la convergence de la série à \(2y\).

L'argument précédent s'applique également aux accroissements \(v_{m+1}-v_m\) d'une combinaison \(v_m=\langle c,V_m\rangle\). Pour chaque pas \(p\), les coefficients réunis en un polynôme \(C_p(X)\) deviennent ceux de \((X^p-1)C_p(X)\). Cette transformation est injective en dimension finie, donc minore la norme des coefficients par une constante fois \(\|c\|_\infty\), même en présence de recouvrements entre progressions. En appliquant (1) à tous les couples ainsi obtenus, on minore uniformément l'énergie des accroissements. Au taux ponctuel \(O(n^{-1/2})\), pour \(\|c\|_\infty=1\), leur somme sur tout sous-intervalle de \([M,BM)\) est \(O(M^{-1/2})\) par télescopage et leur module individuel est \(O(M^{-1/2})\). Le découpage ci-dessous avec un module de Cauchy de cet ordre montre que, dans \(\gg M\) sous-intervalles disjoints de longueur bornée, la combinaison présente **à la fois une hausse et une baisse** d'amplitude au moins \(\varepsilon/\sqrt M\). Les constantes sont indépendantes de la direction choisie sur le bloc. Cette contrainte sur les vrais restes vaut indépendamment de la convergence de la série signée.

Écrivons \(s_n=\sin(\pi\lambda(\chi\theta)^n)\), \(\chi=\pm1\), \(b_n=(-1)^{a_n}\). Supposons ici \(|r_n|\le A/\sqrt n\). Fixons une longueur \(d\) et posons \(Z_m=\sum_{i<d}s_{dm+i}\). Pour chaque \(I=[M,BM)\), on peut choisir un mot \(w\in\{-1,1\}^d\), et pour chaque \(m\in I\) un signe \(g_m\). La masse des erreurs du motif, que l'on peut donc aussi lire à un signe global près, est
\[
        E_M=\sum_{m\in I}\sum_{\{i<d:\ b_{dm+i}\ne g_m w_i\}}r_{dm+i}^2 .
\]
Prenons \(B,\delta\) de (1) pour les couples \((d,i)\), \(0\le i<d\). Taylor, puis Cauchy–Schwarz sur les \(d\) sites, donnent
\[
 \left(\sum_{m\in I}|Z_m|^2\right)^{1/2}
           +2\pi\sqrt{d E_M}\ \ge\ \pi\sqrt\delta-o(1). \tag{3}
\]
En effet, le vecteur des blocs linéarisés prédits vaut \(\pi\chi^{dm}g_m\sum_i\chi^i w_i r_{dm+i}\). Son énergie est minorée par (1). Le reste cubique par bloc est \(O(M^{-3/2})\), uniformément sur \(I\) pour \(d\) fixé.

Si la série à l'ordonnée **initiale** \(\pi\lambda\) converge, soit \(\omega_N\) le supremum des modules des sommes sur les intervalles finis de la queue. Lorsque \(E_M=o(1)\), (3) impose une énergie des \(Z_m\) minorée sur ces blocs, tandis que \(\max_{m\in I}|Z_m|\le C_d/\sqrt M\). Donc \(\sum_I |Z_m|\ge c_0\sqrt M\) avec \(c_0>0\). Pour tout intervalle de cellules, la somme des \(Z_m\) est une somme de sinus consécutifs, de module \(\le\omega_{dM}\). Si \(K_M\) compte les groupes consécutifs de signes des \(Z_m\) après suppression des zéros, on obtient
\[
                         K_M\omega_{dM}\ \ge\ c_0\sqrt M .
\]
Cette conclusion vaut en particulier pour un mot de parité répété sur la queue ou sur des blocs isolés du rapport indiqué. Elle impose des changements de signe aux **sommes des cycles**, même si la parité à l'intérieur de chacun est identique.

Les signes opposés doivent aussi apparaître à petite distance avec une amplitude mesurable. Découpons \(I\) en intervalles de longueur \(L_M=\max(1,\lceil C\sqrt M\,\omega_{dM}\rceil)\), le dernier éventuellement plus court. Pour \(C\) assez grand, la somme des modules de leurs sommes est au plus \(c_0\sqrt M/2\), d'après la majoration \((BM/L_M+1)\omega_{dM}\). Ainsi la somme sur les intervalles de la plus petite des deux masses de signes est au moins \(c_0\sqrt M/4\). En négligeant les \(Z_m\) de module \(<\varepsilon/\sqrt M\), on perd au plus \(B\varepsilon\sqrt M\). Pour \(\varepsilon>0\) assez petit, il reste donc \(\gg M/L_M\) intervalles disjoints contenant à la fois un \(Z_m\ge\varepsilon/\sqrt M\) et un \(Z_{m'}\le-\varepsilon/\sqrt M\), puisque la masse par intervalle est \(O(L_M/\sqrt M)\). La convergence donne \(L_M=o(\sqrt M)\). Aucune hypothèse de sommabilité quadratique des sommes adjacentes n'est utilisée.

Ces tests n'établissent ni que les mots de parité se répètent sur les intervalles requis, ni que les compensations ainsi contraintes sont impossibles pour une vraie orbite. [Énergie d'une seule progression et signes individuels](Energie-sur-chaque-queue.md) · [Critère antérieur sous petitesse des sommes adjacentes](Parite-automatique-et-compensation.md)

## Un test rationnel sur deux blocs consécutifs

Supposons la parité \(b_n=(-1)^{a_n}\) finalement de période \(d\), avec \(\chi^d=1\). Posons
\[
 C(X)=\sum_{j<d}\chi^j b_{dm+j}X^j,\quad
 U_m=\sum_{j<d}\chi^j b_{dm+j}a_{dm+j},\quad
 \beta=\theta^d,\quad A_m=\lambda C(\theta)\beta^m .
\]
Le polynôme est pris sur la queue où il est indépendant de \(m\). On suppose \(C(\theta)\ne0\), ce qui est automatique pour \(\theta\) transcendante. Alors \(e_m=A_m-U_m=\sum_{j<d}\chi^j b_{dm+j}r_{dm+j}\to0\). Sur une queue le quotient rationnel
\[
                         F_m=\frac{U_m^2}{U_{m+1}-U_m}
\]
est défini. Si \(r\in\ell^3\), les trois conditions suivantes sont équivalentes.

1. La série \(\sum_n\sin(\pi\lambda(\chi\theta)^n)\) converge dans son ordre naturel.
2. Les points \(F_m\bmod1\) convergent sur le cercle.
3. La série de nombres rationnels \(\sum_m G_m\) converge, où
\[
 G_m=\frac{U_{m+1}(U_{m+1}^2-U_mU_{m+2})}
             {(U_{m+2}-U_{m+1})(U_{m+1}-U_m)} .
\]

Si \(C(\theta)=0\), les \(U_m\) sont des entiers tendant vers zéro. Ils s'annulent sur la queue, de même que \(e_m=-U_m\). Sous \(r\in\ell^3\) les sommes des sinus par blocs sont alors absolument sommables et la série en ordre naturel converge. Ce cas se décide directement sans former \(F_m\).

En effet, l'erreur cumulée en remplaçant les blocs \(Z_m\) par \(\pi e_m\) est absolument sommable, et les préfixes incomplets de blocs tendent vers zéro. Or
\[
 F_m-\frac{A_m}{\beta-1}
 =\frac{A_m((1-2\beta)e_m+e_{m+1})+(\beta-1)e_m^2}
        {(\beta-1)(U_{m+1}-U_m)}
 =O(|e_m|+|e_{m+1}|)=o(1).
\]
De plus \(G_m=F_{m+1}-F_m-U_m\). L'écart entre une somme de \(G_m\) et celle des \(e_m\) correspondants se réduit donc à deux erreurs de bord \(F_i-A_i/(\beta-1)\), puisque \(A_{m+1}-A_m=(\beta-1)A_m\). En particulier \(G_m\to0\). Les sommes partielles des \(G_m\) coïncident à une constante près avec \(F_m\) dans le cercle, car les \(U_m\) sont entiers. Leur convergence sur le cercle équivaut à leur convergence dans \(\mathbb R\) par relèvement des petits accroissements. Le test (2) de cette liste utilise seulement les entiers de deux cycles, sans estimer la base ni le multiplicateur à partir de valeurs flottantes. Les deux identités rationnelles et le lemme de relèvement sont compilés. [Défaut du quotient](Pisot.lean#L1757) · [Erreur du quotient](Pisot.lean#L1767) · [Relèvement](Pisot.lean#L1399)

**Dénominateurs nécessaires au taux critique.** Pour une base transcendante avec \(|r_n|\le A/\sqrt n\), écrivons \(q_m=\operatorname{den}(F_m)\) après réduction. Il existe \(B>1\) et \(c_1,c_2>0\) tels que chaque \([M,BM]\) assez tardif contient au moins \(c_1 M\) indices vérifiant \(q_m\ge c_2 M^{1/4}\).

En effet, en écrivant \(S e_m=e_{m+1}\), on a
\[
 \begin{split}
 U_{m+2}-U_{m+1}^2/U_m
    &=-(S-\beta)^2e_m-(U_{m+1}-\beta U_m)^2/U_m,\\
 G_m&=(\beta-1)^{-2}(S-\beta)^2e_m+O(\beta^{-m}).
 \end{split}
\]
La seconde formule suit de la première en multipliant par \(-U_mU_{m+1}/[(U_{m+2}-U_{m+1})(U_{m+1}-U_m)]\), qui vaut \(-(\beta-1)^{-2}+O(\beta^{-m})\). L'expression principale est une combinaison réelle des restes \(r_{dm+j}\) de polynôme \((X^d-\beta)^2C(X)/(\beta-1)^2\ne0\). L'inégalité (1) donne \(\sum_{[M,BM)}G_m^2\gg1\). Comme \(|G_m|\ll M^{-1/2}\), on a \(G_m\ne0\) à \(\gg M\) indices. À chacun d'eux, \(1/(q_m q_{m+1})\le |G_m|\), car \(G_m=F_{m+1}-F_m-U_m\). Un des deux dénominateurs est donc \(\gg M^{1/4}\), et chaque indice ne peut être retenu que deux fois.

Si en outre \(F_m\bmod1\to a/b\bmod1\), avec \(a/b\) réduit, posons \(\eta_M=\sup_{m\ge M}\|F_m-a/b\|_{\mathbb Z}\). À chaque indice ci-dessus, \(0<|G_m|<1\) exclut que les deux \(F_m,F_{m+1}\) soient congrus à \(a/b\). Celui qui ne l'est pas a un dénominateur au moins \(1/(b\eta_M)\). Pour une série convergente de module de Cauchy \(\omega_N\), \(\eta_M\ll\omega_{dM}+M^{-1/2}\), en sommant l'erreur cubique et en utilisant les deux erreurs de bord. En particulier, si \(\omega_N=O(N^{-1/2})\) et que la phase limite est rationnelle, une proportion positive de chaque bloc doit avoir \(q_m\gg\sqrt M\).

**Contrôle exact.** Pour \(\theta=(1+\sqrt5)/2,\ \lambda=2/\sqrt5,\ \chi=1\), les vrais arrondis sont \(2F^{\rm Fib}_m\) sur une queue, de parité constante. L'identité de Cassini donne pour \(d=1\)
\[
                 F_m=2F^{\rm Fib}_{m+1}
                       +\frac{2(-1)^{m+1}}{F^{\rm Fib}_{m-1}} .
\]
Le quotient converge vers zéro modulo \(1\), bien que ses dénominateurs croissent exponentiellement. Le calcul en fractions exactes des deux identités sur les 198 triples de Fibonacci doublés de départ \(2\le m\le199\) retrouve cette formule et \(G_m=F_{m+1}-F_m-U_m\). Les grands dénominateurs à eux seuls ne séparent donc pas les deux types de base.
