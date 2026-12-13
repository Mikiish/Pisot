# Compensation des seuils et moments impairs

Les résultats qui suivent sont des déductions sur papier. Le critère de seuils s'applique à une orbite si ses restes vérifient les hypothèses indiquées. La construction de la seconde partie concerne les suites libres.

## Un critère de compensation par seuils

Soient \(u_n\to0\) une suite réelle, \(q_n\) des poids réels bornés et \(R=\sup_n|u_n|\). Pour \(0\le M<N\) et \(t>0\), posons

\[
 A_{M,N}(t)=\sum_{M\le n<N}q_n\operatorname{sgn}(u_n)\,
                      \mathbf 1_{\{|u_n|>t\}},\qquad
 D(t)=\sup_{N\ge1}|A_{0,N}(t)|.
\]

Supposons que \(\sum_n q_nu_n\) converge et que

\[
 \lim_{M\to\infty}\ \sup_{N>M}\int_0^R t^2|A_{M,N}(t)|\,dt=0. \tag{1}
\]

Alors \(\sum_n q_n\sin(Tu_n)\) converge pour tout \(T\in\mathbb R\). Une condition suffisante pour (1) est

\[
 \int_0^R t^2D(t)\,dt<\infty. \tag{2}
\]

En particulier, un majorant \(D(t)=O(t^{-\alpha})\) au voisinage de zéro avec \(\alpha<3\) suffit.

En effet, pour toute fonction impaire \(F\) localement absolument continue, une somme finie donne

\[
 \sum_{M\le n<N}q_n F(u_n)=\int_0^R F'(t)A_{M,N}(t)\,dt. \tag{3}
\]

