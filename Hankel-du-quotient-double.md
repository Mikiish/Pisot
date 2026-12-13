# Une borne de \(1/16\) pour les dénominateurs du quotient doublé

Soient \(\theta>1\), \(\lambda\in\mathbb R\setminus\{0\}\) et \(a_n\in\mathbb Z\) tels que \(r_n=\lambda\theta^n-a_n=O(1)\). Sur la queue, \(a_n\ne0\). Notons \(q_n=a_{2n}/a_n\) et \(D_n=|a_n|/\gcd(|a_n|,|a_{2n}|)\) son dénominateur réduit.

**Théorème sur papier.** Fixons \(s\ge1\), \(0\le v<s\) et \(k\ge3\) entiers. S'il existe un réel \(\gamma\) tel que
\[
 0\le\gamma<\frac{k-2}{2k^2},
 \qquad D_n=O(\theta^{\gamma n})\quad(n\equiv v\bmod s),
 \tag{1}
\]
alors \(\theta^s\) est algébrique de degré au plus \(\max(2k-2,k+1)=2k-2\). Le meilleur seuil de (1) est \(1/16\), obtenu en \(k=4\), et le degré est alors au plus \(6\). En particulier pour toute base transcendante et sur **chaque** progression,
\[
 \limsup_{\substack{n\to\infty\\n\equiv v\bmod s}}
 \frac{\log D_n}{n\log\theta}\ \ge\ \frac1{16}.
\]
Le théorème concerne déjà les entiers les plus proches pour tout multiplicateur réel non nul. Il entraîne également que la limite inférieure de \(\log\gcd(|a_n|,|a_{2n}|)/\log |a_n|\) est au plus \(15/16\) sur chaque progression d'une base transcendante.

## Les deux familles de lignes sur une fenêtre

Posons \(\beta=\theta^s\), \(u=\theta^v\), et, dans l'indice de la progression,
\[
 x_m=a_{sm+v},\quad y_m=q_{sm+v},\quad R_m=r_{sm+v},\quad
 x_m=\lambda u\beta^m-R_m .
\]
Le numérateur de \(y_m\) est bien \(a_{2(sm+v)}\). Avec \(e_l=r_l/\lambda\), la division exacte donne
\[
 q_l=\theta^l+e_l+\frac{e_l^2-e_{2l}}{\theta^l-e_l}.
\]
Ainsi \(y_m=u\beta^m+R_m/\lambda+O(\beta^{-m})\) et
\[
 z_m:=y_m+x_m/\lambda=2u\beta^m+O(\beta^{-m}). \tag{2}
\]

Pour un entier \(T\) assez grand et un \(\eta>0\) à fixer, formons la matrice rationnelle à \(2k\) lignes dont la colonne de rang \(j\in I_T=[T,\lfloor(1+\eta)T\rfloor]\cap\mathbb Z\) est
\[
 (x_j,\ldots,x_{j+k-1},\,y_j,\ldots,y_{j+k-1})^{\mathsf T}.
\]
Prenons \(2k\) colonnes distinctes dans \(I_T\) et notons \(\Delta\) leur déterminant. Ajouter \(1/\lambda\) fois chaque ligne des \(x\) à la ligne correspondante des \(y\) conserve \(\Delta\). Après cette opération réelle, les \(k\) dernières lignes sont celles des \(z\). Dans les \(2k\) lignes, les parties géométriques sont toutes proportionnelles à la même ligne \((\beta^j)_j\). Les restes sont \(O(1)\) dans les \(k\) premières lignes et \(O(\beta^{-T})\) dans les \(k\) dernières. Dans le développement multilinéaire, au plus une ligne géométrique peut contribuer. Chaque terme a donc au moins \(k-1\) lignes de restes de taille \(O(\beta^{-T})\), et
\[
 |\Delta|\ll\beta^{(1+\eta)T-(k-1)T}. \tag{3}
\]
Les constantes sont indépendantes de \(T\) et du choix des colonnes.

Dans la matrice rationnelle **initiale**, un dénominateur commun du déterminant est le produit des \(2k^2\) entiers \(D_{s(j+i)+v}\) pour les \(2k\) colonnes sélectionnées et \(0\le i<k\). Sous (1), ce produit est \(O(\beta^{2k^2\gamma(1+\eta)T})\). Choisissons \(\eta>0\) assez petit pour que \((1+\eta)(1+2k^2\gamma)<k-1\), ce que permet l'inégalité stricte de (1). Par (3), le déterminant multiplié par ce produit est un entier de module \(o(1)\), uniformément sur **tous** les choix de colonnes. À partir d'un rang, la matrice sur toute la fenêtre \(I_T\) a donc rang \(<2k\). Il existe une paire \((P_T,Q_T)\ne(0,0)\) dans \(\mathbb Q[X]^2\), de degrés au plus \(k-1\), telle que, pour le décalage \(S\),
\[
   P_T(S)x_m+Q_T(S)y_m=0\qquad (m\in I_T). \tag{4}
\]

