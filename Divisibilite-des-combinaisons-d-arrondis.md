# Diviser une combinaison entière de termes d'un germe

Soient \(\theta>1\), \(\lambda\ne0\) et \(u_n=\lambda\theta^n+r_n\) des entiers avec \(r\) borné. Supposons que \(u\) ne vérifie aucune récurrence linéaire rationnelle sur une queue. Notons \(S\) le décalage. Soient \(P\in\mathbb Z[X]\setminus\{0\}\), \(H=\sum_i|P_i|\), \(D=\deg P\), et supposons que \(q\ge1\) divise \(P(S)u_n\) pour tout \(n\ge b\). Nous mesurons la divisibilité par \(Q=q/H\). Toutes les limites ci-dessous portent sur des familles de tels triplets \((P,q,b)\) avec \(Q\to\infty\). Les arguments sont sur papier.

## Un seuil valable sans orbite homocline

Posons \(B_1=\limsup_n|u_{n+1}-\theta u_n|\), fini par hypothèse. Alors
\[
 \liminf_{Q\to\infty}
 \frac{\log^+\!\left(|\lambda|\theta^b|P(\theta)|/q\right)}{Q^2}
 \ \ge\ \frac{1}{2e\,\theta^2 B_1^2},                                      \tag{1}
\]
avec \(+\infty\) au membre de droite si \(B_1=0\) et \(\log^+0=0\). En particulier
\[
 \liminf_{Q\to\infty}\frac{b+D}{Q^2}
 \ \ge\ \frac{1}{2e\,\theta^2 B_1^2\log\theta}.
\]
L'intérêt de (1) est qu'une annulation presque exacte de \(P(\theta)\) compte, quel que soit le degré. Pour un germe non récurrent de Boyd, sa borne publiée \(B_1\le 1/[2(\theta-1)]\) donne la constante \(2(\theta-1)^2/(e\theta^2\log\theta)\) dans la seconde inégalité. [Bornes de Boyd pour les E-suites](Germes-et-decalages.md#deux-identités-de-différences)

**Preuve.** Fixons \(K>B_1\) et choisissons \(M=\max(b,N_K)\) pour que les écarts de premier ordre soient de module \(\le K\) après \(M\). La suite entière
\[
 w_n=P(S)u_{M+n}/q=\Lambda\theta^n+z_n,\qquad
 \Lambda=\lambda\theta^M P(\theta)/q
\]
vérifie \(|z_n|\le \|r\|_\infty/Q\) et \(|w_{n+1}-\theta w_n|\le K/Q\). Elle est non récurrente car une relation \(A(S)w=0\) sur une queue donnerait \(A(S)P(S)u=0\) sur une queue. C'est la non-récurrence de \(u\) qui intervient ici, même lorsque l'algébricité de \(\theta\) est inconnue.

Pour une largeur \(m\), les lignes \(W_n=(w_n,\ldots,w_{n+m-1})\) sont de rang \(m\) sur \(\mathbb Q\), sinon elles donnent une récurrence. Sélectionnons les premières lignes indépendantes. Sauf pour la première, leur distance à l'espace des lignes précédentes est au plus \(\|W_n-\theta W_{n-1}\|_2\le K\sqrt m/Q\). Si \(W_0=0\), la première ligne non nulle a elle aussi cette norme comme majorant, puisque son prédécesseur est nul. Prenons \(m=\lfloor\eta Q^2\rfloor\) avec \(\eta=1/(e\theta^2K^2)\). Le majorant est alors \(\le1/(\theta\sqrt e)<1\), impossible pour une première ligne entière non nulle. Donc \(W_0\ne0\). Son module euclidien est au plus \(C_\theta|\Lambda|\theta^m+\sqrt m\,\|r\|_\infty/Q\).

Le déterminant non nul est entier. Hadamard donne donc
\[
  1\le \big(C_\theta|\Lambda|\theta^m+O(1)\big)
          (K\sqrt m/Q)^{m-1}.
\]
Il s'ensuit \(\log|\Lambda|\ge m/2-O_{\theta,K,r}(1)\). La différence \(M-b\) est bornée indépendamment du triplet à \(K\) fixé. Diviser par \(Q^2\), puis faire \(K\downarrow B_1\), donne (1). Enfin \(|P(\theta)|\le H\theta^D\).

**Cas d'une base algébrique.** Si un polynôme entier \(F\ne0\) annule \(\theta\), on a même \(Q\le\|F\|_1\|r\|_\infty\) pour toute relation modulaire de ce type. Au-delà de cette borne, \(F(S)w=F(S)z\) aurait tous ses termes entiers de module \(<1\). Ainsi, sur le germe non récurrent \(E(7,15)\), prouver la périodicité finale modulo une suite d'entiers \(q\to\infty\) suffirait à prouver la transcendance du rapport. En effet, on prend \(P=X^T-1\), de poids 2 quelle que soit la période. Cela laisserait à établir l'existence d'un multiplicateur non nul à restes tendant vers zéro. [Non-récurrence publiée de Boyd](https://www.numdam.org/item/AST_1979__61__35_0.pdf#page=8)

## Hauteur des germes ayant un grand diviseur commun

Soit \(u\) un germe de Boyd non récurrent de rapport \(\theta>2\). Notons \(A=u_0\) son premier entier et \(g>0\) un diviseur de tous ses termes. Pour \(g\ge4\), on a l'estimation uniforme, même quand le rapport et le deuxième entier varient,
\[
 \log(A/g)+2\ \ge\
 \frac{2g^2}{e}\left(\frac{\theta-1-1/(2A)}{\theta}\right)^2
 \ \ge\ \frac{g^2}{2e}\left(1-\frac1{2A}\right)^2 .                       \tag{2a}
\]
En particulier tout germe non récurrent de rapport \(>2\) qui commence à \(A\le 2^{24}\) a un contenu au plus \(9\), sans restriction sur le deuxième terme. Pour \(g\ge10\), le dernier membre serait au moins \(100(19/20)^2/(2e)>16{,}59\), tandis que \(\log(2^{24}/10)+2<16{,}34\). À rapport fixé, (2a) donne aussi
\[
 \liminf \frac{\log(A/g)}{g^2}\ \ge\ \frac{2(\theta-1)^2}{e\theta^2}.
\]

**Preuve.** Comme \(A\ge g\), la majoration à tous rangs des quotients successifs donne \(u_{n+1}/u_n>\theta-1/(2A)\), puis \(|u_{n+1}-\theta u_n|\le K=1/[2(\theta-1-1/(2A))]\) en sommant à partir de chaque rang. Le reste canonique est borné par \(1/[2(\theta-1)]\) à tous rangs, donc \(\lambda\le A+1/2\le9A/8\). [Estimations dès le premier terme](Germes-de-meme-rapport.md#une-dynamique-à-un-seul-entier-quand-le-rapport-dépasse-deux)

Appliquons le déterminant des premières fenêtres indépendantes à \(w=u/g\), de largeur \(m=\lfloor g^2/(e\theta^2K^2)\rfloor\). On a \(\theta K\le 1/(1-1/(2A))\le8/7\), donc \(m\ge2\). La première ligne commence par l'entier positif \(A/g\). La norme du signal géométrique y est au plus \((2/\sqrt3)(\lambda/g)\theta^{m-1}\), par sommation à partir de la dernière coordonnée. Les distances suivantes sont au plus \(K\sqrt m/g\le1/(\theta\sqrt e)\). Ainsi
\[
 1\le \frac{2}{\sqrt3}\frac{\lambda}{g}e^{-(m-1)/2}
        +\frac{\sqrt m}{2g(\theta-1)}(\theta\sqrt e)^{-(m-1)} .
\]
Le second terme est \(<1/2\), puisque \(\sqrt m/g\le2/\sqrt e\), \(\theta>2\) et \(m\ge2\). D'où \(A/g\ge (2\sqrt3/9)e^{(m-1)/2}\). La partie entière coûte au plus une unité sur \(m\) et \(\log(2\sqrt3/9)>-1\), ce qui donne (2a). Garder \(\theta^{m-1}\) dans la norme de la première ligne rend les constantes indépendantes de la taille de \(\theta\).

**La primitivité permet aussi des hauteurs arbitraires à contenu fixé.** À la même base de Pisot \(\theta=1+\sqrt2\), pour chaque \(g\ge1\) il existe des germes primitifs récurrents de contenu exactement \(g\) dont le premier terme est arbitrairement grand. Ainsi la hauteur ne se majore pas en fonction du seul contenu, même à rapport fixé. [Témoins de Pell de hauteur au plus \(5g^2\)](Piles-de-germes-de-Boyd.md)

Notons \(\alpha=1-\sqrt2=-1/\theta\) et \(U_0=0,U_1=1,U_{j+2}=2U_{j+1}+U_j\). Alors \(U_{j+1}-\theta U_j=\alpha^j\) et \(F(U_j,U_{j+1})=(-1)^{j+1}\), pour \(F(a,b)=a^2+2ab-b^2\). Choisissons \(j\) tel que \(4\sqrt2\,g<\theta^j<4\sqrt2\,g\theta\). Les égalités sont impossibles par les normes algébriques. Pour \(N\to\infty\) de parité opposée à \(j\), posons \(a=U_N+U_j,\ b=U_{N+1}+U_{j+1},\ c=b-2a\). Tout diviseur commun de \(a,b\) divise \(F(U_N,U_{N+1})-F(U_j,U_{j+1})=\pm2\). Comme \(a\) est impair, \(\gcd(a,b)=1\). Par la factorisation \(F(a,b)=-(b-\theta a)(b-\alpha a)\),
\[
 g|F(a,b)|/a\ \longrightarrow\ 2\sqrt2\,g\,\theta^{-j}\ \in\ (1/(2\theta),1/2).
\]
En prolongeant \((ga,gb)\) par la récurrence de Pell, le module de \(F\) est invariant avant remise à l'échelle et les termes augmentent. L'innovation initiale, de module \(g|F(a,b)|/a\), est donc la plus grande en module sur la queue. Pour \(N\) assez grand le germe vérifie la règle de Boyd. En revanche \(c/a\to1/\theta\), donc \(g|F(a,b)|/c>1/2\) sur la queue des \(N\) considérés. L'entier \(gc\) échoue comme prédécesseur. C'est pourtant le seul prédécesseur entier possible car il est à distance \(g|F(a,b)|/b<1/4\) du centre \(ga^2/b\) pour \(N\) grand, et tout prédécesseur valide de ce germe s'en écarterait de moins de \(1/8\). Le germe est ainsi primitif, de contenu \(g\), avec \(ga\to\infty\).

## Ce qu'impose la convergence des différences d'innovations

Supposons que \(u\) soit un germe non récurrent de Boyd. Pour un pas \(t\ge1\) fixé, notons \(I_n=u_{n+2}-u_{n+1}^2/u_n\). Si \(I_{n+t}-I_n\to0\), la suite \(v=(S^t-1)u\) s'écrit \(\lambda(\theta^t-1)\theta^n+o(1)\), par l'identité de Boyd et l'inversion de \((\theta-S)^2\) sur les suites bornées. Elle reste non récurrente. Les mêmes \(P,q,b\) s'appliquent à \(v\) par commutation. Son \(B_1\) est nul, donc
\[
 \frac{b+D}{Q^2}\longrightarrow+\infty .                                      \tag{2}
\]
On peut aussi appliquer (1) avec l'amplitude réelle de \(v\). [Inversion sur les différences d'innovations](Germes-et-decalages.md#un-test-sur-les-innovations-pour-une-orbite-de-multiplicateur-déplacé)

Si en plus \((I_{n+t}-I_n)_n\in\ell^s\), \(2<s<\infty\), le dénominateur de (2) peut être remplacé par \(Q^{2s/(s-2)}\). En effet, le reste \(e_n=v_n-\lambda(\theta^t-1)\theta^n\) appartient à \(\ell^s\) par la même inversion. Pour \(M=\max(b,\lceil\log Q\rceil)\), les différences de lignes du quotient entier \(P(S)v_{M+n}/q\) ont une norme au plus
\[
 \frac{1+\theta}{Q}\,m^{1/2-1/s}\|e\|_{\ell^s([M,\infty))}.
\]
C'est Hölder sur les \(m\) coordonnées, puis la somme sur les coefficients de \(P\). Prenons \(m=\lceil Q^{2s/(s-2)}\rceil\). La borne tend vers zéro, indépendamment de \(P\). Si \(b+D=O(m)\) sur une sous-suite, la première ligne a une norme au plus \(\exp(O(m))\) alors que les \(m-1\) distances suivantes ont un produit \(\exp(-m\,\omega(1))\), impossible pour un déterminant entier non nul. Le cas d'une première ligne nulle est éliminé comme plus haut.

En particulier, si \(\Delta^2u\) a une période \(T_q\) modulo \(q\) après \(b_q\), prenons \(P=(X^{T_q}-1)(X-1)^2\), de poids \(\le8\). Pour des modules arbitraires \(q\to\infty\), l'existence d'un pas homocline imposerait \((b_q+T_q)/q^2\to\infty\). L'existence d'un pas à différences de cube sommable imposerait \((b_q+T_q)/q^6\to\infty\). Ces conditions portent sur le germe original et sont plus fortes que celles avec \(T_q\log q\) obtenues en divisant des colonnes du déterminant initial. Le pas est fixé dans chacune des deux implications. [Argument antérieur sur les modules variables](Innovations-et-periodes-modulaires.md#un-test-sur-la-différence-seconde-entière-avec-des-modules-variables)

## Taille d'une réalisation linéaire modulo des entiers variables

Soit \(h_q\) le nombre minimal de générateurs sur \(\mathbb Z/q\mathbb Z\) du module des suites \((u_{b_q+n+i}\bmod q)_{n\ge0}\) pour \(i\ge0\), avec \(h_q=+\infty\) si le module n'est pas de type fini. Sous les hypothèses initiales de la note, pour toute famille de modules \(q\to\infty\) et de départs \(b_q\),
\[
 \liminf_{q\to\infty}\frac{b_q\log\theta+h_q\log q}{q^2}
 \ge \frac1{2e\theta^2 B_1^2},\qquad B_1=\limsup_n|u_{n+1}-\theta u_n| .
\tag{5}
\]
Si \(B_1=0\), le membre de droite vaut \(+\infty\). En particulier, sur \(E(7,15)\) une réalisation par une récurrence unitaire d'ordre borné, ou une réalisation linéaire de dimension bornée, à des précisions \(q\) arbitrairement grandes doit commencer à des hauteurs \(b_q\gg q^2\). Il en va de même pour une dynamique autonome à nombre borné d'états, avec sortie dans \(\mathbb Z/q\mathbb Z\), puisque le cycle et le préfixe contiennent un nombre borné d'états. Ce résultat porte sur le module de tous les décalages et autorise des transitions, des sorties et des premiers différents d'un module au suivant. [Comparaison avec les rangs aux puissances d'un premier](Indice-des-lignes-d-arrondis.md#tous-les-décalages-au-lieu-des-décimations)

**Preuve.** Considérons les modules où \(h_q<\infty\). Pour \(K>B_1\), posons \(M=\max(b_q,N_K)\), de sorte que \(|u_{n+1}-\theta u_n|\le K\) pour \(n\ge M\). Les lignes de largeur \(d\) de la suite à partir de \(M\) ont plein rang puisque \(u\) est non récurrente. Choisissons les premières lignes indépendantes comme dans (1). La première est de norme au plus \(C\theta^{M+d}\). Si la ligne de départ est nulle, la première ligne non nulle a même une norme au plus \(K\sqrt d\), puisque sa précédente est nulle. Les distances suivantes sont au plus \(K\sqrt d\). Le déterminant entier non nul \(D_d\) des lignes choisies vérifie donc \(|D_d|\le C\theta^{M+d}(K\sqrt d)^{d-1}\).

Modulo \(q\), les colonnes appartiennent au module engendré par les restrictions des \(h_q\) générateurs aux rangs sélectionnés. En relevant ces générateurs aux entiers et en développant le déterminant par multilinéarité, chaque terme contient au moins \(d-h_q\) colonnes divisibles par \(q\) si \(h_q<d\). Les autres termes ont deux colonnes provenant d'un même générateur et s'annulent. Ainsi \(q^{(d-h_q)_+}\mid D_d\), même si \(q\) est composé. Pour \(d=\lfloor q^2/(e\theta^2K^2)\rfloor\), on obtient
\[
 q^{d-h_q}\le |D_d|\le C\theta^{M+1}q^{d-1}e^{-(d-1)/2}.
\]
On prend les logarithmes et on divise par \(q^2\). La différence \(M-b_q\) est bornée pour \(K\) fixé. Faire ensuite \(K\downarrow B_1\) donne (5).

## Énergie des innovations pour des restes bornés

Pour une suite \(f\), posons
\[
 B_{\rm d}(f)=\limsup_{j\to\infty}\sum_{2^j\le n<2^{j+1}}|f_n|^2,
 \qquad
 B_{\rm int}(f)=\limsup_{M\to\infty}\sum_{M\le n<2M}|f_n|^2 .
\]
On a \(B_{\rm d}\le B_{\rm int}\le 2B_{\rm d}\). Pour un décalage positif fixé, \(B_{\rm int}(S^hf)\le B_{\rm int}(f)\), car \([M+h,2M+h)\subset[M+h,2(M+h))\).

**Proposition sur papier.** Sous les hypothèses initiales, pour tout polynôme entier non nul \(P\) tel que \(q\mid P(S)u_n\) sur une queue, les innovations rationnelles \(I_n=u_{n+2}-u_{n+1}^2/u_n\) vérifient
\[
 B_{\rm d}\bigl(P(S)I\bigr)\ \ge\ \frac{2000}{5387}\,q^2.                 \tag{6}
\]
En particulier, pour \(E(7,15)\) et tout pas fixé \(t\ge1\), \(B_{\rm d}((I_{n+t}-I_n)_n)\ge2000/5387\). Cela vaut indépendamment de la limite des différences et de l'algébricité du rapport. [Non-récurrence publiée de \(E(7,15)\)](https://www.numdam.org/item/AST_1979__61__35_0.pdf#page=8)

**Preuve.** Modifions un préfixe pour obtenir une suite entière \(w=P(S)u/q\) sur toute la suite. Elle est non récurrente, car une relation finale pour \(w\) fournirait une relation pour \(u\). On a \(w_n=\Lambda\theta^n+z_n\) avec \(z\) bornée. Écrivons \(J=(S-\theta)^2\). Sur la queue, \(Jz=P(S)I/q+O(\theta^{-n})\) par l'identité de Boyd, puisque \(u_{n+1}-\theta u_n\) est borné. Supposons \(B_{\rm d}(P(S)I)<\infty\), ce qui donne \(B_{\rm d}(Jz)<\infty\). L'inverse de \(J\) sur les suites bornées est une somme géométrique de décalages dont les coefficients sont absolument sommables. Pour la norme \(\sup_{M\ge1}(\sum_{M\le n<2M}|f_n|^2)^{1/2}\), chaque décalage positif est une contraction par l'inclusion précédente. L'inverse donne donc \(B_{\rm d}(z)<\infty\). [Identité et inversion du filtre](Germes-et-decalages.md#deux-identités-de-différences)

Pour les tailles \(m\) dont \(H_m=(w_{i+j})_{i,j<m}\) est inversible, reprenons la matrice diagonale de poids \(D=\operatorname{diag}(\sqrt{\varphi(i/m)})\) et posons \(J_m=(S_m-\theta)^2\), où \(S_m\) est le décalage tronqué. Ces tailles sont infinies par Kronecker. Le déterminant de \(DJ_mH_mD\) a module au moins \(\theta^{2m}\prod_{i<m}\varphi(i/m)\). La partie géométrique est de rang au plus un et la norme du tout est \(O(\theta^{2m})\). Les \(m-1\) valeurs singulières restantes se majorent par celles de \(DJ_mR_mD\), où \(R_m=(z_{i+j})_{i,j<m}\). Le facteur \(\theta^{2m}\) se simplifie dans l'inégalité de produit, d'où
\[
 \prod_{i<m}\varphi(i/m)
 \le C\left(\frac{\|DJ_mR_mD\|_F^2}{m-1}\right)^{(m-1)/2}.
\]
Hormis dans les deux dernières lignes, la matrice du reste est le Hankel pondéré de \(Jz\). L'énergie de ces deux lignes, dans les deux matrices, est \(O(1)\), car les indices concernés sont dans \([m-2,2m+1]\) et les énergies dyadiques de \(z\) sont bornées. L'erreur après division par \(m\) est donc \(o(1)\). Avec les notations \(G,S\) de la note sur les poids et \(p_m=2^{\lfloor\log_2 m\rfloor}/m\), le comptage des anti-diagonales donne
\[
   \|DJ_mR_mD\|_F^2/m \le (B_{\rm d}(Jz)+\varepsilon)S(p_m,\varphi)+o(1)
\]
pour tout \(\varepsilon>0\), puisque \(\sum_{n<2m}|(Jz)_n|^2=O(\log m)\). On choisit \(\varphi\) parmi les cinq poids certifiés, avec \(S(p_m,\varphi)\le(5387/2000)G(\varphi)\). En élevant l'inégalité de produit à la puissance \(2/(m-1)\), le membre de gauche est \(G(\varphi)(1+o(1))\). On obtient \(B_{\rm d}(Jz)\ge2000/5387\) en laissant \(\varepsilon\downarrow0\), d'où (6). Cette preuve reprend les poids de la borne (5) pour une orbite homocline, avec un contrôle quadratique des lignes de bord. [Borne et poids dyadiques certifiés](Energie-dyadique-ponderee.md#tous-les-filtres-polynomiaux-et-les-innovations-rationnelles) · [Critère de Kronecker](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf#page=2)

Pour tout filtre entier fixe \(T\ne0\), on peut appliquer (6) à \(PT\). L'inégalité triangulaire et la contraction des décalages pour \(B_{\rm int}^{1/2}\) donnent alors
\[
 B_{\rm int}\bigl(T(S)I\bigr)\ \ge\ \frac{2000}{5387}\left(\frac{q}{\|P\|_1}\right)^2 .
\tag{7}
\]
Si les relations modulaires ont des rapports \(q/\|P\|_1\) non bornés, l'énergie de chaque filtre fixe des innovations a donc une limite supérieure infinie, même en blocs dyadiques fixes par \(B_{\rm int}\le2B_{\rm d}\). Cela vaut aussi pour chaque différence \(I_{n+t}-I_n\) et pour des périodes finales à modules non bornés, en prenant \(P=X^{T_q}-1\). Les inégalités (6) et (7) utilisent seulement la non-récurrence et des restes bornés. Les bornes en double logarithme de la note sur les innovations utilisent un pas homocline et contrôlent l'énergie cumulée. [Bornes avec un pas homocline](Energie-des-innovations.md#énoncé)

**Filtres à coefficients complexes.** Sous les mêmes hypothèses, pour \(A\in\mathbb C[X]\setminus\{0\}\), on a aussi
\[
 B_{\rm d}\bigl(A(S)P(S)I\bigr)\ge\frac{2000}{5387}\,q^2\mathcal M(A)^2,
 \qquad
 \limsup_n\sqrt n\,|(A(S)P(S)I)_n|\ge c_0 q\mathcal M(A),
\tag{8}
\]
où \(\mathcal M\) est la mesure de Mahler et \(c_0=0{,}93702550\ldots\). Pour le voir, si \(A(X)=c\prod_\alpha(X-\alpha)\), formons \(U_m\) en remplaçant les facteurs de racine \(|\alpha|<1\) par \(I-\alpha S_m^*\) et les autres par \(S_m-\alpha I\), avec le même coefficient \(c\). Alors \(|\det U_m|=\mathcal M(A)^m\) et ses normes sont bornées. Posons \(d=\deg A+2\) et notons \(k\) le nombre de racines strictement intérieures au disque, comptées avec multiplicité. Pour \(d\le i<m-d\), aucun des décalages intermédiaires ne sort de la matrice. On peut donc remplacer chaque \(I-\alpha S_m^*\) par \(S^{-1}(S-\alpha)\) dans le calcul de la ligne. L'entrée \((i,j)\) de \(U_mJ_mR_m\) est exactement \((A(S)Jz)_{i+j-k}\).

Dans la matrice \(DU_mJ_mH_mD\), multiplions les \(2d\) lignes de bord par \(m^{-1/2}\). Le coût au déterminant est \(m^{-d}\), asymptotiquement négligeable à la puissance \(2/(m-1)\). Comme \(z\) est bornée, ces lignes atténuées du reste apportent seulement \(O(1)\) à la norme de Frobenius au carré. L'énergie des lignes intérieures se majore par celle du Hankel pondéré de la suite \(A(S)Jz\) retardée de \(k\) rangs et précédée de \(k\) zéros. Écrivons \(f=\varphi*\varphi\), prolongée par zéro hors de \([0,2]\). Après réindexation par le rang \(n\) du filtre, le poids de convolution est \(f((n+k)/m)\). Le remplacer par \(f(n/m)\) coûte \(O_A(\log m/m)\) lorsque \(B_{\rm d}(A(S)Jz)<\infty\), car \(f\) est lipschitzienne et l'énergie cumulée est \(O(\log m)\). On retrouve le calcul pondéré avec le facteur \(\mathcal M(A)^2\). Pour la borne ponctuelle, une limite supérieure finie donne déjà cette énergie bornée par bloc. On utilise le majorant pondéré en \(1/n\) et le poids régularisé qui définit \(c_0\). Ce sont les mêmes matrices triangulaires et les mêmes calculs de poids que pour les filtres des restes d'une orbite homocline, avec l'atténuation des lignes de bord. [Réalisation matricielle et constante ponctuelle](Energie-dyadique-ponderee.md#distance-des-restes-filtrés-et-des-innovations-aux-profils-analytiques)

### Relations réelles entre les innovations de germes du même rapport

Prenons une famille finie de suites entières \(u^{(i)}_n=\lambda_i\theta^n+O(1)\), \(\lambda_i\ne0\), d'un même rapport \(\theta>1\) qui n'est pas de Pisot. Supposons \(B_{\rm int}(I^{(i)})<\infty\) pour chacune. Pour toute famille finie de décalages de ces suites, les relations réelles entre les innovations correspondantes modulo \(B_{\rm int}=0\) sont engendrées par les relations rationnelles exactes entre les suites entières décalées, prises sur une queue.

En effet, une combinaison entière \(w\) des suites décalées s'écrit \(w_n=\Lambda\theta^n+z_n\), et la même combinaison \(F\) des innovations vaut \((S-\theta)^2 z+O(\theta^{-n})\). L'inversion donne \(B_{\rm int}(z)<\infty\). Si \(w\) est récurrente sur la queue, le reste \(z\) satisfait aussi une récurrence, car tout annulateur de \(w\) annule \(\theta\) lorsque \(\Lambda\ne0\). Le reste est donc une somme de modes exponentiels-polynomiaux bornés. Sa moyenne quadratique tend vers zéro puisque ses énergies par blocs sont bornées. L'orthogonalité asymptotique des modes unitaires distincts les élimine, d'où \(z\in\ell^2\). Si \(\Lambda\ne0\), le théorème quadratique de Pisot contredit l'hypothèse sur \(\theta\). Si \(\Lambda=0\), l'intégralité montre que \(w\) est nulle sur une queue. [Critère quadratique de Pisot](https://www.numdam.org/item/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

Une combinaison non nulle sur toute queue est ainsi non récurrente. L'argument de Hankel de (6) appliqué à \(w\) et au filtre \(J\) de son reste donne \(B_{\rm d}(F)\ge2000/5387\). Une relation exacte entre les suites entières donne \(F=O(\theta^{-n})\). La même séparation dyadique s'applique à la différence des innovations de deux germes du même rapport non-Pisot et de multiplicateurs distincts. En effet, si cette différence a une énergie dyadique finie, l'inversion et l'argument de récurrence s'appliquent directement à elle, même quand les deux énergies individuelles sont infinies.

Sur une base rationnelle extraite de la famille modulo ses relations exactes, la semi-norme \(B_{\rm int}^{1/2}\) est donc uniformément minorée sur les combinaisons entières non nulles. Une dépendance réelle permettrait, par approximation simultanée de ses coefficients, de trouver une combinaison entière non nulle de semi-norme arbitrairement petite. Cela donne l'énoncé. En particulier, si \(B_{\rm int}(I)<\infty\) pour \(E(7,15)\), ses décalages sont linéairement indépendants dans cette semi-norme, qui prend la limite supérieure de l'énergie sur les intervalles \([M,2M)\). [Argument de Dirichlet pour les décimations d'une orbite homocline](Decimations-des-restes.md#indépendance-simultanée-à-plusieurs-pas)

## Diversité et facteurs premiers des rapports à plusieurs horizons

**Proposition sur papier.** Supposons \(u_n=\lambda\theta^n+r_n\), \(\lambda>0\), \(r_n\to0\) et \(\theta>1\) transcendant. Notons \(R_N=\sup_{n\ge N}|r_n|\), et, pour \(h\ge1\),
\[
 \xi_{n,h}=u_{n+h}/u_n,\qquad d_{n,h}=\theta^{-h}u_{n+h}-u_n .
\]
Fixons \(a>0\) et \(0<\varepsilon<1\). Il existe \(B>1\) et \(c>0\) tels que, sur une infinité de blocs dyadiques agrandis \([N,\lceil BN\rceil)\), **pour chaque** \(1\le h\le N^a\), on rencontre au moins \(c/R_N^2\) valeurs distinctes de \(\xi_{n,h}\) dont le numérateur ou le dénominateur réduit possède un premier supérieur à
\[
 y_N=(1-\varepsilon)\frac{\log N\,\log\log N}{\log\log\log N} .
\tag{9}
\]
Sous \(r_n=O(n^{-1/2})\), cela vaut sur chaque bloc \([N,\lceil BN\rceil)\) assez tardif, et donne \(\gg N\) rapports distincts de cette sorte pour chacun de ces horizons. La constante est uniforme en \(h\).

**Énergie par valeur du rapport.** Fixons \(1<s<\theta\), de sorte que \(u_{n+1}/u_n\ge s\) sur une queue. Si une valeur \(\xi\) de \(\xi_{n,h}\) apparaît aux rangs d'une partie non vide \(G\) du bloc, avec dernier rang \(n_*\), alors
\[
 \sum_{n\in G}|d_{n,h}|^2
 = |d_{n_*,h}|^2\sum_{n\in G}(u_n/u_{n_*})^2
 \le \frac{4R_N^2}{1-s^{-2}} .                                               \tag{10}
\]
On utilise \(d_{n,h}=u_n(\theta^{-h}\xi-1)\) sur \(G\) et \(|d_{n,h}|\le(1+\theta^{-h})R_N\). La borne porte sur les valeurs distinctes, y compris si chacune revient à des rangs éloignés.

**Énergie uniforme en l'horizon.** Il existe \(B_0>1\) et \(\delta>0\) tels que \(\sum_{N\le n<\lceil B_0N\rceil}|r_n|^2\ge\delta\) sur une infinité de blocs de départ dyadique. Sous \(r_n=O(n^{-1/2})\), une telle borne vaut pour tout départ assez grand, avec un choix convenable de \(B_0\). Prenons \(B=B_0+1\) et \(M=\lceil BN\rceil\). La relation exacte \(r_n=\theta^{-h}r_{n+h}-d_{n,h}\) se résout en \(r_n=-\sum_{j\ge0}\theta^{-hj}d_{n+jh,h}\). Pour \(n<\lceil B_0N\rceil\), les termes avec \(n+jh\ge M\) ont somme en module au plus \(2R_N\theta^{-N}/(1-\theta^{-1})\), indépendamment de \(h\). L'inégalité triangulaire dans \(\ell^2\) pour les décalages de la suite tronquée \(d_{n,h}\mathbf 1_{[N,M)}(n)\) donne
\[
 \|r\|_{\ell^2([N,\lceil B_0 N\rceil))}
 \le \frac{\|d_{\bullet,h}\|_{\ell^2([N,M))}}{1-\theta^{-1}}
      +O(\sqrt N R_N\theta^{-N}).
\]
L'énergie de \(d_{\bullet,h}\) sur le bloc agrandi est donc minorée uniformément pour tous les \(h\ge1\). [Borne dyadique des restes](Energie-dyadique-ponderee.md#choix-des-poids) · [Borne locale au taux critique](Energie-sur-chaque-queue.md#localisation-au-taux-critique-et-série-signée)

**Supports premiers.** Soit \(S_N\) l'ensemble des premiers au plus égaux à \(y_N\). Les rapports \(\xi_{n,h}\) qui sont des \(S_N\)-unités, à quelque horizon \(1\le h\le N^a\) que ce soit, ont tous la même valeur normalisée \(\xi_{n,h}^{1/h}\) dans le bloc. En effet, pour deux tels rapports, \(Y=\xi_{n,h}^k/\xi_{j,k}^h\) est une \(S_N\)-unité et \(|\log Y|=O(N^a\theta^{-N})\), car \(\log\xi_{n,h}=h\log\theta+O(\theta^{-N})\) uniformément en l'horizon. Les exposants de \(Y\) sur les nombres premiers sont \(O(N^{2\max(1,a)})\), d'après \(\log u_l=O(l)\). Le même calcul de Matveev que pour deux quotients successifs donne, si \(Y\ne1\),
\[
 \log N\le \pi(y_N)\bigl(\log30+\log\log y_N\bigr)+O(\log\log N).
\]
Le membre de droite est \((1-\varepsilon+o(1))\log N\) par le théorème des nombres premiers. On a donc \(Y=1\). À chaque horizon, (10) borne l'énergie des rapports \(S_N\)-unités par \(O(R_N^2)=o(1)\). L'énergie restante reste minorée, et (10) donne le nombre annoncé de rapports distincts qui la portent. [Matveev, corollaire 2.3](https://www.mathnet.ru/eng/im314) · [Calcul du seuil pour les rapports successifs](Facteurs-des-arrondis.md#le-plus-grand-premier-qui-subsiste-dans-le-rapport)

**Dénominateurs et PGCD.** Dans le même bloc, il y a au plus une valeur de \(\xi_{n,h}\) dont le dénominateur réduit est inférieur ou égal à \(L_{N,h}=c_1\sqrt{\theta^{N-h}/R_N}\), pour \(c_1>0\) assez petit. Deux rationnels distincts de dénominateurs au plus \(L_{N,h}\) diffèrent d'au moins \(L_{N,h}^{-2}\), alors que \(|\xi_{n,h}-\theta^h|\le C R_N\theta^{h-N}\). Cette valeur unique contribue aussi pour \(O(R_N^2)\) à l'énergie. On peut donc exiger simultanément des rapports comptés en (9) qu'ils aient un dénominateur réduit supérieur à \(L_{N,h}\), ou, de façon équivalente, \(\gcd(u_n,u_{n+h})<u_n/L_{N,h}\). Au pas un, cela place au-dessus d'un seuil de dénominateur exponentiel une part minorée de l'énergie de \(u_{n+1}-\theta u_n\).

**Nombre cumulé, uniforme en l'horizon.** Notons \(K_h(X)\) le nombre de valeurs distinctes prises par \(\xi_{n,h}\) aux rangs de départ \(n<X\) où \(u_n>0\). Avec la seule hypothèse \(r_n\to0\),
\[
 \lim_{X\to\infty}\frac{\inf_{h\ge1}K_h(X)}{\log\log X}=+\infty.
\]
En effet, à départ fixé \(N\), les termes du filtre pour lesquels \(n+jh\ge X\) ont somme en module \(O(R_X\theta^{-(X-n)})\), uniformément en \(h\). Leur norme sur \([N,X)\) est donc \(O(R_X)\). La même inversion tronquée minore \(\|d_{\bullet,h}\|_{\ell^2([N,X))}\) par une constante fois \(\|r\|_{\ell^2([N,X))}\) à cette erreur de bord près. La minoration cumulée des restes en \(\log\log X\) et (10) donnent \(K_h(X)\gg R_N^{-2}\log\log X\) uniformément en \(h\). Le départ \(N\) peut être choisi arbitrairement grand. [Minoration cumulée en double logarithme](Energie-double-logarithme.md)

**Lacune pour un ensemble de premiers fixé.** Supposons seulement \(r_n=O(1)\). Fixons \(h\) et un ensemble fini \(S\) de premiers, et supposons que \(\theta^h\) soit irrationnel, d'exposant d'irrationalité fini \(\mu_h\). Pour tout \(C>\mu_h\), il existe \(\kappa>0\) tel que, lorsque \(\xi_{n,h}\) est une \(S\)-unité et \(n\) assez grand, aucun \(\xi_{j,h}\) avec \(Cn\le j\le e^{\kappa n}\) n'est une \(S\)-unité. En effet, pour \(j\le e^{\kappa n}\) les exposants du quotient \(\xi_{j,h}/\xi_{n,h}\) sur \(S\) sont \(O(j+n)\). Si ces rapports sont distincts, Matveev donne une minoration de la forme \(|\log(\xi_{j,h}/\xi_{n,h})|\ge\exp(-C_S(1+\log(j+n)))\). Pour \(\kappa\) assez petit, elle contredit la majoration \(O(\theta^{-n})\). Les rapports sont donc égaux. Le dénominateur réduit \(q\) de ce rapport commun divise \(u_n\) et satisfait \(q\ll\theta^n\). Puisque \(\theta^h\) est irrationnel, ce dénominateur tend vers l'infini avec \(n\). Pour tout \(\mu_h<\tau<C\), on a finalement \(|\xi_{j,h}-\theta^h|\ge q^{-\tau}\gg\theta^{-\tau n}\), tandis que l'approximation au rang \(j\) donne \(|\xi_{j,h}-\theta^h|\ll_h\theta^{-j}\). Il s'ensuit \(j\le\tau n+O(1)\), ce qui exclut l'intervalle annoncé. La lacune concerne tous les rapports de pas \(h\) à facteurs dans \(S\), quel que soit le cofacteur commun des deux termes du rapport. [Lacune pour un cofacteur fixé](Facteurs-des-arrondis.md#lacune-après-une-paire-à-pas-fixé)

## Les 65 premiers coefficients d'une relation sur une fenêtre

Écrivons \(D(s)=\det(u_{s+i+j})_{0\le i,j\le64}\) pour \(E(7,15)\). Le calcul entier donne \(D(3)=114810119345\) et \(D(4)=3629424738157\), de PGCD 1. Par l'identité de l'adjugée, si \(P\) de degré \(\le64\) annule \(u\) modulo \(q\) sur les rangs impliqués par ces deux matrices, chaque coefficient est annulé modulo \(q\) par \(D(3)\) et par \(D(4)\). Bézout le rend donc nul modulo \(q\). Ce calcul vaut pour tout entier \(q\ge2\) à la fois. Sur les fenêtres de termes \([0,132]\), \([128,258]\) et \([1024,1155]\), on obtient la même exclusion en prenant les mineurs consécutifs indiqués par le programme.

Le calcul donne un obstacle fini pour ces degrés et ces fenêtres. Le passage à des fenêtres arbitrairement tardives reste ouvert, y compris pour un seul module fixé. [Programme de calcul exact, ordre linéaire et contrôle récurrent](verifier_complexite_lineaire_boyd.py)

~~~powershell
python -B verifier_complexite_lineaire_boyd.py --length 4096
~~~
