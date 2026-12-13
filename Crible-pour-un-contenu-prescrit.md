# Germes primitifs de Boyd à PGCD prescrit

Soient \(\beta>2\) transcendante, \(\lambda>0\), \(a_n\in\mathbb Z\) et \(r_n=\lambda\beta^n-a_n\to0\). Un germe de Boyd est une suite entière positive vérifiant \(w_{n+2}=\lfloor w_{n+1}^2/w_n+1/2\rfloor\) dès \(n=0\). Il est primitif si aucun entier positif ne précède sa paire initiale. Sa hauteur est \(w_0\), son contenu \(\gcd_{n\ge0}w_n\) et son multiplicateur canonique \(\mu=\lim_n w_n/\beta^n\). À rapport transcendant, toute récurrence linéaire rationnelle sur une queue est exclue en divisant par \(\beta^n\).

**Théorème sur papier.** Fixons un entier \(g\ge1\). Notons \(F_g(H)\) le nombre de germes primitifs de rapport \(\beta\), de hauteur au plus \(H\), de contenu **exactement** \(g\). Alors, pour tout \(k\) fixé,
\[
 F_g(H)/(\log H)^k\longrightarrow+\infty .
 \tag{1}
\]
Si \(|r_n|\le A(n+1)^{-\alpha}\) pour \(0<\alpha\le1/2\), on obtient, pour tout \(H\) assez grand,
\[
 F_g(H)\ \ge\ \exp\big(c_g(\log H)^{2\alpha}\big). \tag{2}
\]
Les constantes peuvent dépendre de l'orbite et de \(\alpha\). Ces minorations valent encore en exigeant que \(w_0/g\) appartienne à **une classe inversible fixée** modulo un entier fixé \(q\). Dans les familles construites, les rapports des multiplicateurs à l'un d'entre eux sont multiplicativement indépendants dans \(\mathbb R_{>0}/(\mathbb Q_{>0}\beta^\mathbb Z)\). Toutes ces suites sont elles-mêmes de vraies approximations \(w_n=\mu\beta^n+o(1)\).