## Collage des relations sur les fenêtres voisines

Choisissons \(T_1\) assez grand et \(T_{j+1}=\lfloor(1+\eta/2)T_j\rfloor\). Écrivons \((P_j,Q_j)\) pour une paire réalisant (4) sur \(I_{T_j}\). Les deux fenêtres successives se recouvrent de \(T_{j+1}\) à \(\lfloor(1+\eta)T_j\rfloor\), sur une longueur \(\asymp_\eta T_j\).

**Si deux directions différentes se rencontrent une infinité de fois**, le polynôme
\[
 B_j=P_jQ_{j+1}-P_{j+1}Q_j
\]
est non nul pour une infinité de \(j\). Sur le recouvrement, en enlevant les \(k-1\) derniers indices, on peut appliquer \(Q_{j+1}(S)\) à (4) pour \(j\) et \(Q_j(S)\) à (4) pour \(j+1\). Leur différence donne \(B_j(S)x=0\). On a \(d_j=\deg B_j\le 2k-2\). Le cas \(d_j=0\) forcerait \(x_m=0\) sur la plage et est impossible pour \(T_j\) grand.

Posons \(H_b(x;m)=(x_{m+i+l})_{0\le i,l<b}\) et \(b=2k-1\). Dans chacune de ces plages, en retirant encore \(b-1\) indices à droite, les coefficients de \(B_j\), complétés par des zéros jusqu'à longueur \(b\), donnent un vecteur non nul du noyau de \(H_b(x;m)\). Les plages restantes contiennent donc des intervalles \([N,(1+\delta)N]\) avec \(N=T_{j+1}\to\infty\) et un même \(\delta>0\). Le lemme de plage, appliqué à \(x_m=\lambda u\beta^m+O(1)\) entier, donne \([\mathbb Q(\beta):\mathbb Q]\le b-1=2k-2\). [Lemme des plages de Hankel nulles](Denominateurs-des-doubles.md#des-plages-de-hankel-nulles-à-une-base-algébrique)

**Si la direction se stabilise**, prenons une paire primitive \((P_0,Q_0)\) dans \(\mathbb Q[X]^2\) qui engendre la droite commune sur \(\mathbb Q(X)\), avec \(\gcd(P_0,Q_0)=1\). Posons \(t=\max(\deg P_0,\deg Q_0)\), avec \(\deg0=-\infty\). Par Bézout toutes les paires tardives s'écrivent \(U_j(P_0,Q_0)\) pour un \(U_j\in\mathbb Q[X]\setminus\{0\}\) de degré au plus \(d=k-1-t\). La suite rationnelle \(w=P_0(S)x+Q_0(S)y\) vérifie \(U_j(S)w_m=0\) pour \(m\in I_{T_j}\). Pour chaque \(m\) assez grand, prendre \(T_j\le m<T_{j+1}\). Les \(d+1\) indices de \(m\) à \(m+d\) sont dans \(I_{T_j}\), grâce à la longueur du recouvrement. Le vecteur des coefficients de \(U_j\) complété par des zéros montre que \(\det H_{d+1}(w;m)=0\) sur toute la queue.

Il existe par conséquent un **même** \(U\in\mathbb Q[X]\setminus\{0\}\), de degré au plus \(d\), tel que \(U(S)w=0\) sur la queue. En effet, si \(w\) est finalement nulle on prend \(U=1\). Sinon, partant de l'ordre \(d+1\), l'identité de Desnanot–Jacobi donne, dès que les mineurs d'ordre \(i+1\) sont nuls sur la queue,
\[
 \det H_i(w;m)\det H_i(w;m+2)=\det H_i(w;m+1)^2 .
\]
Les mineurs d'ordre \(i\) sont alors finalement tous nuls, ou tous non nuls par propagation. Au premier ordre non nul, la dernière colonne du Hankel d'ordre \(i+1\) est une combinaison unique des \(i\) premières. L'inversibilité sur les \(i\) lignes communes à deux Hankel successifs fixe les coefficients rationnels. Cela donne \(U\). On a obtenu deux polynômes fixes \(P=UP_0,\ Q=UQ_0\) de degrés au plus \(k-1\), dont l'un au moins est non nul, et \(P(S)x+Q(S)y=0\) sur la queue.

## La relation fixe et les deux dernières lignes

En divisant la relation fixe par \(u\beta^m\) et en passant à la limite, on a \(\lambda P(\beta)+Q(\beta)=0\). Les développements de \(x,y\) dans (2) donnent ensuite
\[
 F(S)R_m=O(\beta^{-m}),\qquad F=Q/\lambda-P .
\]
Si \(F=0\), on a \(Q=\lambda P\), et la première égalité impose \(P(\beta)=0\) avec \(P\ne0\). Sinon, rendons unitaire \(G=(X-\beta)F/\operatorname{lc}(F)\) et notons \(g=\deg G\). La partie géométrique de \(x\) est annulée par \(X-\beta\), donc \(G(S)x_m=O(\beta^{-m})\).

