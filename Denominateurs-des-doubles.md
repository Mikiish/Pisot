# Dénominateurs des quotients aux indices doublés

Soient \(\theta>1\), \(\lambda\in\mathbb R\setminus\{0\}\) et \(a_n\in\mathbb Z\) tels que \(r_n=\lambda\theta^n-a_n=O(1)\). Sur la queue, \(a_n\ne0\). Posons
\[
 q_n=\frac{a_{2n}}{a_n},\qquad D_n=\operatorname{den}(q_n)
 =\frac{|a_n|}{\gcd(|a_n|,|a_{2n}|)}.
\]
Le dénominateur est pris après réduction. Les théorèmes de cette note sont des déductions sur papier.

La preuve par deux réduites fournit aussi une localisation des grands dénominateurs en fonction du multiplicateur. Pour une minoration de l'exposant sur une progression entière, les matrices formées des deux suites \(a_n,q_n\) donnent la constante supérieure \(1/16\). [Preuve par les relations entre les deux suites](Hankel-du-quotient-double.md)

## Un seuil exponentiel pour tout multiplicateur réel

**Théorème.** Si \(\theta\) est transcendant, alors, pour tout \(s\ge1\) et tout \(0\le v<s\),
\[
 \limsup_{\substack{n\to\infty\\n\equiv v\bmod s}}
 \frac{\log D_n}{n\log\theta}\ \ge\ \frac1{32}. \tag{1}
\]
Plus précisément, pour un entier \(k\ge5\), si \(D_n=O(\theta^{\gamma n})\) sur cette progression et
\[
 0\le\gamma<\frac{k-4}{2k^2},
 \tag{2}
\]
alors \(\theta^s\) est algébrique de degré au plus \(k-1\). La meilleure constante de (2) est atteinte en \(k=8\). Des dénominateurs subexponentiels donnent un degré au plus \(4\) en prenant \(k=5\).

La conclusion (1) vaut en particulier pour les entiers les plus proches de n'importe quelle progression géométrique de base transcendante. Elle équivaut à une limite inférieure au plus \(31/32\) pour \(\log\gcd(|a_n|,|a_{2n}|)/\log |a_n|\) sur chaque progression. L'argument qui suit utilise la stricte inégalité de (2).

## Annulation de déterminants sur des intervalles de longueur proportionnelle

