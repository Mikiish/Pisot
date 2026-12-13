# Une orbite dont les fenêtres engendrent le réseau entier

Soient \(\beta>1\) transcendante, \(t\ne0\) et \(a=(a_n)_{n\ge0}\) entière, avec \(\sup_n|a_n-t\beta^n|\le\delta\), où \(0<\delta\le1\). Pour \(d\ge1\), notons \(L_d(a)\) le sous-groupe de \(\mathbb Z^d\) engendré par les vecteurs \((a_n,\ldots,a_{n+d-1})\), \(n\ge0\), et \(S\) le décalage d'un rang.

**Théorème sur papier.** Pour chaque largeur fixée \(d\), il existe un polynôme rationnel \(F\) de norme \(\ell^1\) au plus un tel que
\[
 b=F(S)a\text{ est entière},\qquad \mu=tF(\beta)\ne0,\qquad
 \sup_n|b_n-\mu\beta^n|\le\delta,\qquad L_d(b)=\mathbb Z^d. \tag{1}
\]
Si les erreurs initiales tendent vers zéro, celles de \(b\) aussi. En partant d'une queue \(a_{N+n}\) de multiplicateur \(t=\lambda\beta^N\), le degré de \(F\) est \(O_{\beta,d,\lambda}(\log(2+N))\) et son dénominateur commun est au plus une puissance de \(2+N\). Le rang porte sur la queue choisie. Le multiplicateur obtenu peut dépendre de la largeur et du départ.

## Diviser à un premier où le rang baisse

Si l'image de \(L_d(a)\) modulo \(p\) a rang \(r<d\), les \(d\) colonnes \(a,Sa,\ldots,S^{d-1}a\), considérées comme suites sur \(\mathbb F_p\), engendrent un espace de dimension \(r\). En effet, le noyau de leur application linéaire est l'orthogonal de l'espace des fenêtres. On construit un filtre \(Q(S)/p\) qui donne une suite entière **dès le rang zéro**.

Pour les grands premiers, appliquer cette application aux vecteurs de \(\{0,\ldots,\lfloor p^{r/d}\rfloor\}^d\). Il y a strictement plus de \(p^r\) vecteurs. La différence de deux vecteurs de même image fournit un polynôme entier non nul de degré \(<d\), avec
\[
 Q(S)a=0\pmod p,\qquad \|Q\|_1/p\le d\,p^{-1/d}.
\]
Choisir un seuil fixe \(p_0=p_0(\beta,d)\ge2\) assez grand pour que, pour \(p>p_0\), ce dernier majorant soit au plus \(\min(1/2,p^{-1/(2d)},\beta^{-(d-1)})\). Alors le filtre contracte l'erreur d'un facteur au plus \(1/2\) et le module du multiplicateur ne croît pas. La transcendance donne \(Q(\beta)\ne0\).

Pour les premiers \(p\le p_0\), une relation non triviale entre les colonnes donne une récurrence modulo \(p\) d'ordre \(h<d\) dès zéro, en divisant par son dernier coefficient non nul. À l'ordre zéro la suite est nulle. Sinon le vecteur d'état a au plus \(p^h\) valeurs, et sa transition est déterministe. Posons \(m_p=p^{d-1}\), \(T_p=\operatorname{ppcm}(1,\ldots,p^{d-1})\). Alors \(a_{n+m_p+T_p}=a_{n+m_p}\bmod p\) pour tout \(n\ge0\). On peut appliquer
\[
 \frac{S^{m_p}(S^{T_p}-1)}p .
\]
Son coût en degré et son facteur de croissance d'amplitude sont bornés en fonction de \(\beta,d\). Sa norme vaut \(2/p\). Au premier \(2\), alterner les signes moins et plus aux visites successives de ce premier. Les deux conviennent modulo \(2\), et leur produit est \(S^{2m_2}(S^{2T_2}-1)/4\), de norme \(1/2\). L'identité, l'intégralité sous les deux hypothèses de parité et l'estimation de l'erreur sont vérifiées dans Lean. [Identité](Pisot.lean#L2937) · [Estimation](Pisot.lean#L2951) · [Intégralité](Pisot.lean#L2978)

## Pourquoi le procédé s'arrête

