# Couverture exponentielle par un nombre fini de multiplicateurs

Soient \(\beta>1\), \(\alpha>0\), \(q\ge1\), \(\nu_1,\ldots,\nu_q\) réels non nuls. On pose
\[
   \delta_n=\min_{1\le i\le q}\|\nu_i\beta^n\|_{\mathbb Z},
   \qquad r=\lfloor 1/\alpha\rfloor+1.
\]

**Théorème sur papier.** Si \(\delta_n\le C\beta^{-\alpha n}\) pour tout \(n\) assez grand, alors \(\beta\) est algébrique. Plus précisément,
\[
   \min_{h\ge1}[\mathbb Q(\beta^h):\mathbb Q]\le r,\qquad
   [\mathbb Q(\beta):\mathbb Q]\le qr.                                    \tag{1}
\]
En particulier, si \(\alpha>1\), alors \(\beta^h\in\mathbb Q\) pour un \(1\le h\le q\). Le choix du multiplicateur peut changer à chaque rang. Aucune hypothèse de fréquence des mots n'intervient.

**Réciproque avec \(q\) libre.** L'existence d'une famille finie et d'un taux exponentiel positif caractérise exactement les bases algébriques. Pour une telle base, posons
\[
     t=\min_{h\ge1}[\mathbb Q(\beta^h):\mathbb Q],\qquad
     b=\beta^g,\quad [\mathbb Q(b):\mathbb Q]=t .
\]
Si \(t=1\), tout exposant positif est possible. Si \(t\ge2\), le supremum vaut \(1/(t-1)\). Il est atteint exactement lorsque \(b\) est une unité de Pisot quadratique ou une unité de Pisot cubique avec deux conjugués non réels. La famille et son cardinal peuvent dépendre de l'exposant.

Les résultats sont des déductions du projet. Les théorèmes publiés utilisés sont identifiés aux étapes concernées. L'assertion d'algébricité se démontre avant tout recours au théorème de Schmidt. On ne suppose pas au départ que les multiplicateurs ou la base soient algébriques.

## Un énoncé local plus fort

Soient \(A>1\) et \(0<\rho\le1\). Il existe une longueur finie \(D_0=D_0(q,\alpha,A,\rho)\) qui suffit au test suivant. Supposons que, pour une suite strictement croissante \(N_i\to\infty\), \(N_{i+1}\le A N_i\), il existe des intervalles
\[
   I_i=[N_i,N_i+D_i)\cap\mathbb Z,\qquad D_0\le D_i\le N_i,
\]
sur lesquels au moins \(\rho D_i\) rangs vérifient \(\delta_n\le C\beta^{-\alpha n}\). Alors \(\beta\) est algébrique et une de ses puissances a degré au plus \(r\). Les conclusions qui font intervenir le cardinal exact \(q\) dans (1) sont ici réservées à la couverture de toute une queue.

