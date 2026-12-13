# Indice entier des lignes d'arrondis sur une queue

Soient \(\theta>1,\ \lambda\ne0,\ a_n\in\mathbb Z\), \(r_n=\lambda\theta^n-a_n\) et \(R_M=\sup_{n\ge M}|r_n|<\infty\). Fixons une largeur \(d\), un pas \(s\) et un départ \(M\), avec \(d,s\ge1\). Posons
\[
 W_n=(a_{M+sn},\ldots,a_{M+sn+d-1})\in\mathbb Z^d,\qquad
 L_M=\sum_{n\ge0}\mathbb Z W_n .
\]
Toutes les estimations de cette note sont des déductions sur papier. La seule bornitude des erreurs suffit pour les bornes de rang rationnel lorsque \(\theta\) est transcendante. La conclusion « base de Pisot » utilise en plus \(r_n\to0\).

## Un petit déterminant sans borne sur la position de sa dernière ligne

Pour une base transcendante et \(d,s\) fixés, un argument sur le réseau dual donne aussi \([\mathbb Z^d:L_M]\ll((M+1)R_M^2)^{d/2}\). On obtient une minoration du déterminant de \(d\) vraies fenêtres de restes avec cet indice au numérateur. [Preuve par le réseau dual](Reseau-entier-des-fenetres-a-largeur-fixee.md#un-test-directement-sur-les-entiers-de-départ)

Supposons \(1,\theta,\ldots,\theta^{d-1}\) indépendants sur \(\mathbb Q\). Alors \(L_M\) est de rang \(d\). Un vecteur entier orthogonal à toutes les lignes donnerait un polynôme \(P\) de degré \(<d\) avec \(\lambda P(\theta)=0\), en divisant par \(\theta^{M+sn}\) et en passant à la limite. Pour \(M\) assez grand, \(W_0\ne0\). Il existe un mineur entier non nul \(\Delta\) de ces lignes tel que
\[
 [\mathbb Z^d:L_M]\le |\Delta|
 \le \|W_0\|_2 \bigl(\sqrt d\,(1+\theta^s)R_M\bigr)^{d-1}. \tag{1}
\]
Partons de \(W_0\) et choisissons ensuite, jusqu'au rang \(d\), la première ligne qui sort de l'espace vectoriel déjà atteint. Si cette ligne est \(W_n\), son prédécesseur \(W_{n-1}\) est dans cet espace. Sa distance à l'espace est majorée par \(\|W_n-\theta^sW_{n-1}\|_2\), qui vérifie la borne dans (1) par annulation de la partie géométrique. Le produit des distances successives est le volume du parallélépipède des lignes choisies. L'indice du réseau formé par celles-ci vaut \(|\Delta|\), d'où (1). L'argument s'applique aussi à un préfixe fini dès que ses lignes atteignent le rang \(d\), avec le supremum pris sur les erreurs qui y interviennent.

Pour un premier \(p\), notons \(\rho_{p,j}(M)\) le nombre minimal de générateurs du module engendré par les lignes modulo \(p^j\), sur \(\mathbb Z/p^j\mathbb Z\). Si les facteurs invariants de \(L_M\subset\mathbb Z^d\) sont \(s_1,\ldots,s_d\), alors \(\rho_{p,j}(M)=\#\{i:v_p(s_i)<j\}\). En particulier
\[
 \sum_p(\log p)\sum_{j\ge1}(d-\rho_{p,j}(M))=\log[\mathbb Z^d:L_M].
\]
Le même nombre minimal de générateurs s'obtient avec les colonnes au lieu des lignes. En effet, sur l'anneau fini, on peut sélectionner un nombre fini de lignes engendrant toutes les autres. La restriction des colonnes à ces lignes conserve toutes leurs relations et la forme de Smith de la matrice finie donne la même liste de facteurs pour sa transposée.

**Test sur des queues mobiles.** Fixons \(d\ge2,\ s\ge1,\ p\) premier et \(0\le r<d\). Supposons \(r_n\to0\). S'il existe \(j_k\to\infty\) et des départs \(M_k\) tels que
\[
 \rho_{p,j_k}(M_k)\le r,\qquad
 M_k\log\theta\le (d-r)j_k\log p+O(1),
\]
alors \(\theta\) est algébrique de degré \(<d\), et de Pisot. En effet, sous l'indépendance rationnelle, \(p^{j_k(d-r)}\) divise l'indice, tandis que \(\|W_0\|_2\le C_{d,\theta,\lambda}\theta^{M_k}\). Pour \(M_k\to\infty\), le facteur \(R_{M_k}^{d-1}\) contredit (1). Si un même départ revient infiniment souvent, son réseau de rang plein aurait un indice fini divisible par des puissances non bornées de \(p\). En largeur un l'égalité de pente est réalisable, par exemple pour \(\theta=p,\ M_k=j_k,\ s=1\). [Classification aux bases algébriques, Kwapisz](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

La pente ne peut être agrandie par un facteur absolu, même en largeur deux. Pour \(p\) impair et \(h\ge1\), prenons \(Q=p^h\) et \(\theta,\beta\) les racines de \(X^2-(Q+2)X+Q\), avec \(0<\beta<1<\theta\). Le discriminant \(Q^2+4\) est strictement entre \(Q^2\) et \((Q+1)^2\). Les traces \(\theta^n+\beta^n\) sont les arrondis de \(\theta^n\) sur une queue. Modulo \(p\), les deux racines \(0,2\) sont simples. Par Hensel, en \(\mathbb Z_p\) l'une est une unité et l'autre a valuation \(h\). À partir de \(M=\lceil j/h\rceil\) les traces coïncident modulo \(p^j\) avec les puissances de la racine unité, et les lignes engendrent un module cyclique. Pourtant le degré est deux et \(\log\theta/\log Q\to1\) lorsque \(h\to\infty\) à \(p\) fixé.

## Nombre de générateurs du noyau de décimation

Pour \(k\ge2\), le \(k\)-noyau de \(a\) est la famille des suites \((a_{k^e n+i})_{n\ge0}\), \(e\ge0,\ 0\le i<k^e\). Notons \(g_j\) le nombre minimal de générateurs du module engendré par ces suites modulo \(p^j\), et \(+\infty\) s'il n'est pas de type fini. Le premier \(p\) et la base de décimation \(k\) peuvent être distincts.

Si \(\theta\) est transcendante et les erreurs sont bornées, alors
\[
 \liminf_{j\to\infty}\frac{g_j}{j}\ \ge\
 \frac{k}{(k+1)^2}\,\frac{\log p}{\log\theta}. \tag{2}
\]
Pour \(d=s=k^e\), les \(d\) colonnes de départ zéro appartiennent au noyau. On peut écarter un nombre fixe de premières lignes si nécessaire pour commencer par un vecteur non nul. Plus simplement, pour \(d\) grand la première ligne contient déjà un terme non nul. La forme de Smith ou un relèvement de générateurs donne \(p^{j(d-g_j)}\mid\Delta\) lorsque \(g_j<d\) : après restriction aux lignes du mineur, les colonnes appartiennent à un module engendré par \(g_j\) vecteurs. Par multilinéarité, un déterminant de \(d\) relèvements de ces colonnes contient au moins \(d-g_j\) facteurs \(p^j\). Ainsi, dans tous les cas de rang fini,
\[
 j(d-g_j)\log p\le\log|\Delta|
 \le d^2\log\theta+O_{\lambda,\theta,\sup |r|}(d\log(2d)).
\]
Posons \(L=j\log p/\log\theta\) et prenons les puissances \(d,kd\) qui encadrent \(L/2\). La dernière borne donne \(g_j/L\ge\max(x(1-x),kx(1-kx))-o(1)\), \(x=d/L\in[1/(2k),1/2]\). Ces deux expressions se croisent en \(x=1/(k+1)\), la première croît et la seconde décroît sur cet intervalle. Leur maximum vaut au moins \(k/(k+1)^2\). C'est (2). Le même calcul donne une limite supérieure de \(g_j/j\) au moins égale à \((\log p)/(4\log\theta)\) en choisissant \(j\) tel que \(L\sim2k^e\).

Avec \(k=p\), la croissance est au contraire \(O(\sqrt j)\) sur une orbite de Pisot admissible. Ainsi, pour les orbites avec \(r_n\to0\), la seule condition \(\liminf g_j/j=0\) pour un premier \(p\) caractérise les bases de Pisot. La note suivante démontre la borne supérieure et examine les différents comportements en base algébrique. [Cas des bases de Pisot](Noyau-p-adique-des-arrondis.md)

## Tous les décalages au lieu des décimations

Soit \(h_j\) le nombre minimal de générateurs du module des suites \((a_{n+i})_{n\ge0}\) modulo \(p^j\), pour tous \(i\ge0\), avec la même convention \(+\infty\). Si \(\theta\) est transcendante et \(r_n\to0\),
\[
 \lim_{j\to\infty}\frac{j h_j}{p^{2j}}=+\infty .
\]
En effet, fixons \(K>0\). Prenons \(M\) assez grand pour que \(\theta(1+\theta)\sqrt K R_M<e^{-2}\) et \(a_M\ne0\). Appliquons (1) avec le pas \(s=1\) et la largeur \(d=\lfloor K p^{2j}\rfloor\). La première ligne a norme \(O_{\theta,\lambda,M}(\theta^d)\). Ainsi \(j(d-h_j)\log p\le\log|\Delta|\le(d-1)j\log p-d+O_{\theta,\lambda,M}(1)\) pour \(j\) grand, en utilisant la marge dans le choix de \(M\). Après division, \(\liminf jh_j/p^{2j}\ge K/\log p\). Le nombre \(K\) est arbitraire. Pour une base de Pisot et des restes tendant vers zéro, la récurrence entière finale donne au contraire une borne indépendante de \(j\), en tenant compte du préfixe fini. Ce test se lit à des précisions sporadiques, et admet un nombre quelconque de périodes ou d'états dans les autres précisions. [Critères antérieurs par les périodes](Periodes-modulaires.md)

## Modules maximaux de récurrence sur un mot fini

Supposons \(\theta>1\) transcendant, \(\lambda\ne0\), \(a_n\in\mathbb Z\) et \(r_n=\lambda\theta^n-a_n\to0\). Pour chaque \(k\ge2\), considérons les fenêtres \(W_n=(a_n,\ldots,a_{n+k-1})\) et posons
\[
 N_k=\min\{N\ge k:\operatorname{rang}_{\mathbb Q}(W_k,\ldots,W_N)=k\}.
\]
Ce minimum existe. Une relation rationnelle commune à toutes les fenêtres de la queue donnerait, après division par \(\lambda\theta^n\) et passage à la limite, un polynôme rationnel non nul annulant \(\theta\). Le mot utilisé pour cette largeur est donc fini et se termine au rang \(N_k+k-1\).

Pour \(0\le i<k\), notons \(Q_{i,k}\) le plus grand entier \(m\ge1\) pour lequel il existe un polynôme **unitaire** \(P\in\mathbb Z[X]\) de degré \(i\) tel que
\[
 (P(S)a)_n\equiv0\pmod m\quad\text{pour tout } k\le n\le N_k.
\]
Au degré zéro, \(P=1\), donc \(Q_{0,k}=\gcd_{k\le n\le N_k}|a_n|\). Pour voir l'existence du maximum à tout degré, notons \(C_t=(a_{n+t})_{k\le n\le N_k}\) les colonnes du tableau. Les \(i+1\) premières colonnes sont indépendantes sur \(\mathbb Q\). Tout module admissible divise un même mineur non nul de ces colonnes, puisqu'on peut ajouter à \(C_i\) une combinaison entière de ses devancières pour obtenir une colonne nulle modulo \(m\). L'ensemble des modules contient \(1\), est stable par diviseurs et par ppcm. Pour le ppcm de deux modules, à chaque premier on retient les coefficients d'une relation valable pour l'exposant le plus grand, puis on combine les coefficients par le théorème chinois. Le ppcm de tous les modules admissibles est donc lui-même admissible.

**Critère démontré sur papier.** Sous les hypothèses précédentes,
\[
 \lim_{k\to\infty}
 \frac{1}{\sqrt{k}}\left(\prod_{i=0}^{k-1}Q_{i,k}\right)^{1/k}=0 .
 \tag{3}
\]
En effet, retenons successivement la première ligne qui augmente le rang, jusqu'à la ligne de départ \(N_k\). Ces \(k\) lignes donnent un déterminant entier non nul \(\Delta_k\). Pour chaque \(i\), choisissons une relation unitaire \(P_i\) au module \(Q_{i,k}\). Remplacer simultanément la colonne \(i\) par \(P_i(S)a\) aux rangs retenus est une opération triangulaire de diagonale unité. Chaque nouvelle colonne étant divisible par son propre module, on a
\[
 \prod_{i=0}^{k-1}Q_{i,k}\mid\Delta_k .
\]
Pour \(k\) assez grand, \(W_k\ne0\), et \(\|W_k\|_2\le C_{\theta,\lambda}\theta^{2k}\) par sommation géométrique. La borne finie (1), au pas un, donne donc
\[
 |\Delta_k|
 \le C_{\theta,\lambda}\theta^{2k}
 \left((1+\theta)\sqrt k\,
       \max_{k\le n\le N_k+k-1}|r_n|\right)^{k-1}.
\]
En remplaçant le maximum par \(R_k=\sup_{n\ge k}|r_n|\), en prenant la racine \(k\)-ième et en divisant par \(\sqrt k\), le dernier facteur variable est \(k^{-1/(2k)}R_k^{(k-1)/k}\). Dès que \(R_k\le1\), il est au plus \(\sqrt{R_k}\) pour \(k\ge2\). Cela prouve (3) à toute largeur assez grande.

En particulier, supposons qu'il existe \(c>0\) et une infinité de largeurs avec \(N_k\) défini et \((\prod_{i<k}Q_{i,k})^{1/k}\ge c\sqrt k\). La suite entière considérée ne peut alors vérifier \(a_n=\lambda\theta^n+o(1)\) pour aucun \(\lambda\ne0,\ \theta>1\). En effet, (3) exclut le cas transcendant. Dans le cas algébrique, un polynôme annulateur \(P\in\mathbb Z[X]\setminus\{0\}\) donne \(P(S)a_n=-P(S)r_n\to0\). La relation est donc exactement nulle sur une queue, et \(N_k\) cesse d'exister dès que \(k\) dépasse le degré de \(P\) et le début de la queue. Le passage de la convergence des sommes signées à la minoration modulaire sur une suite de largeurs de plein rang demeure ouvert.

**Calcul de \(Q_{i,k}\) par forme de Smith.** Soit \(s=N_k-k+1\) le nombre de lignes. Pour \(1\le i<k\), mettons la matrice \(B=(C_0,\ldots,C_{i-1})\) sous forme de Smith, avec changements de bases entiers unimodulaires \(U,V\). Les \(i\) premières lignes de \(UBV\) forment la diagonale \(\operatorname{diag}(b_1,\ldots,b_i)\), avec \(b_l>0\), et les autres sont nulles. Si \(y=UC_i\), posons \(D=\gcd(|y_{i+1}|,\ldots,|y_s|)>0\), strictement positif par indépendance de \(C_i\). Un module \(m\) convient exactement lorsque \(m\mid D\) et \(\gcd(b_l,m)\mid y_l\) pour tout \(1\le l\le i\), par résolution des congruences diagonales. Pour chaque \(p\mid D\), avec \(v_p(0)=+\infty\), on obtient
\[
 v_p(Q_{i,k})=\min\bigl(\{v_p(D)\}\cup
 \{v_p(y_l):1\le l\le i,\ v_p(y_l)<v_p(b_l)\}\bigr).
\]
Les autres premiers ont exposant nul. Une seule forme de Smith au degré considéré permet ainsi de retrouver le module maximal à partir du mot.