On peut même prescrire **tout mot fini** pour \((w_0/g,\ldots,w_{s-1}/g)\) modulo \(q\), sans hypothèse sur la vitesse des restes. La preuve utilise un changement de multiplicateur qui donne le plein réseau des fenêtres à largeur fixée. En particulier, pour exclure une orbite, il suffit de borner par une puissance de \(\log H\), sur des hauteurs non bornées, les germes d'un **seul** contenu choisi et d'un seul mot choisi, par exemple \(g=2\) avec deux hauteurs normalisées initiales paires. Pour une base initiale \(1<\theta\le2\), on passe à \(\beta=\theta^s>2\). [Prescription d'un mot arbitraire](Reseau-entier-des-fenetres-a-largeur-fixee.md#application-aux-germes-de-boyd-de-contenu-exact) · [Comptage antérieur sur la réunion des contenus 2 et 3](Croissance-des-contenus-primitifs.md)

Plus précisément, pour tout \(\varepsilon>0\) fixé, les mêmes conclusions valent en ne comptant que les hauteurs **dans \([H,(1+\varepsilon)H]\)**. Même sans vitesse de décroissance, une seule suite d'anneaux de largeur relative fixée où le nombre de ces germes reste polylogarithmique suffit donc à exclure l'orbite.

La restriction aux bases transcendantes intervient réellement. Si \(\beta=b\ge3\) est entier, le défaut entier \(|w_{n+1}-bw_n|<1/2\) est nul pour tout germe de ce rapport. Le contenu vaut alors \(w_0\). Au contenu \(g\) le seul départ possible est \((g,bg)\), primitif exactement si \(b\nmid g\). En effet tout prolongement a encore rapport \(b\) et devrait avoir pour premier terme \(g/b\). Cette base a pourtant des orbites à erreur identiquement nulle. [Défaut de premier ordre dès le premier rang](Germes-de-meme-rapport.md)

## Conserver l'échec du prédécesseur

Écrivons \(S\) pour le décalage et \(J=(S-\beta)^2\). Pour toute suite entière positive \(u\),
\[
 I_n(u)=u_{n+2}-u_{n+1}^2/u_n=(Ju)_n-(u_{n+1}-\beta u_n)^2/u_n .
 \tag{3}
\]
Sur la queue de \(a\), \(Ja\to0\) et toutes ses valeurs sont irrationnelles par transcendance, car \(a_n\ne0\). Choisissons une queue positive, commençant à \(i\), dont le maximum \(v=\sup_{j\ge i}|(Ja)_j|>0\) est assez petit pour qu'il existe un multiple positif \(m\) de \(g\) avec \(1/2<mv<3/4\). Le maximum est atteint. Désignons par \(l-1\) le dernier indice de cette queue pour lequel \(m|(Ja)_{l-1}|>1/2\). Alors
\[
 \sup_{n\ge l}m|(Ja)_n|<1/2,\qquad 1/2<m|(Ja)_{l-1}|<3/4 .
\]
La première inégalité est stricte car le supremum est atteint et l'égalité en un rang contredirait l'irrationalité. Fixons la suite entière \(A_n=(m/g)a_{l+n}\), définie dès \(n=-1\). Nous permettrons aussi une modification fixe d'erreur arbitrairement petite pour la condition de congruence ci-dessous.

Ajoutons à \(A_n\) une suite entière \(b_n=t\beta^n-e_n\) dès \(n=-1\), avec \(t\to+\infty\) et \(\sup_{n\ge-1}|e_n|\) assez petit en fonction des marges précédentes et de \(g,\beta\). Pour \(w=g(A+b)\), la perturbation de \(J(gA)\) est majorée par \(g(1+\beta)^2\sup |e_n|\). Le numérateur du terme correctif dans (3) est uniformément borné, et \(\inf_{n\ge-1}w_n\to+\infty\). Ainsi, pour les grandes hauteurs, \(\sup_{n\ge0}|I_n(w)|<1/2\), tandis que \(1/2<|I_{-1}(w)|<1\). Le candidat entier \(w_{-1}\) échoue. Comme \(w_1/w_{-1}\to\beta^2>4\), le lemme d'unicité exclut tout autre prédécesseur. En effet, pour \(d=w_{-1},a=w_0,b=w_1\), on a \(|d-a^2/b|=d|b-a^2/d|/b<1/4\) et l'intervalle exact des prédécesseurs ne peut contenir un second entier à côté de \(d\). [Lemme d'exclusion compilé](Pisot.lean#L2882)

## Le crible sur un décalage

Notons \(d_j=\gcd(a_j,a_{j+1},\ldots)\). Sur une queue \(a\) est un germe non récurrent par (3). La borne de hauteur pour un germe de contenu \(d_j\) donne \(d_j\ll\sqrt j\). De plus \(d_j\mid d_{j+1}\) et toute augmentation stricte le multiplie par au moins deux. Dans \([N+1,2N]\), il existe donc un intervalle entier \(B\) de longueur \(\gg N/\log N\) où \(d_{j-1}=d_j=d\) pour tout \(j\in B\). Ainsi \(a_{j-1}/d\) est entier et \((a_{j+n}/d)_{n\ge0}\) a contenu un. [Borne de hauteur, (2a)](Divisibilite-des-combinaisons-d-arrondis.md#hauteur-des-germes-ayant-un-grand-diviseur-commun)

Pour chaque premier \(p\), soit \(T_p\) la plus petite période de \(A\bmod p\) **dès le rang zéro**, ou \(+\infty\) en l'absence de période. On a
\[
 \sum_p 1/T_p<\infty . \tag{4}
\]
Par exemple, la borne de divisibilité (1) appliquée à \(P=X^{T_p}-1\), de poids \(2\), donne \(T_p/p^2\to\infty\) le long des premiers de période finie tendant vers l'infini. Ici le défaut de premier ordre de \(A\) tend vers zéro et \(A\) est non récurrente. On peut aussi vérifier (4) directement. En largeur \(s=\lfloor p^{3/2}\rfloor\), les fenêtres de \(A\) engendrent \(\mathbb Q^s\). Le déterminant \(\Delta\ne0\) des premières fenêtres indépendantes est majoré par \(C\beta^s(C'\sqrt s)^{s-1}\), car toute ligne retenue après la première a son prédécesseur dans l'espace antérieur. Si \(T_p<s\), soustraire la colonne d'indice \(i-T_p\) à la colonne \(i\) en ordre décroissant donne \(p^{s-T_p}\mid\Delta\). On en tire \(T_p\ge(1/4-o(1))s\), ce qui suffit. [Borne de divisibilité](Divisibilite-des-combinaisons-d-arrondis.md#un-seuil-valable-sans-orbite-homocline) · [Déterminant des fenêtres](Indice-des-lignes-d-arrondis.md)

Fixons \(z\) assez grand pour que \(\sum_{p>z}1/T_p<1/4\), et \(D\) le produit des premiers divisant le contenu de \(A\) à partir de zéro, avec produit vide égal à \(1\). Choisissons un premier \(\ell\nmid D(m/g)\). Soit \(C_0\) le produit des premiers \(p\le z\) ne divisant pas \(D\), hormis \(\ell\). Pour le plateau de valeur \(d\), posons \(C=C_0\ell^{1+v_\ell(d)}\). On a \(C/d\le C_0\ell\) uniformément et \(\gcd(C,D)=1\).

Pour un polynôme entier \(P\equiv1\bmod D\), considérons
\[
 W^{(j)}_n=A_n+\frac{C}{d}P(S)a_{j+n},\qquad j\in B,\qquad n\ge-1 . \tag{5}
\]
Nous utiliserons des \(P\) tels que les \(g W^{(j)}\) soient primitifs par (3), de hauteur \(\exp(O(N))\), uniformément sur \(B\) et sur les polynômes considérés. Lorsqu'un premier divise tous les termes de \(W^{(j)}\) à partir de zéro, appelons \(j\) mauvais pour ce premier.

- Si \(p\mid D\), la queue \(P(S)a_{j+n}/d\) coïncide modulo \(p\) avec \(a_{j+n}/d\), de contenu un. Comme \(p\nmid C\), aucun \(j\) n'est mauvais.
- Si \(p\le z\) et \(p\nmid D\), alors \(p\mid C\) et \(A\) a au moins un terme non nul modulo \(p\). Tous les \(j\) conviennent.
- Si \(j<j'\) sont mauvais pour le même \(p\), la différence de \(W^{(j')}\) et \(S^{j'-j}W^{(j)}\) vaut \(A-S^{j'-j}A\). Toute période est multiple de la période minimale, par division euclidienne, et l'identité vaut dès zéro. Il y a donc au plus \(1+|B|/T_p\) mauvais indices, y compris si \(T_p=\infty\).