À chaque étape, choisir un premier quelconque où l'image des nouvelles fenêtres a rang \(<d\). Les filtres commutent, donc les visites au premier \(2\) s'apparient même si d'autres divisions s'intercalent. Après \(k\) étapes, le produit \(F_k\) a norme au plus un et au plus \(\sqrt2\,2^{-k/2}\). Pour les grands premiers on dispose aussi de la borne \(\|F_k\|_1\le\prod_{i:p_i>p_0}p_i^{-1/(2d)}\). En posant \(t_k=tF_k(\beta)\), on a \(t_k\ne0\) et
\[
 \log^+|t_k|\le\log^+|t|+C_{\beta,d}k.
\]
La suite entière obtenue approche \(t_k\beta^n\) avec l'erreur uniforme \(\eta_k=\delta\|F_k\|_1\).

La contraposée du corollaire 5.1 de Decomps-Guilloux et Grandet-Hugot, avec \(\sigma=1\), donne à la base transcendante \(\beta\)
\[
 \eta^{-2}\le C_\beta(1+\log^+|s|)\qquad
 \text{si }s\ne0\text{ et }\sup_{n\ge0}\|s\beta^n\|_{\mathbb Z}\le\eta.
\]
Pour \(|s|>1\), prendre dans le corollaire un \(A>\eta^2\) arbitrairement proche de \(\eta^2\). Pour \(0<|s|\le1\), décaler jusqu'à \(|s|\beta^j\in(1,\beta]\). [Corollaire publié, p. 166](https://matwbn.icm.edu.pl/ksiazki/aa/aa50/aa5026.pdf#page=13)

Il en résulte \(2^k\le C_{\beta,d}\delta^2(1+\log^+|t|+k)\). La descente est donc finie. Le réseau de sortie a rang plein modulo chaque premier. Il est de rang \(d\) sur \(\mathbb Q\), et un premier divisant son indice donnerait une image propre modulo ce premier. Donc son indice est un. Cette égalité signifie que le PGCD des mineurs d'ordre \(d\) vaut un. Elle peut faire intervenir plusieurs mineurs.

Si \(t=\lambda\beta^N\), on obtient \(k=O(\log(2+N))\). Le degré ajouté par étape est borné. D'autre part \((\prod_{i:p_i>p_0}p_i)^{1/d}\le C_{\beta,d}\delta^2(1+\log^+|t|+k)\), et les autres étapes contribuent au dénominateur par un facteur au plus \(p_0^k\). Au taux \(\delta=O(N^{-1/2})\), le nombre d'étapes et le dénominateur sont même bornés pour \(d\) fixé. Aucune de ces estimations ne borne la position des fenêtres qui attestent le rang.

La même preuve en choisissant les premiers uniquement parmi les diviseurs d'un entier \(q\ge2\) donne un filtre dont le dénominateur n'a que ces facteurs premiers et dont les fenêtres engendrent \((\mathbb Z/q\mathbb Z)^d\). Cela suit de la forme de Smith, ou d'un relèvement des bases modulo chaque premier et du théorème chinois. Dans les deux versions, tester la déficience sur une queue infinie fait de la descente une preuve d'existence.

## Un test directement sur les entiers de départ

On dispose aussi d'une estimation sans changer le multiplicateur dans l'énoncé. Soient \(a_n=\lambda\beta^n-r_n\) et \(R_N=\sup_{n\ge N}|r_n|\) fini. Fixons \(d,s\ge1\). Soit \(I_N\) l'indice du réseau engendré par les fenêtres de largeur \(d\) commençant aux rangs \(N,N+s,N+2s,\ldots\). Alors
\[
 I_N\le C_{\beta,\lambda,d,s}\big((1+N)R_N^2\big)^{d/2}. \tag{3}
\]
La suite peut avoir une erreur simplement bornée. En particulier, si \(R_N\to0\), alors \(I_N=o(N^{d/2})\). Si \(\sqrt N R_N\) est borné sur une sous-suite non bornée, les réseaux finissent par se stabiliser dans chaque classe de départ modulo \(s\). En effet, en avançant d'au plus \(s-1\) rangs on atteint la classe voulue, avec \(R_{N+j}\le R_N\) pour \(0\le j<s\).

