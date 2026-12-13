# Diviseurs communs et facteurs premiers des entiers arrondis

Soient \(\theta>1,\ \lambda>0\) et des entiers \(a_n=\lambda\theta^n-r_n\). On supprime un préfixe pour avoir \(a_n>0\). Écrivons
\[
D_n=a_na_{n+2}-a_{n+1}^2,\qquad I_n=D_n/a_n,\qquad R_n=\sup_{j\ge n}|r_j|.
\]
Les critères ci-dessous sont des déductions sur papier. Les bornes de factorisation supposent seulement \(r_n=O(1)\). Le seuil de divisibilité et certaines conséquences utilisent \(r_n\to0\).

## Un seuil de divisibilité qui borne le degré de la base

Fixons \(k\ge1\) et posons \(G_{n,k}=\gcd(a_n,\ldots,a_{n+k})\). Si \(r_n\to0\) et si, pour un \(c>0\), on a finalement
\[
 \prod_{i=0}^k G_{n+i,k}\ \ge c\,a_n ,
 \tag{1}
\]
alors \(\theta\) est de Pisot de degré au plus \(k\). En particulier \(G_{n,k}\ge c\,a_n^{1/(k+1)}\) sur toute une queue suffit. Pour une base transcendante, la limite inférieure de \(G_{n,k}/a_n^{1/(k+1)}\) est donc nulle pour chaque \(k\).

**Preuve.** Notons \(H_d(n)=\det(a_{n+i+j})_{0\le i,j<d}\), avec \(H_0(n)=1\). La contribution géométrique est de rang un. Le développement du déterminant par multilinéarité en lignes contient seulement le terme d'erreur pur et les \(d\) termes ayant une seule ligne géométrique. À \(d=k+1\) fixé, sur toute queue avec \(R_n\) borné, on obtient
\[
 \prod_{i=0}^kG_{n+i,k}\mid H_{k+1}(n),\qquad
 |H_{k+1}(n)|\le C_{\theta,\lambda,k}\,a_n R_n^k .
 \tag{2}
\]
La divisibilité s'obtient en extrayant un diviseur de chaque ligne. On peut remplacer le produit dans (1) et (2) par le plus grand commun diviseur de tous les produits \(\prod_{i=0}^k a_{n+i+\sigma(i)}\), lorsque \(\sigma\) parcourt les permutations de \(0,\ldots,k\) : il divise le déterminant terme à terme. Avec (1), la borne (2) impose \(H_{k+1}(n)=0\) sur une queue.

Voici le passage des mineurs consécutifs à une récurrence unique. L'identité de Desnanot–Jacobi donne
\[
 H_{d+1}(n)H_{d-1}(n+2)=H_d(n)H_d(n+2)-H_d(n+1)^2 .
\]
Si tous les \(H_{d+1}\) sont nuls sur une queue, un \(H_d\) non nul à un rang intérieur impose que ses deux voisins soient non nuls. Ainsi les \(H_d\) sont finalement tous non nuls, ou finalement tous nuls. En descendant et en utilisant \(H_1(n)=a_n>0\), on trouve \(1\le d\le k\) tel que \(H_d(n)\ne0\) et \(H_{d+1}(n)=0\) sur toute une queue. Au rang \(n\), on exprime la dernière colonne du Hankel d'ordre \(d+1\) comme combinaison des \(d\) premières : les \(d\) premières lignes donnent des coefficients rationnels uniques et le déterminant nul assure la dernière égalité. Les \(d\) dernières lignes sont les \(d\) premières au rang suivant. L'unicité montre que les coefficients sont indépendants de \(n\). On obtient une récurrence \(P(S)a=0\) de polynôme unitaire rationnel et de degré \(d\). Diviser par \(\lambda\theta^n\) et passer à la limite donne \(P(\theta)=0\). Le théorème publié de Pisot–Vijayaraghavan, appliqué à cette base algébrique, conclut. La même preuve vaut pour les arrondis de n'importe quelle progression \(a_{hn+j}\), avec la base \(\theta^h\). [Kwapisz, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