Écrivons \(u_l=\theta^l,\ e_l=r_l/\lambda\). La division exacte donne
\[
 q_l=u_l+e_l+\delta_l,\qquad
 \delta_l=\frac{e_l^2-e_{2l}}{u_l-e_l}=O(\theta^{-l}).
 \tag{3}
\]
Supposons d'abord \(1/\lambda\) irrationnel. Soient \(p_0/c_0,p_1/c_1\) deux réduites consécutives de \(1/\lambda\), à dénominateurs positifs croissants, et \(X=c_1\). Les vecteurs entiers \((p_0,c_0),(p_1,c_1)\) ont déterminant \(\pm1\), et \(|c_i-p_i\lambda|\le|\lambda|/X\) pour les deux. Les \(k+1\) couples
\[
 (p,c)=(p_0+jp_1,c_0+jc_1),\qquad 0\le j\le k,
\]
ont donc des pentes \(p/c\) distinctes, \(|p|+c\ll X\) et \(|c-p\lambda|\ll X^{-1}\). Les constantes peuvent dépendre de \(k,\lambda,s,\theta,\sup|r_l|\), fixés dans la preuve. Pour chacun de ces couples, (3) donne
\[
 w_l=cq_l+pa_l=(c+p\lambda)\theta^l+(c-p\lambda)e_l+c\delta_l.
\]
Notons \(H_k(b;n,s)=(b_{n+s(i+j)})_{0\le i,j<k}\). La partie géométrique de \(H_k(w;n,s)\) est de rang au plus un et ses coefficients sont \(O(X\theta^n)\). Les autres termes sont \(O(X^{-1}+X\theta^{-n})\). Par multilinéarité,
\[
 |\det H_k(w;n,s)|\ll X\theta^n(X^{-1}+X\theta^{-n})^{k-1}.
\]
Multiplier ce déterminant par \(A_n=\prod_{i,j<k}D_{n+s(i+j)}\) donne un entier, par la formule des permutations. Sous (2), \(A_n\ll\theta^{\gamma k^2 n}\). Pour \(z=n/\log_\theta X\), la valeur absolue de cet entier est donc \(O(X^{F(z)})\), où
\[
 F(z)=1+z+(k-1)\max(-1,1-z)+\gamma k^2 z.
\]
On a \(F(2)=4-k+2\gamma k^2<0\). Il existe \(\eta,\epsilon>0\) tels que \(F(z)\le-\epsilon\) pour \(|z-2|\le\eta\). Pour \(X\) assez grand, les \(k+1\) déterminants s'annulent simultanément en tout rang \(n\equiv v\bmod s\) de cet intervalle. À \(n\) fixé, le polynôme
\[
 \det\big(H_k(q;n,s)+T H_k(a;n,s)\big)
\]
est de degré au plus \(k\) et s'annule aux \(k+1\) fractions \(p/c\). Son coefficient de \(T^k\), égal à \(\det H_k(a;n,s)\), est donc nul. Les réduites donnent ainsi une infinité d'intervalles, de longueur proportionnelle à leur origine, où tous les déterminants entiers considérés sont nuls. L'implication algébrique sur le déterminant du pinceau est vérifiée dans Lean sur un anneau intègre commutatif. [Lemme d'interpolation](Pisot.lean#L1538)

## Des plages de Hankel nulles à une base algébrique

**Lemme.** Soient \(b_m=\mu\beta^m+O(1)\) entiers, \(\beta>1,\ \mu\ne0\). Si, pour un ordre \(k\ge2\) et un \(\delta>0\) fixés, \(\det H_k(b;m,1)=0\) en tout point de \([N,(1+\delta)N]\) pour une infinité de \(N\to\infty\), alors \([\mathbb Q(\beta):\mathbb Q]\le k-1\).

Écrivons \(h_j(m)=\det H_j(b;m,1)\). Si \(h_{j+1}=0\) sur un intervalle entier \([A,B]\), l'identité de Desnanot–Jacobi donne \(h_j(m)h_j(m+2)=h_j(m+1)^2\) sur cet intervalle. Un seul terme non nul sur \([A+1,B+1]\) se propage à tout \([A,B+2]\). Si tous ces termes sont nuls, on descend d'un ordre sur \([A+1,B+1]\). Comme \(b_m\ne0\) sur la queue, on trouve \(1\le j<k\), avec \(h_j\ne0\) et \(h_{j+1}=0\) sur une plage de longueur au moins \(B-A-O(k)\). Dans chaque matrice d'ordre \(j+1\) la dernière colonne est une combinaison unique des \(j\) premières. L'inversibilité sur les \(j\) lignes communes à deux matrices successives identifie ces combinaisons. On obtient une récurrence unique sur la plage, de polynôme \(P=\sum_{i=0}^j p_i X^i\) primitif entier, \(p_j>0\).

Si la récurrence vaut pour \(t\le m<t+\ell\), posons \(h=\ell-j+1\), \(H=H_j(b;t,1)\), et soit \(C\) la matrice compagnon sur les vecteurs colonnes de \(j\) termes consécutifs. Ici \(\det H\) est un entier non nul par construction. La matrice \((C+YI)^hH\) est à coefficients dans \(\mathbb Z[Y]\), car elle n'utilise que des décalages entiers sur la plage. Son déterminant vaut \(\det H\,((-1)^jP(-Y)/p_j)^h\). Par primitivité, \(p_j^h\mid\det H\). Si \(\alpha_1,\ldots,\alpha_j\) sont les racines de \(P\), pour \(|z|=1\),
\[
 |\det H|\prod_i|\alpha_i^h-z|
 =|\det((C^h-zI)H)|\ll_{j,\mu,\beta,\sup|b_m-\mu\beta^m|}\beta^{t+h}.
\]
En effet, les entrées sont \(b_{t+h+i+l}-z b_{t+i+l}\), somme d'une matrice géométrique de rang un et d'une matrice uniformément bornée. La moyenne géométrique sur le cercle et la divisibilité donnent \(M(P)^h\ll\beta^{t+h}\), pour la mesure de Mahler \(M(P)\). Cet argument couvre aussi les \(P\) réductibles grâce à \(\det H\ne0\). [Lemme de plage exacte et calcul de la mesure de Mahler](Approximations-rationnelles.md#approximations-algébriques-de-degré-borné)

Ici \(h\gg t\), donc \(M(P)\), puis \(\sum_i|p_i|\le2^jM(P)\), sont uniformément bornés. Le même \(P\) revient sur une infinité de plages. Diviser la récurrence en leur premier rang \(t\) par \(\mu\beta^t\) et passer à la limite donne \(P(\beta)=0\). En particulier, pour une base transcendante, tout intervalle \([N,(1+\delta)N]\) assez tardif contient un mineur d'ordre \(k\) non nul, pour chaque ordre et chaque \(\delta>0\) fixés.

Appliqué à \(b_m=a_{sm+v}\), \(\mu=\lambda\theta^v\), \(\beta=\theta^s\), ce lemme termine la preuve de (2) pour \(\lambda\) irrationnel. Si \(\lambda\) est rationnel, \(b'_l=q_l+a_l/\lambda=2\theta^l+O(\theta^{-l})\) par (3). Pour ce \(b'\), les déterminants d'ordre \(k\), de dénominateur divisant un entier fixe fois \(A_n\), sont \(O(\theta^{-(k-2)n})\). Ils s'annulent sur toute la queue de la progression dès que \(\gamma k^2<k-2\), en particulier sous (2). La descente précédente sur la queue fournit une récurrence rationnelle fixe d'ordre au plus \(k-1\) pour \(b'_{sm+v}\). Le rapport asymptotique donne encore \(P(\theta^s)=0\). [Preuve pour un multiplicateur algébrique et meilleure borne en petit degré](Quotient-double-et-multiplicateur-algebrique.md)

**Localisation.** Dans le cas irrationnel et pour chaque \(\gamma<1/32\) positif, on peut prendre \(\eta>0\) arbitrairement petit sous la condition \(F(2\pm\eta)<0\) avec \(k=8\). Si \(\theta\) est transcendant, pour tout dénominateur \(X\) de réduite de \(1/\lambda\) assez grand, il existe alors un \(l\equiv v\bmod s\) tel que
\[
 (2-\eta)\log_\theta X\le l\le(2+\eta)\log_\theta X+14s,\qquad D_l>\theta^{\gamma l}.
\]
Sinon, la même preuve annulerait tous les mineurs sur une infinité de ces plages. Lorsque les quotients partiels de \(1/\lambda\) sont bornés, deux valeurs successives de \(\log_\theta X\) diffèrent de \(O(1)\). Pour tout \(\delta>0\), chaque intervalle \([N,(1+\delta)N]\) assez tardif contient alors un tel \(l\), en choisissant \(\eta\) assez petit.

## Application aux orbites et à la série de sinus

Sous l'hypothèse supplémentaire \(r_n\to0\), des \(D_n\) subexponentiels sur une seule progression suffisent à la classification suivante. Soit \(\theta\) est entier et \(a_n=\lambda\theta^n\) sur la queue, soit \(\theta\) est quadratique de Pisot et \(a_n=\lambda(\theta^n-\theta'^n)\) sur la queue, où \(\theta'\) est son conjugué et \(\operatorname{Tr}(\lambda)=0\). Dans les deux cas, \(a_n\mid a_{mn}\) finalement pour tout entier \(m\ge1\). En effet, (2) donne d'abord l'algébricité de \(\theta\), puis le théorème publié de Pisot donne \(\lambda\in\mathbb Q(\theta)\). La comparaison du quotient avec la trace entière et l'indépendance de Vandermonde donnent la classification. [Détail du passage aux traces](Quotient-double-et-multiplicateur-algebrique.md#classification-avec-dénominateurs-subexponentiels) · [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

Pour une série conditionnellement convergente avec \(\theta=|x|>1\), \(\lambda=y/\pi\ne0\), les vrais arrondis vérifient \(r_n\to0\) et \(\theta\) doit être transcendant. Ainsi (1) s'applique à ces arrondis sur toute progression. Elle ne s'appuie que sur des erreurs bornées, et ne distingue donc pas à elle seule une orbite dont les restes tendent vers zéro de celle obtenue en arrondissant une progression géométrique transcendante quelconque. Pour établir la non-existence par cette voie, il reste à déduire une contrainte opposée des restes ou du critère de Cauchy pour les sommes signées. [Test sur une chaîne de doublements](Dilatations-et-suites-de-Lucas.md) · [Identités d'addition lorsque les dénominateurs sont bornés](Quotient-double-et-addition.md)
