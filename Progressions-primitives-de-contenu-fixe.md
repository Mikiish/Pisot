# Progressions de hauteurs de germes primitifs à contenu fixé

Soient \(\beta>2\) transcendante, \(\lambda>0\) et des entiers \(a_n=\lambda\beta^n-r_n\) tels que \(r_n\to0\). Un germe de Boyd est une suite entière positive qui satisfait \(u_{n+2}=R(u_{n+1}^2/u_n)\) pour \(n\ge0\), où \(R(x)=\lfloor x+1/2\rfloor\). Il est primitif si aucun entier positif ne précède sa paire initiale. À contenu \(g=\gcd_{n\ge0}u_n\) fixé, appelons \(u_0/g\) sa hauteur normalisée.

**Théorème sur papier.** Fixons \(g,q\ge1\) et \(k\ge1\), et posons
\[
 B_0=q\prod_{p\le k+1}p,\qquad h_t=B_0a_t,
\]
le produit portant sur les premiers. Pour chaque \(t\) assez grand, il existe une infinité de progressions de raison \(h_t\) et de longueur \(k+1\) dans l'ensemble des hauteurs normalisées de germes primitifs de rapport \(\beta\) et de contenu exact \(g\). Les progressions se réalisent simultanément à chaque rang. Pour chaque occurrence, les \(k+1\) germes \((u^{(i)})_{0\le i\le k}\) satisfont
\[
 \frac{u^{(i)}_n}{g}=\frac{u^{(0)}_n}{g}+i h_{t+n}
 \qquad(n\ge0).
\]
Ainsi une même raison \(h_t\), divisible par \(q\), réapparaît à des hauteurs arbitrairement grandes. Chaque germe vérifie \(u^{(i)}_n=\mu_i\beta^n+o(1)\), et les \(\mu_i\) forment aussi une progression, de raison \(gB_0\lambda\beta^t\). Cette preuve utilise le crible de contenu exact et la borne de hauteur pour les germes non récurrents. [Crible pour un contenu prescrit](Crible-pour-un-contenu-prescrit.md) · [Borne de hauteur, formule (2a)](Divisibilite-des-combinaisons-d-arrondis.md#hauteur-des-germes-ayant-un-grand-diviseur-commun)

## Conserver simultanément la primitivité

Écrivons \(S\) pour le décalage et \(J=(S-\beta)^2\). Le crible pour un contenu prescrit fournit une ancre entière \(A^*\), définie dès \(n=-1\), de contenu \(1\) à partir de zéro, de multiplicateur canonique \(\nu_*>0\) et de reste \(o(1)\). On choisit une de ses réalisations en ajoutant à l'ancre initiale un décalage unitaire dont le reste est assez petit pour préserver les marges linéaires strictes
\[
 \sup_{n\ge0}|g(JA^*)_n|<1/2,\qquad
 1/2<|g(JA^*)_{-1}|<1 .
\]
Cette étape utilise le crible avec le polynôme \(P=1\), pour lequel l'erreur de la perturbation tend uniformément vers zéro. [Marges de primitivité et crible unitaire](Crible-pour-un-contenu-prescrit.md#conserver-léchec-du-prédécesseur)

Pour \(0\le i\le k\), posons \(A_i=A^*+iB_0S^ta\). Puisque \(Ja\to0\), pour tous les \(t\) assez grands les \(A_i\) vérifient les mêmes inégalités avec une marge commune strictement positive. Ils sont positifs et s'écrivent \((A_i)_n=\nu_i\beta^n+o(1)\) avec \(\nu_i=\nu_*+iB_0\lambda\beta^t>0\). Fixons désormais un tel \(t\). Soit \(D\) le produit des premiers qui divisent le contenu de l'une de ces \(k+1\) ancres, avec \(D=1\) si le produit est vide. Tout premier \(p\le k+1\) divise \(B_0\), donc \(A_i\equiv A^*\pmod p\) terme à terme. Le contenu \(1\) de \(A^*\) implique que tous les premiers divisant \(D\) sont strictement supérieurs à \(k+1\).

Pour \(j\) assez grand, notons \(d_j=\gcd_{n\ge j}a_n\). Les queues de \(a\) sont des germes de Boyd non récurrents, avec hauteur \(a_j=O(\beta^j)\). La borne de hauteur donne \(d_j=O(\sqrt j)\). Comme \(d_j\mid d_{j+1}\), toute hausse stricte multiplie la valeur par au moins deux. Il existe donc dans \([N+1,2N]\) un intervalle entier \(B\) de longueur \(\gg N/\log N\) tel que \(d_{j-1}=d_j=d\) pour tout \(j\in B\). En particulier
\[
 b^{(j)}_n=\frac{a_{j+n}}{d}\quad(n\ge-1)
\]
est entier depuis \(n=-1\), et son contenu à partir de zéro vaut \(1\).

Pour chaque \(i,p\), notons \(T_{i,p}\) la période minimale de \(A_i\bmod p\) dès zéro, avec valeur \(+\infty\) en l'absence de période. On a
\[
 \sum_p\frac1{T_{i,p}}<\infty .
\]
En effet, en largeur \(s=\lfloor p^{3/2}\rfloor\), la non-récurrence de \(A_i\) donne un déterminant entier non nul des premières fenêtres indépendantes. La première fenêtre a norme \(O(\beta^s)\). La distance d'une autre fenêtre retenue à l'espace des fenêtres antérieures est \(O(\sqrt{s})\), en soustrayant \(\beta\) fois son prédécesseur immédiat. Celui-ci est dans l'espace antérieur par le choix des premières fenêtres indépendantes, et les défauts de premier ordre sont bornés. Ainsi \(|\det|\le C\beta^s(C'\sqrt{s})^{s-1}\). Si \(T_{i,p}<s\), la période autorise à soustraire, en ordre décroissant, la colonne d'indice \(h-T_{i,p}\) de celle d'indice \(h\) pour \(T_{i,p}\le h<s\). Cela donne \(p^{s-T_{i,p}}\mid\det\), puis \(T_{i,p}\ge(1/4-o(1))s\). Le cas \(T_{i,p}\ge s\) satisfait déjà cette borne. [Déterminant des premières fenêtres indépendantes](Crible-pour-un-contenu-prescrit.md#le-crible-sur-un-décalage)

## Crible simultané sur la translation

Choisissons \(z\) assez grand, au moins égal aux premiers divisant \(D\), pour que
\[
 D\sum_{i=0}^k\sum_{p>z}T_{i,p}^{-1}<1/4.
\]
Posons \(C_0=\prod_{p\le z,\ p\nmid D}p\). Pour chaque \(j\in B\), nous cherchons des suites
\[
 W^{(i,j)}=A_i+C_0c_j b^{(j)},\qquad 0\le i\le k,
 \qquad 1\le c_j\le D.
\]

Pour \(p\mid D\) et \(i\) fixé, il existe au plus une valeur de \(c_j\bmod p\) telle que \(W^{(i,j)}\) soit identiquement nulle modulo \(p\) à partir de zéro. En effet, \(p\nmid C_0\) et \(b^{(j)}\) a au moins un terme non nul modulo \(p\). Il y a donc au plus \(k+1<p\) résidus interdits. Le théorème chinois fournit un choix commun \(c_j\in[1,D]\), ou \(c_j=1\) si \(D=1\). Pour \(p\le z\) hors \(D\), le terme ajouté est nul modulo \(p\) et \(A_i\bmod p\) a au moins un terme non nul. Aucun de ces petits premiers ne divise le contenu d'un des \(W^{(i,j)}\).

Les \(gW^{(i,j)}\) sont primitifs pour \(N\) assez grand, indépendamment de l'issue du crible aux grands premiers. Le terme ajouté a un reste d'amplitude au plus \(C_0D\sup_{n\ge N}|r_n|\), qui tend vers zéro uniformément sur \(B\) et sur \(c_j\). Son multiplicateur canonique vaut \(C_0c_j\lambda\beta^j/d\), qui tend uniformément vers \(+\infty\). Ainsi, pour \(u=gW^{(i,j)}\), la perturbation de \(J(gA_i)\) tend uniformément vers zéro dès \(n=-1\). Le défaut de premier ordre \(u_{n+1}-\beta u_n\) reste uniformément borné, tandis que \(\inf_{n\ge-1}u_n\to+\infty\). Dans l'identité
\[
 I_n(u)=u_{n+2}-u_{n+1}^2/u_n
       =(Ju)_n-\frac{(u_{n+1}-\beta u_n)^2}{u_n},
\]
le dernier terme tend donc uniformément vers zéro. Les marges des \(A_i\) imposent \(\sup_{n\ge0}|I_n(u)|<1/2\) et \(1/2<|I_{-1}(u)|<1\). Le prédécesseur proposé \(u_{-1}\) échoue. Il est à distance \(u_{-1}|I_{-1}(u)|/u_1<1/4\) de \(u_0^2/u_1\) pour \(N\) grand, car \(u_1/u_{-1}\to\beta^2>4\). Tout vrai prédécesseur \(p'\) serait à distance \(<1/8\) de ce même centre, par l'intervalle exact des prédécesseurs et les quotients strictement supérieurs à deux du germe prolongé. Il coïnciderait donc avec \(u_{-1}\). Cela prouve la primitivité. [Intervalle des prédécesseurs et exclusion](Crible-pour-un-contenu-prescrit.md#conserver-léchec-du-prédécesseur)

Considérons maintenant \(p>z\), une ancre \(A_i\) et une valeur \(c\in[1,D]\). Si \(j<j'\) ont tous deux \(c_j=c_{j'}=c\) et sont tous deux mauvais pour cette ancre modulo \(p\), alors
\[
 W^{(i,j')}-S^{j'-j}W^{(i,j)}=A_i-S^{j'-j}A_i
\]
est identiquement nulle modulo \(p\) dès zéro. Les indices mauvais pour cette valeur de \(c\) sont donc congrus modulo \(T_{i,p}\), ou réduits à un seul indice si \(T_{i,p}=\infty\). La division euclidienne des périodes est valable dès zéro. Le nombre d'indices mauvais est ainsi au plus \(1+|B|/T_{i,p}\).

Chacun des germes \(gW^{(i,j)}\) a hauteur \(\exp(O(N))\) et est non récurrent, car son rapport est transcendant. La borne de hauteur implique que tout premier qui divise le contenu d'un \(W^{(i,j)}\) est \(O(\sqrt N)\), avec constante uniforme sur \(i,j,c_j\). En sommant les majorations sur \(i,c,p\), on écarte moins de
\[
 |B|/4+O\bigl(D(k+1)\sqrt N\bigr)
\]
indices. Il reste au moins \(|B|/2\) bons indices pour \(N\) assez grand. Pour chacun, tous les \(W^{(i,j)}\) ont contenu un et tous les \(gW^{(i,j)}\) sont donc primitifs de contenu exact \(g\).

La translation \(C_0c_j a_j/d\) est commune à la famille. Elle tend uniformément vers \(+\infty\) sur les plateaux retenus. Les différences de deux \(W^{(i,j)}\) successifs en \(i\) sont exactement \(B_0S^ta\), ce qui donne les progressions annoncées aux hauteurs et à tous les rangs. Les queues des germes restent des suites de Boyd. L'identité des différences porte sur leurs termes, y compris si un décalage change le contenu d'une queue.

On peut aussi prescrire une même classe inversible \(u\bmod q\) aux hauteurs normalisées. Il suffit de choisir \(A^*_0\equiv u\bmod q\) dans le crible pour un contenu prescrit, en gardant les marges, puis de prendre \(C_0\) multiple de \(q\). Aucun premier divisant \(q\) ne divise \(D\), puisque \(A_i\equiv A^*\) à ces premiers. Le crible s'applique avec ce nouveau coefficient fixe. [Prescription d'une classe de hauteur](Crible-pour-un-contenu-prescrit.md#prescrire-une-congruence-de-la-hauteur-normalisée)

## Une boîte additive infinie à origine fixe

**Théorème sur papier.** Fixons \(g,q\ge1\) et des entiers \(K_i\ge1\) arbitraires. Prenons une ancre \(A^*\) comme ci-dessus, avec \(gA^*\) déjà primitif de contenu exact \(g\). Il existe des indices strictement croissants \(j_i\) et des entiers positifs \(C_i,d_i\) tels qu'en posant
\[
 b^{(i)}_n=\frac{C_i}{d_i}a_{j_i+n}\quad(n\ge-1),\qquad h_i=b^{(i)}_0,
\]
toute suite
\[
 g\left(A^*+\sum_i c_i b^{(i)}\right),\qquad
 c_i\in\{0,\ldots,K_i\},\qquad c_i=0\text{ sauf pour un nombre fini de }i,
\tag{6}
\]
est un germe primitif de rapport \(\beta\) et de contenu exact \(g\). On peut imposer \(q\mid C_i\), et même \(q\,i!\mid C_i\). Les hauteurs normalisées forment la boîte de sommes finies \(A^*_0+\sum_i c_i h_i\), avec des représentations distinctes. Les multiplicateurs canoniques forment une boîte analogue d'origine \(g\nu_*\), dont les directions \(g(C_i/d_i)\lambda\beta^{j_i}\) sont linéairement indépendantes sur \(\mathbb Q\).

Choisissons \(\varepsilon>0\) tel que \(g(1+\beta)^2\varepsilon\) soit inférieur à la moitié des marges linéaires de \(g A^*\). Nous imposerons, en écrivant \(\gamma_i=(C_i/d_i)\lambda\beta^{j_i}\),
\[
 K_i\sup_{n\ge-1}|b^{(i)}_n-\gamma_i\beta^n|\le\varepsilon 2^{-i}.
\tag{7}
\]
Toute somme finie \(W=A^*+\sum_i c_i b^{(i)}\) a donc un reste uniformément borné par \(\sup_{n\ge-1}|A^*_n-\nu_*\beta^n|+\varepsilon\), et \(J(gW)\) garde les marges requises aux rangs \(n\ge0\) et \(n=-1\). Son défaut de premier ordre est uniformément borné. En imposant à chaque \(\gamma_i\) un même seuil inférieur assez grand, toute somme non vide a une amplitude assez grande pour que le terme correctif dans \(I_n(gW)\) soit uniformément petit et \(W_1/W_{-1}>4\). L'argument d'exclusion ci-dessus rend alors \(gW\) primitif. La somme vide correspond au germe primitif de départ.

Supposons \(b^{(1)},\ldots,b^{(i-1)}\) choisis. Soit \(\mathcal A_i\) la famille finie des anciennes ancres \(A_v=A^*+\sum_{r<i}c_r b^{(r)}\). Par récurrence, elles sont toutes de contenu \(1\), et leurs germes \(gA_v\) sont primitifs. Notons \(T_{v,p}\) la période de \(A_v\bmod p\) dès zéro, avec la convention \(+\infty\) ci-dessus. La borne déterminantielle donne \(\sum_p1/T_{v,p}<\infty\) pour chaque ancre. Fixons d'abord \(z\) de sorte que
\[
 K_i\sum_{A_v\in\mathcal A_i}\sum_{p>z}1/T_{v,p}<1/4,
\]
puis prenons \(C_i\) multiple de \(q\,i!\) et de tous les premiers au plus \(z\). Pour \(N\) grand, considérons un plateau \(B\subset[N+1,2N]\) où \(d_{j-1}=d_j=d\), de longueur \(\gg N/\log N\). Les suites à construire, pour \(j\in B\), sont
\[
 W^{(v,b,j)}=A_v+b\frac{C_i}{d}S^j a,\qquad 1\le b\le K_i.
\]
Le choix de \(C_i\) précède celui de \(N\). Ainsi le reste de chaque direction candidate est majoré par \(C_i\sup_{n\ge N}|r_n|\), et son amplitude \((C_i/d)\lambda\beta^j\) tend uniformément vers l'infini sur \(B\). On peut donc assurer (7), le seuil d'amplitude et \(j>j_{i-1}\) pour tous les candidats. Leur primitivité après multiplication par \(g\) suit déjà des marges.

Tout premier \(p\le z\) est exclu des contenus des suites candidates puisque \(b(C_i/d)S^j a\equiv0\bmod p\) et chaque \(A_v\) a contenu \(1\). Pour \(p>z\), deux indices mauvais \(j<j'\) pour une même paire \((v,b)\) donnent
\[
 W^{(v,b,j')}-S^{j'-j}W^{(v,b,j)}=A_v-S^{j'-j}A_v\equiv0\bmod p
\]
dès zéro. Il y a donc au plus \(1+|B|/T_{v,p}\) indices mauvais pour cette paire. Les \(gW^{(v,b,j)}\) sont non récurrents et ont hauteur \(\exp(O_i(N))\), uniformément sur \(B\). La borne de hauteur limite les premiers à cribler à \(O_i(\sqrt N)\). On retire au total au plus
\[
 |B|/4+O_i\bigl(K_i|\mathcal A_i|\sqrt N\bigr)
\]
indices. Comme \(|B|\gg N/\log N\), il reste un bon \(j_i\) pour toutes les paires \((v,b)\), et on pose \(d_i=d\). Tous les nouveaux \(W^{(v,b,j_i)}\) ont contenu un. Le cas \(b=0\) conserve les anciennes ancres. Cela achève la récurrence.

La liberté de faire croître \(N\) permet en outre d'imposer \(\gamma_i>\sum_{r<i}K_r\gamma_r+2\varepsilon\) à chaque étape. Par (7), \(b^{(i)}_n>\sum_{r<i}K_r b^{(r)}_n\) pour tout \(n\ge0\). Le plus grand indice dont les coefficients diffèrent distingue donc deux sommes de (6) à chaque rang. Enfin, toute relation rationnelle entre les directions canoniques, après division par \(g\lambda\), donnerait un polynôme rationnel non nul en \(\beta\), puisque les \(j_i\) sont distincts. La boîte porte sur les sommes à support fini. [Crible déterminantiel et borne de hauteur](Crible-pour-un-contenu-prescrit.md#le-crible-sur-un-décalage)

## Boîtes finies et conséquence pour la non-existence

La preuve traite aussi toute boîte finie d'indices \((i_1,\ldots,i_s)\in\prod_{\nu=1}^s[0,k_\nu]\). On remplace \(k+1\) par \(K=\prod_\nu(k_\nu+1)\), prend \(B_0=q\prod_{p\le K}p\), et remplace \(iB_0S^ta\) par \(B_0\sum_\nu i_\nu S^{t_\nu}a\) pour des \(t_\nu\) assez grands. Le choix du coefficient de translation exclut au plus \(K\) résidus à chaque premier divisant \(D\). Les cribles locaux et le comptage des grandes périodes s'appliquent alors aux \(K\) ancres. On peut exclure toute coïncidence aux hauteurs et aux rangs suivants en choisissant les \(t_\nu\) successivement assez espacés. Il suffit que chaque pas \(B_0 a_{t_\nu+n}\) domine uniformément en \(n\ge0\) la somme des pas précédents pondérés par leurs \(k_\nu\). Cela découle de \(a_m\sim\lambda\beta^m\) en séparant les puissances \(\beta^{t_\nu}\).

Pour exclure les orbites homoclines transcendantes, il suffirait donc de prouver, à chaque rapport transcendant \(\beta>2\), qu'il existe un contenu \(g\), une longueur fixée et un module \(q\ge1\) pour lesquels toute raison positive multiple de \(q\) ne donne qu'un nombre fini de progressions de cette longueur parmi les hauteurs normalisées des germes primitifs. On peut même se restreindre à une classe inversible fixée modulo \(q\). Dans le cas de longueur deux, l'obstruction consiste à borner le nombre de représentations de chaque différence positive prescrite. La preuve ci-dessus exhibe, sous l'hypothèse homocline, des raisons explicitement repérées par les \(a_t\) et répétées à des hauteurs arbitraires. Il suffirait également d'exclure une famille de sommes finies de pas positifs, translatée par une même hauteur, comme dans (6) avec \(K_i=1\) pour tout \(i\). En prenant \(K_i\to\infty\), on obtient aussi des progressions de longueurs non bornées issues de cette même hauteur. Pour une base transcendante initiale \(1<\theta\le2\), on applique l'obstruction à une puissance \(\beta=\theta^s>2\) et à l'orbite décimée.

Dans le problème de la série signée, l'ordonnée initiale \(y\) donne le multiplicateur \(\lambda=|y|/\pi\) à la base \(|x|\) lorsque le terme général tend vers zéro et \(y\ne0\). Les nouveaux multiplicateurs \(\mu_i\) donnent des ordonnées \(\pi\mu_i\) avec terme général tendant vers zéro aux deux abscisses \(x=\beta\) et \(x=-\beta\). La convergence de la série signée à l'ordonnée initiale, pour chacun des deux signes de \(x\), est une question distincte. Si l'obstruction excluait toutes les orbites transcendantes, la classification publiée des bases algébriques donnerait \(D=D_{\rm abs}\). [Critères de convergence à l'ordonnée initiale](Recherche.md) · [Classification algébrique](https://doi.org/10.4153/CMB-2006-010-9)
