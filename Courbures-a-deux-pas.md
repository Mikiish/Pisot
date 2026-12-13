# Accords de signe entre les défauts aux pas \(s\) et \(2s\)

Soient \(\theta>1\), \(\lambda\ne0\) et \(a_n\in\mathbb Z\) tels que \(r_n=\lambda\theta^n-a_n\to0\). On peut supposer \(\lambda>0\) en changeant tous les signes. Fixons un entier \(s\ge1\), un rang \(n_0\ge0\), et posons \(\beta=\theta^s\), \(A_k=a_{n_0+ks}\), \(b_k=r_{n_0+ks}\). On travaille sur la queue où les \(A_k\) sont strictement positifs. Les quatre arrondis \(A_k,A_{k+1},A_{k+2},A_{k+4}\) définissent les deux rationnels
\[
 D_k=\frac{A_{k+1}^2}{A_{k+2}}-A_k,\qquad
 F_k=\frac{A_{k+2}^2}{A_{k+4}}-A_k .
\]
Notons \(m_k=\min(|D_k|,|F_k|)\) si \(D_kF_k>0\), et \(m_k=0\) sinon. Ainsi un désaccord ou une égalité à zéro donne une contribution nulle.

**Théorème sur papier.** Supposons \(\beta>\rho=4^{1/5}\).

1. La condition \(\sum_k m_k^2<\infty\) sur cette seule progression équivaut à ce que \(\theta\) soit de Pisot. Dans le cas transcendant, l'énergie cumulée des accords est comparable à celle des restes sur la progression.
2. Si \(\theta\) est transcendante, pour tous \(B>1,\eta>0\), tout intervalle \([M,BM)\) assez tardif contient un \(k\) tel que \(m_k>e^{-\eta M}\). Aucune vitesse de convergence de \(r_n\) n'est imposée. Si les restes sont \(O(n^{-1/2})\), il existe des constantes \(B>1,c>0\) telles que chaque bloc \([M,BM)\) assez tardif contienne au moins \(cM\) indices avec \(m_k\ge c/\sqrt M\).
3. Si, pour un \(B>1\), tous les \(m_k\) s'annulent sur \([M,BM)\) pour une infinité de \(M\), alors \(\theta\) est un entier et \(a_n=\lambda\theta^n\) finalement. Pour une base de Pisot non entière, les écarts entre deux accords stricts successifs sont même bornés.

Chaque \(\theta>1\) admet un pas \(s\) satisfaisant le seuil. Le théorème concerne l'orbite et s'applique avant toute hypothèse sur les sommes de sinus.

On peut aussi lire le taux exponentiel sur les seuls accords. Pour chaque \(B>1\),
\[
 \lim_{M\to\infty}\left(\max_{M\le k<BM}m_k\right)^{1/M}
 =
 \begin{cases}
  1 & \theta\text{ transcendante},\\
  \max_{\sigma(\beta)\ne\beta}|\sigma(\beta)| & \theta\text{ de Pisot non entière},\\
  0 & \theta\text{ entière}.
 \end{cases}
\]
La deuxième ligne porte sur les plongements de \(\mathbb Q(\beta)\).

## Comparaison des courbures logarithmiques

Avec \(S\) le décalage d'un indice, posons
\[
 \ell_k=\log\frac{A_k}{\lambda\theta^{n_0}\beta^k},
 \qquad u=(1-S)^2\ell,\qquad w=(1-S^2)^2\ell=(1+S)^2u.
\]
On a \(\ell_k,u_k,w_k=o(\beta^{-k})\). Les formules \(D_k=A_k(e^{-u_k}-1)\) et \(F_k=A_k(e^{-w_k}-1)\) sont exactes. Si \(\eta_k\) est le point du segment de bornes \(u_k,w_k\) le plus proche de zéro, le théorème des accroissements finis donne donc \(m_k\asymp A_k|\eta_k|\), y compris aux zéros. Écrivons \(\eta_k=(1-t_k)u_k+t_kw_k\), avec \(0\le t_k\le1\). Pour \(z_k=(-1)^ku_k\),
\[
 \binom{z_k}{z_{k+1}}=
 T(t_k)\binom{z_{k+1}}{z_{k+2}}+
 \binom{(-1)^k\eta_k}{0},
 \qquad T(t)=\begin{pmatrix}2t&-t\\1&0\end{pmatrix}.
\]