Pour \(F(u)=\sin(Tu)-Tu\), on a \(|F'(t)|\le |T|^3t^2/2\). La condition (1) donne le critère de Cauchy pour cette série de restes. Pour déduire (1) de (2), écrivons \(R_M=\sup_{n\ge M}|u_n|\). L'intégrande de (1) est nulle au-dessus de \(R_M\) et \(|A_{M,N}(t)|\le2D(t)\). On utilise \(R_M\to0\). Plus précisément, pour un bloc fixé, l'intégrale dans (1) vaut exactement le supremum du module de (3) sur les fonctions impaires localement absolument continues vérifiant \(|F'(t)|\le t^2\) presque partout. On atteint cette valeur en prescrivant \(F'(t)=t^2\operatorname{sgn}(A_{M,N}(t))\) pour \(t>0\), puis en prolongeant \(F\) par imparité.

### Application à une orbite

Soient \(\theta>1\), \(\lambda\ne0\) et \(\lambda\theta^n=a_n+r_n\), avec \(a_n\in\mathbb Z\) et \(r_n\to0\). Soit \(\chi\in\{-1,1\}\) et \(x=\chi\theta\). Pour l'ordonnée déplacée, prenons \(u_n=r_{n+2}-r_n\) et \(q_n=\chi^n\). La somme linéaire télescope sur chaque parité. Pour \(k\in\mathbb Z\), les termes à l'ordonnée \(2\pi k\lambda(\theta^2-1)\) valent \(\chi^n\sin(2\pi k u_n)\). Si (1) ou (2) vaut pour ces \(u_n,q_n\), toutes ces séries convergent à la base \(x\). La même ordonnée convient aux deux bases lorsque le test vaut pour les deux choix de \(\chi\).

À l'ordonnée initiale \(y=\pi\lambda\), prenons \(u_n=r_n\) et \(q_n=\chi^n(-1)^{a_n}\). On a \(\sin(yx^n)=q_n\sin(\pi r_n)\). Si \(\sum_nq_n r_n\) converge et que (1) ou (2) vaut avec ces poids, la série converge à \(y\). Le même argument donne les harmoniques impaires de \(y\), car elles gardent le facteur \((-1)^{a_n}\). Pour un autre choix d'ordonnée, le poids et la linéarisation doivent être vérifiés de nouveau. [Identité aux ordonnées polynomiales](Transferts-entre-ordonnees-polynomiales.md)

Le critère porte sur les amplitudes effectivement traversées. Il autorise un déséquilibre de comptage qui croît aux petits seuils et une décroissance irrégulière des modules. [Critères de variation et d'alphabets finis](Compensations.md#variation-des-cubes-des-modules-et-changement-dordonnée)

### Un témoin sans aucune puissance sommable

Prenons des paires disjointes d'indices pairs \(L_k<R_k<L_{k+1}\) telles que les écarts entre indices marqués successifs tendent vers l'infini. Fixons \(a_k=1/\log(k+e)\) pour \(k\ge1\) et \(a_{k+1}<b_k<a_k\). Posons \(v_{L_k}=a_k\), \(v_{R_k}=-b_k\) et \(v_n=0\) ailleurs. À tout seuil \(t>0\), au plus une paire achevée apporte un déséquilibre, car les intervalles d'amplitudes \([b_k,a_k]\) sont disjoints. Un préfixe peut couper une paire supplémentaire. Ainsi \(D(t)\le2\) pour \(u=v\) et \(q_n=\chi^n\), aux deux signes. La série de \(v\) sur les indices pairs converge, car \(\sum_k(a_k-b_k)\le a_1\) et \(a_k\to0\). Celle sur les indices impairs est nulle. La suite

\[
 r_n=-\sum_{j\ge0}v_{n+2j}
\]

tend donc vers zéro et vérifie \(r_{n+2}-r_n=v_n\).

Pour tout polynôme réel non nul \(P=\sum_{i=0}^d p_iX^i\), soit \(h\) le plus petit indice avec \(p_h\ne0\). Aux rangs \(L_k-h\) assez grands, l'isolement des \(L_k\) donne \((P(S)v)_{L_k-h}=p_h a_k\), où \(S\) désigne le décalage vers l'avant. Or \(\sum_k a_k^p=\infty\) pour tout \(p>0\). Si \(P(S)r\) appartenait à \(\ell^p\), sa différence au pas deux \(P(S)v\) y appartiendrait aussi, ce qui est impossible. Le critère (2) fournit pourtant toutes les convergences de \(\sum_n\chi^n\sin(T(r_{n+2}-r_n))\) dans ce modèle libre.

## Tous les moments impairs convergent dans un modèle où tous les sinus divergent

Il existe une suite réelle \(r_n\to0\) telle que les deux propriétés suivantes valent pour \(\chi=1\) et pour \(\chi=-1\).

- Pour chaque entier impair \(q\ge1\) et tous retards fixes \(h_1,\ldots,h_q\ge0\), la série \(\sum_n\chi^n\prod_{\ell=1}^q r_{n+h_\ell}\) converge.
- Pour chaque polynôme réel \(P\ne0\) et tout réel \(T\ne0\), la série \(\sum_n\chi^n\sin\big(T(P(S)r)_n\big)\) diverge. Les sommes de certains blocs tardifs sont arbitrairement grandes en module.

### Construction des paquets

Énumérons les profils réels finis à coefficients rationnels de module au plus un, avec une infinité d'occurrences de chaque profil. Écrivons \(u_j\) pour celui du stade \(j\ge1\), de longueur \(\ell_j\), et prolongeons-le par zéro sur \(\mathbb Z\). Prenons des entiers impairs \(k_j=2j+1\) et des réels \(0<\varepsilon_j<1\) tels que

\[
 2^{k_j}(\ell_j+4j+2)k_j\varepsilon_j\longrightarrow0. \tag{4}
\]

Un paquet du stade a une longueur paire commune à tous les paquets du stade, avec \(2j\) zéros à gauche du profil et au moins \(2j\) à droite. Pour \(0\le i\le k_j\), prenons le paquet dont le profil est

\[
 (-1)^{k_j-i}i\varepsilon_j u_j
\]

avec multiplicité \(\binom{k_j}{i}\). Ces \(2^{k_j}\) paquets constituent un cycle. Le stade contient \(C_j=\lceil\varepsilon_j^{-2k_j}\rceil\) cycles successifs. On peut intercaler entre les stades des intervalles de zéros de longueur paire. Chaque paquet débute ainsi à un indice pair. Par (4), le supremum des modules sur le stade \(j\) est au plus \(k_j\varepsilon_j\to0\).

### Annulation des moments sur chaque cycle tardif

Fixons un polynôme réel \(P\) de degré \(d\), et \(q\) impair. Écrivons \(w_{j,m}=(P(S)u_j)_m\) pour \(-d\le m<\ell_j\). Pour \(j\ge d\), les réponses du filtre aux différents paquets restent à l'intérieur de leurs paquets, grâce aux marges. Leur indice de référence, au début du profil, est pair. La contribution du paquet d'indice \(i\) au moment pondéré est donc

\[
 (-1)^{k_j-i} (i\varepsilon_j)^q
              \sum_m\chi^m w_{j,m}^q .
\]

Pour \(k_j>q\), la somme sur un cycle complet est nulle, par l'identité de différence finie

\[
 \sum_{i=0}^{k_j}(-1)^{k_j-i}\binom{k_j}{i}i^q=0 .
\]

Sur n'importe quel morceau d'un cycle du stade \(j\), le module de la somme est au plus \(2^{k_j}(\ell_j+d)\|P\|_1^q(k_j\varepsilon_j)^q\), somme des valeurs absolues sur les supports possibles des réponses. Cette borne tend vers zéro par (4). Un intervalle tardif rencontre au plus deux morceaux de cycles à ses extrémités, avec seulement des cycles complets et des zéros entre les deux. Le critère de Cauchy donne donc la convergence de \(\sum_n\chi^n (P(S)r)_n^q\).

Pour obtenir les moments mixtes de degré \(q\), on applique l'identité de polarisation

\[
 q!\prod_{\ell=1}^q x_\ell
 =\sum_{A\subseteq\{1,\ldots,q\}}(-1)^{q-|A|}
       \left(\sum_{\ell\in A}x_\ell\right)^q
\]

aux \(x_\ell=r_{n+h_\ell}\). Chaque terme correspond à un polynôme \(P\) de degré fini. Les retards répétés sont autorisés. Des retards entiers de signe quelconque sur une queue se ramènent à des retards non négatifs par un décalage commun.

### Détection de chaque filtre et de chaque fréquence

Fixons \(P=\sum_{i=0}^d p_iX^i\ne0\). Il existe un profil rationnel fini \(u\) de module au plus un dont la réponse \(w=P(S)u\) possède un unique module maximal, atteint en \(m=0\). En effet, pour le profil réel proportionnel à \((p_0,\dots,p_d)\), la réponse est l'autocorrélation de la suite finie des coefficients, à un facteur constant positif près. Le module en \(m=0\) vaut ce facteur fois \(\sum_i p_i^2\). Pour \(m\ne0\), Cauchy–Schwarz donne une inégalité stricte, car une suite finie non nulle et sa translatée par \(m\ne0\), prolongées par zéro, ont des supports différents. Un facteur strictement positif assez petit place le profil réel dans \((-1,1)^{d+1}\). Une approximation rationnelle suffisamment proche conserve la stricte séparation du maximum. Ce profil rationnel revient à une infinité de stades.

Sur ces stades, fixons \(T\ne0\). La somme de sinus pondérés sur un cycle est exactement

\[
 \sum_m\chi^m\,\operatorname{Im}\big((e^{iT\varepsilon_j w_m}-1)^{k_j}\big).
\]

Pour \(k\) impair et \(z\) réel, on a

\[
 \operatorname{Im}\big((e^{iz}-1)^k\big)
 =(-1)^{(k-1)/2}z^k
    \left(\frac{\sin(z/2)}{z/2}\right)^k
    \cos(kz/2),
\]

avec le quotient prolongé en \(z=0\). Pour la liste finie \(z=T\varepsilon_j w_m\), le facteur qui multiplie \((-1)^{(k_j-1)/2}z^{k_j}\) tend uniformément vers un, puisque \(k_j\varepsilon_j\to0\). Le terme de module maximal \(|w_0|\) domine tous les autres, car chacun de leurs rapports de modules à \(|w_0|\) est strictement inférieur à un. Le module de la somme sur un cycle est ainsi au moins \(\tfrac12(|T w_0|\varepsilon_j)^{k_j}\) pour les occurrences assez tardives de ce profil.

Les \(C_j\) cycles du stade ont exactement la même somme, y compris au signe négatif, puisque leurs longueurs sont paires. Le module de la somme du stade est donc au moins

\[
 \tfrac12 C_j (|T w_0|\varepsilon_j)^{k_j}
 \ \ge\ \tfrac12 (|T w_0|/\varepsilon_j)^{k_j}\longrightarrow+\infty .
\]

Le choix du profil rationnel ne dépend que de \(P\). La même énumération couvre ainsi tous les filtres réels, et sur les stades correspondants le raisonnement vaut pour tout \(T\ne0\) fixé. Le critère de Cauchy donne la divergence annoncée.

### Lacunes et incompatibilité avec une orbite

Les conclusions du contre-modèle sont stables lorsqu'on ajoute une perturbation \(\eta\in\ell^1\). En effet, sur des arguments bornés, chaque puissance fixe et le sinus sont lipschitziens, et \(P(S)\eta\in\ell^1\) pour tout filtre fini. On peut donc enlever les zéros exacts par une perturbation très petite.

On peut aussi exclure la réalisation de ce contre-modèle par des restes d'une vraie orbite, même après une telle perturbation choisie avec \(|\eta_n|\le 2^{-(n+1)^2}\). Dans la construction, insérons après le stade \(j\) une lacune de zéros \([B_j,B_j+G_j)\) de longueur paire \(G_j\ge j(B_j+1)\). Sur la lacune, \(z_n=r_n+\eta_n\) vérifie \(|z_n|\le 2^{-(n+1)^2}\). Supposons sur une queue que \(z_n=\lambda\theta^n-a_n\) avec \(\lambda\ne0\), \(\theta>1\) et \(a_n\in\mathbb Z\). Pour trois rangs consécutifs de la lacune, la partie géométrique s'annule dans \(a_na_{n+2}-a_{n+1}^2\). Le module du déterminant restant est \(O_{\theta,\lambda}(\theta^n2^{-(n+1)^2})\). Cet entier est donc nul sur chaque lacune assez tardive.

Les quotients \(a_{n+1}/a_n\) sont alors tous égaux sur la lacune à un rationnel positif \(p/q\) en termes réduits. Comme \(q^{G_j-1}\) divise \(|a_{B_j}|\le C_{\theta,\lambda}\theta^{B_j}\) et \(G_j/B_j\to\infty\), on a \(q=1\) sur les lacunes assez tardives. Les quotients entiers ainsi obtenus tendent vers \(\theta\), qui est donc entier. Sur la queue, \(a_{n+1}-\theta a_n=\theta z_n-z_{n+1}\) est un entier qui tend vers zéro. Il s'annule finalement, donc \(z_{n+1}=\theta z_n\) et \(z_n\to0\) imposent \(z_n=0\) à partir d'un certain rang. Cela contredit la divergence des sinus pour \(P=1\).

Les annulations de moments dans ce modèle ne permettent donc pas d'échanger une somme en rangs avec le développement de Taylor d'ordre croissant. Avec une hypothèse \(P(S)r\in\ell^p\) pour un \(p\) fini, un développement d'ordre fini et les convergences de moments suffisent. Pour une vraie orbite, l'homoclinie seule ne fournit à ce jour ni ce contrôle ni le critère de seuils. [Critères par un nombre fini de moments](Derives-des-moments-impairs.md#construire-une-première-ordonnée-par-des-formes-impaires)

## Regrouper les sinus à partir des résidus des arrondis

Reprenons \(x=\chi\theta\), \(\lambda\theta^n=a_n+r_n\) et \(r_n\to0\), avec \(\theta>1\), \(\lambda\ne0\) et \(a_n\in\mathbb Z\). Posons \(b_n=(-1)^{a_n}\). Fixons une longueur \(d\), un ensemble non vide \(J\subseteq\{0,\ldots,d-1\}\) et un mot \(w_j\in\{-1,1\}\) pour \(j\in J\). Les sommes de sinus et les entiers de bloc sont

\[
\begin{aligned}
 Z_m&=\sum_{j\in J}\sin(\pi\lambda x^{dm+j}),&
 Q(X)&=\sum_{j\in J}w_jX^j,\\
 A_m&=\lambda Q(x)\theta^{dm},&
 U_m&=\sum_{j\in J}\chi^j w_j a_{dm+j}.
\end{aligned}
\]

L'erreur \(e_m=A_m-U_m=\sum_{j\in J}\chi^j w_jr_{dm+j}\) tend vers zéro. Ainsi \(U_m\) est l'entier le plus proche de \(A_m\) sur la queue. Pour chaque bloc, soit \(g_m\in\{-1,1\}\) une orientation proposée du motif. Mesurons le défaut et le recouvrement par

\[
\begin{aligned}
 H_m&=\sum_{\substack{j\in J\\ b_{dm+j}\ne g_mw_j}}|r_{dm+j}|,\\
 K_m&=\sum_{\substack{i,j\in J\\i<j}}
       |r_{dm+i}r_{dm+j}|\bigl(|r_{dm+i}|+|r_{dm+j}|\bigr).
\end{aligned}
\]

**Comparaison de bloc.** On a

\[
 \left|Z_m-\chi^{dm}g_m\sin(\pi e_m)\right|
 \le 2\pi H_m+C_dK_m. \tag{5}
\]

En effet, remplacer \(b_{dm+j}\) par \(g_mw_j\) coûte au plus \(2\pi H_m\). Les phases résiduelles signées obtenues sont \(\pi\chi^jw_jr_{dm+j}\). Pour les regrouper, on utilise

\[
 \sin(u+v)-\sin u-\sin v
 =-4\sin(u/2)\sin(v/2)\sin((u+v)/2).
\]

En ajoutant une phase \(v\) à la somme \(u\) des précédentes, le défaut est borné par \(|u v|(|u|+|v|)/2\). Avec \((\sum_i |u_i|)^2\le d\sum_i|u_i|^2\) pour les phases précédentes, la somme de ces défauts est au plus \(C_dK_m\).

### Descente signée à la base \(x^d\)

Supposons que \(J\) ait un cardinal impair et posons \(\sigma=\prod_{j\in J}w_j\). Choisissons \(g_m=\sigma\prod_{j\in J}b_{dm+j}\). Ce choix se lit modulo deux et donne un nombre pair de désaccords dans chaque bloc. Si le mot \(w\) se répète à un signe global près, \(g_m\) est exactement ce signe, quelle que soit sa suite. Comme \(\chi^jw_j\) est impair,

\[
 (-1)^{U_m}=\prod_{j\in J}b_{dm+j}=\sigma g_m.
\]

On obtient donc l'identité signée

\[
 \sin\big(\pi\lambda Q(x)(x^d)^m\big)
 =\sigma\,\chi^{dm}g_m\sin(\pi e_m). \tag{6}
\]

Si \(\sum_m(H_m+K_m)<\infty\), la série de \(Z_m\) et celle à la nouvelle base \(x^d\) et à l'ordonnée \(\pi\lambda Q(x)\) ont le même caractère de convergence. Par exemple, pour un motif exact à signe global près, \(r\in\ell^3\) suffit. Le coût \(K_m\) peut aussi être sommable lorsque les grandes amplitudes se recouvrent peu au sein des blocs. Le signe \(g_m\) peut être apériodique. Dans ce cas la congruence (6) permet de lire le masque de la nouvelle orbite, sans appliquer un raisonnement de phase destiné aux motifs périodiques. [Phases et blocs de parité périodique](Parite-et-blocs-periodiques.md)

Si \(d\) est impair et \(J=\{0,\ldots,d-1\}\), la série de \(Z_m\) converge exactement quand la série à l'ordonnée initiale \(\pi\lambda\) converge. Les derniers termes d'un bloc incomplet tendent vers zéro puisque \(d\) est fixé. Si \(d\equiv2\bmod4\) et que l'on teste les deux signes de la base initiale, on peut prendre séparément les \(j\) pairs et les \(j\) impairs. Chacun de ces ensembles a un cardinal impair. Les demi-sommes et demi-différences des deux séries initiales isolent les termes pairs et impairs, car \(\sin(\pi\lambda(-\theta)^n)=(-1)^n\sin(\pi\lambda\theta^n)\). Avec \(x=\theta\) dans (5) et (6), on obtient ainsi deux séries à la base positive \(\theta^d\). Les deux moitiés d'un bloc peuvent avoir des mots et des orientations différents.

### Un autre test d'orientation modulo \(2q\)

Pour un ensemble \(J\) de cardinal quelconque, supposons que sur la queue \(U_m\equiv c\bmod q\), où \(q\ge1\) et \(c\) sont des entiers fixés. Si l'orientation choisie vérifie \(g_m=\tau(-1)^{(U_m-c)/q}\) pour un signe fixe \(\tau\), le test utilise seulement \(U_m\bmod 2q\). On a alors

\[
 Z_m
 =q\tau\chi^{dm}\sin\!\left(\pi\frac{A_m-c}{q}\right)
 +O_d\!\left(H_m+\sum_{j\in J}|r_{dm+j}|^3\right). \tag{7}
\]

Pour le vérifier, après remplacement du motif, on linéarise les sinus du bloc puis \(q\sin(\pi e_m/q)\). Comme \(q\ge1\), les deux erreurs cubiques sont au plus \(C_d\sum_j|r_{dm+j}|^3\). Enfin, l'entier \((U_m-c)/q\) fournit exactement le signe dans (7). Pour un motif exact et un cardinal pair, \(U_m\bmod 2\) est constant. Avec \(q=2\), il reste à vérifier que l'orientation est bien codée par le résidu modulo quatre. Sous sommabilité de l'erreur dans (7), on obtient une équivalence de convergence avec la série de phase \((A_m-c)/q\). Si \(c\equiv0\bmod q\), celle-ci donne, à signe global près, la série de sinus à la base \(x^d\) et à l'ordonnée \(\pi\lambda Q(x)/q\).

### Une conséquence d'algébricité

Quel que soit le cardinal de \(J\), si \(H,K\in\ell^2\) et \(Z\in\ell^2\), la base \(\theta\) est de Pisot. En effet, (5) donne \(\sin(\pi e_m)\in\ell^2\), puis \(e_m\in\ell^2\) puisque \(e_m\to0\). Si \(Q(x)\ne0\), le critère quadratique de Pisot s'applique à \(\lambda Q(x)\) et à la base \(\theta^d\). Cela rend \(\theta\) algébrique. Si \(Q(x)=0\), le polynôme entier non nul \(Q\) donne déjà cette algébricité. Dans les deux cas, l'homoclinie initiale rend \(\theta\) Pisot par le théorème de Pisot–Vijayaraghavan en base algébrique. Les congruences (6) et (7) interviennent dans la descente signée. Pour cette conséquence quadratique, le module dans (5) élimine l'orientation \(g_m\). [Critère quadratique de Pisot](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Théorème de Pisot–Vijayaraghavan, exposé par Kwapisz](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

On a notamment \(H,K\in\ell^2\) si la somme des \(r_{dm+j}^2\) sur les désaccords est finie et si \(r\in\ell^6\). Si la série initiale converge et que l'on prend tous les indices de chaque bloc, une seule masse finie parmi les parties positive et négative des \(Z_m\) suffit à donner \(Z\in\ell^1\). La même conclusion vaut pour une moitié de parité avec convergence aux deux signes et \(d\) pair. Ainsi un blocage des signes des \(Z_m\) sur la queue force l'algébricité sous les hypothèses d'erreur indiquées. Pour une base transcendante qui satisfait ces hypothèses et donne convergence des sommes de blocs, les deux masses doivent être infinies. Ce test n'exige pas le taux \(O(n^{-1/2})\). [Contraintes d'oscillation au taux critique](Energie-locale-de-plusieurs-progressions.md#sommes-de-sinus-sur-les-blocs-de-parité-récurrents)
