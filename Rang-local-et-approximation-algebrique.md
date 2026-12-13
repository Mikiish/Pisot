# Rang des fenêtres à pas un et approximation algébrique de degré fixé

Soient \(\theta>1\) transcendante, \(\lambda\ne0\), \(a_n\in\mathbb Z\) et \(r_n=\lambda\theta^n-a_n\) borné. Écrivons \(W_{n,d}=(a_n,\ldots,a_{n+d-1})\) et \(H(P)=\max_j|[X^j]P|\). Un bloc de \(L\) départs commence à \(N\) si \(N\le n<N+L\). Tous les résultats ci-dessous concernent le pas un.

**Deux conclusions sur papier.**

1. Pour tout entier \(d\ge1\) et tout \(\varepsilon>0\), il existe \(N_0\) tel que, pour tout \(N\ge N_0\), les \(W_{n,d}\) avec \(N\le n\le(1+\varepsilon)N\) engendrent un réseau de rang \(d\) dans \(\mathbb Z^d\), d'indice \(\exp(o(N))\) lorsque \(N\to\infty\).
2. Fixons \(t\ge1\). Il existe un multiplicateur non nul dont les vrais arrondis présentent des blocs de rang \(<t+1\), avec départs et longueurs tendant vers l'infini, **si et seulement si** \(w_t(\theta)=\infty\). Cette dernière condition signifie que, pour tout \(w>0\), il existe des polynômes entiers de degrés entre \(1\) et \(t\), de hauteurs arbitrairement grandes, tels que \(0<|P(\theta)|<H(P)^{-w}\). Si elle est satisfaite, il existe même un \(G_\delta\) dense de multiplicateurs positifs présentant de tels blocs avec des restes uniformément tendant vers zéro sur les blocs et \(\limsup_n\| \lambda\theta^n\|_{\mathbb Z}=1/2\).

En particulier, si \(w_t(\theta)<\infty\), pour **tout** \(\lambda\ne0\) et toute suite d'entiers à restes bornés il existe des entiers \(L_0,N_0\) tels que chaque bloc de \(L_0\) départs à partir de \(N\ge N_0\) soit de rang \(t+1\). La condition \(w_t=\infty\) signifie que \(\theta\) est un \(U\)-nombre de type au plus \(t\) dans la classification de Mahler.

**Seuil des petites erreurs sur les blocs.** Définissons \(\mathcal E(\theta)\) comme le supremum des \(\xi>0\) pour lesquels il existe \(\lambda\ne0\) et des entiers \(N_i,D_i\to\infty\) tels que
\[
        \max_{0\le j<D_i}\|\lambda\theta^{N_i+j}\|_{\mathbb Z}
                     <\theta^{-\xi N_i}\qquad\text{pour tout }i .
\]
On adopte le supremum \(0\) pour l'ensemble vide. Alors
\[
  \mathcal E(\theta)=
  \begin{cases}
  0 & \text{si tous les }w_t(\theta)\text{ sont finis},\\
  1/(t-1) & \text{si }t=\min\{u\ge1:w_u(\theta)=\infty\}\ge2,\\
  +\infty & \text{si }w_1(\theta)=\infty .
  \end{cases}
\]
Dans les deux cas de \(U\)-nombres, un même \(G_\delta\) dense de \(\lambda>0\) réalise tous les exposants strictement inférieurs au seuil et les excursions vers \(1/2\). **Le seuil fini positif est exclu**, même avec un facteur multiplicatif arbitraire fixé devant la borne des erreurs.

## Du défaut de rang au polynôme de petite hauteur

