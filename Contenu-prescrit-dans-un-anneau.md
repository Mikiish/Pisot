# Un contenu prescrit dans chaque anneau de hauteurs

Soient \(\beta>2\) transcendante, \(\lambda>0\) et \(a_n=\lambda\beta^n-r_n\) des entiers avec \(r_n=O((n+1)^{-\alpha})\), où \(\alpha>0\). Un germe de Boyd est une suite d'entiers positifs qui vérifie \(u_{n+2}=\lfloor u_{n+1}^2/u_n+1/2\rfloor\) à tous ses rangs. Sa hauteur est \(u_0\), son contenu est le PGCD de la suite et il est primitif si aucun entier positif ne précède sa paire initiale.

**Proposition.** Pour tous \(g\ge1\) et \(\varepsilon>0\), il existe \(c>0\) tel que chaque anneau \([H,(1+\varepsilon)H]\), pour \(H\) assez grand, contienne les hauteurs d'au moins
\[
 \exp\!\big(c(\log H)^{2\alpha}\big)
\]
germes primitifs de rapport \(\beta\) et de contenu exactement \(g\). Si \(\mu\) désigne le multiplicateur canonique d'un de ces germes, les classes des rapports \(\mu/\mu_0\), pour un germe de référence du même anneau, engendrent un groupe de rang au moins \(\exp(c(\log H)^{2\alpha})\) dans \(\mathbb R_{>0}/(\mathbb Q_{>0}\beta^{\mathbb Z})\), quitte à réduire \(c\).

Pour tout module fixé \(M\) premier au contenu de l'ancre normalisée \(A\) choisie ci-dessous, on peut de plus exiger \(u_n/g\equiv A_n\pmod M\) à tous les rangs. Les résultats sont conditionnels à l'existence de l'orbite et démontrés sur papier.

## Une ancre et une queue entière au rang précédent