Considérons le Hankel entier \(H_{g+2}(x;m)\), de lignes \(L_0,\ldots,L_{g+1}\). Écrivons \(G(X)=\sum_{i=0}^g g_iX^i\), \(g_g=1\). Remplaçons d'abord \(L_{g+1}\) par \(\sum_{i=0}^g g_iL_{1+i}\), puis \(L_g\) par \(\sum_{i=0}^g g_iL_i\). Le déterminant est inchangé. Les deux dernières lignes ont maintenant toutes leurs entrées \(O(\beta^{-m})\). Dans les \(g\) autres lignes, les parties géométriques ont rang un et les erreurs sont bornées. Par multilinéarité,
\[
   |\det H_{g+2}(x;m)|\ll(1+\beta^m)\beta^{-2m}=o(1).
\]
Ce déterminant entier est finalement nul. Le même lemme de plage donne \([\mathbb Q(\beta):\mathbb Q]\le g+1=\deg F+2\le k+1\), ce qui achève la preuve.

**Coût groupé par colonne.** Pour un \(k\ge3\) fixé, soit \(E_j=\operatorname{ppcm}_{0\le i<k}D_{s(j+i)+v}\). Multiplier chacune des \(2k\) colonnes initiales par son \(E_j\) rend la matrice entière. La preuve donne donc aussi \([\mathbb Q(\theta^s):\mathbb Q]\le2k-2\) sous la seule hypothèse
\[
 \limsup_{j\to\infty}\frac{\log E_j}{j\log\beta}<\frac{k-2}{2k}.
\]
## Classification sous l'hypothèse que les restes tendent vers zéro

Supposons désormais \(r_n\to0\). Il y a équivalence entre les conditions suivantes.

1. Sur une progression \(n\equiv v\bmod s\), la limite supérieure de \(\log D_n/(n\log\theta)\) est strictement inférieure à \(1/16\).
2. À partir d'un rang fixe \(N\), on a \(a_n\mid a_{mn}\) pour tous \(n\ge N\) et tous les entiers \(m\ge1\).
3. Ou bien \(\theta\) est entier, \(\lambda\in\mathbb Z[1/\theta]\) et \(a_n=\lambda\theta^n\) finalement, ou bien \(\theta\) est quadratique de Pisot et \(a_n=\lambda(\theta^n-\theta'^n)\) finalement, où \(\theta'\) est son conjugué et \(\lambda\in\mathbb Q(\theta)\) est de trace nulle.

En effet, 1 donne d'abord l'algébricité par le théorème ci-dessus. La convergence des restes et le théorème de Pisot donnent alors la formule de trace des arrondis. Hors des deux formes de 3, la minoration des dénominateurs des traces est strictement supérieure à \(1/2\) en exposant normalisé sur toute progression, d'où une contradiction. Sous 3, le quotient en degré deux est la somme symétrique \(\sum_{i=0}^{m-1}(\theta^n)^i(\theta'^n)^{m-1-i}\), entière algébrique et rationnelle. Le degré un donne directement \(\theta^{(m-1)n}\). Ainsi 3 entraîne 2, puis \(D_n=1\) sur la queue implique 1. [PGCD des traces et théorèmes publiés utilisés](Diviseurs-communs-des-traces.md) · [Paramètres quadratiques admissibles](Dilatations-et-suites-de-Lucas.md#les-racines-se-mettent-au-carré)

**Un test dans le sens de la construction.** Toujours sous \(r_n\to0\), posons \(b_n=\log D_n/\log|a_n|\) sur la queue. Si \(D_n>1\) infiniment souvent et \(\liminf b_n\le1/2\), alors \(\theta\) est transcendante. Il suffit aussi que \(b_n\) n'ait pas de limite. En effet, pour une base algébrique, ou bien \(D_n=1\) finalement, ou bien \(b_n\) possède une limite strictement supérieure à \(1/2\). Le dénominateur de \(b_n\) vaut \(n\log\theta+O(1)\). Cette manière de certifier la transcendance ne demande donc que des propriétés asymptotiques des entiers une fois l'orbite établie. [Limite exacte en base de Pisot](Diviseurs-communs-des-traces.md)

Les résultats de cette note sont démontrés sur papier. Une convergence conditionnelle à l'ordonnée \(y\) fournirait des arrondis de base transcendante auxquels s'applique la minoration \(1/16\). De grands dénominateurs coexistent aussi avec la convergence absolue, par exemple pour \(\lambda=1\) et la base dorée. La condition de Cauchy des sommes signées reste à relier à une contrainte distinguant ces situations. [Calcul de l'exemple et test sur une chaîne](Dilatations-et-suites-de-Lucas.md#conséquence-pour-la-série-signée)