Pour \(k=1\), en posant \(g_n=\gcd(a_n,a_{n+1})\) et \(a_{n+1}/a_n=p_n/q_n\) sous forme réduite, on a plus précisément
\[
 D_n=g_ng_{n+1}(q_np_{n+1}-p_nq_{n+1}).
\]
Tout rang où les deux pentes diffèrent vérifie donc \(g_ng_{n+1}\le |D_n|\). Si \(D_n=0\) sur une queue, le rapport y est une constante rationnelle \(p/q\). L'intégralité de tous les termes force \(q=1\), puisque \(q^j\) divise le premier terme de la queue pour tout \(j\).

## Quand les innovations ont un petit dénominateur

Le dénominateur réduit de \(I_n\) est \(d_n=a_n/\gcd(a_n,a_{n+1}^2)\). À chaque rang où \(D_n\ne0\), \(d_n\ge1/|I_n|\). D'après le développement de \(D_n\) ou (2), \(I_n\to0\) si \(r_n\to0\). Les \(d_n\) tendent alors vers l'infini sur l'ensemble des innovations non nulles, si cet ensemble est infini.

Supposons \(\theta\) irrationnel et \(D_n=\cdots=D_{n+\ell-1}=0\), avec \(\ell\ge1\). Les \(\ell+1\) rapports consécutifs sont la même fraction réduite \(p/q\). En particulier \(q^{\ell+1}\mid a_n\). La dernière arête donne
\[
 \left|\theta-\frac pq\right|
 \le\frac{(1+\theta)R_{n+\ell}}{a_{n+\ell}}
 \le (1+\theta)R_{n+\ell}(p/q)^{-\ell}q^{-(\ell+1)} .
\]
Sur des occurrences dont le début tend vers l'infini, \(p/q\to\theta\) donc \(q\to\infty\). Si l'exposant d'irrationalité de \(\theta\) est \(\mu<\infty\), toute longueur fixe \(\ell\) telle que \(\ell+1>\mu\) est impossible sur une queue. Pour \(\mu=2\), deux innovations nulles consécutives sont finalement exclues. Une base à quotients partiels bornés a même \(D_n\ne0\) finalement, puisque \(q^2|\theta-p/q|\) reste minoré et \(R_n\to0\). Pour chaque \(B\) fixé, les mêmes exclusions s'appliquent sur une queue aux plages de \(d_n\le B\).

## Part des termes portée par des premiers extérieurs à un ensemble fini

Fixons un ensemble fini \(S\) de nombres premiers. Pour \(m\ge1\), notons \(c_S(m)=m/\prod_{p\in S}p^{v_p(m)}\). Sous l'hypothèse \(r_n=O(1)\), pour tout \(\varepsilon>0\) et à tout rang assez grand où \(D_n\ne0\), on a
\[
 c_S(a_n)c_S(a_{n+1})^2c_S(a_{n+2})
 \ \ge\ \frac{a_n^{1-\varepsilon}}{|I_n|}. \tag{3}
\]
En particulier, si \(c_S(a_n)\le a_n^{1/4-\delta}\) sur toute une queue pour un \(\delta>0\), la suite est finalement géométrique de rapport entier. Cette conclusion s'applique aussi aux germes d'arrondi de reste borné. À une base de type borné et pour \(r_n\to0\), (3) porte sur chaque triplet assez tardif.