Notons \(S\) le décalage et \(L_j=((S-\beta)^2a)_j\). Quitte à partir d'une queue, tous les \(a_j\) sont positifs. Les \(L_j\) tendent vers zéro et, par transcendance, aucun \(L_j\) n'est nul et aucun \(mL_j\) n'est égal à \(\pm1/2\) pour \(m\) entier positif. Pour \(m\in g\mathbb N_{>0}\), soit \(B_m\) le premier rang où \(m\sup_{j\ge B_m}|L_j|<1/2\). Les \(B_m\) croissent vers l'infini. À chaque saut \(B_m>B_{m-g}\), en posant \(l=B_m\), on a
\[
 \tfrac12<m|L_{l-1}|<\tfrac12+g|L_{l-1}|.
\]
En effet, au rang \(l-1\) la condition échoue pour \(m\) et réussit pour \(m-g\), tandis que tous les rangs suivants satisfont la condition pour \(m\). Fixons un saut assez tardif pour avoir \(m|L_{l-1}|<3/4\) et posons \(A_n=(m/g)a_{l+n}\) pour \(n\ge-1\). Il existe \(\delta>0\) tel que tout signal de la forme \(U_n=gA_n+\nu\beta^n+e_n\), à valeurs entières et avec \(\sup_{n\ge-1}|e_n|\le\delta\), satisfasse les deux conditions suivantes dès que \(\nu\) est assez grand et positif. La queue \(U_{n\ge0}\) est un germe de Boyd et \(U_{-1}\) est un entier positif qui échoue à le précéder. En effet, \((S-\beta)^2\) tue le signal géométrique et transforme \(e\) en une suite de norme au plus \((1+\beta)^2\delta\). Puis
\[
 I_n(U):=U_{n+2}-\frac{U_{n+1}^2}{U_n}
 =((S-\beta)^2U)_n-\frac{(U_{n+1}-\beta U_n)^2}{U_n}.
\]
Le terme quadratique tend uniformément vers zéro, puisque le numérateur est uniformément borné et \(\inf_{n\ge-1}U_n\to\infty\). On choisit \(\delta\) pour garder les inégalités strictes \(|I_n(U)|<1/2\) pour \(n\ge0\) et \(1/2<|I_{-1}(U)|<1\). On a de plus
\[
 \left|\frac{U_0^2}{U_1}-U_{-1}\right|
 =\frac{U_{-1}}{U_1}|I_{-1}(U)|<\tfrac14
\]
pour \(\nu\) assez grand, car \(U_1/U_{-1}\to\beta^2>4\) uniformément. Un prédécesseur valide de cette paire serait à moins de \(1/8\) du même centre. Il devrait donc être \(U_{-1}\), qui échoue. [Borne de l'intervalle des prédécesseurs](Contenus-exacts-des-germes-de-Boyd.md#un-principe-fini-sur-les-contenus-exacts)

Écrivons \(d_N=\gcd(a_j:j\ge N)\). Les queues tardives de \(a\) sont des germes de Boyd par l'identité précédente et elles sont non récurrentes par transcendance. La borne déterminantielle de contenu donne \(d_N\ll\sqrt N\). Chaque saut strict de \(d_N\) multiplie sa valeur par au moins deux, car \(d_{N-1}\mid d_N\). Il y a donc \(O(\log X)\) sauts jusque \(X\). Pour chaque \(H\) assez grand, on peut choisir
\[
 N=\frac{\log H}{4\log\beta}+O(\log\log H)
 \quad\text{avec}\quad d_{N-1}=d_N=:d_*.
\]
La suite \(b_n=a_{N+n}/d_*\) est entière pour \(n\ge-1\) et de contenu \(1\) sur \(n\ge0\). [Borne déterminantielle du contenu](Divisibilite-des-combinaisons-d-arrondis.md#hauteur-des-germes-ayant-un-grand-diviseur-commun)

## Paramètres du crible et réglage de la hauteur

Fixons \(s\ge2\) avec \(s\alpha>1/2\). Les colonnes \(A,SA,\ldots,S^{s-1}A\) sont rationnellement indépendantes, car une dépendance donnerait un polynôme annulant \(\beta\) en divisant par \(\beta^n\) et en faisant tendre \(n\) vers l'infini. Fixons un mineur entier non nul de taille \(s\) sur ces colonnes. Posons \(D=\operatorname{rad}(\gcd(A_n:n\ge0))\), avec \(\operatorname{rad}(1)=1\). Pour la congruence, fixons \(M\) premier à \(D\), le choix \(M=1\) donnant le cas général. Choisissons un premier \(\ell\nmid DM(m/g)\). Fixons un seuil \(p_0\) supérieur à \(\ell\) et à tous les premiers qui divisent le produit du mineur par \(DM\), et assez grand pour que
\[
 2^{s-1}\sum_{p>p_0}p^{-s}<\tfrac14.
\]
Soit \(C_0\) le PPCM de \(M\) et des premiers \(p\le p_0\) tels que \(p\ne\ell\) et \(p\nmid D\). Posons \(C=C_0\ell^{v_\ell(d_*)+1}\) et \(t=\lambda\beta^N C/d_*\). Ainsi \(C/d_*\le C_0\ell\), et \(\log t=N\log\beta+O(\log N)\).

Soit \(\varepsilon_0=\min(1,\varepsilon)\). Choisissons \(h\) maximal tel que
\[
 \Delta:=g tD\beta^h\le\varepsilon_0 H/32.
\]
Alors \(\Delta>\varepsilon_0 H/(32\beta)\) et \(h=\log H/\log\beta-N+O(\log N)\). Choisissons un entier positif \(b_*\) non divisible par \(\ell\) à distance au plus \(1\) de \((1+\varepsilon_0/2)H/\Delta\). On a \(b_*=O_{\beta,\varepsilon}(1)\). Le terme \(\Delta b_*\) est à distance au plus \(\varepsilon_0 H/32\) du milieu de l'anneau réduit.

Pour un entier \(d\le N\) et un patron \(c=(c_1,\ldots,c_d)\in\{-1,0,1\}^d\), considérons
\[
 P(X)=1+D\sum_{i=0}^{s-1} k_i X^i+D\sum_{j=1}^d c_jX^{s+j}+Db_* X^h,
 \qquad K\le k_i\le2K,\quad K=\lfloor\kappa N^\alpha\rfloor.
\]
Ici \(\kappa>0\) est une petite constante fixée ci-dessous. Les trois plages d'exposants sont disjointes pour \(H\) grand, car \(h>s+d\). Avec \(W=A+CP(S)b\), la suite candidate est \(U=gW\) et son multiplicateur est \(m\lambda\beta^l+gtP(\beta)\). La contribution de tous les termes de degré \(<h\) à \(gtP(\beta)\) est \(O((1+K)\beta^{N+s+d})=o(H)\) uniformément. Si les restes du candidat sont bornés, on a alors \(U_0\in[H,(1+\varepsilon)H]\) pour \(H\) assez grand.

Fixons une tolérance \(\eta>0\) telle que \(gC_0\ell\eta<\delta\). Il suffit d'imposer
\[
 \sup_{n\ge-1}\left|\sum_{j=1}^d c_j r_{N+n+s+j}\right|\le \frac{\eta}{3D} . \tag{1}
\]
En effet, puisque \(r_j=O((j+1)^{-\alpha})\), les termes libres de \(P\) contribuent au plus \(2DsK\sup_{j\ge N-1}|r_j|\le\eta/3\) avec \(\kappa\) assez petit. Le terme constant \(1\) et le terme de degré \(h\) contribuent ensemble au plus \((1+Db_*)\sup_{j\ge N-1}|r_j|\le\eta/3\) pour \(H\) grand. Sous (1), le reste de la perturbation \(gCP(S)b\) a donc une norme \(\le\delta\) sur tous les rangs \(n\ge-1\). Son amplitude géométrique est positive et de taille \(H\), par le réglage de hauteur. L'ancre garantit que toutes les solutions ainsi obtenues sont des germes primitifs.

## Le crible du contenu et les facteurs irréductibles

Pour \(p\le p_0\) tel que \(p\nmid D\), on a \(p\mid C\) et \(A\not\equiv0\pmod p\), donc \(p\) ne divise pas le contenu de \(W\). Pour \(p\mid D\), on a \(p\nmid C\) et \(P\equiv1\pmod p\). La suite \(b\) est de contenu \(1\), donc \(W\not\equiv0\pmod p\) également dans ce cas. Le facteur \(M\) dans \(C_0\) donne \(W_n\equiv A_n\pmod M\) à tous les rangs. Cette congruence et le contenu \(1\) de \(W\) exigent que \(M\) soit premier à \(D\). Pour une congruence \(U_n\equiv gA_n\pmod M\) sur les termes eux-mêmes, le module correspondant sur \(W\) est \(M/\gcd(M,g)\).

Pour \(p>p_0\), si les colonnes \(b,Sb,\ldots,S^{s-1}b\) sont dépendantes modulo \(p\), choisissons \(Q\ne0\) de degré \(<s\) avec \(Q(S)b\equiv0\pmod p\) sur \(n\ge0\). Si \(W\equiv0\pmod p\) alors \(Q(S)W\equiv Q(S)A\equiv0\pmod p\), ce qui contredit le choix du mineur de \(A\). Si les colonnes sont indépendantes, au plus une classe de tuples \((k_0,\ldots,k_{s-1})\bmod p\) annule \(W\), car \(CD\) est premier à \(p\). L'usage du terme constant libre assure ici que la dépendance commence au rang zéro.

Tout premier divisant le contenu de \(W\) est \(O(\sqrt{\log H})\), par la borne déterminantielle appliquée à \(U\). Le nombre de tuples à écarter dans la boîte est majoré par
\[
 2^{s-1}\left(K^s\sum_{p>p_0}p^{-s}+O(\sqrt{\log H})\right).
\]
Cette borne vient de la majoration \((K/p+1)^s\) par premier. Comme \(K^s\asymp(\log H)^{\alpha s}\) avec \(\alpha s>1/2\), au moins la moitié des tuples subsistent pour \(H\) assez grand, uniformément en tout patron qui satisfait (1). Ils donnent exactement le contenu \(g\) à \(U\).

À un facteur positif commun près, le multiplicateur de \(U\) est l'évaluation en \(\beta\) du polynôme
\[
 F_P(X)=d_*(m/g)+C X^{N-l}P(X).
\]
La réciproque de \(F_P\), divisée par \(\ell^{v_\ell(d_*)}\), est Eisenstein en \(\ell\). Son coefficient dominant est une unité en \(\ell\), tous les autres coefficients sont multiples de \(\ell\), et son terme constant est de valuation exactement \(1\), puisque \(\ell\nmid C_0 D b_*\). Les polynômes \(F_P\) sont donc irréductibles sur \(\mathbb Q\). Leurs termes constants sont identiques et non nuls, ce qui exclut que deux polynômes distincts soient associés. Les coefficients libres et ceux du patron occupent des plages disjointes, donc tous les choix retenus donnent des polynômes distincts. Par transcendance de \(\beta\), toute relation multiplicative entre leurs rapports modulo \(\mathbb Q_{>0}\beta^{\mathbb Z}\) donnerait la même relation dans \(\mathbb Q(X)^\times\) modulo \(\mathbb Q^\times X^{\mathbb Z}\). La valuation en chaque facteur \(F_P\) distinct de celui de référence annule séparément son exposant dans la relation.

## Combien de patrons satisfont la tolérance ?

Le cas \(\alpha>1/2\) est exclu par le critère quadratique de Pisot. Sous les hypothèses, les distances à l'entier sont au plus \(|r_n|\) et seraient de carré sommable. Pour \(0<\alpha\le1/2\), on adapte les estimations de signes et de fibre de la note de croissance. On peut prendre \(d\asymp N\) et la tolérance \(\tau=\eta/(3D)\) fixée. [Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Calcul des patrons](Croissance-des-contenus-primitifs.md)

Si \(0<\alpha<1/2\), choisissons \(d=N\) et \(k=\lfloor c_1 N^{2\alpha}/\log N\rfloor\), avec \(c_1>0\) assez petit. Sur chaque support de taille \(k\) dans \(\{1,\ldots,d\}\), tirons des signes indépendants et uniformes. Au rang \(n\ge-1\), la somme des carrés des coefficients de la somme aléatoire dans (1) est \(O(k(N+n+1)^{-2\alpha})\). L'inégalité exponentielle pour ces signes donne une probabilité d'échec au plus \(2\exp(-c_2(N+n+1)^{2\alpha}/k)\), avec \(c_2>0\) dépendant de \(\tau\) et de la borne sur \(r\). La somme sur tous les rangs tend vers zéro en coupant \(N+n+1\) en intervalles \([2^iN,2^{i+1}N)\) et en prenant \(c_1\) assez petit. Chaque support fournit au moins un patron. On en a \(\binom Nk\), dont le logarithme est \(\gg_\alpha N^{2\alpha}\) par \(\log\binom Nk\ge k\log(N/k)\).

Si \(\alpha=1/2\), prenons \(d=\lfloor N/B\rfloor\) avec \(B\) fixé et assez grand. Tirons \(d\) signes indépendants \(\epsilon_j\) et notons \(V_n=\sum_j\epsilon_j r_{N+n+s+j}\). Pour des cases de largeur \(\tau\), centrées sur les multiples de \(\tau\), écrivons \(Y_n\) pour l'indice de la case de \(V_n\). Comme la somme des carrés vaut \(O(d/(N+n+1))\), l'inégalité exponentielle donne \(\mathbb P(|Y_n|\ge b)\le 2\exp(-c_3(N+n+1)b/d)\) pour tout entier \(b\ge1\). En comparant la loi de \(Y_n\) à la loi de masse proportionnelle à \(\exp(-c_3(N+n+1)|b|/(2d))\) sur \(\mathbb Z\), la positivité de l'entropie relative donne \(\mathsf H(Y_n)\le C_1\exp(-c_4(N+n+1)/d)\). Pour \(d\) fixé, le mot \((Y_n)_{n\ge-1}\) est finalement nul uniformément en les signes, puisque \(r_n\to0\). La sous-additivité borne son entropie par \(C_2d\exp(-c_4N/d)\le(d\log 2)/2\) pour \(B\) assez grand. Un même mot provient donc d'au moins \(2^{d/2}\) vecteurs de signes. En choisissant un représentant \(\epsilon^0\) de cette fibre, les vecteurs \(c=(\epsilon-\epsilon^0)/2\) sont des patrons ternaires distincts. Ils satisfont (1), car deux sommes dans la même case diffèrent d'au plus \(\tau\) et la division par deux réduit encore cet écart.

Dans les deux cas, le nombre de patrons est \(\ge\exp(c_5 N^{2\alpha})\). Le crible fournit des germes pour chacun d'eux, et \(N\asymp\log H\) uniformément pour tous les grands \(H\). Le comptage et le rang multiplicatif suivent.