À nouveau par (2a) de la note de divisibilité, tout premier à considérer est \(O(\sqrt N)\), cette fois parce qu'il divise le contenu du **germe construit** \(gW^{(j)}\). En sommant pour \(p>z\), il y a au plus \(|B|/4+O(\sqrt N)<|B|/2\) indices à écarter. Pour chaque \(P\) admissible, au moins la moitié des décalages donnent donc le contenu exactement \(g\). Aucun postulat d'indépendance entre les premiers n'intervient.

## Nombre de polynômes et rang

Soit \(L\) entier grand et \(N=\lceil K L\rceil\) pour une constante \(K\ge1\). Prenons
\[
 P(X)=1+D\left(X^{L+b}+2\sum_{i=1}^{L} c_iX^i\right),\qquad c_i\in\{-1,0,1\}
\]
avec \(b\) fixé assez grand pour \(P(\beta)\gg\beta^L\), quel que soit le choix des signes. On a aussi \(P(\beta)\ll\beta^L\). La contribution au multiplicateur dans (5) est \((C/d)\lambda\beta^j P(\beta)\), qui tend uniformément vers \(+\infty\), car \(d\ll\sqrt N\). Les hauteurs sont au plus \(C'\beta^{2N+L}\). Pour appliquer le critère de primitivité, il suffit donc de \(\sup_{t\ge N}|P(S)r_t|\le\delta\), avec \(\delta>0\) fixé assez petit compte tenu de \(C_0\ell\).

Sans hypothèse de vitesse, tous les supports positifs de taille fixée \(k\) conviennent à partir d'un certain \(L\), car l'erreur est majorée par \((1+D+2Dk)\sup_{t\ge N}|r_t|\). À taux \(n^{-\alpha}\), il y a au moins \(\exp(cL^{2\alpha})\) modèles convenables. Les preuves par signes indépendants sur chaque support pour \(0<\alpha<1/2\), et par différences au sein d'une même fibre d'entropie pour \(\alpha=1/2\), s'appliquent avec la tolérance divisée par \(2D\). Les deux termes fixes contribuent au plus \((1+D)\sup_{t\ge N}|r_t|\). [Preuves des deux estimations](Croissance-des-contenus-primitifs.md#au-dessous-de-lexposant-critique)

Chaque paire \((P,j)\) donne un multiplicateur différent, même modulo \(\mathbb Q_{>0}\beta^\mathbb Z\). Après retrait du facteur commun \(g\lambda\beta^l\), c'est la valeur en \(\beta\) du polynôme de terme constant \(m/g\)
\[
 f_{P,j}(X)=m/g+(C/d)X^{j-l}P(X).
\]
L'exposant \(j-l\) est repérable comme le premier exposant positif et \(P(0)=1\). La transcendance donne l'injectivité. En outre, le polynôme réciproque de \(d f_{P,j}\), divisé par \(\ell^{v_\ell(d)}\), est entier et satisfait au critère d'Eisenstein en \(\ell\). Son coefficient dominant est une unité modulo \(\ell\), ses autres coefficients sont multiples de \(\ell\), et son terme constant a valuation un car \(\ell\nmid D\). Les \(f_{P,j}\) sont donc irréductibles distincts à association près sur \(\mathbb Q\). Les valuations en ces facteurs isolent chaque exposant d'une relation multiplicative entre les rapports à un modèle de référence, même après quotient par les monômes rationnels. En choisissant le plus grand \(L\) compatible avec la hauteur \(H\), on a \(L\asymp\log H\). Le crible donne (1) et (2) séparément pour chaque \(g\).

## Prescrire une congruence de la hauteur normalisée

Fixons \(q\ge2\) et une classe \(u\) première à \(q\). Nous modifions une seule fois la suite \(A\), avant de fixer \(z\) et \(D\). Choisissons d'abord un premier \(\ell\) ne divisant ni \(q(m/g)\) ni le contenu de \(A\). À un départ \(t>l\) arbitrairement tardif tel que \(d_{t-1}=d_t=d_*\), les entiers \(a_{t+i}/d_*\), \(i\ge0\), engendrent \(\mathbb Z\). Leurs résidus engendrent donc \(\mathbb Z/q\mathbb Z\). Pour obtenir n'importe lequel de ces résidus on peut en additionner au plus \(q-1\), avec répétitions. En effet, dans le groupe fini les sommes positives de ces générateurs atteignent tout le groupe, et un plus court chemin depuis zéro ne repasse pas par un sommet.

Posons \(b_*=\ell^{1+v_\ell(d_*)}\). Comme \(b_*\) est inversible modulo \(q\), choisissons au plus \(q-1\) indices \(i\ge0\) de sorte que la modification
\[
 A'_n=A_n+\frac{b_*}{d_*}\sum_i a_{t+i+n}
\]
ait \(A'_0\equiv u\bmod q\). Elle est entière dès \(n=-1\). En prenant \(t\) tard, sa contribution à \(J A\) est arbitrairement petite, car \(b_*/d_*\le\ell\), et les deux marges de primitivité persistent. Cette ancre est désormais fixe. Son contenu est premier à \(q\). Dans les notations du crible, prenons \(D\) pour le radical de ce nouveau contenu. Comme la modification \(b_*\sum_i a_{t+i+n}/d_*\) est multiple de \(\ell\) terme à terme, l'ancre modifiée reste non nulle modulo \(\ell\) et \(\ell\nmid D\).

Prenons \(C_0\) multiple de \(q\) en plus des premiers déjà prescrits. Alors \(W^{(j)}_0\equiv A'_0\equiv u\bmod q\). Pour vérifier l'irréductibilité après la modification, écrivons \(A'_n=\lambda\beta^{l+n}B(\beta)+o(1)\), avec \(B\in\mathbb Q[X]\), \(B(0)=m/g\) unité en \(\ell\), et tous les coefficients non constants de \(B\) de valuation \(\ell\)-adique au moins un. Cette dernière propriété vient de \(v_\ell(b_*/d_*)=1\). Pour \(N\) grand tous les exposants du modèle variable sont au-dessus de \(\deg B\). Dans \(B(X)+(C/d)X^{j-l}P(X)\), le terme dominant a valuation exactement un. La réciproque satisfait donc toujours au critère d'Eisenstein sur \(\mathbb Q_\ell\), ou sur \(\mathbb Q\) après avoir chassé les dénominateurs premiers à \(\ell\). Le premier exposant au-delà de \(\deg B\) repère \(j-l\). Le crible et les minorations sont inchangés.

Pour une classe \(u\) quelconque, y compris zéro, on peut prescrire \((A'_0,A'_1)\equiv (u,1)\bmod q\) sur une queue choisie par la descente sur le rang des fenêtres. La coordonnée unité garantit que le contenu de \(A'\) reste premier à \(q\). Si les modules de périodicité finale de l'orbite initiale sont bornés, il existe aussi une normalisation qui donne le plein réseau à **toute largeur et sur toute queue pour un même multiplicateur**. Cette dernière hypothèse est satisfaite au taux \(O(n^{-1/2})\). [Descente à largeur fixée](Reseau-entier-des-fenetres-a-largeur-fixee.md) · [Normalisation commune à toutes les queues](Relevement-des-periodes-et-ordonnees-rationnelles.md#le-réseau-entier-de-chaque-queue)

## Localisation dans chaque anneau sans hypothèse de vitesse

Fixons \(0<\varepsilon\le1\), \(N=\lfloor(\log_\beta H)/10\rfloor\) et \(L=\lfloor N/K\rfloor\). Formons le même plateau \(B\subset[N+1,2N]\), puis les mêmes polynômes \(P\), avec une tolérance fixe plus petite précisée ci-dessous. Pour chaque \(P\), posons \(t_P=g(C/d)\lambda P(\beta)>0\) et choisissons \(M\) maximal tel que
\[
 t_P\beta^M\le\varepsilon H/(32D).
\]
Puisque \(1/\sqrt N\ll C/d\ll1\) et \(P(\beta)\asymp\beta^L\), on a \(M=\log_\beta H-L+O(\log N)>2N+\deg P\) pour \(H\) grand. Choisissons un entier positif \(b_*\) divisible par \(D\) et premier à \(\ell\), à distance au plus \(2D\) de \((1+\varepsilon/2)H/(t_P\beta^M)\). C'est possible car \(\ell\nmid D\). On a \(b_*=O_{\beta,D,\varepsilon}(1)\) et
\[
 \left|t_Pb_*\beta^M-(1+\varepsilon/2)H\right|\le \varepsilon H/16 .
\]
Pour ce polynôme fixé, \(M\) et \(b_*\) sont **communs à tous les décalages** \(j\in B\). Remplaçons (5) par
\[
 W^{(j)}_n=A_n+\frac{C}{d}\bigl(P(S)a_{j+n}+b_*P(S)a_{M+n}\bigr).
 \tag{6}
\]
Cette formule vaut aussi avec l'ancre congruentielle \(A'\). Tous les termes de (6) qui proviennent des arrondis divisés par \(d\) sont entiers, y compris au rang \(-1\). Réduisons la tolérance sur \(\sup_{t\ge N}|P(S)r_t|\) par le facteur fixe \(1+\sup b_*\). La primitivité reste acquise. Le terme de déplacement \(t_P\beta^j\) est \(o(H)\) uniformément en \(j,P\). L'erreur au rang zéro est bornée, ce qui place toutes les hauteurs effectives \(gW^{(j)}_0\) dans l'anneau demandé.

Pour \(p\mid D\), le terme de centrage disparaît modulo \(p\), et pour \(p\le z\), \(p\nmid D\), le facteur \(C\) assure la même protection qu'auparavant. Si \(j<j'\) sont mauvais pour \(p>z\), écrivons \(X_n=(C/d)P(S)a_{j+n}\), suite entière dès zéro. En soustrayant les deux suites au **même rang** dans (6), on obtient \(S^{j'-j}X=X\bmod p\). Le terme de centrage est \(b_*S^{M-j}X\), donc il possède la même période dès zéro. Puisque \(W^{(j)}\equiv0\bmod p\), l'ancre \(A\) possède cette période dès zéro également. On retrouve exactement le majorant \(1+|B|/T_p\). L'ensemble de tous les premiers à considérer reste borné par \(O(\sqrt{\log H})=O(\sqrt N)\), ce qui laisse au moins la moitié des décalages pour chaque \(P\).

Dans le polynôme associé au multiplicateur, le terme mobile est désormais \((C/d)(X^{j-l}+b_*X^{M-l})P(X)\). Le coefficient dominant a toujours valuation un en \(\ell\). Les deux copies sont disjointes, au-dessus du support de l'ancre, car \(M>2N+\deg P\). La première copie permet de lire \(j\) puis \(P\), même si les paramètres de centrage varient avec \(P\). L'irréductibilité et l'indépendance des rapports sont conservées. Les mêmes nombres de modèles qu'en (1) et (2) sont disponibles puisque la tolérance et \(\varepsilon\) sont fixes. Pour un taux polynomial, un autre crible obtenant la localisation à partir de plusieurs coefficients libres est donné séparément. [Crible sur les coefficients](Contenu-prescrit-dans-un-anneau.md)

### Fenêtres dont la largeur relative tend vers zéro

Sous \(|r_n|\le A(n+1)^{-\alpha}\), fixons \(0<\eta<\alpha\le1/2\) et posons \(\epsilon_H=\exp(-(\log H)^\eta)\). Dans **chaque** intervalle \([H,(1+\epsilon_H)H]\) assez grand on obtient encore au moins
\[
 \exp\big(c(\log H)^{2(\alpha-\eta)}\big) \tag{7}
\]
germes du contenu prescrit. Les conditions de congruence et d'indépendance précédentes restent valides.

Gardons \(N=\lfloor(\log_\beta H)/10\rfloor\) et prenons \(L\asymp N\), \(L\le N\). Visons le milieu \(Y=(1+\epsilon_H/2)H\). Au lieu du seul monôme de centrage dans (6), choisissons un polynôme \(E\) dont les coefficients sont des multiples de \(D\) et qui satisfait \(|t_P E(\beta)-Y|\le\epsilon_H H/8\). Voici une construction uniforme. Prenons \(M\) maximal tel que \(D t_P\beta^M\le H/8\). Dans les unités \(Dt_P\), choisissons le premier chiffre \(e_0\) égal à \(\lfloor Y/(Dt_P\beta^M)\rfloor\), diminué de un si nécessaire pour que \(\ell\nmid e_0\). Il est positif et borné en fonction de \(\beta\). Le reliquat dans ces unités est compris entre zéro et \(2\beta^M\). Pour chacun des exposants \(M-1,\ldots,M-b\), retranchons le plus grand multiple entier de la puissance correspondante qui reste inférieur ou égal au reliquat. Les chiffres sont bornés par \(2\beta\) après le premier, et l'erreur finale, revenue dans les unités de hauteur, est au plus \(D t_P\beta^{M-b}\). Avec \(b=\lceil(\log H)^\eta/\log\beta\rceil\), cela convient. Ainsi
\[
 E(X)=D\sum_{i=0}^b e_i X^{M-i},\qquad \|E\|_1=O(N^\eta),\qquad
 M-b>2N+\deg P.
\]
Remplaçons \(b_*S^M\) par \(E(S)\) dans (6). À chaque collision \(j<j'\) modulo \(p\), tous les termes du centrage sont des décalages positifs de la même suite périodique \(X\) figurant dans la preuve. Le crible est donc inchangé. Le coefficient dominant \(D e_0\) est une unité en \(\ell\). Le terme de déplacement \(t_P\beta^j=O(\beta^{3N})\) est négligeable devant \(\epsilon_H H\).

Il suffit désormais de produire des modèles avec \(\sup_{t\ge N}|P(S)r_t|\le c_1 N^{-\eta}\) pour une constante assez petite, puisque le coût du centrage est \(O(N^\eta)\). Les termes fixes de \(P\) coûtent \(O(N^{-\alpha})\). Sur chaque support de taille \(k=\lfloor c_2 N^{2(\alpha-\eta)}/\log N\rfloor\), choisissons des signes indépendants. Au rang \(t\ge N\), la probabilité que leur somme dépasse en module \(c_1N^{-\eta}/(4D)\) est au plus \(2\exp(-c_3 t^{2\alpha}/(kN^{2\eta}))\). En sommant sur \([2^hN,2^{h+1}N)\), le majorant tend vers zéro après sommation en \(h\) si \(c_2\) est assez petit. Chaque support fournit donc un modèle acceptable. Comme \(2(\alpha-\eta)<1\), on a \(\log\binom Lk\gg N^{2(\alpha-\eta)}\), d'où (7).

À \(\eta=\alpha\), on peut garder \(k\) fixé, utiliser seulement des coefficients positifs et prendre \(b=\lfloor c_k N^\alpha\rfloor\). Le coût \(O_k(N^{-\alpha})\) du modèle multiplié par le coût \(O(b+1)\) du centrage respecte la marge pour \(c_k>0\) assez petit. Pour chaque \(k\) on obtient donc \(\gg_k(\log H)^k\) germes dans chaque fenêtre de largeur relative \(\exp(-c'_k(\log H)^\alpha)\) pour une constante \(c'_k>0\) assez petite.

## Un critère dans les deux sens pour une suite candidate

Notons \(\mathcal P_g(\beta)\) l'ensemble des hauteurs **normalisées** \(w_0/g\) des germes primitifs de rapport \(\beta\) et de contenu exactement \(g\). Soit \(a_n\) une suite d'entiers positifs tendant vers l'infini, avec \(a_{n+1}-\beta a_n=O(1)\). Pour \(\beta>2\) transcendante, les deux propriétés suivantes sont équivalentes.

1. Il existe \(\lambda>0\) tel que \(a_n-\lambda\beta^n\to0\).
2. Pour chaque \(j\ge1\), on a \(2a_n\in\mathcal P_{2^j}(\beta)-\mathcal P_{2^j}(\beta)\) pour **tout** \(n\) assez grand en fonction de \(j\).

La première propriété donne la seconde par la construction simultanée de deux germes primitifs de même contenu. Pour une progression à deux termes, le facteur protégeant les petits premiers est \(2\). Les translations qui réalisent l'écart \(2a_n\) peuvent dépendre de \(n\) et de \(j\). [Crible simultané, cas de deux hauteurs](Progressions-primitives-de-contenu-fixe.md)

Réciproquement, pour chaque \(n\) tardif on peut choisir un contenu \(g_n\) réalisant l'écart, avec \(g_n\to\infty\). Écrivons \(h_n=2a_n\), \(T(t)=\lfloor\beta t+1/2\rfloor\). Les deux germes divisés par \(g_n\) ont à chaque rang un défaut de premier ordre de module \(<1/(2g_n)\). En soustrayant leurs deux premiers pas et en utilisant l'arrondi unique, on obtient
\[
 |T(h_n)-\beta h_n|<1/g_n,\qquad
 |T^2(h_n)-\beta T(h_n)|<1/g_n .
\]
Par suite, l'entier borné \(D_n=h_{n+1}-T(h_n)\) vérifie \(\|\beta D_n\|_{\mathbb Z}\le 1/g_{n+1}+1/g_n\), en comparant avec l'entier \(T(h_{n+1})-T^2(h_n)\). Puisque \(\beta\) est irrationnelle et que \(D_n\) prend un nombre fini de valeurs, \(D_n=0\) à partir d'un certain rang. Il en résulte \(a_{n+1}-\beta a_n\to0\). La série des défauts divisés par \(\beta^{n+1}\) donne par télescopage \(\lambda=\lim a_n/\beta^n\), puis \(a_n-\lambda\beta^n\to0\). La croissance de \(a_n\) impose \(\lambda>0\).

**Application au rapport encore inconnu de \(E(7,15)\).** L'équivalence reste vraie pour sa suite \(a_n=u_n\) et son rapport exact \(\beta\in(2,3)\), sans supposer la transcendance. En effet, si la première propriété vaut, une base algébrique serait de Pisot par le théorème publié de Pisot–Vijayaraghavan, cas exclu par Boyd pour ce germe. On peut donc appliquer la première implication en base transcendante. Dans l'autre sens, le germe vérifie \(|u_{n+1}-\beta u_n|<1/2\). Cela donne \(|D_n|\le1+o(1)\), donc finalement \(D_n\in\{0,1,-1\}\). Même si \(\beta\) était rationnelle, son appartenance à \((2,3)\) exclut \(\pm1\) dans le test précédent. Ce critère vise le multiplicateur canonique du germe lui-même. [Boyd, *Pisot and Salem numbers in intervals of the real line*, §7, p. 1258](https://doi.org/10.1090/S0025-5718-1978-0491587-8) · [Premier défaut et encadrement du rapport](Germes-de-meme-rapport.md) · [Théorème de Pisot–Vijayaraghavan](https://doi.org/10.4153/CMB-2006-010-9)

Pour un germe de Boyd de rapport \(\beta>2\), la propagation des différences réduit encore le critère orbital précédent à **un seul rang pour chacun de niveaux arbitrairement grands**. Au rapport exact de \(E(7,15)\), le calcul a exclu toutes les différences \(2u_n\) pour \(0\le n<65536\), déjà au niveau \(g=2\). [Preuve et certificat](Ecarts-doubles-aux-grands-rangs.md)

## Conséquence pour la série signée

Supposons de plus \((r_{n+2}-r_n)_n\in\ell^3\). On peut appliquer toute la construction en prenant comme suite source \(a'_n=a_{n+2}-a_n\), positive sur la queue et de multiplicateur \((\beta^2-1)\lambda\). Les germes \(w_n=\mu\beta^n-e_n\) ainsi obtenus ont une erreur \(e_n=h_{n+2}-h_n\), où \(h\) est une combinaison linéaire rationnelle fixe de décalages de \(r\) pour le germe considéré. Ainsi \(h_n\to0\) et \(e\in\ell^3\). Pour les deux signes \(\chi\), la série à \(x=\chi\beta,\ y=2\pi\mu\) converge. En effet, ses termes sont \(\chi^n\sin(2\pi e_n)\), la partie linéaire télescope au pas deux et le reste est absolument sommable. Lorsque \(g\) est **pair**, tous les \(w_n\) sont pairs, et la même preuve fonctionne à l'ordonnée **\(y=\pi\mu\) du germe lui-même**. La convergence est conditionnelle, car la sommabilité des carrés de \(e_n\) contredirait le théorème quadratique de Pisot. La construction donne de nouveaux multiplicateurs \(\mu\), et la convergence à l'ordonnée initiale \(\pi\lambda\) reste ouverte. [Télescopage et estimation compilés](Pisot.lean#L2818) · [Critère quadratique de Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)
