# Niveaux uniformes des sommes partielles harmoniques

Soient \(x\in\mathbb R\) avec \(\theta=|x|>1\), \(\chi=\operatorname{sgn}(x)\) et \(\lambda\in\mathbb R\setminus\{0\}\). Pour les ordonnées \(k\pi\lambda\), \(k\ge1\), posons

\[
S_N(k)=\sum_{0\le n<N}\sin(k\pi\lambda x^n),\qquad
E_A=\{k\ge1:\sup_{N\ge0}|S_N(k)|\le A\}\quad(A\ge0).
\]

La densité de Banach supérieure d'un ensemble d'entiers positifs est

\[
\overline d_{\mathrm B}(E)=\limsup_{H\to\infty}\ \sup_{M\ge0}
\frac{\#(E\cap\{M+1,\ldots,M+H\})}{H}.
\]

**Critère sur papier.** Supposons \(\|\lambda\theta^n\|_{\mathbb Z}\to0\). Les trois conditions suivantes sont équivalentes.

1. Il existe \(A<\infty\) tel que \(\overline d_{\mathrm B}(E_A)>0\).
2. \(\theta\) est entier.
3. \(\lambda\theta^n\) est entier à partir d'un certain rang.

En particulier, le même critère vaut avec la densité naturelle supérieure. Dans le cas entier, un même \(E_A\) contient tous les entiers positifs. Le résultat concerne une borne commune à plusieurs harmoniques. La convergence pour chaque \(k\) donne une borne qui peut dépendre de \(k\).

## Base transcendante et borne sur les préfixes

Posons \(u_n=(\lambda/2)\theta^n\). On a \(\sin(k\pi\lambda x^n)=\chi^n\sin(2\pi ku_n)\). Si \(\theta\) est transcendant, l'application \(P\mapsto(\lambda/2)P(\theta)\) de \(\mathbb Q[X]\) dans \(\mathbb R\) est injective. L'ensemble des \(P\) dont l'image appartient à \(\mathbb Q\) est donc un espace de dimension au plus un. S'il est non nul, choisissons \(n_0\) strictement supérieur au degré de son générateur. Sinon, prenons \(n_0=0\). Une relation non triviale entre \(1,u_{n_0},\ldots,u_{n_0+L-1}\) fournirait dans cet espace un polynôme non nul divisible par \(X^{n_0}\), ce qui est impossible. La même indépendance vaut pour tout \(L\ge1\).

Les vecteurs \((ku_{n_0},\ldots,ku_{n_0+L-1})\bmod1\) s'équidistribuent sur le tore \(\mathbb T^L\), uniformément sur les intervalles translatés de \(k\). En effet, pour chaque caractère non trivial, la moyenne sur \(M<k\le M+H\) est une somme géométrique divisée par \(H\), de module \(O(H^{-1})\) indépendamment de \(M\). L'approximation trigonométrique étend le résultat aux fonctions continues. Pour un fermé, des majorants continus de son indicatrice donnent une borne supérieure uniforme par sa mesure de Haar. Pour un ensemble de bord de mesure nulle, la proportion converge uniformément vers sa mesure.

Notons \(U_1,\ldots,U_m\) des variables indépendantes uniformes sur \([0,1]\), et posons

\[
Y_m=\sum_{i=1}^m\sin(2\pi U_i),\qquad p_m(A)=\mathbb P(|Y_m|\le2A).
\]

Pour \(J,m\ge1\), les accroissements des sommes partielles sur les \(J\) blocs consécutifs de longueur \(m\) commençant en \(n_0\) ont, dans la limite de densité en \(k\), la loi de \(J\) copies indépendantes de \(Y_m\). Cela vaut pour les deux signes \(\chi\) puisque la loi de chaque sinus est symétrique. Chaque \(Y_m\) a une loi sans atomes. La densité des \(k\) pour lesquels les \(J\) accroissements sont compris entre \(-2A\) et \(2A\) existe uniformément sur les intervalles translatés et vaut exactement \(p_m(A)^J\). En particulier,

\[
\overline d_{\mathrm B}\bigl(\{k\ge1:\max_{0\le N\le n_0+Jm}|S_N(k)|\le A\}\bigr)
\le p_m(A)^J .
\]

Les moments valent \(\mathbb E(Y_m^2)=m/2\) et \(\mathbb E(Y_m^4)=3m(2m-1)/8\). La contribution de \(Y_m^2<m/4\) au second moment est au plus \(m/4\). Par Cauchy–Schwarz sur le complément,

\[
\mathbb P(Y_m^2\ge m/4)\ge
\frac{(m/4)^2}{\mathbb E(Y_m^4)}\ge\frac1{12}.
\]

Pour \(m=\lfloor16A^2\rfloor+1\), on a \(\sqrt{m/4}>2A\). Le niveau mesuré sur les préfixes jusqu'à \(n_0+Jm\) a donc densité de Banach supérieure au plus \((11/12)^J\). En faisant tendre \(J\) vers l'infini, on trouve \(\overline d_{\mathrm B}(E_A)=0\). Cette partie n'utilise aucune hypothèse sur la convergence des restes.

## Base algébrique

Sous l'hypothèse \(\|\lambda\theta^n\|_{\mathbb Z}\to0\), une base algébrique \(\theta\) est de Pisot. Soit \(d\) le degré de son polynôme minimal. Dans une base rationnelle \(1,\omega_1,\ldots,\omega_r\) de l'espace engendré par \(1,u_0,\ldots,u_{d-1}\), choisissons un dénominateur commun \(D\) pour les coordonnées de ces premiers termes. Le polynôme minimal étant unitaire entier, sa récurrence donne à tous les rangs

\[
u_n=\frac{b_n+\langle v_n,\omega\rangle}{D},\qquad b_n\in\mathbb Z,\quad v_n\in\mathbb Z^r.
\]

Chaque coordonnée de \(v_n\) satisfait cette même récurrence. Les racines du polynôme minimal sont simples, donc chaque coordonnée est une combinaison linéaire de leurs puissances. Si \(r>0\), choisissons une coordonnée non nulle. Son coefficient devant \(\theta^n\) est non nul. Sinon, tous ses modes auraient un module strictement inférieur à \(1\), et la suite entière tendrait vers zéro. Elle serait alors nulle sur la queue et, comme le terme constant du polynôme minimal est non nul, la récurrence donnerait sa nullité à tous les rangs. Cette coordonnée de \(v_n\) est donc équivalente à \(C\theta^n\) avec \(C\ne0\). À partir d'un rang fixe, elle est injective, de signe constant, et le rapport de ses modules successifs est minoré par une constante \(\rho>1\). [Kwapisz, *A Dynamical Proof of Pisot's Theorem*, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

Fixons une classe \(k=Dq+b\), \(0\le b<D\). Pour \(z\in\mathbb T^r\), définissons

\[
T_N(z)=\sum_{0\le n<N}\chi^n\sin\bigl(2\pi(\langle v_n,z\rangle+bb_n/D)\bigr).
\]

Alors \(S_N(Dq+b)=T_N((q+b/D)\omega\bmod1)\). Le point \((q+b/D)\omega\bmod1\) s'équidistribue sur \(\mathbb T^r\), uniformément sur les intervalles translatés de \(q\), par le même argument sur les caractères. Il suffit de montrer que \(\{z:\sup_N|T_N(z)|\le A\}\) est de mesure nulle pour tout \(A\).

Notons \(\widetilde T_N\) la somme obtenue en retranchant un préfixe de longueur fixe \(N_1\), après lequel la coordonnée choisie de \(v_n\) est lacunaire. Alors \(\sup_N|T_N|\le A\) implique \(\sup_N|\widetilde T_N|\le A+N_1\). La croissance de cette coordonnée donne les deux estimations suivantes, où \(m\) est la mesure de Haar du tore.

- \(\int |\widetilde T_N|^4\,dm=O(N^2)\). Dans une relation \(\pm v_{i_1}\pm v_{i_2}\pm v_{i_3}\pm v_{i_4}=0\) avec \(i_1\ge i_2\ge i_3\ge i_4\), la coordonnée choisie donne \(\rho^{i_1-i_2}\le3\). Il y a \(O(N)\) choix pour les deux premiers indices, \(O(N)\) pour le troisième et au plus un pour le quatrième à signes fixés. L'intégrale se borne par ce comptage en développant les sinus en caractères.
- Pour tout polynôme trigonométrique \(Q\), \(\int Q|\widetilde T_N|^2\,dm=(N/2)\int Q\,dm+O_Q(1)\). La coordonnée choisie de \(v_i+v_j\) ou \(v_i-v_j\) tend en module vers l'infini uniformément en \(j<i\) quand \(i\to\infty\). Les doubles fréquences \(2v_i\) s'échappent aussi. Les seules contributions d'ordre \(N\) viennent du terme constant \(1/2\) du carré de chaque sinus. Retrancher le préfixe de longueur fixe change le nombre de ces contributions de \(O(1)\).

Pour tout ensemble mesurable \(F\subset\mathbb T^r\), approchons \(\mathbf1_F\) dans \(L^2\) par des polynômes trigonométriques. La première estimation donne \(\||\widetilde T_N|^2/N\|_2=O(1)\). La seconde donne donc

\[
\lim_{N\to\infty}\frac1N\int_F|\widetilde T_N|^2\,dm=\frac{m(F)}2.
\]

Sur \(F=\{z:\sup_N|T_N(z)|\le A\}\), la somme \(\widetilde T_N\) est bornée par \(A+N_1\). Le membre de gauche est donc nul et \(m(F)=0\). L'ensemble \(F\) est fermé comme intersection de niveaux fermés. L'équidistribution uniforme sur les intervalles translatés de \(q\) donne une densité de Banach supérieure nulle sur la classe considérée. La réunion sur les \(D\) classes conserve cette densité nulle.

Il reste \(r=0\), auquel cas \(u_0,u_1\in\mathbb Q\), donc \(\theta=u_1/u_0\in\mathbb Q\). Une base de Pisot rationnelle est entière. Réciproquement, si \(\theta\) est entier, écrivons \(\lambda\theta^n=c_n+r_n\), avec \(c_n\in\mathbb Z\) et \(r_n\to0\). La différence \(r_{n+1}-\theta r_n\) est entière et tend vers zéro. Elle est nulle à partir d'un certain rang, et la relation \(r_{n+1}=\theta r_n\) avec \(\theta>1\) et \(r_n\to0\) force \(r_n=0\) sur la queue. Les sinus des ordonnées \(k\pi\lambda\) sont alors nuls sur la même queue pour les deux signes de \(x\), ce qui donne une borne commune à tous les \(k\). Enfin, l'intégralité sur la queue implique directement \(\theta\in\mathbb Q\), et sous l'hypothèse d'homoclinicité une telle base est entière par le théorème déjà utilisé.

## Un témoin de Pisot non entier

Prenons \(\theta=3+2\sqrt2\), \(\beta=3-2\sqrt2\) et \(\lambda=\theta-1\). Les conjugués de \(\theta\) sont \(\theta\) et \(\beta\in(0,1)\), avec polynôme minimal \(X^2-6X+1\). Le nombre

\[
(\theta-1)\theta^n+(\beta-1)\beta^n
\]

est entier à chaque rang comme trace d'un entier algébrique. Ainsi \(\lambda\theta^n\) diffère d'un entier de \((1-\beta)\beta^n\). Pour chaque \(k\ge1\), la série à l'ordonnée \(k\pi\lambda\) converge absolument, aux deux bases \(\pm\theta\), par majoration des modules des sinus par \(k\pi(1-\beta)\beta^n\). Pourtant chaque \(E_A\) a densité de Banach supérieure nulle, puisque \(\theta\) n'est pas entier. Les \(E_A\) avec \(A\) entier couvrent donc tous les \(k\ge1\), même si aucun de ces niveaux n'a de densité supérieure positive. Le passage de la densité positive des harmoniques convergentes à l'existence d'un niveau uniformément borné de densité positive échoue déjà sur une vraie orbite. L'énergie de ce témoin est finie. La question de savoir si une densité positive d'harmoniques convergentes impose l'énergie finie à toute orbite homocline reste ouverte par cet argument.

## Critère spectral à une seule ordonnée

Écrivons \(\lambda\theta^n=a_n+r_n\), avec \(a_n\in\mathbb Z\) et \(r_n\to0\), et posons

\[
F_k(z)=\sum_{n\ge0}\sin(k\pi\lambda x^n)z^n\quad(k=1,2),\qquad
F_r(z)=\sum_{n\ge0}r_nz^n.
\]

**Déduction sur papier.** Si \(F_2\in H^1\), alors \(\theta\) est de Pisot. Le même résultat vaut si \(F_1\in H^1\) et si, à partir d'un certain rang, la suite \(p_n=(-1)^{a_n}\) est de Fourier–Stieltjes, au sens où ses termes sont les coefficients \(\widehat\mu(n)=\int_{\mathbb T}z^{-n}\,d\mu(z)\) d'une mesure complexe finie \(\mu\) sur le cercle. Cela inclut un masque finalement périodique.

Pour le voir, soit \(f\) la valeur au bord dans \(L^1(\mathbb T)\) de \(F_k\). Choisissons un polynôme analytique \(P\) tel que \(g=f-P\) vérifie \(\|g\|_1<1\), par approximation de Fejér. Si \(\arcsin w=\sum_{j\ge0}c_j w^{2j+1}\) au voisinage de zéro, alors la série

\[
\sum_{j\ge0}c_j g^{*(2j+1)}
\]

converge dans \(L^1\) pour la convolution sur le cercle. En effet, \(\|g^{*m}\|_1\le\|g\|_1^m\) et le rayon de convergence d'\(\arcsin\) est \(1\). Ses coefficients de Fourier d'indices négatifs sont nuls. Sur la queue, son coefficient de rang \(n\) vaut \(\arcsin(\sin(k\pi\lambda x^n))\). Comme \(r_n\to0\), la branche réelle principale donne, pour \(n\) assez grand,

\[
\arcsin(\sin(2\pi\lambda x^n))=2\pi\chi^n r_n,\qquad
\arcsin(\sin(\pi\lambda x^n))=\pi\chi^n p_n r_n.
\]

La rotation \(z\mapsto\chi z\) retire le facteur \(\chi^n\). À l'ordonnée initiale, la convolution avec \(\mu\) multiplie ensuite les coefficients par \(p_n\) sur la queue. Elle conserve \(L^1\) et les fréquences négatives nulles, et \(p_n^2=1\). En corrigeant le préfixe par un polynôme dans chaque cas, on obtient \(F_r\in H^1\).

L'appartenance de \(F_r\) à \(H^1\) l'inscrit dans la classe de Nevanlinna \(\mathcal N\). Dès lors

\[
\sum_{n\ge0}a_nz^n=\frac{\lambda}{1-\theta z}-F_r(z)
\]

est méromorphe de caractéristique bornée dans le disque. Sa série de Taylor a des coefficients entiers, donc le théorème de Cantor la rend rationnelle. Le critère de Kronecker la rend rationnelle sur \(\mathbb Q\), et son pôle \(1/\theta\) impose l'algébricité de \(\theta\). L'hypothèse \(r_n\to0\) donne alors le caractère de Pisot. Réciproquement, pour une orbite homocline de base de Pisot, la décroissance géométrique des \(r_n\) donne \(F_1,F_2\in H^1\). [Cantor, *Power series with integral coefficients*, théorème 1](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf#page=4) · [Classification des multiplicateurs](Recherche.md#théorèmes-publiés)

## Un témoin factoriel pour les modulations d'ordre fini

**Témoin abstrait sur papier.** Posons \(v_{j!}=(-1)^j/\sqrt j\) pour \(j\ge4\), et \(v_n=0\) aux autres rangs. Pour chaque racine de l'unité \(\zeta\) et tout \(t\in\mathbb R\), la série

\[
\sum_{n\ge0}\zeta^n\sin(t v_n)
\]

converge. En effet, \(\zeta^{j!}=1\) à partir d'un certain rang. La série linéaire alterne sur ces indices, et le reste d'ordre trois est absolument sommable par \(\sum_{j\ge4}j^{-3/2}<\infty\).

Pourtant \(F_v(z)=\sum_{n\ge0}v_nz^n\) est hors de \(\mathcal N\). Pour \(0<\rho<1\), posons \(G_\rho(z)=F_v(\rho z)\) sur le cercle et \(V_\rho=\|G_\rho\|_2^2=\sum_{j\ge4}\rho^{2j!}/j\). On a \(V_\rho\to\infty\) quand \(\rho\uparrow1\). Les sommes de deux fréquences factorielles sont distinctes à permutation près. Si les deux plus grands indices d'une égalité de sommes différaient, le plus grand terme dépasserait la somme des deux termes du membre opposé, puisque \(j!>2(j-1)!\) pour \(j\ge4\). Une fois les plus grands indices égaux, les autres aussi. Parseval appliqué à \(G_\rho^2\) donne donc \(\|G_\rho\|_4^4\le2V_\rho^2\).

Par Cauchy–Schwarz, l'ensemble \(\{|G_\rho|^2\ge V_\rho/2\}\) a une mesure de Haar au moins \(1/8\). La moyenne de \(\log^+|G_\rho|\) tend donc vers l'infini. Pour \(t\ne0\), la série génératrice de \(\sin(tv_n)\) est elle aussi hors de \(\mathcal N\), puisqu'elle diffère de \(tF_v\) d'une fonction bornée dans le disque par sommabilité du reste cubique.

Ainsi la convergence à toutes les harmoniques et à toutes les modulations par racines de l'unité ne donne pas en général la condition spectrale du critère. Le modèle a des restes nuls à deux rangs consécutifs arbitrairement tardifs. Pour une orbite commune, deux tels rangs imposeraient une base rationnelle, puis entière sous l'hypothèse homocline, et les restes seraient finalement nuls. Le témoin échoue donc à réaliser une orbite commune et ne tranche pas le passage de la convergence signée seule au critère spectral pour une telle orbite.

## Grands blocs dans tout voisinage de Bohr du module

**Proposition sur papier.** Soient \(\theta>1\) transcendant et \(u\ne0\) tels que \(\|u\theta^n\|_{\mathbb Z}\to0\). Posons \(M=u\mathbb Z[\theta,\theta^{-1}]\). Chaque \(y\in M\) vérifie encore \(\|y\theta^n\|_{\mathbb Z}\to0\), par combinaison entière d’un nombre fini de décalages. La topologie de Bohr de \(M\) est ici celle de **tous** les caractères du groupe additif discret \(M\) à valeurs dans \(\mathbb T=\mathbb R/\mathbb Z\).

Pour tout \(y\in M\), tout voisinage de Bohr \(U\) de \(y\), tout \(\delta>0\) et tous \(L\ge1,\ N_0\ge0\), il existe \(z\in M\cap U\) et \(n\ge N_0\) tels que
\[
 |z-y|<\delta,\qquad
 \sin(2\pi z\theta^{n+j})>\tfrac12\quad(0\le j<L).
\]
On peut prendre \(z=y+ku\theta^{-J}\), avec \(k,J\) entiers positifs.

**Preuve.** Un nombre fini de conditions \(\|\chi_i(z-y)\|_{\mathbb T}<\varepsilon\), pour des caractères \(\chi_1,\ldots,\chi_d\), suffit à assurer \(z\in U\). Extrayons \(J_\ell\to\infty\) de sorte que \((\chi_i(u\theta^{-J_\ell}))_i\to\xi\) dans \(\mathbb T^d\). Soit \(W\) l’espace rationnel engendré par 1 et des représentants réels des coordonnées de \(\xi\). L’intersection \(W\cap u\mathbb Q[\theta]\) a une base finie. La transcendance donne une écriture polynomiale unique à chacun des éléments de cette base après division par \(u\). Choisissons \(h\ge0\) au-delà de tous les degrés correspondants. Alors \(u\theta^h,\ldots,u\theta^{h+L-1}\) sont rationnellement indépendants modulo \(W\).

Posons \(v=(u\theta^{h+j})_{0\le j<L}\bmod1\). Par la description de Kronecker au moyen des relations entières, l’adhérence des multiples entiers positifs de \((\xi,v)\) est \(\overline{\mathbb Z\xi}\times\mathbb T^L\). En effet, toute relation entière à valeur entière sur ces coordonnées a tous ses coefficients nuls sur \(v\), par l’indépendance précédente. Il existe donc \(k\ge1\) tel que \(\|k\xi_i\|_{\mathbb T}<\varepsilon/2\) pour tout \(i\) et \(\sin(2\pi k u\theta^{h+j})>3/4\) pour tout \(j<L\). Fixons \(k\), puis prenons \(J=J_\ell\) grand et \(n=J+h\). Les inégalités de Bohr et la proximité usuelle suivent des limites définissant \(J_\ell\) et de \(\theta^{-J}\to0\). Sur le bloc, les phases supplémentaires \(y\theta^{n+j}\) tendent vers zéro modulo un. La stricte marge sur les sinus donne la conclusion. [Théorème de Kronecker sur le tore](https://encyclopediaofmath.org/wiki/Kronecker_theorem)

Ainsi, pour tout \(A<\infty\), l’ensemble des \(z\in M\) tels que \(\sup_N|\sum_{n<N}\sin(2\pi z\theta^n)|\le A\) est fermé pour la topologie de Bohr et d’intérieur vide. Les termes sont continus pour cette topologie, et un bloc de longueur \(L>4A\) donne un accroissement supérieur à \(2A\). Ce résultat sur les niveaux laisse possible la convergence avec une borne propre à chaque \(z\).

La distance uniforme sur les phases bilatérales sépare au contraire deux réels distincts par une constante fixe. Pour tous \(v\ne w\) et tout \(\theta>1\),
\[
 d_\theta(v,w)=\sup_{n\in\mathbb Z}\|(v-w)\theta^n\|_{\mathbb Z}\ge\frac1{1+\theta}.
\]
En effet, une puissance entière de \(\theta\) amène \(|v-w|\) dans \([1/(1+\theta),\theta/(1+\theta))\). Toute suite de Cauchy pour \(d_\theta\) est donc finalement constante.

## Un point limite réel avec convergence des distances en densité

Sous les hypothèses de la proposition, tout intervalle ouvert non vide \(I\subset\mathbb R\) contient un réel \(y\), limite usuelle de points de \(M\), tel que \(\|y\theta^n\|_{\mathbb Z}\to0\) hors d’un ensemble de densité naturelle nulle, et tel que les sommes partielles de \(\sum_n\sin(2\pi y\theta^n)\) soient non bornées. On peut en effet imposer des blocs arbitrairement longs sur lesquels chaque sinus dépasse \(1/2\).

Choisissons \(y_0\in I\cap M\), possible puisque \(u\theta^{-k}\mathbb Z\subset M\) et que le pas tend vers zéro. Fixons \(\delta>0\) avec \([y_0-\delta,y_0+\delta]\subset I\). Pour chaque \(j\ge1\), l’argument de Kronecker sans contraintes de caractères donne \(k_j\ge1\) et \(h_j\ge0\) tels que les \(j\) sinus aux rangs \(h_j,\ldots,h_j+j-1\) du multiplicateur \(k_j u\) dépassent \(3/4\). Posons \(\epsilon_j=2^{-j-8}\). Choisissons \(W_j\ge h_j+j\) tel que \(\|k_j u\theta^s\|_{\mathbb Z}<\epsilon_j\) pour tout entier \(|s|>W_j\). Vers \(+\infty\) on utilise l’homoclinicité, vers \(-\infty\) la décroissance géométrique.

Construisons \(y_j=y_{j-1}+k_j u\theta^{-J_j}\). Choisissons \(J_j\) assez grand pour que les intervalles entiers \(I_j=[J_j-W_j,J_j+W_j]\) soient successifs et disjoints, que \(|y_j-y_{j-1}|<2^{-j}\delta\), et que
\[
 J_j-W_j\ge 2^j\sum_{i\le j}(2W_i+1),\qquad
 \max_{0\le a<j}\|y_{j-1}\theta^{J_j+h_j+a}\|_{\mathbb Z}<\epsilon_j .
\]
Le point \(y_{j-1}\in M\) donne la dernière condition. La série des déplacements converge absolument vers un point \(y\in I\) après addition de \(y_0\). L’ensemble \(E=\bigcup_j I_j\) a densité naturelle nulle par l’inégalité sur \(J_j-W_j\). Pour \(n\notin E\), la contribution des copies d’indice \(i>p\) à la distance est au plus \(\sum_{i>p}\epsilon_i\), tandis que \(\|y_p\theta^n\|_{\mathbb Z}\to0\) pour chaque \(p\) fixé. Cela donne la convergence des distances hors de \(E\).

Sur le bloc \(J_j+h_j,\ldots,J_j+h_j+j-1\), les copies précédentes avec \(y_0\) coûtent au plus \(\epsilon_j\) en distance de phase, les copies ultérieures au plus \(\sum_{i>j}\epsilon_i\) par disjonction des \(I_i\). La variation du sinus est au plus \(2\pi\sum_{i\ge j}\epsilon_i<1/4\). La somme sur ce bloc dépasse donc \(j/2\). Ces mêmes blocs empêchent la convergence ordinaire des distances vers zéro. Le point limite sort ainsi du groupe des multiplicateurs homoclines.

## Concaténation à coefficients égaux à un

Soient \(\theta>1\) et \(u\ne0\) avec \(\|u\theta^n\|_{\mathbb Z}\to0\). Pour tout réel \(v\) et tout entier \(H\), définissons
\[
 F_H(v)=\sum_{n=-\infty}^{H}\sin(2\pi v\theta^n).
\]
La partie aux indices négatifs converge absolument. Supposons que \(T(u)=\lim_{H\to\infty}F_H(u)\) existe. Alors pour tout \(v,H\) fixés,
\[
 \lim_{J\to\infty}F_{J+H}(u+\theta^{-J}v)=T(u)+F_H(v).
\]
Pour le voir, fixons \(B>|H|\) et séparons les rangs \(n<J-B\) des rangs suivants. Sur la première partie, remplacer le terme du multiplicateur \(u+\theta^{-J}v\) par celui de \(u\) coûte au plus \(2\pi|v|\sum_{s<-B}\theta^s\). Sa somme pour \(u\) tend vers \(T(u)\). Sur la seconde partie, écrivons \(n=J+s\) avec \(-B\le s\le H\). Les phases de \(u\) tendent vers zéro modulo un aux rangs considérés, et celles de la copie décalée valent \(v\theta^s\). Il suffit de faire tendre d’abord \(J\), puis \(B\), vers l’infini.

Pour tout \(p\ge1\), tout espacement entier \(g\ge1\) et tout \(\varepsilon>0\), il existe par conséquent un polynôme \(P\) ayant exactement \(p\) monômes de coefficient un, avec exposants successifs espacés d’au moins \(g\) et terme constant un, ainsi qu’un entier \(H\ge0\), tels que \(|F_H(uP(\theta^{-1}))-pT(u)|<\varepsilon\). On initialise avec \(P=1\) et \(H\) grand. À chaque étape, la limite précédente permet de remplacer \(P\) par \(1+X^JP\) et \(H\) par \(J+H\), avec \(J\ge g\) et une erreur arbitrairement petite. Si \(T(u)\ne0\), ces polynômes donnent donc des excursions de module au moins \(p|T(u)|-O_{u,\theta}(1)\) pour les sommes commençant en zéro. En effet, \(|uP(\theta^{-1})|\le |u|/(1-\theta^{-1})\) borne uniformément leur partie aux indices négatifs. Ici le nombre de monômes mesure la croissance de l’excursion, et aucune condition de convergence n’intervient aux multiplicateurs intermédiaires.

## Proportion d'harmoniques contrôlées sur la queue entière

Soient \(\theta>1\), \(\lambda\ne0\) et \(J(K)\) un entier positif pour chaque \(K\ge2\), avec \(J(K)/\log K\to\infty\) et \(J(K)=O(K^2)\). Pour \(0<\rho<1/2\), notons \(p_\rho(K)\) le supremum, sur les blocs de \(K\) entiers positifs consécutifs, de la proportion de \(k\) qui vérifient
\[
 \sup_{n\ge J(K)}\|k\lambda\theta^n\|_{\mathbb Z}\le\rho. \tag{10}
\]
On peut aussi définir la proportion en exigeant, pour un signe fixé \(\chi\) ou pour chacun des deux signes \(\chi=\pm1\), que
\[
 \left|\sum_{a\le n<b}\sin\big(k\pi\lambda(\chi\theta)^n\big)\right|
             \le\sin(\pi\rho)\qquad(J(K)\le a<b). \tag{11}
\]
Les intervalles de somme sont finis et leur borne droite est arbitraire. Le test (11) est un contrôle de Cauchy des sommes dans l'ordre naturel, commun à tous les \(k\) comptés.

**Critère sur papier.** Pour chacun des tests,
\[
 \lim_{\rho\downarrow0}\limsup_{K\to\infty}p_\rho(K)=
 \begin{cases}
    1/d,&\theta\text{ de Pisot et }\lambda\in K_\theta=\mathbb Q(\theta),\\
    0,&\text{dans les autres cas}.
 \end{cases} \tag{12}
\]
Dans la première ligne, \(M_\theta=\{u:\|u\theta^n\|_{\mathbb Z}\to0\}\) est le module des multiplicateurs de Pisot, et \(d\) est l'ordre de \(\lambda\) modulo \(M_\theta\) dans le groupe additif \(K_\theta/M_\theta\). Cet ordre est fini car un multiple entier non nul de \(\lambda\) appartient à \(\mathbb Z[\theta]\subset M_\theta\).

### Un lemme inverse sur un bloc d'entiers

Fixons \(0<2\rho<\eta\le1\). Si au moins \(\eta K\) entiers \(k\) d'un bloc de longueur \(K\) satisfont \(\|kt\|_{\mathbb Z}\le\rho\), alors il existe un entier \(D\ge1\) et une constante \(C>0\), dépendant seulement de \(\rho,\eta\), tels que \(\|Dt\|_{\mathbb Z}\le C/K\). En particulier \(D\) est commun à toutes les phases \(t\) qui satisfont le test, même si les blocs diffèrent.

Pour le voir, majorons l'indicatrice de \(\|t\|_{\mathbb Z}\le\rho\) par un polynôme trigonométrique réel \(F(t)=\sum_{|m|\le H}c_me^{2\pi i mt}\) de moyenne \(c_0<\eta\). On part d'une fonction continue qui vaut un sur l'arc et décroît vers zéro dans une extension assez petite. Une approximation trigonométrique uniforme, rehaussée de son erreur, fournit \(F\). La moyenne de \(F(kt)\) sur le bloc est au moins \(\eta\). Pour \(mt\notin\mathbb Z\), la somme géométrique donne
\[
 \left|\frac1K\sum_{k\text{ dans le bloc}} e^{2\pi i mkt}\right|
       \le \frac{1}{K\|mt\|_{\mathbb Z}}.
\]
Cette borne est indépendante de l'origine du bloc. En choisissant \(C_0>\sum_{m\ne0}|c_m|/(\eta-c_0)\), on voit qu'au moins un \(1\le m\le H\) vérifie \(\|mt\|_{\mathbb Z}\le C_0/K\). Il suffit de prendre \(D=\operatorname{ppcm}(1,\ldots,H)\) et \(C=DC_0\).

**Borne uniforme à petite tolérance.** Fixons \(\eta>0\) et choisissons \(\rho_0>0\) avec \(2\rho_0<\eta\). Pour \(0<\rho\le\rho_0\), il existe \(D_\eta,C_\eta\) et \(K_\eta\) indépendants de \(\rho\), de \(t\) et du bloc tels que
\[
 \#\{k\text{ dans le bloc}:\|kt\|_{\mathbb Z}\le\rho\}\ge\eta K,
 \quad K\ge K_\eta
 \quad\Longrightarrow\quad \|D_\eta t\|_{\mathbb Z}\le C_\eta\rho/K. \tag{13}
\]
En effet, appliquons d'abord le lemme avec \(\rho_0\). Écrivons \(Dt=p+e\), avec \(p\in\mathbb Z\) et \(|e|\le C/K\). Si \(e=0\), (13) est acquise. Sinon au moins une classe modulo \(D\) contient \(\eta K/D\) bons entiers. Sur cette classe, les phases sont celles d'une progression de pas \(e\) modulo un. Avant réduction modulo un, son parcours a une longueur au plus \(C\), puisque le bloc contient au plus \(K\) termes de cette progression. Il rencontre au plus \(\lceil C\rceil+2\) intervalles \([m-\rho,m+\rho]\), \(m\in\mathbb Z\). Chacun contient au plus \(1+2\rho/|e|\) termes. La comparaison avec \(\eta K/D\), pour \(K\) assez grand en fonction de \(\eta,D,C\), donne (13).

### Preuve du critère

Un intervalle d'un seul terme dans (11) donne (10), puisque \(|\sin(\pi v)|=\sin(\pi\|v\|_{\mathbb Z})\) et que cette dernière fonction croît sur \([0,1/2]\). Une borne supérieure pour (10) s'applique donc aux deux versions.

Supposons la limite itérée strictement positive pour (10). Il existe \(\eta>0\) tel que pour toute \(\rho>0\) assez petite, des longueurs \(K\) arbitrairement grandes admettent un bloc avec au moins une proportion \(\eta\) de bons entiers. Pour chaque tel bloc, (13) s'applique à \(t=\lambda\theta^n\) pour tout \(n\ge J(K)\). Le même \(D_\eta\) et les mêmes constantes conviennent à tous les rangs, d'où
\[
 R_{J(K)}(D_\eta\lambda)\le C_\eta\rho/K,
 \qquad R_N(u)=\sup_{n\ge N}\|u\theta^n\|_{\mathbb Z}. \tag{14}
\]
À \(\rho\) fixé, quand \(K\) prend des valeurs arbitrairement grandes, cela donne \(\|D_\eta\lambda\theta^n\|_{\mathbb Z}\to0\). Pour une base algébrique, le théorème de Pisot–Vijayaraghavan impose donc une base de Pisot et \(D_\eta\lambda\in K_\theta\), donc \(\lambda\in K_\theta\). En particulier, une base de Salem est exclue. [Pisot–Vijayaraghavan, théorèmes 1 et 2 dans la présentation de Kwapisz](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Pour une base transcendante, le minorant uniforme publié donne, pour chaque \(u\ne0\) fixé et tout \(N\) assez grand, \(R_N(u)\ge c_\theta/\sqrt N\), avec \(c_\theta>0\). On l'obtient en appliquant le critère à l'amplitude \(|u|\theta^N\), dont le logarithme est \(N\log\theta+O_u(1)\). Comme \(J(K)\le C_JK^2\) pour \(K\) assez grand, (14) contredit ce minorant dès que \(C_\eta\rho<c_\theta/\sqrt{C_J}\). Le choix de \(\rho\) est permis par la limite extérieure dans (12). Sous l'hypothèse plus forte \(J(K)=o(K^2)\), le premier lemme suffit à \(\rho\) fixé pour exclure toute proportion \(\eta>2\rho\) hors du cas de Pisot avec \(\lambda\in K_\theta\). [Decomps-Guilloux et Grandet-Hugot, corollaire 5.2, p. 166](https://doi.org/10.4064/aa-50-2-155-170) · [Application aux queues](Energie-sur-chaque-queue.md)

Supposons enfin \(\theta\) de Pisot et \(\lambda\in K_\theta\). Pour \(d\lambda\in M_\theta\), il existe des entiers \(a_n\) tels que \(|d\lambda\theta^n-a_n|\le C\tau^n\), avec \(0<\tau<1\), par la formule de trace sur la queue. Si \(d\nmid k\), alors \(k\lambda\notin M_\theta\). Les \(ka_n\) sont donc non divisibles par \(d\) à une infinité de rangs. Sur ces rangs, \(k\lambda\theta^n\) est à distance au moins \(1/d-O(k\tau^n)\) des entiers. Ainsi \(\limsup_n\|k\lambda\theta^n\|_{\mathbb Z}\ge1/d\). Pour \(\rho<1/d\), seuls les multiples de \(d\) peuvent réussir le test dans n'importe quel bloc, ce qui borne la proportion par \(1/d+O(1/K)\).

En sens inverse, dans le bloc \(1\le k\le K\), tous les multiples de \(d\) vérifient (11) pour \(K\) assez grand. En effet, pour les deux signes la somme absolue de la queue des sinus est au plus
\[
 \frac{\pi C}{d(1-\tau)}K\tau^{J(K)}\longrightarrow0
\]
par \(J(K)/\log K\to\infty\). Le bloc initial suffit pour le minorant, alors que le majorant vaut à toute origine. Cela prouve (12). Par exemple, pour \(\theta=3\) et \(\lambda=1/2\), les bons \(k\) sont exactement les entiers pairs aux deux tests pour \(0<\rho<1/2\), et la proportion limite est \(1/2\).

**Seuil exact du rang de départ en base de Pisot.** Supposons seulement \(J(K)\to\infty\), \(\theta\) de Pisot non entier et \(\lambda\in K_\theta\setminus\{0\}\). Notons \(b\in(0,1)\) le plus grand module des conjugués de \(\theta\) autres que \(\theta\). Pour chacun des deux tests, la limite itérée est \(1/d\) si \(\liminf_K Kb^{J(K)}=0\), et zéro sinon.

Pour le sens suffisant, la formule de trace donne la borne géométrique précédente avec \(\tau=b\). Il suffit de la prendre le long de la sous-suite où \(Kb^{J(K)}\to0\). Pour la nécessité, une limite itérée positive fournit (14), donc \(u=D_\eta\lambda\in M_\theta\setminus\{0\}\). Si \(m=[K_\theta:\mathbb Q]\), sur la queue le reste de \(u\theta^n\) est l'opposé de \(\sum_{\sigma\ne\mathrm{id}}\sigma(u)\sigma(\theta)^n\). Sur \(m-1\) rangs consécutifs à partir de \(N\), le Vandermonde des \(\sigma(\theta)\) permet de retrouver les coordonnées \(\sigma(u)\sigma(\theta)^N\). Puisqu'une de ces coordonnées a module \(|\sigma(u)|b^N>0\), on obtient \(R_N(u)\ge c_{\theta,u}b^N\) pour tout \(N\) assez grand. La borne (14), pour des \(K\) arbitrairement grands et tout \(\rho\) assez petit, force donc \(\liminf_K Kb^{J(K)}\le C_\eta\rho/c_{\theta,u}\), puis zéro. Si \(\theta\) est entier, les phases des multiples de \(d\) sont entières à partir d'un rang commun, et \(J(K)\to\infty\) suffit à la limite \(1/d\).

### Des rangs communs qui distinguent presque toutes les harmoniques

Soient \(\theta>1\) hors des classes de Pisot et de Salem et \(\lambda\ne0\). Fixons un entier \(d\ge1\) et des départs \(J=J(K)\ge0\), avec \(J=o(K^{2/d})\). Il existe, pour chaque \(K\) assez grand, des indices distincts \(n_1,\ldots,n_d\ge J\), communs à tous les blocs de \(K\) entiers, tels que les mesures empiriques des vecteurs
\[
 k(\lambda\theta^{n_1},\ldots,\lambda\theta^{n_d})\pmod1
 \qquad(L<k\le L+K)
\]
convergent vers la mesure de Haar de \(\mathbb T^d\), uniformément en l'origine entière \(L\). Les indices peuvent dépendre de \(K\). En particulier le test (10) vérifie \(\limsup_K p_\rho(K)\le(2\rho)^d\). Si \(J(K)=K^{o(1)}\), par exemple \(J(K)=\lceil(\log K)^2\rceil\), la proportion tend vers **zéro à chaque tolérance fixée** \(0<\rho<1/2\), pour (10) comme pour (11).

**Preuve sur papier.** Fixons un entier \(H\ge1\) et écrivons \(t_n=\lambda\theta^n\). Choisissons successivement des coordonnées dans la queue en exigeant \(\|\sum h_i t_{n_i}\|_{\mathbb Z}>H/K\) pour chaque vecteur entier non nul de norme sup \(\le H\). Si on s'arrête à \(m<d\), pour tout \(n\ge J\) il existe \(1\le|a|\le H\) et \(|c_i|\le H\) avec
\[
 \left\|a t_n+\sum_{i=1}^{m}c_i t_{n_i}\right\|_{\mathbb Z}\le H/K.
\]
Le coefficient \(a\) est non nul par la propriété de la famille déjà choisie. Pour un rang déjà choisi on peut prendre la relation de répétition. Notons \(D=\operatorname{ppcm}(1,\ldots,H)\) et \(Q=\lfloor K^{1/(m+1)}\rfloor\). Par le principe des tiroirs appliqué dans \([0,1)^m\), il existe \(1\le q\le Q^m\) avec \(\max_i\|qt_{n_i}\|_{\mathbb Z}\le1/Q\). Pour \(m=0\) prenons \(q=1\). La multiplication de la relation par l'entier \(qD/a\) donne, pour **toute la queue**,
\[
 R_J(Dq\lambda)\le DqH/K + mDH/Q \ll_{H,d} K^{-1/(m+1)}.                  \tag{15}
\]
Le multiplicateur \(Dq\lambda\) varie avec \(K\). Appliquons le corollaire 5.2 de Decomps-Guilloux et Grandet-Hugot à l'amplitude \(|Dq\lambda|\theta^{J+j_0}>1\), avec \(j_0\) fixé assez grand. Son logarithme est \(O_{H,d,\theta,\lambda}(1+J+\log K)\). Hors des deux classes algébriques, le corollaire impose \(R_J(Dq\lambda)\gg_{H,d,\theta,\lambda}(1+J+\log K)^{-1/2}\). Cela contredit (15) pour \(K\) assez grand, puisque \(m+1\le d\). La sélection atteint donc \(d\) à tout \(H\) fixé. [Decomps-Guilloux et Grandet-Hugot, p. 166, corollaire 5.2](https://doi.org/10.4064/aa-50-2-155-170)

Faisons croître \(H=H(K)\) vers l'infini par paliers assez lents. Pour chaque caractère entier fixé \(h\ne0\), la somme géométrique normalisée en \(k\) est de module \(O(1/H(K))\), uniformément en \(L\). L'approximation trigonométrique prouve la convergence vers Haar et, pour la boîte des bonnes phases, la borne \((2\rho)^d\). En remplaçant \(\lambda\) par \(\lambda/2\), on obtient aussi la loi jointe de \(d\) sinus indépendants de phases uniformes. Pour \(J=K^{o(1)}\) et \(0<\epsilon<1\), une proportion tendant vers un des harmoniques dans *tout* bloc possède au-delà de \(J\) un terme \(>1-\epsilon\) et un autre \(<-1+\epsilon\). En effet, pour \(d\) fixé la mesure de Haar de l'événement où tous les sinus manquent un intervalle donné est \((1-p)^d\), avec \(p>0\). On fait ensuite tendre \(d\) vers l'infini. La conclusion vaut aux deux signes de la base, la réflexion de certaines coordonnées préservant Haar.

Pour les **bases algébriques**, la même preuve s'applique à toute échéance \(J(K)\), quand \(\theta\) est hors du cas « Pisot et \(\lambda\in\mathbb Q(\theta)\) ». En effet, on a alors \(\inf_{q\ge1,J\ge0}R_J(q\lambda)>0\). Pour le vérifier, prenons le polynôme minimal primitif \(P\) et \(0<\sigma<\min(1/2,1/\|P\|_1)\). Si \(R_J(q\lambda)\le\sigma\), les arrondis sur cette queue obéissent à la récurrence de \(P\). Le lemme sur les suites entières à génératrice rationnelle impose Pisot ou Salem. L'inversion du Vandermonde et la dualité de la trace écrivent les arrondis comme \(\operatorname{Tr}(u\theta^n)\) sur la queue, avec \(u=q\lambda\in\mathbb Q(\theta)\) par lecture du coefficient dominant. En base de Salem, la même inversion montre \(|\sigma_l(q\lambda)|\le C_\theta\sigma\) pour chaque plongement unitaire, sans dépendance en \(J\). Si \(\lambda\in\mathbb Q(\theta)^\times\), réduire \(\sigma\) en fonction d'un conjugué unitaire non nul de \(\lambda\) rend cela impossible pour tout \(q\ge1\). Si \(\lambda\notin\mathbb Q(\theta)\), la conclusion \(q\lambda\in\mathbb Q(\theta)\) était déjà impossible. Cette minoration indépendante de \(q,J\) contredit directement (15). [Récurrence et trace des multiplicateurs piégés](Espacement-des-multiplicateurs-persistants.md#les-traces-dès-le-premier-rang)

**Localisation sur une véritable orbite au taux critique.** Pour une base transcendante et des restes \(r_n=\lambda\theta^n-a_n=O(n^{-1/2})\), la conclusion en dimension \(d\) vaut pour tout \(J=o(K^2)\), quel que soit \(d\) fixé. On peut en outre prendre tous les rangs dans \([J,o(K^2)]\), au sens où \(\max_i n_i/K^2\to0\). En effet, le minorant publié \(R_M(\lambda)\ge c/\sqrt M\) et l'hypothèse supérieure donnent sur chaque \([M,CM]\) assez tardif un reste de module comparable à \(M^{-1/2}\), pour un \(C\) fixe. Remplaçons \(J\) par \(J'=\max(J,\lceil\sqrt K\rceil)\). Choisissons un tel reste au voisinage de chacune des échelles
\[
 M_i=\left\lceil J'(K^2/J')^{i/(d+1)}\right\rceil,\qquad 1\le i\le d.
\]
Les modules obtenus décroissent à des rapports tendant vers zéro, et le plus petit multiplié par \(K\) tend vers l'infini. Dans une combinaison entière fixée non nulle des restes, le premier coefficient non nul domine. Les sommes géométriques en \(k\) tendent donc vers zéro après normalisation. Cela donne Haar pour les phases \(k\lambda\theta^{n_i}\), et aussi pour les phases divisées par deux, car un entier impair divisé par deux reste loin de zéro modulo un après ajout d'une combinaison de restes tendant vers zéro.

Dans ce régime critique, pour tout seuil assez petit \(\rho>0\), le premier rang \(\tau_\rho(k)\) à partir duquel \(\|k\lambda\theta^n\|_{\mathbb Z}\le\rho\) à tous les rangs vérifie même \(\tau_\rho(k)\asymp k^2\) pour **chaque** grand \(k\). Si \(|r_n|\le A/\sqrt n\), prenons \(M=\lceil 16A^2k^2\rceil\). Un rang de \([M,CM]\) porte un reste avec \(c'\le k|r_n|\le1/4\). Cela donne la minoration pour \(\rho<c'\). La majoration suit dès \(n\ge (Ak/\rho)^2\). Cette conclusion est conditionnelle à l'existence de l'orbite critique.

### Une majorité stricte avec marge à tolérance fixe

Supposons \(0<\rho<1/6\), \(J(K)=o(K^2)\), et qu'à des longueurs \(K\) arbitrairement grandes, un bloc contienne au moins \((1/2+\eta)K\) bons entiers pour (10), avec \(\eta>0\) fixé. Alors \(\theta\) est de Pisot et \(\lambda\in M_\theta\). Pour la preuve, si \(B\) désigne les bons entiers du bloc, \(B\cap(B-h)\ne\varnothing\) pour \(1\le h\le\lfloor\eta K\rfloor\), car \(B\cup(B-h)\) contient au plus \(K+h\) entiers. Pour toute phase \(t=\lambda\theta^n\) avec \(n\ge J(K)\), on a donc \(\|ht\|_{\mathbb Z}\le2\rho\) pour ces \(h\). Si \(\delta=\|t\|_{\mathbb Z}>2\rho/\lfloor\eta K\rfloor\), le premier \(h\delta\) qui dépasse \(2\rho\) est au plus \(4\rho<1-2\rho\). Cela contredit la borne de distance à l'entier. Ainsi \(R_{J(K)}(\lambda)=O_{\eta,\rho}(1/K)\), avec le multiplicateur initial. Les mêmes arguments d'exclusion s'appliquent, sans passage \(\rho\downarrow0\). Un excès sur la moitié sans marge fixe laisse possible l'exemple \(\theta=3,\lambda=1/2\), avec \((K+1)/2\) bons entiers dans un bloc favorable de longueur impaire. [Lemme Lean compilé sur les multiples d'une phase](Pisot.lean#L2506)

**Témoin sur une suite libre.** Prenons \(r_n=(-1)^{\lfloor n/2\rfloor}/\sqrt{n+1}\). Pour chaque entier \(k\ge1\) et chaque signe \(\chi\), la série \(\sum_n\chi^n\sin(\pi k r_n)\) converge. Le signe est périodique de moyenne nulle, et l'amplitude est finalement décroissante vers zéro. Pourtant \(\sum_n r_n^2=\infty\) et au rang \(n=4k^2-1\), \(|\sin(\pi k r_n)|=1\). Plus précisément, si la phase libre \(r_n\) remplace \(\lambda\theta^n\) dans (10), les bons \(k\) sont exactement ceux avec \(k\le\rho\sqrt{J(K)+1}\). Au-delà de la moitié de \(\sqrt{J(K)+1}\), le rang \(4k^2-1\) élimine le candidat. En deçà, le maximum de la distance vaut \(k/\sqrt{J(K)+1}\). Ce comptage donne une proportion tendant vers zéro si \(J(K)=o(K^2)\), et une limite itérée nulle si \(J(K)=O(K^2)\). À l'inverse, si \(J(K)/K^2\to\infty\), la sommation d'Abel borne toutes les sommes d'intervalles de la queue pour \(k\le K\) par \(O(K/\sqrt{J(K)+1})\) pour les deux signes. La proportion tend alors vers un à chaque \(\rho>0\) fixé. Ce témoin concerne les phases libres.

Ce témoin reproduit aussi les excursions de signes opposés. Les deux rangs pairs \(n_+=4k^2\) et \(n_-=4k^2+2\) donnent, pour les deux choix de \(\chi\),
\[
 \chi^{n_+}\sin(\pi k r_{n_+})\longrightarrow 1,\qquad
 \chi^{n_-}\sin(\pi k r_{n_-})\longrightarrow -1
 \qquad(k\to\infty).
\]
Si \(J=o(K^2)\), tout bloc de \(K\) entiers positifs contient au plus \(O(\sqrt{J}+1)=o(K)\) indices avec \(n_+<J\). Ainsi, même la convergence de toutes les séries à harmonique fixée, aux deux signes, est compatible pour des phases libres avec une proportion tendant vers un d'excursions des deux signes sur la queue commune. La structure \(\lambda\theta^n\) doit intervenir pour exploiter cette obstruction dans la série initiale.