**Preuve.** Posons \(A=a_na_{n+2}\), \(B=a_{n+1}^2\), \(g=\gcd(A,B)\), \(X=A/g\), \(Y=B/g\) et \(H=\max(X,Y)\). Au rang \(D_n\ne0\), on a \(X/Y\to1\) sans égalité et \(H\to\infty\) si ces rangs sont en nombre infini. Appliquons le théorème des sous-espaces \(p\)-adique aux formes \(X-Y,Y\) à l'infini et \(X,Y\) à chaque \(p\in S\). Pour tout \(\eta>0\), on obtient finalement
\[
 |X-Y|\,Y\,\frac{c_S(X)c_S(Y)}{XY}\ \ge H^{-\eta}.
\]
En effet, les vecteurs entiers primitifs violant cette inégalité appartiennent à une réunion finie de droites rationnelles. Chaque droite de pente différente de \(1\) est finalement évitée et la diagonale a été exclue au départ. Or \(X/|X-Y|=A/|D_n|=a_{n+2}/|I_n|\), \(H\ll a_n^2\) et \(a_{n+2}\asymp a_n\). Comme \(c_S(X)c_S(Y)\le c_S(A)c_S(B)\), on déduit (3) en prenant \(2\eta<\varepsilon\) et en absorbant la constante. Enfin \(I_n=O(1)\), ce qui donne le corollaire en choisissant \(\varepsilon<4\delta\). [Schlickewei, théorème des sous-espaces \(p\)-adique, énoncé chez Evertse](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf)

## Le plus grand premier qui subsiste dans le rapport

Supposons toujours \(r_n=O(1)\). Aux rangs \(D_n\ne0\), soit \(P_n\) le plus grand premier du numérateur ou du dénominateur de \(a_na_{n+2}/a_{n+1}^2\) après réduction. Si ces rangs sont en nombre infini, alors, en logarithmes naturels,
\[
 \liminf_{\substack{n\to\infty\\D_n\ne0}}
 \frac{P_n\log\log\log n}{\log n\,\log\log n}\ \ge 1 . \tag{4}
\]
En particulier, (4) vaut sur une infinité de triplets pour tout rapport limite non entier, et sur tous les triplets assez tardifs si \(\theta\) est de type borné et \(r_n\to0\).