En effet, le réseau des fenêtres est de rang plein : une relation rationnelle commune divisée par \(\beta^{N+sn}\) annulerait \(\lambda P(\beta)\) pour un polynôme rationnel non nul de degré \(<d\). Son dual a covolume \(I_N^{-1}\). Le théorème de Minkowski appliqué à un cube centré, puis la discrétion du réseau dual, donnent un vecteur non nul \(v\) du dual avec \(\|v\|_\infty\le I_N^{-1/d}\). Écrivons \(P_v(X)=\sum_{j=0}^{d-1}v_jX^j\). Ses coefficients sont rationnels et \(P_v(\beta)\ne0\). Les produits scalaires entiers de \(v\) avec les fenêtres approchent les puissances de base \(\beta^s\) et de multiplicateur \(t'=\lambda\beta^N P_v(\beta)\) à \(d R_N I_N^{-1/d}\) près, uniformément sur toute la suite. Or \(\log^+|t'|\le N\log\beta+O_{\beta,\lambda,d}(1)\). La même majoration publiée, cette fois à la base transcendante \(\beta^s\), donne (3). Pour la stabilisation, les réseaux sont emboîtés quand le départ avance de \(s\), et chaque inclusion stricte multiplie l'indice par au moins deux.

Cela donne un critère d'exclusion à des modules variables. Si les fenêtres modulo \(p^j\) sont engendrées par au plus \(r<d\) d'entre elles, la forme de Smith donne \(p^{j(d-r)}\mid I_N\). Sous \(r_n\to0\), il est donc impossible à une base transcendante d'avoir, pour des \(j\to\infty\), de tels départs \(N=O(p^{2j(1-r/d)})\) à \(d,s,r,p\) fixés. L'estimation déterminantielle antérieure portant sur le degré algébrique utilisait une borne linéaire en \(j\) sur le départ. [Indice des fenêtres et forme de Smith](Indice-des-lignes-d-arrondis.md)

## Un déterminant formé des restes réels

Avec les mêmes hypothèses, posons \(x_i=(r_{N+si+j})_{0\le j<d}\). Pour tout \(N\) assez grand, il existe \(d\) indices distincts tels que
\[
 |\det(x_{i_1},\ldots,x_{i_d})|\ge c\,I_N N^{-d/2}. \tag{4}
\]
La constante peut dépendre de l'orbite et de \(d,s\). L'indice est celui des fenêtres **entières** aux mêmes départs. Sous la seule hypothèse \(r_n\to0\), la preuve permet des rangs témoins très tardifs.

Prenons l'adhérence de l'ensemble des \(x_i\) et ajoutons-y les vecteurs \(e^{-N}e_j\) de la base canonique dilatée. Parmi les matrices de \(d\) lignes choisies dans ce compact, soit \(U\) une matrice de déterminant absolu maximal \(D>0\). Chaque ligne \(x\) de l'ensemble augmenté s'écrit \(c^{\mathsf T}U\) avec \(\|c\|_\infty\le1\), par la règle de Cramer et la maximalité. Si \(L^*\) est le dual du réseau entier, le réseau \(U L^*\) a covolume \(D/I_N\). Minkowski sur ce réseau donne \(0\ne v\in L^*\) avec \(\|Uv\|_\infty\le 2(D/I_N)^{1/d}\). Ainsi, sur les vraies fenêtres, \(|x_i\cdot v|\le\eta=2d(D/I_N)^{1/d}\). Les vecteurs ajoutés donnent en même temps \(\|v\|_\infty\le e^N\eta\). Comme les restes sont bornés, \(D\) est borné indépendamment de \(N\), donc \(\log^+|\lambda\beta^NP_v(\beta)|=O(N)\). Les produits scalaires entiers avec les fenêtres d'arrondis permettent à nouveau d'appliquer le corollaire publié, et imposent \(\eta\gg N^{-1/2}\). Cela donne la minoration voulue pour \(D\). Toute matrice comportant un vecteur ajouté aurait un déterminant \(O(e^{-N})\), alors que \(I_N\ge1\). Par continuité on peut donc retenir de vraies lignes atteignant au moins \(D/2\).

En particulier, pour tout sous-espace réel \(E_N\) de dimension \(k<d\), l'épaisseur \(w_N=\sup_i\operatorname{dist}(x_i,E_N)\) vérifie
\[
 R_N^k w_N^{d-k}\gg I_N N^{-d/2}.
\]
Dans des coordonnées orthonormées adaptées à \(E_N\), \(k\) colonnes du déterminant sont de norme \(O_d(R_N)\) et les \(d-k\) autres de norme \(O_d(w_N)\). Cela vaut même si l'orientation de \(E_N\) change avec \(N\).