Fixons \(d=t+1\). Si le rang sur \(L\) départs est déficient, il existe une relation rationnelle commune de degré au plus \(t\). Supprimons ses coefficients initiaux nuls en avançant le départ d'autant. La relation, de degré \(v\le t\), a maintenant des coefficients extrêmes non nuls. Elle détermine à partir des \(v\) valeurs initiales une suite rationnelle bilatérale \(b\) qui coïncide avec le segment lu. Le cas \(v=0\) est exclu dès que \(N\) est grand puisque \(a_n\sim\lambda\theta^n\). Prenons le polynôme de récurrence minimale de \(b\), sous forme entière primitive \(P\) de degré \(u\le v\) et de coefficient dominant \(c>0\). La première valeur de \(b\) est \(a_{N'}\), avec \(N\le N'\le N+t\).

Le Hankel \(H_0=(b_{i+j})_{0\le i,j<u}\) est inversible. En effet, une relation sur ses colonnes donnerait une combinaison des \(u\) premiers décalés de \(b\), nulle aux \(u\) premiers rangs. Cette combinaison suit la récurrence minimale de degré \(u\), dont le terme constant est non nul par bilatéralité et minimalité. Elle serait donc identiquement nulle, en contradiction avec la minimalité. Pour \(M=\min(L,N)\) grand, posons \(k=\lfloor M/2\rfloor\). Pour \(0\le j\le k\), les Hankel \(H_j=(b_{i+l+j})_{0\le i,l<u}\) sont entiers, car ils restent dans le segment lu. Avec le compagnon \(C\) agissant sur les fenêtres colonnes, \(C^jH_0=H_j\).

Les entrées de ces matrices sont \(\exp(O(N))\) en valeur absolue. La constante peut dépendre de \(t,\theta,\lambda\) et de la borne des restes. Ainsi \(1\le|\det H_0|\le e^{O(N)}\), et la comatrice donne \(\|C^k\|=\|H_k H_0^{-1}\|\le e^{O(N)}\). Chaque racine complexe \(\alpha\) de \(P\) vérifie \(|\alpha|\le e^{O(N/k)}\). D'autre part, \((C+YI)^kH_0\) est à coefficients dans \(\mathbb Z[Y]\) par la formule du binôme. Son déterminant vaut
\[
       \det H_0\,\big((-1)^uP(-Y)/c\big)^k .
\]
La primitivité de \(P(-Y)^k\) donne \(c^k\mid\det H_0\). Les formules symétriques pour les coefficients et l'identité de récurrence au départ \(N'\) donnent donc
\[
     \log H(P)\ll 1+N/\min(L,N),\qquad
     0<|P(\theta)|\ll H(P)\theta^{-N}.                         \tag{1}
\]
Le second majorant utilise \(\lambda\theta^{N'}P(\theta)=\sum_{j=0}^u [X^j]P\, r_{N'+j}\). L'argument du compagnon apparaît aussi dans la [preuve pour des plages à faible masse minoritaire](Equilibre-des-innovations.md#récurrences-locales-sur-les-plages-à-faible-masse-minoritaire).

Si \(L\ge\varepsilon N\) une infinité de fois, (1) fournit un polynôme fixe de petite hauteur s'annulant en \(\theta\) par passage à la limite. Si \(N,L\to\infty\) sans condition sur leur rapport, les hauteurs tendent nécessairement vers l'infini et \(\log H(P)=o(N)\). L'inégalité (1) impose alors \(w_t(\theta)=\infty\).

## Indice du réseau sur un bloc proportionnel