**Preuve.** Écrivons \(A/B=\prod_{j=1}^t p_j^{b_j}\) après réduction. On a \(t\ge1,\ |b_j|\le Cn\) pour une constante fixe, et \(0<|A/B-1|\le C'\theta^{-n}\). La minoration publiée de Matveev, sous sa forme réelle appliquée au corps rationnel, donne pour tout \(n\) assez grand
\[
 cn\le 1.4\cdot 30^{t+3}t^{4.5}\bigl(1+\log(Cn)\bigr)\prod_{j\le t}\log p_j
\]
avec \(c>0\). Les paramètres de hauteur sont \(A_j=\log p_j\ge\log2\). On en déduit \(P_n\to\infty\) sur les rangs considérés, car \(P_n\) borné y donnerait \(n=O(\log n)\). Mettons \(P=P_n\). Après logarithme,
\[
 \log n\le t\bigl(\log30+\log\log P\bigr)+O(\log(t+1)+\log\log n).
\]
Si, pour un \(\delta>0\), on avait \(P\le U_n=(1-\delta)\log n\,\log\log n/\log\log\log n\) sur une sous-suite, on pourrait prendre \(0<\delta<1\) et \(n\) assez grand pour que tous les logarithmes soient positifs. Le théorème des nombres premiers donne \(t\le\pi(U_n)=(1+o(1))U_n/\log U_n\). Comme \(\log U_n\sim\log\log n\) et \(\log\log U_n\sim\log\log\log n\), le dernier membre serait \(\le(1-\delta+o(1))\log n\), contradiction. [Matveev, borne de formes linéaires en logarithmes](https://www.mathnet.ru/eng/im314) · [Formulation réelle employée, théorème 2.1](https://doi.org/10.1016/j.jnt.2020.05.005)

Ces conclusions contraignent la factorisation d'un éventuel candidat transcendant. Elles s'appliquent également à des orbites algébriques et laissent entière la question de l'existence quand ces contraintes sont satisfaites.

## Support premier fini des innovations

**Proposition sur papier.** Supposons \(r_n=O(1)\). Fixons un ensemble fini \(S\) de nombres premiers. On appelle \(S\)-unité un rationnel non nul dont le numérateur et le dénominateur réduits n'ont de facteurs premiers que dans \(S\). Si toutes les innovations non nulles \(I_n\) d'une queue sont des \(S\)-unités, les innovations sont finalement nulles et la suite \(a_n\) est géométrique de rapport entier sur une queue.

Pour un premier \(p\notin S\), posons \(e_n=v_p(a_n)\). Sur tout intervalle où les innovations sont nulles ou des \(S\)-unités, l'identité \(I_n=a_{n+2}-a_{n+1}^2/a_n\) montre que \(e_n>0\) entraîne \(e_{n+1}>0\). Si \(e_{n+1}=0\), le quotient aurait une valuation négative et sa différence avec l'entier \(a_{n+2}\) aussi. En outre, si \(I_j\ne0\) et \(e_{j+2}>0\), alors \(v_p(D_j)=e_j\), tandis que \(v_p(a_ja_{j+2})>e_j\). L'égalité \(D_j=a_ja_{j+2}-a_{j+1}^2\) impose donc \(2e_{j+1}=e_j\).

Soient \(j<k\) deux indices non nuls successifs, après l'apparition de \(p\), tels que \(e_{j+2},e_{k+2}>0\). Les égalités \(D_n=0\) pour \(j<n<k\) mettent \(e_{j+1},\ldots,e_{k+1}\) en progression arithmétique. Le pas final \(e_{k+1}-e_k=-e_k/2<0\) donne
\[
 e_k\le e_{j+1}=e_j/2.
\]
Si les innovations non nulles sont en nombre infini, ces divisions successives sont incompatibles avec un entier \(e_j>0\). Ainsi aucun premier extérieur à \(S\) ne divise un terme de la queue. Les quotients positifs \(X_n=a_na_{n+2}/a_{n+1}^2\) y sont donc des \(S\)-unités. Pour \(I_n\ne0\), on a \(0<|X_n-1|=|I_n|a_n/a_{n+1}^2\ll\theta^{-n}\). Ici \(I_n=O(1)\) découle de \(r_n=O(1)\). Les exposants de \(X_n\) sur les premiers de \(S\) sont \(O(n)\), puisque \(\log a_{n+i}=O(n)\) pour \(i=0,1,2\). Le corollaire 2.3 de Matveev sur \(\mathbb Q\), avec les logarithmes réels des premiers et \(A_p=\log p\), donne \(\log|\log X_n|\ge -C_S(1+\log n)\) pour \(n\) assez grand lorsque \(X_n\ne1\). Près de \(1\), \(|\log X_n|\le2|X_n-1|\), ce qui exclut cette proximité exponentielle. Si \(S\) est vide, \(X_n=1\) directement. On obtient \(D_n=0\) sur une queue, puis un rapport constant entier par l'argument qui suit (2). [Matveev, corollaire 2.3, p. 1219](https://www.mathnet.ru/eng/im314)

### Fréquence locale des innovations ayant un facteur premier extérieur

Dans \([N,2N]\), tout intervalle consécutif \([a,b]\) où les innovations sont nulles ou des \(S\)-unités contient au plus \(O(\log N)\) innovations non nulles, uniformément en \(a,b\), pour \(S\) fixé. Cette assertion vaut aussi, pour \(0<\varepsilon<1\) fixé, avec \(S=S_N\) l'ensemble des premiers au plus égaux à
\[
 y_N=(1-\varepsilon)\frac{\log N\,\log\log N}{\log\log\log N}.
\]
En effet, soit \(k\) le premier indice non nul dans \([a,b]\). Si \(p\notin S\) divise l'un des trois termes \(a_k,a_{k+1},a_{k+2}\), la propagation donne \(e_j,e_{j+2}>0\) pour les indices retenus \(k+2\le j\le b-1\). Pour \(L\) indices non nuls retenus \(j_1<\cdots<j_L\), la preuve précédente donne \(e_{j_1}\ge2^L\), en comptant la division au dernier indice. Comme \(e_{j_1}\le\log_2 a_{j_1}\le C N\), on a \(L\le\log_2(CN)\), avec \(C\) indépendant de \(p\) et de \(S\). On a écarté au plus les trois indices \(k,k+1,b\). Au-delà de cette borne, le triplet \(a_k,a_{k+1},a_{k+2}\) serait donc composé de \(S\)-unités. Or \(I_k\ne0\), donc \(X_k\ne1\), et la borne précédente exclut un tel triplet pour \(S\) fixé. Pour \(S_N\), c'est (4) qui l'exclut, puisque \(y_N\) reste inférieur d'une proportion fixe au seuil asymptotique de (4) uniformément pour \(k\in[N,2N]\).

Si les indices où \(I_n\ne0\) ont des lacunes de longueur bornée, il y a donc \(\gg N/\log N\) innovations dans \([N,2N]\) dont le numérateur ou le dénominateur réduit possède un facteur premier supérieur à \(y_N\). En effet, en séparant les intervalles aux rangs de ces innovations, chacun des intervalles restants contient \(O(\log N)\) non-zéros, tandis que le bloc entier en contient \(\gg N\). La section sur les petits dénominateurs donne notamment la condition de lacunes bornées lorsque \(r_n\to0\) et que \(\theta\) a un exposant d'irrationalité fini.

### Dénominateurs à support premier fini

Supposons seulement que les dénominateurs réduits des innovations non nulles n'emploient finalement que les premiers de \(S\). La propagation de \(p\mid a_n\) pour \(p\notin S\) vaut encore, puisque les \(I_n\) sont \(p\)-entiers. Si l'ensemble des premiers extérieurs rencontrés dans les \(a_n\) de la queue est fini, les \(a_n\) sont des unités pour un ensemble fini augmenté et l'argument de Matveev donne encore un rapport entier. Sinon, tout produit fini \(q\) de premiers extérieurs rencontrés divise tous les \(a_n\) à partir d'un rang dépendant de \(q\). Sous les hypothèses supplémentaires \(r_n\to0\) et \(\theta\) transcendante, la suite \(a_n/q\) sur cette queue fournit une orbite de multiplicateur \(\lambda/q\) et d'innovations \(I_n/q\). La borne dyadique (5) et la borne en \(\log\log N\) appliquées à cette orbite donnent
\[
 \limsup_j\sum_{2^j\le n<2^{j+1}} I_n^2=+\infty,
 \qquad \liminf_{N\to\infty}\frac{\sum_{n<N} I_n^2}{\log\log N}=+\infty.
\]
Chaque borne inférieure croît au moins comme une constante positive fois \(q^2\), et les produits admissibles \(q\) sont non bornés. [Borne dyadique (5)](Energie-dyadique-ponderee.md#tous-les-filtres-polynomiaux-et-les-innovations-rationnelles) · [Borne en \(\log\log N\), formule (2) avec le profil nul](Energie-des-innovations.md#énoncé)

## Rigidité des rapports à cofacteur commun

Supposons toujours \(r_n=O(1)\). Pour un ensemble fini \(S\) de premiers, les rapports des \(a_n\) qui ont le même cofacteur \(c_S(a_n)\) sont des \(S\)-unités. Ils vérifient une contrainte même lorsque les indices sélectionnés ne sont pas consécutifs.

**Proposition.** Soient \(n_0<\cdots<n_ell\) les indices d'un même cofacteur dans \([N,2N]\), avec \(\ell\ge1\), et posons \(h_i=n_{i+1}-n_i\), \(U_i=a_{n_{i+1}}/a_{n_i}\) pour \(0\le i<\ell\). Pour \(N\) assez grand, il existe \(\rho>0\) tel que \(U_i=\rho^{h_i}\) pour tout \(i\). Le seuil en \(N\) est indépendant du cofacteur. Le résultat vaut aussi, pour tout \(0<\varepsilon<1\) fixé, avec \(S=S_N\) l'ensemble des premiers au plus égaux à
\[
 y_N=(1-\varepsilon)\frac{\log N\,\log\log N}{\log\log\log N}.
\]

En effet, \(\log a_j=\log\lambda+j\log\theta+O(\theta^{-j})\) sur une queue. Ainsi \(\log U_i=h_i\log\theta+O(\theta^{-N})\), uniformément en \(i\), et
\[
 \left|\frac{U_i^{h_{i+1}}}{U_{i+1}^{h_i}}-1\right|=O(N\theta^{-N}).
\]
Les exposants de cette \(S\)-unité sont \(O(N^2)\), car \(h_i\le N\) et \(v_p(a_j)\le\log a_j/\log2=O(N)\) dans la fenêtre. Si le rapport de puissances différait de \(1\), la comparaison de Matveev de (4) s'appliquerait avec \(O(N^2)\) au lieu de \(O(N)\) pour les exposants. Cela ne change que le terme \(O(\log\log N)\) après logarithme. Pour \(S_N\), le nombre de premiers en jeu est au plus \(\pi(y_N)\) et le même calcul majore le membre de droite par \((1-\varepsilon+o(1))\log N\), contre \(\log N\) à gauche. Pour \(S\) fixe, la contradiction est immédiate. Toutes les racines positives \(U_i^{1/h_i}\) sont donc égales. [Matveev, borne de formes linéaires en logarithmes](https://www.mathnet.ru/eng/im314)

**Conséquence de densité.** Si \(\theta\) est transcendante, alors
\[
 \sup_{c\ge1}\#\{n\in[N,2N]:c_S(a_n)=c\}=o(N),
\]
pour \(S\) fixe ou pour \(S=S_N\) comme ci-dessus. En particulier, les indices à \(a_n\) friable sur \(S\) ont densité naturelle nulle. Il en va de même des indices où le plus grand facteur premier de \(a_n\) est au plus \(y_n\). Pour cette dernière assertion, dans la fenêtre \([N,2N]\), on majore \(y_n\) par le seuil dyadique pris avec \(\varepsilon/2\) pour \(N\) assez grand, puis on somme sur les fenêtres.

Supposons en effet qu'une classe ait au moins \(\delta N\) indices sur une suite de fenêtres, pour un \(\delta>0\) fixe. Leur diamètre vaut au moins \(\delta N-1\) et l'un de leurs écarts est au plus \(2/\delta\) pour \(N\) grand. Avec \(g=\gcd(h_0,\ldots,h_{\ell-1})\), Bézout donne \(\rho^g=p/q\in\mathbb Q\) en écriture réduite. Comme \(a_{n_\ell}=a_{n_0}(p/q)^{(n_\ell-n_0)/g}\), on a \(q^{(n_\ell-n_0)/g}\mid a_{n_0}\). Le nombre \(g\) est borné par le petit écart, et la divisibilité et \(\log a_{n_0}=O(N)\) bornent \(q\). La relation \(\log U_i/h_i=\log\theta+O(\theta^{-N})\) donne \(\rho\to\theta\). Le numérateur \(p\) est donc borné lui aussi. Une sous-suite où \(g,p,q\) sont fixes impose \(\theta^g=p/q\), ce qui est impossible.

## Lacune après une paire à pas fixé

Fixons un ensemble non vide \(S\) de premiers et un pas \(h\ge1\), et supposons \(\theta\) transcendante. Il existe \(\kappa>0\), dépendant seulement de \(S\) et \(\theta\), avec la propriété suivante. Pour toute paire tardive \(n,n+h\) ayant le même cofacteur, si \(m\in[n+h,e^{\kappa n}]\) a aussi ce cofacteur, alors
\[
 m-n\le\frac{h\log a_n}{\log q_n},
 \qquad \frac{a_{n+h}}{a_n}=\frac{p_n}{q_n}\ \text{en écriture réduite}.
\]
Sur ces paires \(q_n\to\infty\), puisque le rapport tend vers \(\theta^h\notin\mathbb Q\). En particulier, pour tout \(\delta>0\), la fenêtre \([(1+\delta)n,e^{\kappa n}]\) ne contient plus d'indice de ce cofacteur pour \(n\) assez grand.

**Preuve.** Écrivons \(\beta=\log\theta\) et choisissons \(K\ge1\) tel que \(|\log a_j-\log\lambda-j\beta|\le K\theta^{-j}\) sur une queue. Posons \(C_v=(\beta+|\log\lambda|+K)/\log 2\), de sorte que \(v_p(a_j)\le C_v(j+1)\) pour tout premier \(p\). Considérons la \(S\)-unité
\[
 Y=\frac{(a_m/a_n)^h}{(a_{n+h}/a_n)^{m-n}}.
\]
Pour \(n\ge h\) et \(m\ge n+h\), il vient \(|\log Y|\le4Km\theta^{-n}\). Pour chaque \(p\in S\), l'exposant \(b_p\) de \(p\) dans \(Y\) vérifie
\[
 |b_p|\le h C_v(m+1)+(m-n)C_v(n+h+1)\le 5 C_v mn.
\]
Posons \(C_B=\max(1,5C_v)\) et \(B_Y=\max(1,\max_{p\in S}|b_p|)\). On a donc \(\log B_Y\le\log C_B+\log m+\log n\). Avec \(s=|S|\), un choix de constante dans la minoration réelle de Matveev sur \(\mathbb Q\) est
\[
 C_S=1.4\cdot30^{s+3}s^{4.5}\prod_{p\in S}\max(1,\log p).
\]
Si \(Y\ne1\), cette borne donne \(\log|Y-1|\ge -C_S(1+\log B_Y)\). Prenons \(\kappa=\beta/[4(1+C_S)]\). Pour \(m\le e^{\kappa n}\) et \(n\) grand, \(|Y-1|\le 8Km\theta^{-n}\). Les deux estimations imposeraient alors
\[
 \beta n\le (1+C_S)\log m + C_S\log n + C_S(1+\log C_B)+\log(8K)
 \le \tfrac14\beta n+O(\log n),
\]
ce qui donne \(Y=1\). L'égalité \((a_m/a_n)^h=(p_n/q_n)^{m-n}\) impose \(q_n^{m-n}\mid a_n^h\) par coprimalité, d'où la borne annoncée. [Matveev, borne de formes linéaires en logarithmes](https://www.mathnet.ru/eng/im314)

## Témoin à blocs friables arbitrairement longs

La densité nulle sous l'hypothèse \(r_n=O(1)\) est compatible avec des blocs friables consécutifs arbitrairement longs. On peut construire \(\theta>1\) transcendant et \(\lambda>0\) tels que les vrais arrondis de \(\lambda\theta^n\) aient des blocs arbitrairement longs d'entiers à facteurs premiers dans \(\{2,3\}\), avec des restes arbitrairement petits sur ces blocs.

Dans un rectangle ouvert de paramètres \((\theta,\lambda)\), choisissons \(\rho=p/q>1\), \(\{2,3\}\)-unité rationnelle réduite, dans l'intervalle de bases. Ces unités sont denses, car \(\log3/\log2\) est irrationnel. Fixons une longueur \(L+1\). Pour \(n\) arbitrairement grand, on peut choisir \(u=2^i3^j\) entier de sorte que \(\lambda'=q^Lu/\rho^n\) appartienne à l'intervalle de multiplicateurs. En effet, pour toute précision fixée, un ensemble fini d'entiers \(j\ge0\) suffit à rendre \(j\log3\) dense à cette précision modulo \(\log2\). L'entier \(i\ge0\) fournit alors la partie entière de l'approximation à toute échelle assez grande. Au centre \((\rho,\lambda')\), les valeurs sur le bloc sont exactement \(q^{L-k}p^ku\) pour \(0\le k\le L\). Elles restent les arrondis dans un petit rectangle où tous les restes du bloc sont inférieurs à la précision demandée, choisie strictement inférieure à \(1/2\).

On emboîte de tels rectangles fermés, chacun à l'intérieur du précédent et de diamètre tendant vers zéro, avec des blocs disjoints de longueur croissante et de précision tendant vers zéro. À chaque étape on exclut le prochain nombre algébrique d'une énumération des bases algébriques réelles. Le paramètre limite conserve tous les blocs et sa base est transcendante. Le témoin impose la petitesse des restes sur les blocs choisis. L'homoclinicité globale demanderait un contrôle de tous les rangs.
