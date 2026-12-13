# Écarts entre hauteurs normalisées de germes de Boyd

Fixons \(\beta>2\) et écrivons \(R(x)=\lfloor x+1/2\rfloor\), \(T(t)=R(\beta t)\) pour \(t\in\mathbb Z\). Pour \(g\ge2\) entier, notons \(S_g\) l'ensemble des entiers \(t>0\) tels qu'un germe de Boyd de rapport \(\beta\), commençant par \(gt\), ait tous ses termes divisibles par \(g\). Les hauteurs des germes primitifs de PGCD exactement \(g\), divisées par \(g\), appartiennent donc à \(S_g\). Les résultats ci-dessous sont démontrés sur papier.

Si \(u\) est un tel germe, alors \(w_n=u_n/g\) vérifie, à chaque rang,
\[
 w_0=t,\qquad w_n=T^n(t),\qquad
 |e_n(w)|<\frac1{2g},\qquad
 -\frac1{2g}<I_n(w)\le\frac1{2g},
 \tag{1}
\]
où \(e_n(w)=w_{n+1}-\beta w_n\) et \(I_n(w)=w_{n+2}-w_{n+1}^2/w_n\). En effet, \(|u_{n+1}-\beta u_n|<1/2\) et \(I_n(u)\in(-1/2,1/2]\). Tous les quotients \(u_{n+1}/u_n\) dépassent \(2\), d'où \(w_n\ge2^n\). Si \(G\ge g\), la suite \(g(u/G)\) satisfait encore la règle d'arrondi pour tout germe divisible par \(G\). En particulier \(S_G\subseteq S_g\). [Estimations dès le premier rang](Germes-de-meme-rapport.md#une-dynamique-à-un-seul-entier-quand-le-rapport-dépasse-deux)

## Les écarts occupent une proportion nulle dans les intervalles translatés

**Proposition.** Si \(\beta\) est transcendante et \(g,h\ge2\), l'ensemble \(D=S_g-S_h\) vérifie
\[
 \lim_{H\to\infty}\ \sup_{a\in\mathbb Z}
 \frac{\#(D\cap[a,a+H))}{H}=0 .
 \tag{2}
\]
C'est la densité de Banach supérieure nulle. Elle vaut aussi pour \(S_g\) lui-même. Dans (2), les hauteurs des deux germes réalisant un écart peuvent être arbitrairement grandes.

**Un crible sur \(L\) contraintes.** Posons \(W=1/g+1/h\le1\). Si \(k=t-s\in D\), les suites normalisées \(v_n=T^n(t)\), \(w_n=T^n(s)\) ont une différence entière de défaut de premier ordre strictement inférieur à \(W/2\le1/2\). Par récurrence,
\[
 v_n-w_n=T^n(k)\qquad(n\ge0).
\]
Cette égalité vaut aussi pour \(k\le0\), car l'inégalité stricte détermine toujours l'entier le plus proche. Notons \(e_n(k)=T^{n+1}(k)-\beta T^n(k)\). L'identité
\[
 e_{n+1}(w)-\beta e_n(w)=I_n(w)+e_n(w)^2/w_n
\]
et (1) donnent, par différence et pour tout \(n\ge N\),
\[
 |e_{n+1}(k)-\beta e_n(k)|\le \delta_N,\qquad
 \delta_N=\frac W2+2^{-N}\left(\frac1{4g^2}+\frac1{4h^2}\right).
 \tag{3}
\]
Pour \(k\in S_g\), la même estimation suit directement de (1) avec \(W=1/g\) et le seul terme \(2^{-N}/(4g^2)\).

Pour tous \(N\ge0\), \(L\ge1\) fixés, le vecteur \((e_N(k),\ldots,e_{N+L}(k))\), lorsque \(k\) parcourt un intervalle entier de longueur croissante, est équiréparti selon le produit des lois uniformes sur \([-1/2,1/2]\), uniformément en l'origine de l'intervalle. En effet, les coordonnées \((k\beta,\ldots,k\beta^{N+L+1})\) sont équiréparties modulo un par transcendance. Pour tout caractère non constant, de fréquence réelle \(\omega=\sum_{j\ge1}b_j\beta^j\notin\mathbb Z\), la somme géométrique normalisée a un module au plus \(2/(H|1-e^{2\pi i\omega}|)\), indépendamment de l'origine \(a\). L'approximation trigonométrique donne donc l'équirépartition uniforme pour tout ensemble à frontière de mesure nulle.

Pour passer aux erreurs, écrivons \(q(x)=R(x)-x\), fonction \(1\)-périodique. Par télescopage,
\[
 e_j(k)=q\!\left(k\beta^{j+1}+
         \sum_{i=0}^{j-1}\beta^{j-i}e_i(k)\right).
\]
Sous la mesure de Haar du tore, la phase \(k\beta^{j+1}\bmod 1\) correspond à une nouvelle coordonnée uniforme. Conditionnellement aux précédentes, \(q\) la transforme en une variable uniforme sur l'intervalle centré. La transformation est affine par morceaux à tout horizon fixé. Ses coupures ont mesure nulle, de même que les préimages des bords des inégalités (3), puisque les erreurs obtenues ont la loi produit.

Pour \(2\delta_N\le\beta-1\), le volume dans \([-1/2,1/2]^{L+1}\) défini par les \(L\) contraintes \(|z_{j+1}-\beta z_j|\le\delta_N\) vaut exactement \((2\delta_N/\beta)^L\). À \(z_{j+1}\) fixé, l'intervalle permis pour \(z_j\) est inclus dans \([-1/2,1/2]\) et a longueur \(2\delta_N/\beta\). On peut donc intégrer successivement en \(z_0,\ldots,z_{L-1}\). La condition sur \(\delta_N\) vaut pour tout \(N\) assez grand puisque \(\beta>2\). À \(N,L\) fixés, ce volume est la densité uniforme des entiers passant le crible. Faire tendre \(N\) vers l'infini majore la densité de Banach supérieure de \(D\) par \((W/\beta)^L\). Le choix de \(L\) est arbitraire, ce qui donne (2). Pour \(S_g\), le majorant correspondant est \((1/(g\beta))^L\).

L'échelle à laquelle un crible fini atteint cette densité dépend du rapport. Par exemple, pour tous \(H,L\) fixés, un rapport transcendant \(\beta=b+\tau\) assez proche d'un entier \(b\ge3\) donne \(T^j(t)=b^jt\) pour tous \(1\le t\le H\), \(0\le j\le L+2\), par arrondi successif. Les innovations calculées sur ces préfixes sont toutes nulles, et leurs défauts de premier ordre ont pour module \(|\tau|b^jt\) au rang \(j\). En réduisant \(|\tau|\), tous ces entiers peuvent donc passer un même crible fini.

## Combien de multiplicateurs indépendants dans un intervalle ?

Soient \(r\) germes de rapport \(\beta>2\), tous divisibles par \(g\ge2\), dont les hauteurs normalisées \(t_i\) sont dans un même intervalle de \(H\) entiers consécutifs. Supposons leurs multiplicateurs canoniques \(\lambda_i=\lim_n u^{(i)}_n/\beta^n\) linéairement indépendants sur \(\mathbb Q\). Alors
\[
 \boxed{\quad \binom{r+g-1}{g}\le g(H-1)+1 .\quad}                     \tag{4}
\]
En particulier \(r=O_g(H^{1/g})\), indépendamment de la hauteur où débute l'intervalle. Cette partie admet aussi les rapports algébriques.

En effet, une égalité entre deux sommes de \(g\) hauteurs \(t_i\), avec répétitions, fournit une combinaison entière \(b_n=\sum_i c_i u^{(i)}_n/g\) avec \(b_0=0\) et \(\sum_i|c_i|\le2g\). Si les deux multiensembles diffèrent, (1) donne \(|b_{n+1}-\beta b_n|<1\). Chaque terme est donc nul par intégralité et récurrence. En divisant par \(\beta^n\) et en passant à la limite, on contredit l'indépendance des \(\lambda_i\). Les sommes sont ainsi distinctes. Elles appartiennent à un intervalle de \(g(H-1)+1\) entiers, ce qui prouve (4). Pour plusieurs contenus \(g_i\), le même argument propage toute relation entre les hauteurs normalisées dont les coefficients vérifient \(\sum_i |c_i|/g_i\le2\).

Plus généralement, fixons un entier \(p\ge1\) tel que \(p<g(\beta-1)\). À hauteur initiale \(A_i\) assez grande pour tout \(i\), la formule (4) vaut avec \(p\) à la place de \(g\) dans les deux membres. En effet, à tous les rangs le défaut du germe normalisé est alors au plus \(1/[2g(\beta-1-1/(2A_i))]<1/(2p)\). On peut donc comparer deux sommes de \(p\) hauteurs. [Borne uniforme du défaut en fonction du premier terme](Divisibilite-des-combinaisons-d-arrondis.md#hauteur-des-germes-ayant-un-grand-diviseur-commun)

## La longueur d'une progression dépend de sa raison

**Proposition.** Soit \(\beta>2\) transcendante. Si \(a,a+h,\ldots,a+Kh\in S_g\) pour des entiers \(h,K\ge1\), alors
\[
 \boxed{\quad \log(h+1)+2\ \ge\ \frac{(gK)^2}{2e\beta^2} .\quad}       \tag{5}
\]
Le premier terme \(a\) peut être aussi grand que l'on veut. Pour une progression issue de germes de contenus exacts \(2\) et \(3\) mélangés, on peut prendre \(g=2\), car \(S_3\subseteq S_2\). Une progression de raison négative se lit dans l'ordre inverse.

**Preuve.** Écrivons \(z_{j,n}=T^n(a+jh)\) pour \(0\le j\le K\). À \(n=0\), les secondes différences en \(j\) sont nulles. Leur défaut de premier ordre en \(n\) est strictement inférieur à \(4/(2g)\le1\) par (1). Elles sont entières, donc restent nulles à tout rang. Pour \(K=1\), on prend directement la différence des deux suites. Ainsi toutes les premières différences en \(j\) sont égales à une suite entière \(d_n\), avec \(d_0=h\). Comme \(K d_n=z_{K,n}-z_{0,n}\), les défauts des deux extrémités donnent
\[
 |d_{n+1}-\beta d_n|<1/Q,\qquad Q=gK.
\]
En sommant ces défauts contre les puissances inverses de \(\beta\), on obtient \(d_n=\nu\beta^n+s_n\), où \(|s_n|\le1/[Q(\beta-1)]\). En particulier \(0<\nu<h+1\), car \(h\ge1\), \(Q\ge2\) et \(\beta>2\).

Si \(Y=Q^2/(e\beta^2)<2\), l'inégalité (5) est immédiate. Sinon posons \(m=\lfloor Y\rfloor\ge2\). Les vecteurs entiers \(V_n=(d_n,\ldots,d_{n+m-1})\), \(n\ge0\), engendrent \(\mathbb Q^m\). Une relation rationnelle commune, divisée par \(\beta^n\) à la limite, annulerait \(\beta\) puisque \(\nu\ne0\). Retenons les premières lignes indépendantes, à partir de \(V_0\ne0\). Chaque ligne retenue suivante a son prédécesseur dans l'espace des lignes déjà choisies. Sa distance à cet espace est au plus \(q=\sqrt m/Q\le1/(\beta\sqrt e)\). Le déterminant non nul est entier. La somme géométrique des carrés dans la première ligne donne
\[
 1\le
 \left(\frac{2}{\sqrt3}\nu\beta^{m-1}
             +\frac{\sqrt m}{Q(\beta-1)}\right)q^{m-1}.
\]
On a utilisé \((1-\beta^{-2})^{-1/2}<2/\sqrt3\). La contribution du second terme est inférieure à \(1/2\) puisque \(q/(\beta-1)\le1/[\beta\sqrt e(\beta-1)]<1/2\) et \(q<1\). Ainsi \(\nu\ge(\sqrt3/4)e^{(m-1)/2}\). Comme \(m-1\ge Y-2\) et \(1-\log(\sqrt3/4)<2\), on obtient (5). [Déterminant des premières fenêtres indépendantes](Divisibilite-des-combinaisons-d-arrondis.md#un-seuil-valable-sans-orbite-homocline)

Le critère (5) s'applique à des germes dont le rapport commun est établi sur toute la suite. Relier une seule orbite homocline à la présence d'une progression qui dépasserait cette borne reste ouvert. La densité nulle des écarts est une condition nécessaire démontrée pour les rapports transcendants. Aucune réciproque donnant l'existence d'une orbite homocline ou la convergence de sa série de sinus signée ne découle de ce comptage.

## Un comptage quantitatif par les petites valeurs de polynômes

Soient \(\beta>2\) transcendante et \(g\ge2\). Pour des entiers \(H,L,D\ge1\), posons
\[
 N_g(H)=\sup_{a\in\mathbb Z}\#(S_g\cap[a,a+H)),\qquad
 \Delta_D(L)=\min_{\substack{0\ne P\in\mathbb Z[X],\ \deg P\le L\\
                              \max_j|P_j|\le D}} |P(\beta)|.
\]
**Proposition sur papier.** Il existe \(D\) entier et des constantes \(0<\rho<1\), \(K>1\), \(C>0\), dépendant seulement de \(\beta,g\), tels que pour tous \(H,L\ge1\)
\[
 \frac{N_g(H)}{H}\le C\rho^L+
                \frac{C K^L}{H\Delta_D(L)}. \tag{6}
\]
Le degré varie avec l'horizon \(L\). La borne sur chaque coefficient, y compris le coefficient constant, reste fixe. Pour \(\beta\) calculable, le minimum fini et strictement positif \(\Delta_D(L)\) admet un minorant rationnel positif calculable à chaque \(L\), en raffinant des intervalles jusqu'à exclure zéro pour chaque polynôme.

**Preuve.** Pour \(t\in S_g\), sa suite normalisée \(w\) a un multiplicateur canonique \(\nu_t\) satisfaisant \(|\nu_t\beta^j-w_j|\le\varepsilon=1/[2g(\beta-1)]\) à tout rang par (1) et sommation géométrique. En particulier \(|\nu_t-t|\le\varepsilon\) et les \(\nu_t\) distincts sont espacés d'au moins \(1-2\varepsilon>0\). Comme \(2\beta\varepsilon=\beta/[g(\beta-1)]<1\), fixons \(s>0\) assez petit pour avoir \(2s<1-2\varepsilon\) et \(2\beta(\varepsilon+2s)<1\).

Il existe un polynôme trigonométrique réel \(F\ge0\), de degré fixe \(D\), qui vaut au moins \(1\) sur \(\{\|x\|_{\mathbb Z}\le\varepsilon+s\}\) et dont la moyenne \(\mu\) vérifie \(\beta\mu<1\). Pour le construire, convoluons l'indicatrice de l'intervalle centré de rayon \(\varepsilon+2s\) sur le cercle avec le noyau de Fejér de masse \(1\), puis divisons par la masse du noyau sur \([-s,s]\). Cette masse tend vers \(1\) avec le degré du noyau. La moyenne tend donc vers \(2(\varepsilon+2s)<1/\beta\), et la majoration voulue est assurée dès la construction. Fixons un tel \(F\), et soit \(B=\sum_j|\widehat F(j)|\).

Les intervalles \([\nu_t-s\beta^{-L},\nu_t+s\beta^{-L}]\) sont disjoints. Sur chacun d'eux, \(\prod_{j=0}^L F(\beta^j x)\ge1\). Pour \(a\le t<a+H\), ces intervalles sont tous inclus dans \([a-\varepsilon-s,a+H+\varepsilon+s]\), de longueur \(H+O(1)\). Intégrons le produit sur ce dernier intervalle. Sa fréquence constante contribue \((H+O(1))\mu^{L+1}\) car la transcendance exclut toute autre combinaison de fréquence nulle. Chaque fréquence non nulle vaut \(P(\beta)\), avec \(P\) admis dans \(\Delta_D(L)\), et l'intégrale de son exponentielle a un module au plus \(1/(\pi|P(\beta)|)\), indépendamment de \(a\). La somme des modules des coefficients est au plus \(B^{L+1}\). En divisant l'intégrale par \(2s\beta^{-L}H\), on obtient (6) avec \(\rho=\beta\mu\) et, par exemple, \(K=\max(2,\beta B)\). L'intégration porte sur une variable réelle, ce qui explique l'apparition de \(|P(\beta)|\) avec un terme constant borné.

### Horizons admissibles et approximation algébrique

Si, pour le \(D\) de (6), on dispose de \(\Delta_D(L)\ge\exp(-A L^\gamma)\) à tous les grands degrés, avec \(A>0\) et \(\gamma\ge1\), alors
\[
 N_g(H)\ll H\exp\big(-c(\log H)^{1/\gamma}\big). \tag{7}
\]
Il suffit de prendre \(L=\lfloor b(\log H)^{1/\gamma}\rfloor\) avec \(b>0\) assez petit pour que le second terme de (6) soit \(O(H^{-1/2})\). Une séparation exponentielle permet donc un horizon proportionnel à \(\log H\) et une borne \(O(H^{1-c})\).

**Sans hypothèse supplémentaire sur \(\beta\).** Pour chaque \(\beta>2\) transcendante, il existe \(c>0\) et des entiers \(H_i\to\infty\) tels que
\[
 N_g(H_i)\le H_i\exp\!\left(-c\,\frac{\log H_i}{\log\log H_i}\right).
 \tag{8}
\]
Pour le voir, notons \(Z_L\) l'ensemble des racines complexes des polynômes non constants de degré \(\le L\) et de coefficients entiers de module \(\le D\). Deux éléments distincts de \(Z_L\) sont espacés d'au moins \(\exp(-C_D L\log(2L))\). Prenons en effet la partie primitive sans facteur carré du produit des deux polynômes qui les portent. Son degré est au plus \(2L\), son discriminant est un entier non nul et sa mesure de Mahler multiplicative est au plus \(D^2(L+1)\). Cette dernière borne suit de \(\mathcal M(P)\le\|P\|_2\) par Jensen et Parseval, puis de la multiplicativité et de \(\mathcal M(F)\ge1\) pour chaque facteur entier non nul. L'inégalité de séparation de Mahler fournit alors l'estimation annoncée. [Inégalité de Mahler, formule (1) et hypothèse de séparabilité](https://numbertheory.dmi.unibas.ch/habegger/separating.pdf#page=1)

Pour une constante \(C'_D\) assez grande, il existe donc une infinité de \(L\) vérifiant \(\operatorname{dist}(\beta,Z_L)\ge\exp(-C'_D L\log(2L))\). Sinon, les racines qui approchent \(\beta\) aux degrés \(L,L+1\) seraient à distance strictement inférieure à la séparation dans \(Z_{L+1}\), pour tout grand \(L\). Elles seraient finalement toutes égales, et leur limite \(\beta\) serait algébrique.

Pour passer de cette distance à \(\Delta_D(L)\), fixons \(1<r<\beta-1\). Le nombre de racines de module \(\ge r\), avec multiplicité, d'un polynôme admis dans \(\Delta_D(L)\) est borné par un entier \(J=J(D,r)\) indépendant du degré. En effet, pour le polynôme renversé \(X^{\deg P}P(1/X)\), le terme constant a un module au moins \(1\) et le maximum sur un cercle de rayon fixé \(1/r<R<1\) est au plus \(D/(1-R)\). La formule de Jensen borne le nombre de zéros de module \(\le1/r\) par \(\log(D/(1-R))/\log(Rr)\). Les autres racines de \(P\) ont distance \(>\beta-r>1\) à \(\beta\). La factorisation de \(P\) donne ainsi \(|P(\beta)|\ge\min(1,\operatorname{dist}(\beta,Z_L))^J\). Aux degrés retenus, \(\Delta_D(L)\ge\exp(-C''L\log(2L))\). Prendre \(H_i=\lceil\exp(bL_i\log(2L_i))\rceil\) avec \(b>C''+1\) dans (6) donne (8). Les espacements entre ces horizons peuvent dépendre de la base.

### Si une orbite atteint le taux critique

Supposons pour une même base \(\beta\) qu'il existe \(\lambda\ne0\) et des entiers \(a_n\) avec \(r_n=\lambda\beta^n-a_n\to0\). Fixons \(0<\eta<1/(1+\beta)\). Pour tout polynôme entier \(P\) avec \(P(\beta)\ne0\), dès que \(\|P\|_1\sup_{n\ge M}|r_n|\le\eta\), on a
\[
 |P(\beta)|\ge\frac{1-\eta}{|\lambda|\beta^M}.                     \tag{9}
\]
En effet \(P(S)a_n\) est un entier à distance \(\le\eta\) de \(\lambda P(\beta)\beta^n\) pour tout \(n\ge M\). Si cet entier était nul au rang \(M\), le signal au rang suivant aurait pour module au plus \(\beta\eta<1-\eta\), et l'entier suivant serait encore nul. Ce serait le cas indéfiniment, en contradiction avec la croissance du signal. L'entier au rang \(M\) est donc non nul, ce qui prouve (9).

Si \(|r_n|\le A/\sqrt n\) sur la queue, alors pour \(\|P\|_\infty\le D\) on peut prendre \(M=\lceil(A D(L+1)/\eta)^2\rceil\) aux grands degrés. Par (9), \(\Delta_D(L)\ge\exp(-C L^2)\). **Sur toute telle base critique**, (7) donne \(N_g(H)\ll H\exp(-c\sqrt{\log H})\) pour toutes les grandes longueurs \(H\), uniformément en l'origine de l'intervalle. Inversement, des polynômes non nuls de hauteur bornée et de degrés \(L\to\infty\) tels que \(-\log|P(\beta)|/L^2\to\infty\) excluent à ce rapport tout multiplicateur non nul de taux \(O(n^{-1/2})\).

**Une base explicite avec des excursions localisées.** Posons \(n_1=3\), \(n_{k+1}=2^{n_k}\), et prenons l'unique \(\beta\in(3,4)\) vérifiant \(\beta=3+\sum_{j\ge1}\beta^{-n_j}\). L'existence et l'unicité viennent de la continuité, de la monotonie stricte de la différence et de ses signes en \(3,4\). Avec \(N_k=n_{k+1}-n_k\) et
\[
 P_k(X)=X^{n_k+1}-3X^{n_k}-\sum_{j=1}^kX^{n_k-n_j},
 \qquad \|P_k\|_1=k+4,
\]
la queue de la série donne \(\beta^{N_k}P_k(\beta)=1+o(1)\) et \(P_k(\beta)>0\). Cette base est transcendante. En effet, si son polynôme minimal entier primitif était \(F\), le résultant \(\operatorname{Res}(F,P_k)\) serait un entier non nul. Sa formule comme produit sur les racines de \(F\), avec \(|P_k(z)|\le(k+4)\max(1,|z|)^{n_k+1}\), imposerait \(|P_k(\beta)|\ge\exp(-C_F n_k)\), contrairement à \(N_k/n_k\to\infty\).

Pour tout \(\lambda\ne0\), définissons \(2c_\lambda=\max(\|\lambda\|_{\mathbb Z},\|\lambda\beta\|_{\mathbb Z})>0\). En choisissant \(s\in\{0,1\}\) où ce maximum est atteint, on obtient \(\|\lambda\beta^{N_k+s}P_k(\beta)\|_{\mathbb Z}\ge c_\lambda\) dès que \(k\) est assez grand. L'inégalité triangulaire appliquée aux coefficients entiers de \(P_k\) donne directement
\[
 \max_{N_k\le j\le N_k+n_k+2}\|\lambda\beta^j\|_{\mathbb Z}
          \ \ge\ \frac{c_\lambda}{k+4}.                              \tag{10}
\]
Ces fenêtres explicites excluent tout taux \(O(n^{-a})\), \(a>0\), pour chaque \(\lambda\ne0\) à cette base. Leur minorant tend vers zéro. L'existence d'une orbite à restes \(o(1)\) et la convergence de la série de sinus signée à une ordonnée donnée restent ici ouvertes.
