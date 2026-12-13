# Énergie des erreurs après ajustement d'un motif périodique

**Déduction sur papier.** Soit \(u\) une suite d'entiers avec \(u_n=\lambda\theta^n+R_n\), où \(\theta>1\) est transcendant, \(\lambda>0\) et \(R\) est bornée. C'est en particulier le cas d'un germe d'arrondi croissant de rapport limite \(\theta>1\). Sur la queue où \(u_n>0\), posons
\[
 I_n=u_{n+2}-\frac{u_{n+1}^2}{u_n}.
\]
On peut donner aux innovations des valeurs arbitraires aux indices initiaux où le quotient serait indéfini. Le résultat ci-dessous utilise la minoration spectrale des restes démontrée sur papier dans le projet. La borne sur \(R\) pour les germes relève du lemme de Boyd. [Minoration spectrale, formule (3)](Energie-double-logarithme.md#spectre-lorsque-lénergie-est-de-lordre-du-double-logarithme) · [Boyd, lemme 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=4)

## Énoncé

Fixons un entier \(p\ge1\). Supposons
\[
 I_{n+p}-I_n\longrightarrow0. \tag{1}
\]
Pour \(N\) et \(K\) entiers, \(K\ge0\), notons \(D_{p,K}(N)\) la plus petite somme \(\sum_{n<N}|I_n-v_n|^2\) obtenue en découpant \(\{0,\ldots,N-1\}\) en au plus \(K+1\) intervalles consécutifs et en choisissant un motif réel de période \(p\) sur chacun. Les motifs et les points de coupure peuvent dépendre de \(N\). Soit \(q\ge1\) tel que \(u_n\bmod q\) soit finalement périodique. Le choix \(q=1\) est toujours possible. Pour toute suite \(K_N=o(\log\log N)\),
\[
 \boxed{\quad \liminf_{N\to\infty}
 \frac{D_{p,K_N}(N)}{\log\log N}\ \ge\ \frac{q^2}{\log25} .\quad} \tag{2}
\]
Les logarithmes sont naturels. Avec \(K_N=0\), on soustrait sur chaque classe modulo \(p\) sa propre moyenne calculée sur le préfixe. La constante pour \(q=1\) est indépendante de la base et de la période fixée. Si les modules de périodicité finale sont non bornés, le quotient dans (2) tend vers l'infini.

Si \(I_n-v^*_n\to0\) pour un motif \(v^*\) de période \(p\), la même borne vaut pour \(K_N=O(\log\log N)\). Ce cas couvre \(R_n\to0\), qui entraîne \(I_n\to0\), et \(R_n\to c\), qui donne \(I_n\to(\theta-1)^2c\). Dans (1) seule, on n'exige aucune limite des valeurs de \(I\) sur les classes modulo \(p\).

## Passage à une orbite dont les restes tendent vers zéro

Soit \(S\) le décalage en avant et \(T=\theta-S\). Par développement du carré,
\[
 T^2R_n=I_n+A_n,\qquad A_n=\frac{(u_{n+1}-\theta u_n)^2}{u_n}=O(\theta^{-n}).
 \tag{3}
\]
En particulier \(I\) est bornée. Soit \(d\) un multiple commun de \(p\) et d'une période finale de \(u\bmod q\). Avec \(Q=S^d-1\), la somme télescopique des décalages de (1) donne \(QI_n\to0\). Posons \(B=QR/q\). Alors \(B\) est bornée, \(T^2B=(QI+QA)/q\to0\), et
\[
 B_n=\sum_{j\ge0}(j+1)\theta^{-j-2}(T^2B)_{n+j}\ \longrightarrow 0.
\]
La formule s'obtient en inversant deux fois \(\theta-S\) par une série géométrique absolument convergente sur les suites bornées. Enfin \(B_n=(u_{n+d}-u_n)/q-\mu\theta^n\), avec \(\mu=\lambda(\theta^d-1)/q>0\). Le premier terme est entier sur la queue. On peut remplacer \(-B\) par les restes \(\mu\theta^n-a_n\) d'une orbite à tous les indices en corrigeant un préfixe fini. Ce changement de signe et ces corrections ne changent aucune limite spectrale finie normalisée ci-dessous.

## Coupures et troncature des polynômes

Notons \(L_N=\log\log N\) pour \(N\) assez grand. Il suffit d'étudier une sous-suite où \(D_{p,K_N}(N)/L_N\) est borné et tend vers sa limite inférieure. Sur un découpage minimisant, prenons pour \(v_n\) la moyenne des \(I_k\) de sa classe modulo \(p\) dans son intervalle. Le minimum existe, car il y a un nombre fini de découpages et une moyenne minimise chaque somme de carrés. Posons \(J_n=I_n-v_n\) sur le préfixe. Les bornes sur \(I,v,J\) sont uniformes en \(N\). Pour une suite \(b\), écrivons \(P_N(b)(z)=\sum_{0\le n<N}b_nz^n\) et utilisons la norme \(L^2(\mathbb T,d\sigma)\), où \(\sigma\) est la mesure de Haar de masse \(1\).

* Pour toute suite \(b\) uniformément bornée, \(P_N(S^j b)-z^{-j}P_N(b)\) a au plus \(2j\) coefficients de bord uniformément bornés, pour \(j\) fixé. Cette assertion s'applique aux suites définies sur le préfixe en les prolongeant par zéro.
* Avec ce prolongement, le polynôme de Laurent \((z^{-d}-1)P_N(v)\) peut avoir des coefficients non nuls aux deux bords et à distance au plus \(d\) de chaque coupure. Ailleurs les indices \(n,n+d\) appartiennent au même intervalle et \(v_{n+d}=v_n\). Les coefficients ont module au plus \(2\sup |I|\). Leur norme quadratique est donc \(O_{d,I}(\sqrt{K_N+1})=o(\sqrt{L_N})\) si \(K_N=o(L_N)\).
* Si \(I_n-v^*_n\to0\), on peut soustraire le motif \(v^*\) avant de calculer \(D\). Cette opération ne change pas \(J\). Elle ajoute à \((z^{-d}-1)P_N(I)\) un terme de bord de norme \(O(1)\), puisque \(p\mid d\). Avec \(K_N=O(L_N)\), fixons \(\varepsilon>0\) et prenons \(H\) tel que \(|I_n-v^*_n|\le\varepsilon\) pour \(n\ge H\). Tous les motifs ajustés sur les intervalles commençant en \(H\) ou après y ont module au plus \(\varepsilon\). Au plus \(H\) intervalles commencent avant \(H\); même pour l'un d'eux qui s'étend très loin vers la droite, ses bords ne coûtent que \(O_{d,I,v^*}(1)\) chacun. La norme au carré des défauts du motif est donc \(O_{d,I,v^*}(H+1)+O_d(\varepsilon^2(K_N+1))\). Après division par \(L_N\), le passage \(N\to\infty\) puis \(\varepsilon\downarrow0\) donne encore \(o(1)\).

Par (3), Parseval, la sommabilité des carrés de \(QA\), et ces estimations,
\[
 \left\|(z^{-d}-1)P_N(J)-q(\theta-z^{-1})^2P_N(B)\right\|_2
       =o(\sqrt{L_N}). \tag{4}
\]
Comme \(\|P_N(J)\|_2^2=D_{p,K_N}(N)=O(L_N)\) et \(|\theta-z^{-1}|\ge\theta-1>0\) sur le cercle, on obtient \(\|P_N(B)\|_2^2=O(L_N)\). Cette étape permet d'appliquer la minoration spectrale même lorsque l'énergie de \(I\) avant ajustement dépasse largement \(L_N\).

## Constante indépendante du pas

Prenons des limites faibles simultanées des mesures \(|P_N(J)|^2\,d\sigma/L_N\) et \(|P_N(B)|^2\,d\sigma/L_N\), notées \(\nu_J,\nu_B\). Elles existent sur une sous-suite par bornitude des masses et compacité du cercle. Par (4) et Cauchy–Schwarz contre toute fonction continue,
\[
 |z^{-d}-1|^2\,\nu_J=q^2|\theta-z^{-1}|^4\,\nu_B.
\]
Soient \(w_J,w_B\) les densités de leurs parties absolument continues. L'égalité des mesures donne l'égalité correspondante des densités presque partout. La borne spectrale du projet s'applique à \(B\) par la construction de l'orbite et la borne sur sa norme. Elle donne \(\exp\int\log w_B\,d\sigma\ge\theta^{-4}/\log25\). Les deux facteurs du filtre ont des logarithmes intégrables, avec \(\int\log|z^{-d}-1|\,d\sigma=0\) et \(\int\log|\theta-z^{-1}|\,d\sigma=\log\theta\) par la formule de Jensen. On en tire
\[
 \nu_J(\mathbb T)\ \ge\ \int w_J\,d\sigma\
 \ge\ \exp\int\log w_J\,d\sigma\
 =q^2\theta^4\exp\int\log w_B\,d\sigma\
 \ge\ \frac{q^2}{\log25}.
\]
La masse de \(\nu_J\) est la limite des \(D_{p,K_N}(N)/L_N\) sur la sous-suite retenue. Ceci établit (2). Les corrections aux bords, les mesures auxiliaires et le rang d'application peuvent dépendre de \(d,\theta,q\). L'énoncé ne donne aucune uniformité pour une période \(p=p_N\) qui croîtrait avec \(N\).

## Ajustement d'un profil de variation libre

Gardons le pas \(d\) de la preuve et choisissons \(\tau>0\). On peut ajuster à chaque indice une valeur \(v_n\) arbitraire et inclure dans le coût la variation quadratique du profil au pas \(d\). Posons
\[
 C_{\tau,d}(N)=\min_{v\in\mathbb R^N}\left\{
 \sum_{n<N}|I_n-v_n|^2+\tau\sum_{0\le n<N-d}|v_{n+d}-v_n|^2\right\}.
\]
Alors la déduction sur papier donne
\[
 \boxed{\quad\liminf_N\frac{C_{\tau,d}(N)}{\log\log N}
 \ \ge\ \frac{q^2}{\log25}\,
 \frac{\sqrt{1+4\tau}-1}{\sqrt{1+4\tau}+1}.\quad}
\]
Cette version fait intervenir la taille des sauts du profil. Elle s'applique aussi à un profil qui varie à tous les indices.

Pour la preuve, on peut borner chaque \(v_n\) entre \(-\sup|I|\) et \(\sup|I|\), car la projection sur cet intervalle diminue chacun des deux coûts. Le minimum est donc atteint avec cette borne uniforme. Prenons un minimiseur sur une sous-suite où \(C_{\tau,d}(N)=O(L_N)\), posons \(F(z)=z^{-d}-1\), \(J=I-v\), et notons \(V\) le polynôme de coefficients \(v_{n+d}-v_n\) aux indices \(0\le n<N-d\). Par la même troncature et par (3), \(FP_N(J)+V\) diffère de \(q(\theta-z^{-1})^2P_N(B)\) par une erreur de norme \(O(1)\). Les deux premiers polynômes ont norme \(O(\sqrt{L_N})\), et \(|\theta-z^{-1}|\ge\theta-1\) donne encore la borne critique pour \(B\). Point par point,
\[
 \frac{|FP_N(J)+V|^2}{|F|^2+\tau^{-1}}
       \le |P_N(J)|^2+\tau |V|^2 .
\]
L'intégrale à droite est \(C_{\tau,d}(N)\). Après division par \(L_N\), une limite faible pour \(B\) donne à gauche
\[
 q^2\int_{\mathbb T}\frac{|\theta-z^{-1}|^4}{|F|^2+\tau^{-1}}\,d\nu_B .
\]
L'intégrande est continue et strictement positive. Jensen appliquée à la densité \(w_B\) minore l'intégrale par le produit des moyennes géométriques. Pour \(a=2+\tau^{-1}>2\), écrivons \(\gamma=(a+\sqrt{a^2-4})/2>1\), de sorte que \(|F|^2+\tau^{-1}=\gamma|1-\gamma^{-1}z^d|^2\) sur le cercle. Sa moyenne géométrique vaut donc \(\gamma\). En utilisant celle de \(|\theta-z^{-1}|^4\) et la minoration pour \(w_B\), il reste \(q^2/(\gamma\log25)\), soit la constante annoncée.

## Changements de signe d'un déterminant sur quatre entiers

**Déduction sur papier.** Soient \(u_n=\lambda\theta^n+R_n\) des entiers, avec \(\lambda>0\), \(\theta>1\) transcendant et \(R\) bornée. Supposons que pour un entier fixé \(t\ge1\), \(I_{n+t}-I_n\to0\). Pour chaque \(0\le j<t\), posons
\[
 U_k=u_{j+tk},\qquad D_k=U_{k+1}-U_k,\qquad H_k=D_kD_{k+2}-D_{k+1}^2.
\]
Si \(T_j(N)\) désigne le nombre de changements de signe dans \(H_0,\ldots,H_{N-1}\) après suppression des zéros, alors
\[
 \boxed{\displaystyle \lim_{N\to\infty}\frac{T_j(N)}{\log\log N}=+\infty.}
\]
Pour un germe de Boyd de rapport \(>1\), la non-récurrence linéaire finale et l'hypothèse \(I_{n+t}-I_n\to0\) entraînent déjà la transcendance du rapport. Une borne \(T_j(N)=O(\log\log N)\) le long d'une sous-suite infinie, sur une seule classe, exclut donc ce pas pour un tel germe non récurrent. [Critère pour le multiplicateur déplacé](Germes-et-decalages.md#un-test-sur-les-innovations-pour-une-orbite-de-multiplicateur-déplacé)

**Preuve.** Écrivons \(\beta=\theta^t\) et \(a=\lambda\theta^j\). La base \(\beta\) est transcendante et \(U_k=a\beta^k+O(1)\). La limite des différences d'innovations entraîne \(R_{n+t}-R_n\to0\) par inversion de \((S-\theta)^2\) sur les suites bornées. Ainsi \(D_k=a(\beta-1)\beta^k+o(1)\). En particulier \(U_k,D_k>0\) sur la queue. Posons
\[
 L_k=U_{k+2}-\frac{U_{k+1}^2}{U_k},\qquad
 J_k=\frac{H_k}{D_k},\qquad E_k=\frac{U_k L_k^2}{D_k U_{k+1}}.
\]
Pour toute suite positive \(X\), son innovation est \(((S-\beta)^2X)_k-(X_{k+1}-\beta X_k)^2/X_k\). Appliquée à \(U\) puis à \(D\), cette formule donne \(L_k=O(1)\) et \(J_k\to0\). Un calcul rationnel, utilisant \(U_kD_{k+1}-U_{k+1}D_k=U_kL_k\), donne
\[
 J_k=L_{k+1}-L_k-E_k,\qquad 0\le E_k=O(\beta^{-k}).
\]
Les sommes de \(J_k\) sont donc uniformément bornées sur tout intervalle de la queue. [Inversion sur les suites bornées](Germes-et-decalages.md#deux-identités-de-différences)

Appliquons la borne (2) de cette note à la suite entière \(D\), dont l'innovation est \(J\), avec \(p=1\) et sans coupure. Comme \(J_k\to0\), l'hypothèse de différence est satisfaite. Le choix du motif nul majore le minimum par \(\sum_{k<N}J_k^2\). Il en résulte, pour tout entier \(q\ge1\) tel que \(D_k\bmod q\) soit finalement périodique,
\[
 \liminf_{N\to\infty}\frac{\sum_{k<N}J_k^2}{\log\log N}\ge\frac{q^2}{\log25}.
\]
Le cas \(q=1\) suffit. Fixons \(K\) sur la queue. L'inégalité \(\sum_{K\le k<N} J_k^2\le\sup_{k\ge K}|J_k|\sum_{K\le k<N}|J_k|\), suivie de \(K\to\infty\), donne \(\sum_{k<N}|J_k|/\log\log N\to\infty\). Le même résultat vaut pour chacune des parties positive et négative puisque la somme signée est bornée. Or chaque plage de signe constant porte une masse uniformément bornée, en sommant l'identité précédente sur la plage, zéros compris. Les signes de \(J_k\) et \(H_k\) coïncident sur la queue, ce qui donne la limite annoncée. [Borne d'énergie (2)](#énoncé)

**Test sur un intervalle fini.** Pour \([A,B]\) sur la queue positive, soient \(P\) le nombre de plages de signe après suppression des zéros dans \((H_k)_{A\le k\le B}\) et \(\varepsilon=\max_{A\le k\le B}|J_k|\). La même sommation donne l'inégalité rationnelle
\[
 \sum_{k=A}^B J_k^2\ \le\ \varepsilon P
 \left(\max_{A\le k\le B+1} L_k-\min_{A\le k\le B+1} L_k+\sum_{k=A}^B E_k\right).
\]
Le test se calcule sur les seuls entiers \(U_A,\ldots,U_{B+3}\). Son usage pour exclure un pas exige un contrôle asymptotique du nombre de plages. La convergence de la série de sinus signée à l'ordonnée initiale reste une condition supplémentaire.