Fixons \(d,\varepsilon\) et \(h\ge d\). La conclusion de rang, appliquée en largeur \(h\) jusqu'à \((1+\varepsilon/2)N\), donne un mineur carré non nul \(\Delta\) de \(h\) fenêtres. En écrivant chaque ligne comme la somme d'une ligne de signal et d'une ligne d'erreur, les termes du déterminant contenant deux lignes du signal s'annulent par proportionnalité. Les lignes d'erreur ont norme bornée pour \(h\) fixé, d'où
\[
           |\Delta|\ll_{h,\theta,\lambda,r}\theta^{(1+\varepsilon/2)N}.
\]
Soit \(m\) l'exposant du quotient de \(\mathbb Z^d\) par le réseau de largeur \(d\) sur le bloc entier. Si \(m>1\), la forme de Smith donne un quotient cyclique d'ordre \(m\), donc une relation primitive modulo \(m\) de degré \(<d\) sur les départs du bloc. Ses \(h-d+1\) premiers décalés restent valables sur les lignes du mineur pour \(N\) assez grand. Réduits modulo chaque premier \(p\mid m\), ces polynômes sont indépendants par leurs degrés distincts. En complétant leurs colonnes en une base modulo \(p\), puis en extrayant \(p^{v_p(m)}\) de chacune des colonnes correspondantes du produit, on obtient \(m^{h-d+1}\mid\Delta\). [Preuve de divisibilité et variantes](Rang-et-indice-sur-un-bloc-fini.md#un-exposant-uniforme-jusquen-largeur-linéaire)

Ainsi \(\limsup_N N^{-1}\log m\le (1+\varepsilon/2)\log\theta/(h-d+1)\). Faire tendre \(h\) vers l'infini donne \(\log m=o(N)\). L'indice est au plus \(m^d\). Sous l'hypothèse plus forte d'énergie sans concentration, la note antérieure obtient un exposant uniformément borné, simultanément jusqu'à des largeurs proportionnelles à \(N\). [Hypothèse d'énergie et quantificateurs](Rang-et-indice-sur-un-bloc-fini.md#extension-sans-puissance-dans-la-borne-locale-dénergie)

## Construire les blocs avec un même multiplicateur

Supposons \(w_t(\theta)=\infty\). Fixons \(0<\xi<\kappa\) tels que \(\kappa(t-1)<1\), puis un entier \(A\) vérifiant \(A(1-\kappa(t-1))>1\). Pour chaque longueur \(D>t+1\) fixée, prenons un polynôme \(P\) de degré \(u\in[1,t]\), de hauteur \(H\) arbitrairement grande, avec \(|P(\theta)|<H^{-w}\), où \(w>(A(1+\kappa)+2)D\). Posons \(B=H^{AD}\) et \(\rho=e^{-2D}B^{-\kappa}\).

Construisons le vecteur réel \(x=(x_j)_{j<D}\) en posant \(x_j=\theta^j\) pour \(j<u\), puis en prolongeant par la récurrence exacte \(P(S)x=0\). En divisant par le coefficient dominant de module au moins \(1\), la différence de \(x_j\) avec \(\theta^j\) vérifie une récurrence forcée dont le terme source est majoré par \(\theta^D|P(\theta)|\). Par récurrence sur \(j<D\),
\[
     \max_{j<D}|x_j-\theta^j|\le (1+tH)^D\theta^D|P(\theta)|<\rho/B
\]
pour \(H\) assez grand à \(D\) fixé. Pour chaque entier \(0\le h\le B\), arrondissons \(hx\) en \(v(h)\in\mathbb Z^D\), et notons \(e(h)=hx-v(h)\). Chaque coordonnée de \(P(S)v(h)=-P(S)e(h)\) a valeur absolue au plus \((t+1)H/2\), donc il y a au plus \((4+(t+1)H)^D\) mots entiers possibles.

À mot fixé, les \(e(h)\) appartiennent à un espace affine de dimension \(u-1\). En effet, la différence de deux de ces vecteurs suit la récurrence homogène de degré \(u\), déterminée par ses \(u\) premières valeurs, et sa première valeur est nulle puisque \(x_0=1\) et \(h\) est entier. Le diamètre occupé est au plus \(1\) pour la norme du maximum. Une famille de points à distances mutuelles \(>\rho\) y a cardinal au plus \((1+2/\rho)^{t-1}\), par comparaison de volumes dans l'espace affine. Pour \(H\) assez grand, le produit des deux bornes de comptage est \(O_{D,t}(H^D B^{\kappa(t-1)})<B\). Il existe donc deux \(h\) distincts de même mot et dont les restes sont à distance au plus \(\rho\). En prenant les différences dans le sens positif et en revenant de \(x_j\) à \(\theta^j\), nous obtenons \(1\le q\le B\) et \(b\in\mathbb Z^D\) vérifiant
\[
     \max_{0\le j<D}|q\theta^j-b_j|\le 2e^{-2D}B^{-\kappa},\qquad
     (P(S)b)_j=0\quad(0\le j<D-u).                               \tag{2}
\]
Le comptage adapte la [construction du dénominateur commun](Denominateur-commun-des-puissances.md#quand-les-blocs-exceptionnels-existent-à-un-multiplicateur-fixe). Ici le degré borné assure le défaut de rang et la précision est exponentielle en \(N\). Dans l'autre note, la condition sur la taille totale du polynôme permet de demander une précision exponentielle en \(D\) avec \(D/\sqrt N\to\infty\).

Pour placer le multiplicateur dans un intervalle ouvert \(I\subset(0,\infty)\), fixons \(v\in I\) et \(N=\lceil\log_\theta(qD/v)\rceil\). Le pas \(q\theta^{-N}\) est compris entre \(v/(\theta D)\) et \(v/D\). Un entier \(h'\ll_{v,\theta}D\) place \(\lambda'=h'q\theta^{-N}\) au voisinage de \(v\) dans \(I\) pour \(D\) assez grand. Sur le bloc d'indices \([N,N+D)\), les vrais arrondis sont les \(h'b_j\) et les erreurs sont \(<\min(e^{-D},\theta^{-\xi N})\) par (2). En effet \(\theta^N\le \theta BD/v\) et \(B^{\xi-\kappa}\to0\) à \(D\) fixé. Les \(D-t\) fenêtres de largeur \(t+1\) sont de rang déficient. Les deux propriétés persistent sur un intervalle ouvert autour de \(\lambda'\) par la marge stricte, et \(N\to\infty\) puisque \(q\ge1\) et \(D\to\infty\).

Plus précisément, dans \((0,\infty)\), notons \(U_{s,\xi}\) l'ensemble des \(\lambda\) pour lesquels il existe \(D,N\ge s+t+1\) et des entiers \(b_0,\ldots,b_{D-1}\) tels que
\[
   \max_{j<D}|\lambda\theta^{N+j}-b_j|<\min(e^{-D},\theta^{-\xi N}),\qquad
   \operatorname{rang}_{\mathbb Q}(b_{i+j})_{0\le i<D-t,\ 0\le j\le t}<t+1 .
\]
Cette union est ouverte par l'inégalité stricte, et dense par la construction précédente. Posons également \(V_s=\{\lambda>0:\exists n\ge s,\ \|\lambda\theta^n\|_{\mathbb Z}>1/2-1/s\}\). Chaque \(V_s\) est ouvert dense, car les centres \((k+1/2)\theta^{-n}\) deviennent denses. Par le théorème de Baire, l'intersection des \(V_s\) et des \(U_{s,\xi}\), pour tous les \(s\ge1\) et tous les rationnels \(\xi>0\) tels que \((t-1)\xi<1\), est un \(G_\delta\) dense. Chaque \(\lambda\) de cette intersection satisfait les deux prescriptions pour tout \(s\) et pour tout exposant réel strictement sous le seuil, par monotonie. Les bornes inférieures sur \(N,D,n\) permettent de choisir chaque nouveau témoin après les précédents.

## Majorer l'exposant par les mineurs entiers

Supposons donné un \(\lambda\ne0\) ayant une infinité de blocs au taux \(\theta^{-\xi N}\) avec \(N,D\to\infty\). Raccourcissons les blocs à \(D'=\min(D,\lfloor\sqrt N\rfloor)\), qui tend encore vers l'infini. Fixons un entier \(v\ge1\) avec \(v\xi>1\). Tout mineur d'ordre \(v+1\) des fenêtres de largeur \(v+1\) contenues dans le bloc a un déterminant de valeur absolue
\[
          \ll_{v,\lambda,\theta}\theta^{N+D'}\theta^{-v\xi N}
                               +\theta^{-(v+1)\xi N}=o(1).
\]
En effet, le développement par lignes du signal et de l'erreur contient au plus une ligne du signal dans chaque terme non nul. Ces mineurs entiers s'annulent tous à partir d'un certain rang. Il y a donc déficit de rang sur \(D'-v\) départs, et (1) impose \(w_v(\theta)=\infty\). Si tous les \(w_v\) sont finis, cela exclut chaque \(\xi>0\). En type minimal \(t\ge2\), prendre \(v=t-1\) exclut tout \(\xi>1/(t-1)\). En type \(1\), la construction fonctionne pour chaque \(\xi>0\).

## Exclusion du seuil par les cofacteurs

Plus précisément, pour tout \(t\ge2\) tel que \(w_{t-1}(\theta)<\infty\), et tout \(\lambda\ne0\), il existe une longueur **fixe** \(L\) telle que
\[
       \theta^{N/(t-1)}\max_{0\le i<L}|r_{N+i}|
                         \longrightarrow+\infty.                        \tag{3}
\]
En effet, prenons \(K\) tel que les \(K\) premières fenêtres de largeur \(t\) à partir de tout grand \(N\) aient rang \(t\), d'après la première partie appliquée à \(t-1\). Posons \(L=K+t\). Si le membre gauche de (3) restait borné le long d'une sous-suite, choisissons à chaque départ de celle-ci \(t\) lignes indépendantes parmi les \(K\) lignes, et prolongeons-les d'une colonne, en largeur \(t+1\). Les \(t+1\) cofacteurs maximaux signés de ce tableau forment un vecteur entier non nul de son noyau. Or chaque cofacteur a pour module au plus
\[
       C_{K,t,\theta,\lambda}\big(\theta^N E_N^{\,t-1}+E_N^t\big),
       \qquad E_N=\max_{i<L}|r_{N+i}|.
\]
Comme dans le développement précédent, au plus une ligne du signal intervient. Les cofacteurs sont donc bornés, précisément à l'exposant critique. Par extraction, un même vecteur entier non nul revient une infinité de fois. La relation correspondante sur la première des lignes retenues, divisée par \(\theta\) à la puissance de son rang de départ, donne à la limite un polynôme non nul de degré au plus \(t\) s'annulant en \(\theta\). C'est impossible.

Pour un \(U\)-nombre de type minimal \(t\ge2\), (3) s'applique à la valeur \(1/(t-1)\) du supremum. La longueur \(L\) peut dépendre de l'orbite. Pour tout \(\xi\) strictement inférieur au seuil, la construction précédente fournit au contraire, pour un ensemble dense de multiplicateurs, des blocs arbitrairement longs à l'exposant \(\xi\).

## Une seule longueur de somme glissante à l'ordonnée initiale

Soient \(x=\chi\theta\), \(\chi\in\{-1,1\}\), \(y\ne0\), \(s_n=\sin(yx^n)\) et \(q\ge1\) fixé. Posons \(B_q(n)=\sum_{k=0}^{q-1}s_{n+k}\). Supposons que, pour une constante \(\xi>0\), on ait
\[
        \max_{0\le i<D}|B_q(N+i)|\le C\theta^{-\xi N}                 \tag{4}
\]
sur une suite de blocs \(N,D\to\infty\). Les départs sont consécutifs, et les signes des sinus sont quelconques.

* En base transcendante, (4) impose que \(\theta\) soit un \(U\)-nombre. Si son type minimal est \(t\ge2\), il faut \(\xi<2/(t-1)\). Si, en outre, les sinus tendent vers zéro, il faut \(\xi<1/(t-1)\).
* Si les blocs de (4) peuvent être choisis avec \(N_i\) strictement croissants et \(N_{i+1}/N_i\) borné, la base est algébrique. Si la série signée converge, elle converge alors absolument à la même ordonnée.

Pour la première conclusion, la condition \(s_n\to0\) peut être remplacée par une marge uniforme \(|s_n|\le 1-\delta\) sur les blocs, pour un \(\delta>0\) fixe. Pour cette dernière version, le seuil \(1/(t-1)\) est optimal sur les blocs isolés. Les multiplicateurs construits précédemment donnent, à \(y=\pi\lambda\), tous les exposants strictement plus petits pour les deux signes de la base et toute longueur fixée, en raccourcissant le bloc de \(q-1\) termes et en partant d'un exposant légèrement plus grand.

**Extraction de fenêtres.** Fixons d'abord une longueur \(l\) arbitraire. Dans les \(K_l=2q(2^l+1)+l+q\) premiers rangs du bloc, deux sinus d'indices congrus modulo \(q\) diffèrent d'au plus \(2C K_l\theta^{-\xi N}\) par l'identité \(s_{n+q}-s_n=B_q(n+1)-B_q(n)\). Les phases \(z_n=yx^n/(2\pi)\bmod1\) appartiennent chacune à l'une des deux branches monotones du sinus sur le cercle. Sur chaque branche, l'inverse est höldérien d'exposant \(1/2\), et lipschitzien si \(|s_n|\le1-\delta\). En effet, pour deux angles \(u,v\in[-\pi/2,\pi/2]\), la différence de leurs sinus est en module au moins \(2\sin^2(|u-v|/2)\), et sur une sous-plage à distance fixe des extrémités la dérivée est minorée. L'autre branche se traite par réflexion.

Codons chaque phase par le bit de sa branche, en tranchant les extrémités de façon fixe. Parmi les \(2^l+1\) mots de longueur \(l\) commençant en \(N+2qj,\ 0\le j\le2^l\), deux coïncident. Notons \(n_1<n_2\) leurs départs, \(h=n_2-n_1\) et \(\nu=(y/(2\pi))(1-\theta^{-h})\). Le pas \(h\) est pair. En soustrayant les phases correspondantes, il vient
\[
 \max_{0\le k<l}\|\nu\theta^{n_2+k}\|_{\mathbb Z}
       \le C' K_l^\gamma\theta^{-\gamma\xi N},
 \qquad
 \gamma=\begin{cases}1&\text{avec la marge},\\1/2&\text{en général}.\end{cases} \tag{5}
\]
Les \(|\nu|\) restent dans un compact de \((0,\infty)\), indépendamment de \(l,N\). Pour \(l\) fixé, \(h,n_2-N\) ne prennent qu'un nombre fini de valeurs. De plus le lemme de rang à largeur fixée et (3) sont uniformes pour les multiplicateurs de module dans un tel compact. En effet, les constantes de (1) sont uniformes, et l'extraction d'un polynôme fixe dans la preuve de (3) ne demande qu'une minoration du module du multiplicateur. Dès que \(w_{t-1}(\theta)<\infty\), on peut donc prendre pour \(l\) la longueur fixe de (3). La borne (5) contredit (3) si \(\gamma\xi\ge1/(t-1)\). Si tous les \(w_v\) sont finis, il suffit de choisir \(t\) assez grand.

**Comparaison de deux échelles.** Pour un bloc de (4), prenons cette fois \(D'=\min(D,\lfloor\sqrt N\rfloor)\) et \(l=\lfloor(\log_2 D')/2\rfloor\). Pour \(N,D\) assez grands, \(K_l\le D'\). L'erreur dans (5) est donc au plus \(\theta^{-\xi N/3}\). Choisissons une fois pour toutes un entier \(v>3/\xi\). Par le même développement des mineurs d'ordre \(v+1\), les vrais arrondis du bloc extrait ont rang déficient en largeur \(v+1\). La preuve de (1), avec \(n_2=N+O(\sqrt N)\), donne un polynôme entier \(P\) de degré entre \(1\) et \(v\) vérifiant
\[
       \log H(P)\ll N/\log D',\qquad 0<|P(\theta)|\le e^{-c N}
\]
sous l'hypothèse transcendante. Les constantes sont uniformes. Un facteur irréductible primitif \(Q\), choisi de coefficient dominant positif, vérifie \(|Q(\theta)|\le e^{-cN/v}\). Sa hauteur est \(O_v(H(P))\), car \(H(Q)\le2^v\mathcal M(Q)\le2^v\mathcal M(P)\le2^v\sqrt{v+1}H(P)\) pour la mesure de Mahler multiplicative.

Si les facteurs \(Q_i,Q_{i+1}\) ainsi choisis sont distincts, leur résultant est un entier non nul. L'identité de Bézout issue de la comatrice de Sylvester, évaluée en \(\theta\), donne
\[
       N_i\ll 1+\log H(Q_i)+\log H(Q_{i+1})
          \ll 1+N_i/\log D'_i+N_{i+1}/\log D'_{i+1}.
\]
En effet les coefficients de Bézout sont des mineurs de taille au plus \(2v-1\). La majoration est impossible aux grands rangs si \(N_{i+1}=o(N_i\log D'_{i+1})\), donc en particulier si les rapports sont bornés. Un seul facteur devrait alors subsister, et sa valeur en \(\theta\) tendrait vers zéro. Cela contredit la transcendance. Si la série converge, son terme tend vers zéro, donc \(\|(y/\pi)\theta^n\|_{\mathbb Z}\to0\). En base algébrique, les théorèmes publiés de Pisot et Vijayaraghavan, puis la formule de trace, donnent la décroissance géométrique des erreurs et la convergence absolue. [Kwapisz, théorèmes 1 et 2, formule (3)](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Le critère exige une petitesse exponentielle sur les blocs. La seule condition de Cauchy donne un \(o(1)\) sans taux. Pour des rapports bornés, la [preuve par deux longueurs de progressions](Couverture-par-un-nombre-fini-de-multiplicateurs.md#conséquences-pour-la-série) permet même de remplacer (4) par une proportion positive de paires de départs consécutifs vérifiant la borne sur chaque bloc, puisque leur différence donne \(s_{n+q}-s_n\).

## Les longueurs impaires et les puissances de la base

Supposons \(q\) impair et \(\theta\) transcendante de type minimal \(t\ge2\). Posons
\[
    m=\min\{a\ge t:\gcd(a,q)>1\},
\]
avec \(m=\infty\) pour \(q=1\). Sur des blocs isolés de (4), même sans hypothèse sur le terme général,
\[
                    \xi<\max\{1/(t-1),\,2/(m-1)\}.                    \tag{6}
\]
Ainsi lorsque \(m\ge 2t-1\), le supremum sur les ordonnées non nulles vaut exactement \(1/(t-1)\) et n'est pas atteint. La minoration vient des blocs proches des entiers. Cela s'applique en particulier à **tout type \(2\) et toute longueur impaire**.

**Deux approximants sur les mêmes blocs.** Posons \(v=\lceil2/\xi\rceil\) et \(u=\lceil1/\xi\rceil\). Dans les \(q\) premiers sinus, il existe un \(s_{N+a}\) de module au plus \(1-1/(2q)\) pour \(N\) assez grand. En effet, en attribuant à chacun le signe \(+1\) ou \(-1\) et en tranchant les zéros, la somme de ces signes est impaire, d'où \(\sum_{a<q}(1-|s_{N+a}|)\ge1-|B_q(N)|\). Pour chaque \(J\) fixé, sur les \(J\) premiers indices de la progression \(N+a+qj\), l'écart au niveau initial est \(\le 2CJ\theta^{-\xi N}\). Le sinus y admet donc des branches inverses uniformément lipschitziennes.

Pour chaque \(K\) fixé, reprenons l'extraction de (5) en demandant un mot de longueur \(K+v+2\) sur toute la suite. Faisons-la aussi sur cette progression de pas \(q\), avec un mot de longueur \(K+u+2\) et \(J\) assez grand en fonction de \(K,q,u\). Les deux débuts sur la progression ont même parité. Pour \(j_0<j_1\) leurs indices dans la progression, la soustraction donne
\[
   \max_{0\le i<K+u+2}\|\mu(\theta^q)^{M+i}\|_{\mathbb Z}
          \ll_{K,q,y,\theta,C}\theta^{-\xi N},\quad
   M=\lfloor (N+a)/q\rfloor+j_1,\quad
   \mu=\tfrac{y}{2\pi}\theta^{(N+a)\bmod q}(1-\theta^{-q(j_1-j_0)}).
\]
Les deux signaux ont module initial comparable à \(\theta^N\) pour \(K\) fixé. Leurs erreurs sont respectivement \(O_K(\theta^{-\xi N/2})\) et \(O_K(\theta^{-\xi N})\).

Les \(K\) fenêtres de largeur \(v+1\) du premier signal arrondi ont rang au plus \(v\) pour \(N\) assez grand. Sinon, prolonger \(v+1\) lignes indépendantes d'une colonne donne un vecteur de cofacteurs non nul de taille \(O_K(1)\) puisque \(v\xi/2\ge1\). Un vecteur fixe reviendrait, imposant l'algébricité comme dans (3). Le même argument avec \(u\xi\ge1\) s'applique au second signal en base \(\theta^q\). Il couvre les deux égalités critiques.

Faisons croître \(K\) par paliers assez lentement pour assurer simultanément les deux défauts de rang et des décalages de départ \(o(N)\). La borne (1) et le passage aux facteurs irréductibles donnent deux polynômes primitifs irréductibles \(P,R\), de degrés respectifs au plus \(v,u\), satisfaisant
\[
   \log H(P)+\log H(R)=o(N),\qquad
   |P(\theta)|+|R(\theta^q)|\le e^{-cN}
\]
avec \(c>0\). Le résultant impose \(P\mid R(X^q)\), sinon l'identité de Bézout donnerait \(1\le e^{-cN+o(N)}\).

**Compatibilité des degrés.** Une racine \(z\) de \(P\) est exponentiellement proche de \(\theta\). Elle est réelle, car sinon sa conjuguée contredirait la [séparation de deux nombres algébriques de degré borné](Couverture-par-un-nombre-fini-de-multiplicateurs.md#approximer-une-puissance-sur-une-progression). Comme \(R(z^q)=0\), on a
\[
       \deg P=k\deg R,\qquad k=[\mathbb Q(z):\mathbb Q(z^q)] .
\]
Le produit des \(k\) conjugués relatifs de \(z\) est réel et vaut \(z^k\) fois une racine de l'unité, donc \(z^k\in\mathbb Q(z^q)\). Par Bézout \(z^{\gcd(k,q)}\) appartient au même corps, d'où \(k\le\gcd(k,q)\) et \(k\mid q\). En particulier \(P\) est, au signe près, de la forme \(S(X^k)\) pour le polynôme primitif de \(z^k\), par égalité des degrés.

Comme \(w_{t-1}(\theta)<\infty\), on a \(\deg P\ge t\) pour tout bloc assez tardif. Si \(u\ge t\), alors \(\xi<1/(t-1)\). Sinon \(k>1\), donc \(m\le\deg P\le v\), ce qui donne (6). Dans ce second cas, en fixant un diviseur premier \(p\mid k\) sur une sous-suite, on obtient même \(w_{\lfloor v/p\rfloor}(\theta^p)=\infty\), car \(P(X)=S_p(X^p)\) avec même hauteur et même valeur après substitution.

## Les extrema du sinus doublent effectivement le seuil

Pour chaque \(t\ge2\) et chacun des signes \(\chi\), il existe une base transcendante de type minimal \(t\) et un même \(y>0\) tels que (4) soit réalisé sur des blocs arbitrairement longs, pour **tout** \(q\) pair fixé et **tout** \(\xi<2/(t-1)\) positif. Les modules des sinus sur ces blocs tendent uniformément vers un. La série diverge donc par son terme général. Cela montre pourquoi l'hypothèse portant sur les termes intervient dans le passage de la somme glissante à l'orbite.

Posons \(\sigma=-\chi\) et prenons \(m=5\) si \(\sigma^t=1\), \(m=3\) sinon. Ainsi \(m\equiv\sigma^t\bmod4\). Posons
\[
 \alpha=m^{1/t},\quad q_j=5^{j!},\quad
 \theta=\alpha\left(1+4\sum_{j\ge3}q_j^{-1}\right),\quad
 \beta_j=\alpha\,p_j/q_j
        =\alpha\left(1+4\sum_{k=3}^j q_k^{-1}\right).
\]
On a \(p_j\equiv q_j\equiv1\bmod4\) et \(0<\theta-\beta_j\ll_t q_{j+1}^{-1}\). Les \(\beta_j\) ont degré \(t\) par Eisenstein appliqué à \(X^t-m\). Les polynômes \(q_j^t X^t-m p_j^t\) ont hauteur \(O_t(q_j^t)\) et prennent en \(\theta\) des valeurs non nulles \(O_t(q_j^t/q_{j+1})\). Cela assure \(w_t=\infty\) et la transcendance, car en une valeur algébrique fixe toute évaluation non nulle de degré borné est minorée par une puissance inverse de la hauteur, par la norme algébrique.

Pour \(P\ne0\) entier de degré \(<t\) et de hauteur \(H\) grande, prenons le premier \(j\ge3\) tel que \(q_{j+1}>H^{4t}\). Alors \(q_j\le H^{4t}\) et \(q_j=q_{j+1}^{1/(j+1)}\). Le nombre \(q_j^{t-1}P(\beta_j)\) est un entier algébrique non nul, dont les \(t-1\) autres images ont module \(O_t(q_j^{t-1}H)\). Il en résulte
\[
 |P(\beta_j)|\gg_t q_j^{-t(t-1)}H^{-(t-1)},\qquad
 |P(\theta)-P(\beta_j)|\ll_t H/q_{j+1}=o(|P(\beta_j)|).
\]
Le dernier rapport est \(O_t(q_{j+1}^{t(t-1)/(j+1)+1/4-1})\). On obtient \(w_{t-1}<\infty\), comme voulu.

**Approximations avec classes imposées.** Pour tout \(H>1\), il existe un entier \(B\asymp_t H\) et des entiers \(b_i\equiv\sigma^i\bmod4\) pour \(0\le i<t\) tels que
\[
                \max_{i<t}|B\alpha^i-b_i|\ll_t H^{-1/(t-1)},\qquad b_0=B.
\]
En effet, soit \(u=(1,\alpha,\ldots,\alpha^{t-1})^{\mathsf T}\), et \(C\) la matrice qui décale les coordonnées en plaçant \(m\) fois la première en dernière position. Minkowski dans la boîte \(|v_0|\le2H,\ |v_i-v_0\alpha^i|\le H^{-1/(t-1)}\) pour \(1\le i<t\) donne un vecteur entier non nul \(v\). Les \(t\) vecteurs \(C^kv\), \(0\le k<t\), sont indépendants par irréductibilité de \(X^t-m\). Chacun diffère de \(v_0\alpha^k u\) de \(O_t(H^{-1/(t-1)})\) par coordonnée. Fixons \(z=(\sigma^i)_{i<t}\) et exprimons \(z-100tH u\) dans cette base. En retranchant à \(z\) les multiples des vecteurs de base correspondant aux coefficients arrondis au multiple de quatre le plus proche, on conserve le mot modulo quatre. Le résultat diffère de \(100tH u\) d'une somme de ces vecteurs à coefficients de module \(\le2\). La contribution au coefficient de \(u\) est de module au plus \(4tmH\), donc la première coordonnée \(B\) est positive et de taille comparable à \(H\) pour \(H\) grand. Les écarts à \(Bu\) ont la majoration voulue. Le même argument pour les \(H\) bornés s'obtient en augmentant la constante.

**Placement du bloc.** Pour \(D\) fixé assez grand, prenons \(H=q_j^{D^2}\), \(U=q_j^D B\). Pour \(0\le i<D\), écrivons \(i=kt+l\), \(0\le l<t\). Alors \(U\beta_j^i\) est à distance \(O_{D,t}(q_j^D H^{-1/(t-1)})\) de
\[
               q_j^{D-i}p_j^i m^k b_l\equiv\sigma^i\bmod4.
\]
Remplacer \(\beta_j\) par \(\theta\) coûte \(O_{D,t}(q_j^D H/q_{j+1})\). Fixons \(0<\xi<2/(t-1)\) et choisissons \(D\) assez grand pour que
\[
              \frac{D^2/(t-1)-D}{D^2+D}>\xi/2.
\]
En faisant ensuite tendre \(j\) vers l'infini, les erreurs des phases sont \(o_{D,t}(U^{-\xi/2})\).

Pour approcher un \(y_0>0\) donné, prenons \(N=\lceil\log_\theta(\pi U D/(2y_0))\rceil\) et \(y'=\pi h U\theta^{-N}/2\) avec \(h\) positif, \(h\equiv1\bmod4\), choisi au plus près de la cible. On a \(h=O_{\theta}(D)\) et \(|y'-y_0|\le 2y_0/D\). Les sinus sur ce bloc diffèrent de \(\chi^N(-1)^i\) de \(o_{D,t,y_0}(\theta^{-\xi N})\), puisque l'erreur se met au carré à un extremum de la fonction sinus. Ainsi toutes les sommes de longueur paire contenues dans le bloc sont de module \(<\theta^{-\xi N}\) pour \(j\) assez grand. On peut en même temps imposer \(|s_{N+i}|>1-1/D\). Ces conditions strictes persistent sur un intervalle ouvert autour de \(y'\). En prenant les unions sur \(D,N\) au-delà de chaque seuil puis l'intersection sur ces seuils et sur les \(\xi\) rationnels admissibles, Baire donne un même \(y\) et même un \(G_\delta\) dense de tels \(y>0\). Pour un \(q\) pair fixé, on garde les \(D-q+1\) départs dont la somme est contenue dans le bloc.

**Variante pour \(t\) impair divisant \(q\).** Pour \(t\ge3\) impair, on peut aussi réaliser tous les \(\xi<2/(t-1)\) positifs pour les multiples de \(t\). Choisir cette fois \(m\in\{3,5\}\) avec \(m\equiv\chi^t\bmod4\). Dans la boîte de Minkowski prescrire \(z_0=0\) et \(z_l=\chi^l e_l\) pour \(1\le l<t\), avec autant de \(e_l=1\) que de \(e_l=-1\). Le même arrondi conserve ces classes. Pour \(i=kt+l\), \(l>0\), les sinus diffèrent de \(\chi^N e_l\) de \(o(\theta^{-\xi N})\). Pour \(l=0\), on a \(b_0=B\) exactement et la phase approchée est un multiple entier de \(2\pi\). Seul demeure le coût du remplacement de \(\beta_j\) par \(\theta\), qui est \(O_{D,t,y_0}(q_j^D H/q_{j+1})=o(\theta^{-\xi N})\) pour \(D\) fixé et \(j\to\infty\). Le profil de période \(t\) ainsi obtenu a somme nulle. L'argument de Baire s'applique aux sommes de longueurs multiples de \(t\) en exigeant la proximité des extrema seulement aux positions \(l>0\). Ces exemples divergent encore par leur terme général.

## Test pour l'orbite et la série

Sur des blocs de longueurs croissantes, calculer sur \(\mathbb Q\) le plus petit degré d'une relation commune aux fenêtres et, lorsqu'il reste borné, sa hauteur primitive. La borne (1) quantifie l'approximation algébrique que doit produire un défaut de rang. Sur des blocs proportionnels au départ et à degré fixé, une relation primitive modulo \(m\) avec \(\log m\ge c_0N\), \(c_0>0\) fixé, fournirait elle aussi une contradiction en base transcendante si elle revenait indéfiniment.

Le passage encore ouvert serait de déduire d'une convergence sur **toute la queue** de tels défauts ou congruences, avec les quantificateurs nécessaires. La construction fournit des multiplicateurs à excursions d'amplitude proche de \(1/2\). À \(x=\pm\theta\), \(y=\pi\lambda\), leurs termes de sinus ont limite supérieure en module égale à \(1\). La question de l'existence d'une orbite transcendante à restes tendant vers zéro et, sur une telle orbite, celle de la convergence signée à l'ordonnée considérée restent distinctes. Les démonstrations de cette note sont sur papier.