Pour \(|r_n|\le A n^{-\alpha}\), \(0<\alpha\le1/2\), on peut prendre toutes les lignes à des rangs de départ dans \([N,CN^{d/(2\alpha)-(d-1)}]\). En effet, si une seule ligne commence après \(M\), le déterminant est \(O_{A,d}(M^{-\alpha}N^{-\alpha(d-1)})\), ce qui exclut un tel témoin au-delà de la borne indiquée pour \(C\) assez grand. Au taux critique on obtient \([N,CN]\). Dans ce cas, le résultat énergétique du projet donne également une minoration locale en moyenne quadratique. L'apport de (4) est le facteur arithmétique \(I_N\) dans le déterminant des restes, sans taux imposé. [Énergie locale de plusieurs progressions](Energie-locale-de-plusieurs-progressions.md)

## Application aux germes de Boyd de contenu exact

Supposons maintenant \(\beta>2\), \(r_n=\lambda\beta^n-a_n\to0\), \(\lambda>0\). Fixons \(g\ge1\), \(q\ge2\), \(s\ge1\) et un mot \(v\in(\mathbb Z/q\mathbb Z)^s\). **Toutes les minorations du crible à contenu exact \(g\) dans chaque anneau valent en imposant**
\[
 (w_0/g,\ldots,w_{s-1}/g)\equiv v\pmod q . \tag{2}
\]
Cela comprend les mots nuls modulo un diviseur de \(q\). La construction fixe la congruence avant de faire tendre la hauteur vers l'infini. [Comptage des germes et des multiplicateurs](Crible-pour-un-contenu-prescrit.md)

Reprenons l'ancre \(A_n=(m/g)a_{l+n}\) du crible, définie dès \(n=-1\). Choisissons \(\ell\) premier ne divisant ni \(q(m/g)\) ni le contenu de \(A\). Appliquons la version limitée aux premiers de \(q\) à la queue \(a_{N+n}\), \(N>l\), en largeur \(s+2\). En supprimant la première coordonnée, les fenêtres \((b_{i+1},\ldots,b_{i+s+1})\), \(i\ge0\), engendrent \((\mathbb Z/q\mathbb Z)^{s+1}\). Tout élément de ce groupe est somme d'au plus \(q^{s+1}-1\) de ces générateurs avec répétitions : un plus court chemin dans le groupe fini n'a aucun sommet répété. Comme \(\ell\) est inversible modulo \(q\), on peut donc choisir un tel ensemble d'indices avec répétitions de façon que
\[
 A'_n=A_n+\ell\sum_i b_{i+1+n},\qquad
 (A'_0,\ldots,A'_s)\equiv(v,1)\pmod q.
\]
La correction est entière dès \(n=-1\). Son erreur géométrique est majorée par \(\ell(q^{s+1}-1)\sup_{j\ge N}|r_j|\), indépendamment des indices retenus. En prenant \(N\) assez tard, on conserve les marges strictes d'exclusion du prédécesseur. Le coefficient de l'ancre initiale au plus bas exposant reste \(m/g\) et tous les coefficients ajoutés ont valuation en \(\ell\) au moins un, car les seuls dénominateurs permis divisent une puissance de \(q\). Le terme final prescrit à \(1\) rend le contenu de \(A'\) premier à \(q\). Enfin l'ancre conserve son image non nulle modulo \(\ell\). On peut dès lors prendre \(q\mid C_0\) dans le crible et la réciproque du polynôme variable reste Eisenstein. Cela prouve (2), y compris le comptage des rapports multiplicativement indépendants.

**Portée arithmétique.** Pour comparaison, si \(\beta\) est algébrique et \(P(\beta)=0\) avec \(P\in\mathbb Z[X]\) primitif de degré \(h\), toute approximation entière uniforme d'erreur \(<1/\|P\|_1\) satisfait \(P(S)a=0\) dès zéro. En largeur \(h+1\) ses fenêtres appartiennent à l'hyperplan défini par \(P\), même modulo \(2\). Ainsi, sous l'hypothèse d'une orbite non nulle dont les restes tendent vers zéro, le plein réseau (1) à toute largeur et à toute précision distingue exactement la transcendance. Pour exclure une telle orbite à une base transcendante \(\beta>2\), il suffirait également d'exhiber un mot comme en (2) pour lequel le nombre de germes, sur une suite d'anneaux de largeur relative fixée, reste borné par une puissance de \(\log H\). L'existence d'un tel mot reste ouverte. La construction assure la convergence vers zéro des restes de chaque nouveau multiplicateur et ne donne à elle seule aucune estimation de Cauchy pour la série signée.