Sur toute la queue, la seule entrée combinatoire nécessaire est le [théorème fini de van der Waerden, théorème 2](https://faculty.sarkara.wwu.edu/VdW.pdf). Pour la version en densité, on utilise le [théorème fini de Szemerédi, théorème 1.1](https://www.math.uni-hamburg.de/home/schacht/theses/phd.pdf#page=12).

En particulier une densité asymptotique **inférieure** positive de bons rangs suffit. En effet, si leur nombre jusqu'à \(X\) est au moins \(\delta X\) pour tout \(X\) assez grand, choisissons \(m\) avec \(2^{-m}<\delta/2\). Parmi les \(m\) intervalles dyadiques qui précèdent \(2^k\), l'un a proportion au moins \(\delta/2\) pour tout grand \(k\). Les départs dyadiques ainsi retenus, rangés sans répétition, ont des rapports bornés.

Inversement, pour une base transcendante, tout \(F>1\) et tout \(0<\rho\le1\), il existe un \(D_0\) et des \(X\) arbitrairement grands pour lesquels **chaque** intervalle dans \([X,FX]\) de longueur au moins \(D_0\) a moins d'une proportion \(\rho\) de bons rangs. Prenons \(D_0\) donné par le théorème local avec \(A=F^3\). Si la conclusion échouait, chaque tranche \([F^{2k},F^{2k+1}]\) assez tardive contiendrait un intervalle de longueur au moins \(D_0\) et de densité au moins \(\rho\). Découpons cet intervalle en morceaux de longueurs entre \(D_0\) et \(2D_0-1\) en rattachant le reste au dernier morceau complet. Un morceau a densité au moins \(\rho\). Les départs ainsi obtenus satisfont les hypothèses du théorème local.

## Approximer une puissance sur une progression

Écrivons \(\log_\beta\) pour les logarithmes de cette preuve et \(H(F)\) pour la hauteur naïve d'un polynôme. Pour un nombre algébrique \(z\), \(H(z)\) désigne la hauteur de son polynôme minimal primitif entier.

Soit \(N\le n\le2N\). Supposons que les \(L\) rangs
\[
                 n,\ n+s,\ \ldots,\ n+(L-1)s
\]
soient bons pour un même multiplicateur \(\nu\). On fixe \(L\) et le pas \(s\ge1\) avant de faire tendre \(N\) vers l'infini. Pour \(L\) assez grand en fonction de \(\alpha\), on obtient un réel algébrique \(z>1\) tel que
\[
   \deg z\le r,\qquad
   \log_\beta H(z)\le K N/L,\qquad |z-\beta^s|\le \beta^{-2cN},         \tag{2}
\]
avec \(K,c>0\) dépendant seulement de \(\alpha\). Le seuil en \(N\) peut dépendre de toutes les données fixées, notamment de \(s,L,\beta,C\) et des multiplicateurs. C'est l'indépendance des **pentes** vis-à-vis du pas qui importe.

En effet, les entiers les plus proches \(a_j\) vérifient
\[
       a_j=\nu\beta^n(\beta^s)^j+O(C\beta^{-\alpha n}),\qquad 0\le j<L .
\]
Chaque mineur d'ordre \(r+1\) des fenêtres de largeur \(r+1\) est \(O_{s,L,\beta,C,\nu,r}(\beta^{(1-r\alpha)n})\). Dans le développement par lignes, deux lignes du signal donnent zéro. Comme \(r\alpha>1\), tous ces mineurs entiers s'annulent. Il existe donc une récurrence rationnelle commune de degré au plus \(r\).

Appliquons le [lemme du compagnon](Rang-local-et-approximation-algebrique.md#du-défaut-de-rang-au-polynôme-de-petite-hauteur) à ce segment. Après suppression des coefficients initiaux nuls et prolongement bilatéral, son polynôme minimal primitif \(P\) a degré \(1\le u\le r\) et coefficient dominant \(a>0\). Le degré zéro est impossible puisque les termes sont non nuls. Pour \(k=\lfloor L/3\rfloor\) et \(L\) assez grand, les Hankel \(H_j\) de taille \(u\) du prolongement sont entiers pour \(0\le j\le k\), \(H_0\) est inversible, \(H_j=T^jH_0\) pour le compagnon \(T\). Les entrées sont majorées par \(\beta^{2N+O_{s,L,\beta,C,\nu,r}(1)}\). Ainsi
\[
   a^k\mid\det H_0,\qquad
   \log_\beta|\det H_0|,\quad \log_\beta\|T^k\|\ \le 2rN+O_{s,L,\beta,C,\nu,r}(1).
\]
La divisibilité vient de l'intégralité de \(\det((T+YI)^kH_0)=\det H_0\,((-1)^uP(-Y)/a)^k\) et du lemme de Gauss. En majorant les racines par \(\|T^k\|^{1/k}\), on obtient
\[
   \log_\beta H(P)\le K_r N/L+O_{s,L,\beta,C,\nu,r}(1),\qquad
   |P(\beta^s)|\ll_{s,L,\beta,C,\nu,r} H(P)\beta^{-(1+\alpha)N}.
\]
La deuxième borne est la récurrence évaluée sur la première fenêtre utilisable. Par factorisation, une racine \(z\) de \(P\) est à distance au plus \(|P(\beta^s)|^{1/u}\) de \(\beta^s\). Sa hauteur est \(\ll_r H(P)\), par multiplicativité de la mesure de Mahler et les bornes usuelles entre mesure et coefficients. On peut prendre \(c=(1+\alpha)/(4r)\) en augmentant la longueur minimale. Le cas \(P(\beta^s)=0\) est inclus.

Voici les estimations de séparation nécessaires, avec une constante \(B_r\) qui ne dépend que de \(r\). Pour des nombres algébriques distincts \(v,w\) de degrés au plus \(r\), et pour \(j\ge1\),
\[
 \begin{split}
 -\log_\beta |v-w| &\le B_r(\log_\beta H(v)+\log_\beta H(w)+\log_\beta 2),\\
 \log_\beta H(v^j)&\le B_r j(\log_\beta H(v)+\log_\beta 2).
 \end{split}                                                          \tag{3}
\]
En effet, si \(a_v,a_w\) sont les coefficients dominants primitifs, \(a_v a_w(v-w)\) est un entier algébrique non nul de degré au plus \(r^2\). Le produit de ses conjugués est un entier non nul, et la borne de Cauchy majore tous les modules des conjugués de \(v,w\) par \(1+H(v),1+H(w)\). Pour la seconde inégalité, le produit des \(X-(a_v v_i)^j\) sur les conjugués \(v_i\) est entier. Remplacer \(X\) par \(a_v^j X\), puis prendre un facteur primitif, donne la borne par les mêmes estimations. Appliquée à \(z,\bar z\), la première inégalité exclut une racine non réelle dans (2) dès que \(L\) est suffisamment grand. Alors \(z>1\) pour \(N\) grand.

## Deux longueurs et un seul approximant à conserver

Pour une longueur \(l\), fixons \(W(l)\) tel que dans tout intervalle de \(W(l)\) indices, une proportion au moins \(\rho/(4q)\) d'indices marqués assure une progression marquée de longueur \(l\). Pour la couverture totale, on peut prendre directement le nombre de van der Waerden à \(q\) couleurs et raisonner avec toutes les couleurs.

Fixons un entier \(d\ge1\). Dans un intervalle admissible de longueur \(D\ge 4dW(l)/\rho\), on trouve une progression monochromatique de longueur \(l\) et de pas \(dj\) avec \(1\le j\le W(l)\). En effet, dans chaque classe modulo \(d\), découpons les indices en morceaux de \(W(l)\) termes consécutifs de la classe. Les morceaux incomplets écartent moins de \(dW(l)\) indices. Un morceau complet a donc au moins une proportion \(\rho/2\) d'indices bons. Après choix d'une couleur réalisant le minimum à chaque bon indice, une couleur y couvre au moins la proportion \(\rho/(2q)\).

Choisissons d'abord \(L_0\) assez grand pour (2) et pour que \(B_r KA/L_0<c/4\). Posons \(W_0=W(L_0)\). Choisissons **ensuite** \(L\) assez grand pour (2) et pour que \(B_r^2 W_0 K/L<c/4\). Il suffit de prendre
\[
                        D_0=\lceil 4W(L)W_0/\rho\rceil .
\]
Tous les pas utilisés appartiennent désormais à l'ensemble fini \([1,W(L)W_0]\). Prenons \(N=N_i\) assez tard pour toutes les estimations, simultanément pour ces pas et les deux longueurs.

Au premier intervalle, appliquons le découpage avec \(d=1\), longueur \(L\). Il fournit un pas \(h\le W(L)\) et par (2) un \(z>1\) que nous gardons **fixes**. Nous allons prouver
\[
                  |z-\beta^h|\le \beta^{-cN_k}\qquad(k\ge i).          \tag{4}
\]
Le départ résulte de (2). Supposons (4) au rang \(k\) et écrivons \(M=N_k,\ M'=N_{k+1}\le AM\). Dans le nouvel intervalle, prenons \(d=h\), longueur \(L_0\). On trouve un pas \(hj\) avec \(j\le W_0\), et un réel \(w\) de degré au plus \(r\) tel que
\[
              \log_\beta H(w)\le KM'/L_0,\qquad
              |w-\beta^{hj}|\le\beta^{-2cM'} .
\]
Alors \(|z^j-w|\ll_{\beta,h,W_0}\beta^{-cM}\). Si les nombres étaient distincts, (3) donnerait
\[
       -\log_\beta|z^j-w|
       \le B_r^2 W_0 K N/L+B_r K M'/L_0+O_{r,\beta,W_0}(1)
       \le cM/2+O_{r,\beta,W_0}(1),
\]
ce qui est impossible. Ainsi \(z^j=w\). Puisque \(z,\beta^h\ge1\),
\[
         |z-\beta^h|\le|z^j-\beta^{hj}|\le\beta^{-2cM'} .
\]
Cela prouve (4) par récurrence. À la limite \(z=\beta^h\), d'où l'algébricité et la borne de degré sur cette puissance.

Le choix de \(j\) est renouvelé à chaque passage. La hauteur de \(z\) reste celle du **premier** intervalle. L'ordre des deux choix de longueurs permet de payer le facteur \(W_0\) dans (3), sans demander que \(W(L)\) soit petit devant \(L\).

**Partie vérifiée en Lean.** [Pisot.eq_of_separated_power_approximations](Pisot.lean#L3177) donne la récurrence et le passage à la limite, avec \(b_{\rm Lean}=\beta^h,\ M_{\rm Lean}=W_0,\ \varepsilon_l=\beta^{-cN_{i+l}}\). Il suppose à chaque échelle un \(j\) et un \(w\) tels que \(|w-b_{\rm Lean}^j|\le\varepsilon_{l+1}\) et, en cas d'inégalité \(w\ne z^j\), une séparation stricte supérieure à \((1+W_0\max(z,b_{\rm Lean})^{W_0})\varepsilon_l\). La borne (3) donne cette dernière hypothèse dès le premier départ choisi assez grand. La production des témoins, leurs hauteurs et leur séparation sont sur papier.

## La borne en fonction du nombre de multiplicateurs

Revenons à la couverture de toute une queue. Parmi les \(qr+1\) rangs consécutifs commençant à \(N\), au moins \(r+1\) ont même couleur. Pour une infinité de \(N\), on a la même couleur et les mêmes positions \(0\le j_0<\cdots<j_r\le qr\). Si \(a_\ell\) est l'entier approché au rang \(N+j_\ell\), les entiers \(Q=|a_0|\asymp\beta^N\) satisfont
\[
        \prod_{\ell=1}^r\|Q\beta^{j_\ell-j_0}\|_{\mathbb Z}
              \ll Q^{-r\alpha}.
\]
Comme \(r\alpha>1\) et que la base est désormais algébrique, le [théorème de Schmidt sur l'approximation simultanée, théorème 1](https://www.numdam.org/item/SB_1971-1972__14__1_0.pdf#page=2) impose une dépendance rationnelle entre \(1\) et ces \(r\) puissances. Elle donne un polynôme non nul de degré au plus \(qr\) s'annulant en \(\beta\). Pour \(r=1\), c'est directement \(\beta^{j_1-j_0}\in\mathbb Q\), avec \(1\le j_1-j_0\le q\).

## Construire une couverture sous le seuil

Travaillons d'abord avec \(b=\beta^g\) de degré minimal \(t\), dans \(K=\mathbb Q(b)\). Supposons \(\alpha(t-1)<1\). Notons \(a>0\) le coefficient dominant du polynôme minimal primitif de \(b\), \(\gamma=ab\) entier algébrique, et \(B=\max(1,\max_{\sigma\ne{\rm id}}|\sigma b|)\), avec \(B=1\) en degré un.

**Approximation d'une cible.** Pour tout \(T\in\mathbb R\) et \(0<\eta<1\), il existe \(u\in\mathbb Z[\gamma]\) tel que
\[
              |u-T|\ll_b\eta^{-(t-1)},\qquad
              |\sigma u|\le\eta\quad(\sigma\ne{\rm id}).               \tag{5}
\]
Dans l'espace réel des plongements, en prenant un représentant par paire complexe, le réseau \(\mathbb Z[\gamma]\) est de rang plein. Le théorème du corps convexe de Minkowski donne un \(v\ne0\) avec \(|v|\le C_b\eta^{-(t-1)}\) et les autres modules au plus \(c_b\eta\). On choisit \(c_b\) petit, puis \(C_b\) grand pour le volume, en comptant deux dimensions par paire. Les \(t\) vecteurs \(v,\gamma v,\ldots,\gamma^{t-1}v\) forment une base réelle dans l'espace des plongements, par le déterminant de Vandermonde et la non-nullité des conjugués de \(v\). Arrondir les coordonnées de \((T,0,\ldots,0)\) dans cette base donne (5) en choisissant \(c_b\) assez petit. En degré un il suffit d'arrondir \(T\).

**Blocs contigus.** Sur \([N,N+L)\), posons
\[
  \eta=(4t)^{-1}a^{-L}B^{-L}b^{-\alpha(N+L)},\qquad
  \mu=a^{L-1}u b^{-N}.
\]
Pour \(0\le j<L\), les entiers \(a^{L-1-j}\operatorname{Tr}_{K/\mathbb Q}(u\gamma^j)\) diffèrent de \(\mu b^{N+j}\) d'au plus \(b^{-\alpha(N+L)}/4\). Tout multiplicateur dans l'intervalle de centre \(\mu\) et de rayon \(R_N=b^{-(1+\alpha)(N+L)}/4\) convient sur le bloc. Par (5), toute cible réelle est à distance au plus
\[
       O_b\big(a^L b^{-N}\eta^{-(t-1)}\big)
\]
d'un tel centre, en prenant pour \(T\) cette cible multipliée par \(b^N/a^{L-1}\).

Choisissons \(R>1\) assez proche de \(1\), puis \(N_k=\lfloor R^k\rfloor\) et \(L=N_{k+1}-N_k\) au départ \(N=N_k\). Le logarithme de la borne de distance, divisé par \(N\), tend vers
\[
  \big(\alpha(t-1)R-1\big)\log b+(R-1)\big(t\log a+(t-1)\log B\big)<0.
\]
La distance est donc \(O(e^{-\kappa N_k})\) pour un \(\kappa>0\). Fixons un nombre de couleurs \(m\) assez grand pour que \(\kappa R^m>(1+\alpha)R\log b\). Dans chaque classe de \(k\bmod m\), l'espacement majoré des nouveaux centres est \(o(R_{N_k})\) au bloc \(k+m\), et les nouveaux rayons sont aussi \(o(R_{N_k})\). On peut emboîter des intervalles fermés, à partir de \([1,2]\) et d'un rang assez grand. Leurs intersections fournissent \(m\) multiplicateurs fixes positifs qui couvrent tous les blocs tardifs.

Pour revenir à \(\beta\), utiliser les \(gm\) multiplicateurs \(\mu_i\beta^{-j}\) sur les classes \(n=gk+j,\ 0\le j<g\). Le facteur borné \(\beta^{\alpha j}\) est absorbé par \(C\). Ceci établit la réciproque sous le seuil, même quand aucune puissance n'est de Pisot, par exemple pour \(\beta=3/2\).

## Le seuil et la norme des coefficients de trace

Soit \(t\ge2\) et \(\alpha=1/(t-1)\). Supposons une couverture de toute une queue. Sur les indices multiples de \(g\) elle donne une couverture pour \(b\). Toutes les puissances \(b^s\) ont degré \(t\) par minimalité.

Une progression monochromatique de longueur \(t\) existe dans chaque intervalle de longueur fixe assez grande par van der Waerden. En découpant en intervalles disjoints et en sélectionnant parmi les possibilités finies, on trouve une couleur \(\nu\), un pas \(s\) et un ensemble \(S\) de départs de densité supérieure positive. Pour \(n\in S\), les \(t\) entiers approchés s'écrivent de façon unique
\[
     a_{n,j}=\operatorname{Tr}_{K/\mathbb Q}(\eta_n b^{sj}),\qquad 0\le j<t .
\]
En effet \(1,b^s,\ldots,b^{s(t-1)}\) est une base de \(K\), et la base duale pour la trace fournit \(\eta_n\). Il y a un entier \(D>0\) fixe tel que \(u_n=D\eta_n\) soit entier algébrique. Par inversion du Vandermonde des plongements, en comparant avec le vecteur de coefficients \((\nu b^n,0,\ldots,0)\),
\[
    |\eta_n-\nu b^n|\ll b^{-\alpha n},\qquad
    |\sigma\eta_n|\ll b^{-\alpha n}\quad(\sigma\ne{\rm id}).
\]
Le produit des modules pour \(u_n\) est un entier positif pour \(n\) grand, borné puisque \(1-\alpha(t-1)=0\). Chaque module secondaire est donc aussi minoré à la même échelle, soit \(|\sigma\eta_n|\asymp b^{-\alpha n}\).

En réduisant \(S\) tout en conservant une densité supérieure positive, on fixe \(|\operatorname{Nm}(u_n)|=m\ge1\) et la classe de \(u_n\) modulo \(m\mathcal O_K\). Ainsi \(u_{n'}/u_n\) est une unité pour tous \(n,n'\in S\), car \(m/u_n\) est entier algébrique, et on peut permuter \(n,n'\).

Il existe des \(k\) arbitrairement grands pour lesquels \(n,n+k\in S\) pour une infinité de \(n\). Sinon, pour un \(M\) fixé, dans tout bloc de longueur fixe \(L>M\) assez tardif, les points de \(S\) seraient à distances mutuelles \(<M\). La densité supérieure serait au plus \(M/L\) pour tout \(L\). Pour un tel \(k\) fixé, l'élément \(\eta_{n+k}-b^k\eta_n\) appartient à un réseau fixe de l'espace des plongements et toutes ses coordonnées tendent vers zéro. Il est donc finalement nul. Ainsi \(b^k\) est une unité, donc \(b\) également. Pour chaque plongement secondaire,
\[
                  |\sigma b|^k\asymp b^{-\alpha k}
\]
avec constantes indépendantes de \(k\). Il s'ensuit que \(|\sigma b|=b^{-1/(t-1)}=:R\).

Si tous les conjugués sont réels, ils sont distincts et les secondaires valent \(\pm R\). Le degré trois avec les deux signes forcerait \(b=\operatorname{Tr}(b)\). Il reste le degré deux. Si un conjugué \(z\) est non réel, on a \(b^2(z\bar z)^{t-1}=1\). Dans le corps de décomposition, un automorphisme envoyant \(z\) sur \(b\) envoie \(b,\bar z\) sur deux racines secondaires distinctes. En modules, \(R^2(bR)^{t-1}=1\), d'où \(t=3\).

Réciproquement, dans les deux cas annoncés, l'unité et la conjugaison donnent exactement ces modules. Alors \(\operatorname{Tr}(b^n)\in\mathbb Z\) et \(\|b^n\|_{\mathbb Z}\le(t-1)b^{-n/(t-1)}\). Les \(g\) multiplicateurs \(\beta^{-j}\) suffisent.

## Au seuil, tester une famille donnée

Supposons le seuil fini atteignable et choisissons le **plus petit** \(g\) tel que \(\deg(\beta^g)=t\). Avec \(K=\mathbb Q(b)\), on a \(g=[\mathbb Q(\beta):K]\). En effet, si ce degré relatif vaut \(e\), les \(e\) conjugués relatifs de \(\beta\) sont de la forme \(\beta\zeta\), \(\zeta^g=1\). Leur produit est réel et vaut donc \(\pm\beta^e\). Ainsi \(\beta^e\in K\), ce qui donne \(e\ge g\) par minimalité, tandis que \(e\le g\) par \(X^g-b\).

Pour chaque \(0\le j<g\), retenons les \(i\) tels que \(\mu_{i,j}=\nu_i\beta^j\in K\). La famille couvre au taux critique si et seulement si, pour chaque \(j\), les ensembles
\[
       \{k\ge0:\operatorname{Tr}_{K/\mathbb Q}(\mu_{i,j}b^k)\in\mathbb Z\}
                                                                        \tag{6}
\]
des indices retenus recouvrent \(\mathbb N\). Ils sont périodiques dès le début, car, après multiplication par un dénominateur commun, les traces sont entières et suivent la récurrence unitaire de \(b\) dont le terme constant est \(\pm1\). L'évolution modulo ce dénominateur est une permutation des états. Sur (6), les conjugués donnent la majoration voulue. En dehors de (6), la trace est à distance au moins l'inverse du dénominateur de tout entier, ce qui exclut l'estimation aux grands rangs.

Il reste à exclure qu'une couleur non retenue comble une classe périodique manquante. Si \(\|\mu b^k\|_{\mathbb Z}\ll b^{-k/(t-1)}\) sur un ensemble de densité supérieure positive, Szemerédi fini, appliqué dans des intervalles de longueur fixe assez grande par découpage, fournit des progressions de longueur \(t\), d'un même pas \(s\) et de départs \(k\) arbitrairement grands. Comme ci-dessus, les entiers d'une telle progression déterminent \(\eta_k\in D^{-1}\mathcal O_K\). Les \(\eta_k b^{-k}\) restent dans ce réseau puisque \(b\) est une unité. Tous leurs plongements sont bornés par les estimations de Vandermonde et \(|\sigma b|=b^{-1/(t-1)}\) aux plongements secondaires. Ils prennent donc un nombre fini de valeurs et tendent au plongement initial vers \(\mu\), d'où \(\mu\in K\). Les couleurs non retenues ne couvrent ensemble qu'un ensemble de densité nulle.

Un même \(\nu_i\) ne peut être retenu pour deux résidus distincts, sinon une puissance de \(\beta\) d'exposant entre \(1\) et \(g-1\) appartiendrait à \(K\). Ainsi le nombre minimal de multiplicateurs au seuil est exactement \(g\). Avec \(g\) multiplicateurs, après permutation, chacun des \(\nu_j\beta^j\) appartient au dual de \(\mathbb Z[b]\) pour la trace, et cette condition suffit.

## Conséquences pour la série

* **Trois facteurs.** Pour \(\beta=x^2\), les multiplicateurs \(\lambda(x^2-1),\lambda x,\lambda(x-1-x^2)\) de la [compensation par paires](Compensation-sur-deux-termes.md) sont non nuls si \(|x|>1,\lambda\ne0\). Dès qu'un facteur est exponentiellement petit à chaque rang, même si le choix varie, \(|x|\) est algébrique. Si l'orbite initiale tend vers les entiers, \(|x|\) est alors de Pisot. Si \(\alpha>1\), une des puissances \(x^{2h}\), \(h\le3\), est rationnelle et \(|x|\) est alors entier. Ce dernier seuil est optimal pour la puissance rationnelle par [l'exemple du nombre d'or](Retours-de-trois-couleurs.md).
* **Deux termes à l'ordonnée initiale.** Pour \(s_n=\sin(yx^n)\), \(y\ne0,\ |x|>1\), on peut choisir librement à chaque rang un pas \(d\) dans un ensemble fini d'entiers strictement positifs et un signe. Si \(|s_{n+d}\pm s_n|\ll |x|^{-\xi n}\) avec \(\xi>0\) sur les rangs de la version locale en densité, alors \(|x|\) est algébrique. Les formules somme-produit donnent un sinus et un cosinus aux phases \(y(x^d\pm1)x^n/2\). Un des facteurs est \(O(|x|^{-\xi n/2})\). La distance d'un angle divisé par \(\pi\) à l'entier le plus proche est majorée par la moitié du module du sinus. Pour le cosinus, doubler l'angle et utiliser \(|\sin(2u)|\le2|\cos u|\). On obtient une famille finie de multiplicateurs non nuls. En particulier, deux sommes consécutives de même longueur fixée exponentiellement petites suffisent sur ces rangs, par soustraction.
* **Série convergente.** Si de plus la série converge, son terme tend vers zéro. À cette base algébrique, les [théorèmes 1 et 2 de Kwapisz et la formule de trace](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf) impliquent la convergence absolue à l'ordonnée initiale. L'existence d'une orbite transcendante à restes tendant vers zéro reste ouverte. La seule sommabilité d'un produit de distances ou le critère de Cauchy des sommes signées ne fournit pas le taux exponentiel utilisé ici.

On obtient ainsi un critère à l'ordonnée initiale. Supposons seulement \(s_n\to0\), avec \(\theta=|x|>1\) et \(y\ne0\). Alors
\[
\sum_n |s_n|<\infty
\quad\Longleftrightarrow\quad
\exists\,\xi>0,\ D\in\mathbb N_{\ge1},\qquad
\liminf_{N\to\infty}\frac1N
\#\left\{0\le n<N:
  \min_{\substack{1\le d\le D\\ \epsilon=\pm1}}
      |s_{n+d}+\epsilon s_n|\le \theta^{-\xi n}
\right\}>0 .
\]
Dans le sens direct, \(2\|(y/\pi)\theta^n\|_{\mathbb Z}\le |s_n|\le1\) donne la sommabilité des carrés des distances. Le [critère quadratique de Pisot, chapitre III](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=27) et la [formule de trace, Kwapisz, formule (3)](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf) donnent une décroissance géométrique. On peut alors prendre \(D=1\) et tous les rangs assez grands, quitte à réduire \(\xi\). Le sens réciproque est l'application précédente. Pour une convergence conditionnelle éventuelle, la limite inférieure serait donc nulle pour **tout** \(\xi>0\) et tout \(D\) fixé, y compris si l'on permet les deux signes de compensation.