Tout produit de \(L\) matrices \(T(t)\) a une norme au plus \(C\rho^L\), avec \(C\) absolue. En développant \(T(t)=(1-t)T(0)+tT(1)\), il suffit de borner les produits des deux matrices extrêmes. Écrivons \(U=T(1), V=T(0)\). Par récurrence,
\[
 U^j=\begin{pmatrix}j+1&-j\\j&1-j\end{pmatrix},\qquad VU^jV=-jV .
\]
Un intervalle intérieur de \(j\) lettres \(U\) entre deux \(V\) apporte le facteur \(j\), pour \(j+1\) lettres consommées. On a \(j\le\rho^{j+1}\) pour tout \(j\ge0\), avec égalité pour \(j=4\). Cela se vérifie directement jusqu'à 4, puis par \((j+1)/j\le5/4<\rho\). Chacune des deux puissances \(U^a\) aux extrémités coûte au plus \(C_1\rho^a\), car sa norme est \(O(a+1)\). Cette borne couvre aussi les mots sans \(V\). Inversement \(VU^4\) a pour valeur propre \(-4\), d'où la valeur exacte du rayon spectral joint. Le corollaire 1.4 de Morris donne la formule générale pour une paire dont l'une des matrices est de rang un. L'identité entière \(VU^jV=-jV\) est vérifiée dans Lean. [Morris, corollaire 1.4](https://arxiv.org/pdf/1109.4648#page=3) · [Lemme Lean](Pisot.lean#L1800)

Itérons la relation sur \(L\) rangs. Le terme terminal est majoré par \(C\rho^L o(\beta^{-(k+L)})\), qui tend vers zéro. On obtient \(|u_k|\le C\sum_{j\ge0}\rho^j|\eta_{k+j}|\). Une double sommation donne exactement \(\ell_k=\sum_{i\ge0}(i+1)u_{k+i}\), car \(\ell_k\) et ses différences décroissent exponentiellement. Enfin \(|b_k|\asymp\lambda\theta^{n_0}\beta^k|\ell_k|\). Les deux convolutions se composent et \(\sum_{i\ge0}(i+1)\rho^{-i}<\infty\). Il en résulte, sur la queue,
\[
 |b_k|\le C_\beta\sum_{j\ge0}q^j m_{k+j},\qquad q=\rho/\beta<1. \tag{1}
\]
En sens inverse, \(m_k\le|D_k|\ll_\beta |b_k|+|b_{k+1}|+|b_{k+2}|\), par la formule logarithmique et \(\ell_j=O(|b_j|/\beta^j)\) à multiplicateur fixé.

**Antériorité du calcul matriciel.** Jungers et Blondel donnent déjà la valeur \(4^{1/5}\) pour leur paire binaire \(\Sigma_0\) et identifient le mot extrémal de longueur cinq. Dans la base de colonnes \((0,1)^{\mathsf T},(-1,-1)^{\mathsf T}\), les matrices \(V,U\) deviennent respectivement \(-\left(\begin{smallmatrix}0&1\\0&0\end{smallmatrix}\right)\) et \(\left(\begin{smallmatrix}1&0\\1&1\end{smallmatrix}\right)\). Le changement de signe d'un générateur préserve les normes des produits extrêmes. L'application de cette paire à la distance entre zéro et le segment des deux courbures est la déduction du projet. Pour l'innovation à un seul pas et l'inversion de la différence sur les suites bornées, voir aussi Boyd. [Jungers–Blondel, étude de \(\Sigma_0\), pp. 9–10](https://arxiv.org/pdf/math/0702489#page=10) · [Boyd, lemme 1 et formule (3.7)](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=3)

Si \(I=[M,L)\) est un intervalle entier fini et \(R_M=\sup_{k\ge M}|b_k|\), la norme des \(m_k\) sur \(I+j\) est au plus \(\|m\|_{\ell^2(I)}+C_\beta\sqrt j\,R_M\). Minkowski dans (1) donne
\[
 \|b\|_{\ell^2(I)}\le C_\beta\bigl(\|m\|_{\ell^2(I)}+R_M\bigr),\qquad
 \|m\|_{\ell^2(I)}\le C_\beta\bigl(\|b\|_{\ell^2(I)}+R_M\bigr). \tag{2}
\]
En particulier \(m\in\ell^2\) équivaut à \(b\in\ell^2\). Le critère quadratique de Pisot s'applique à \(\beta\) et au multiplicateur \(\lambda\theta^{n_0}\ne0\). L'algébricité de \(\beta\) entraîne celle de \(\theta\), puis le théorème de Pisot–Vijayaraghavan s'applique à l'orbite initiale. En sens inverse, pour une base de Pisot, les restes de tout multiplicateur admissible décroissent géométriquement. Sous l'hypothèse supplémentaire \(r_n=O(n^{-1/2})\), le résultat d'énergie locale sur la progression \(k\mapsto n_0+sk\) minore \(\|b\|_{\ell^2([M,BM))}\) pour un \(B>1\). L'estimation (2) en fait autant pour \(m\). Comme \(m_k=O(M^{-1/2})\) sur le bloc, les termes supérieurs à \(c/\sqrt M\) y sont au nombre d'au moins \(cM\) pour \(c>0\) assez petit. [Pisot, chapitre IV, p. 238](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf) · [Énergie locale sur une progression](Energie-locale-de-plusieurs-progressions.md)

## Une lacune de longueur proportionnelle

Si \(m_k\le e^{-\eta M}\) sur \([M,BM)\), (1) donne \(|b_k|\ll e^{-cM}\) sur \([M,(1+B)M/2)\) pour un \(c=c(\beta,B,\eta)>0\). En effet la queue géométrique qui commence à la fin de la plage est \(O(q^{(B-1)M/2-1})\), puisque \(m\) est bornée. Supposons qu'il existe une infinité de telles plages. Fixons une constante \(B'\) dans \((1,(1+B)/2)\). Pour \(M\le k<B'M\), le Hankel entier \((A_{k+i+j})_{0\le i,j<h}\) est la somme d'une matrice de rang un, de taille \(O_h(\beta^{B'M})\) par coefficient, et d'une perturbation de taille \(O_h(e^{-cM})\) par coefficient. Son déterminant est
\[
 O_h\bigl(\beta^{B'M}e^{-(h-1)cM}+e^{-hcM}\bigr).
\]
Avec \(h\) fixé assez grand, tous ces déterminants entiers sont nuls pour \(M\) assez grand. Le lemme du projet sur les plages de Hankel nulles donne \([\mathbb Q(\beta):\mathbb Q]\le h-1\). Ce lemme exploite la longueur proportionnelle pour borner la mesure de Mahler des polynômes de récurrence locaux. Le passage au même polynôme sur une infinité de plages est essentiel. [Plages de Hankel nulles et algébricité](Denominateurs-des-doubles.md#des-plages-de-hankel-nulles-à-une-base-algébrique)

En particulier, pour \(\theta\) transcendante et tout \(\eta>0\), les rangs \(k_j\) où \(m_{k_j}>e^{-\eta k_j}\) vérifient \(k_{j+1}/k_j\to1\). En effet, pour tout \(B>1\), la conclusion précédente donne un tel rang dans chaque \([M,BM)\) assez tardif. En sommant \(\log(k_{j+1}/k_j)\to0\), on obtient \(\log k_j=o(j)\). Ainsi le nombre de ces accords jusqu'à \(N\), divisé par \(\log N\), tend vers l'infini. Ces contraintes de fréquence valent même si la série signée diverge.

Il reste à traiter les lacunes d'accords stricts pour \(\theta\) de Pisot non entier. La formule de trace écrit \(b_k\), sur une queue, comme somme d'un nombre fini de termes \(c_i\alpha_i^k\), avec \(|\alpha_i|<1\). Regroupons les bases égales sur la progression et retirons les coefficients nuls. Si la somme était vide, \(A_k=\lambda\theta^{n_0}\beta^k\) sur la queue donnerait \(\beta\in\mathbb Q\). Comme \(\theta\) est de Pisot, une puissance rationnelle implique que \(\theta\) est entier, car tous ses conjugués auraient le même module. La somme est donc non vide. Soit \(\gamma=\max_i|\alpha_i|\in(0,1)\). La matrice de Vandermonde des modes distincts donne, pour un \(d\) fixé,
\[
             \max_{0\le i<d}|b_{k+i}|\asymp\gamma^k .
\]
La borne supérieure sur \(D\) donne \(m_{k+j}\ll\gamma^{k+j}\). Appliquons (1) au meilleur des \(d\) rangs. Avec \(J\) fixé assez grand, la partie au-delà de \(J\) est inférieure à la moitié du minorant, grâce à \(\sum_{j>J}(q\gamma)^j\). Ainsi \(\max_{0\le j<d+J+1}m_{k+j}\gg\gamma^k\). Une lacune de taille non bornée est impossible dans ce cas. Enfin pour \(\theta\) entier, \(a_{n+1}-\theta a_n\to0\) est entier, donc finalement nul. La relation \(r_{n+1}=\theta r_n\) et \(r_n\to0\) donnent l'exactitude finale.

## Portée du seuil et tests

Pour identifier \(\gamma\) dans la formule du taux, on peut appliquer la formule de trace directement à \(\beta\). Le multiplicateur \(\lambda\theta^{n_0}\) appartient à \(\mathbb Q(\beta)^\times\). Sur une queue, \(A_k\) est la trace de \(\lambda\theta^{n_0}\beta^k\). Tous les conjugués intérieurs de \(\beta\) interviennent donc avec un coefficient non nul dans \(b_k\). Les bornes de la section précédente encadrent \(\max_{M\le k<BM}m_k\) entre deux constantes positives fois \(\gamma^M\) dans ce cas. Pour \(\theta\) transcendante, la borne par \(e^{-\eta M}\) pour tout \(\eta>0\), jointe à \(m_k\to0\), donne le taux 1. [Formule de trace de Kwapisz](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf#page=4)

Le seuil \(\rho\) est optimal pour le transfert analytique sous la seule hypothèse que les observations sont **réelles**. Pour \(1<\beta<\rho\), prenons \(N\) assez grand pour que \(\beta^5\sqrt{(N+1)/N}\le4\), et posons
\[
 h_j=\frac{(-1)^j\beta^{-5j}}{\sqrt{j+N}},\qquad
 (v_{5j+i})_{i=0}^4=h_j(0,1,3/4,1/2,1/4),\qquad u_k=(-1)^k v_k .
\]
Le produit \(u_k((1+S)^2u)_k=v_k(v_k-2v_{k+1}+v_{k+2})\) est nul aux quatre premiers indices du bloc. Au dernier, il vaut \((h_j/4)(h_j/4+h_{j+1})\le0\). Pourtant \(\beta^ku_k\to0\) et \(\sum_k\beta^{2k}u_k^2=\infty\) par les indices \(5j+1\). Posons \(\ell_k=\sum_{i\ge0}(i+1)u_{k+i}\) et \(A_k=\beta^k e^{\ell_k}\). Alors \(A_k=\beta^k+o(1)\), les courbures ont exactement les signes prescrits et \(\beta^k-A_k\notin\ell^2\). Sinon \(\beta^k\ell_k\) puis \(\beta^k u_k\) seraient dans \(\ell^2\). La construction fournit des observations réelles. Au bord \(\beta=\rho\), une vraie orbite est exclue par le théorème pour les bases algébriques, puisque \(4^{1/5}\) a un conjugué de même module et n'est pas entier.

Un exemple entier permet de contrôler le signe et la normalisation. Pour \(\theta=(1+\sqrt5)/2,\lambda=1/\sqrt5\), les vrais arrondis sont les nombres de Fibonacci \(a_n=F_n\). L'identité de Cassini à pas \(s\) donne \(a_{n+s}^2/a_{n+2s}-a_n=(-1)^n F_s^2/F_{n+2s}\). Au pas \(s=1,n_0=0\), les \(m_k\) valent \(1/F_{k+4}\). Les quatre premières valeurs sont \(1/3,1/5,1/8,1/13\).

Le calcul fini sur tous les mots binaires de longueurs \(5,10,15\) donne respectivement \(4,16,64\) comme plus grands rayons spectraux des produits. À chaque longueur, les cinq rotations de la répétition de \(01111\) donnent tous les maxima. Les matrices ont été multipliées en entiers. Tout mot contenant \(V\) a déterminant nul, donc son rayon est le module de sa trace. Pour le mot tout en \(U\), le rayon vaut 1. La borne à toute longueur provient de la preuve ci-dessus.

## Signes simultanés à l'ordonnée initiale

Supposons ici \(\theta\) transcendante, \(|r_n|\le A/\sqrt n\) sur la queue et \(\sum_n s_n\) convergente, avec \(s_n=\sin(\pi\lambda(\chi\theta)^n)\), \(\chi\in\{1,-1\}\). Notons \(p_n=\chi^n(-1)^{a_n}\), \(\omega_M=\sup_{J\subset[M,\infty)}|\sum_{n\in J}s_n|\), le supremum portant sur les intervalles finis. Pour un \(B>1\) fixé assez grand, il existe \(C,\varepsilon,c>0\) et un pas \(h_0\) tels que la propriété suivante vaut pour chaque \(M\) assez grand. Découpons \([M,BM)\) en cellules de longueur \(L=\max(1,\lceil C\sqrt M\,\omega_M\rceil)=o(\sqrt M)\), avec une éventuelle dernière cellule incomplète. Au moins \(cM/L\) cellules contiennent chacune \(cL\) rangs de chaque signe pour lesquels **tous** les défauts
\[
 p_n\left(\frac{a_{n+h}^2}{a_{n+2h}}-a_n\right),\qquad h\ge h_0 ,
\]
ont ce signe et un module supérieur à \(\varepsilon/\sqrt M\). Les sites sont communs à tous les pas. Le choix \(h=h(n)\) peut donc également dépendre du rang.

En effet \(v_n=\sqrt M\,s_n\) est borné en module par \(A_1=\pi A\), tandis que \(\sum_{[M,BM)}v_n^2\ge c_0 M\) d'après l'énergie locale des restes et \(|s_n|\ge2|r_n|\). Puisque les cellules ont énergie au plus \(A_1^2L\), au moins \(c_1M/L\) d'entre elles ont énergie \(\ge c_2 L\). Dans chacune, \(\sum|v_n|\ge c_2 L/A_1\) et \(|\sum v_n|\le \sqrt M\,\omega_M\le L/C\). Pour \(C\) assez grand, les deux signes portent donc chacun une masse \(\gg L\), ce qui donne \(\gg L\) termes de chaque signe de module supérieur à un seuil fixe. À ces rangs, \(|r_n|\gg M^{-1/2}\) et \(p_n r_n\) a le signe de \(s_n\). Avec \(t=\theta^{-h}\) on a exactement
\[
 \frac{a_{n+h}^2}{a_{n+2h}}-a_n-r_n
   =-2t r_{n+h}+t^2r_{n+2h}+\frac{(r_{n+h}-t r_{n+2h})^2}{a_{n+2h}} .
\]
Pour \(n\ge M\) assez grand, le membre de droite est \(O_\theta(t\sup_{\ell\ge M}|r_\ell|)\), uniformément en \(h\ge1\). On choisit alors \(h_0\) de façon que cette erreur soit inférieure à la moitié du minorant précédent pour \(|r_n|\). La convergence de la série intervient dans la taille des cellules par \(\omega_M\to0\). [Énergie des restes sur chaque queue](Energie-sur-chaque-queue.md) · [Test de convergence ordinaire par trois arrondis](Equilibre-des-innovations.md#un-test-non-linéaire-à-trois-arrondis-et-à-pas-fixe)
