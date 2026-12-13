# Recollement des récurrences locales

Soient \(\theta>1\) transcendante, \(x=\chi\theta\) avec \(\chi\in\{-1,1\}\), et \(\lambda\ne0\). Écrivons \(\lambda\theta^n=a_n+r_n\), avec \(a_n\) entier le plus proche, et supposons que la série de \(s_n=\sin(\pi\lambda x^n)\) converge. Alors \(r_n\to0\). Pour une plage \(I_M=[M,M+L_M)\cap\mathbb N\), posons

\[
E_M=\sum_{n\in I_M}|r_n|,\qquad
V_M=\left(\sum_{n\in I_M}|r_n|^2\right)^{1/2},\qquad
\mu_M=\min\left(\sum_{n\in I_M}(s_n)_+,\ \sum_{n\in I_M}(-s_n)_+\right).
\]

Notons \(R_M=\sup_{n\ge M}|r_n|\) et \(\omega_M\) le supremum des modules des sommes de \(s_n\) sur les intervalles finis de la queue. Sur cette queue, \(|s_n|\ge2|r_n|\), d'où

\[
E_M\le\frac12\left|\sum_{n\in I_M}s_n\right|+\mu_M
\le\omega_M/2+\mu_M,
\qquad V_M^2\le R_M E_M.
\]

On considère des plages avec \(M\to\infty\), \(c_-M\le L_M\le c_+M\) pour \(0<c_-\le c_+<\infty\) fixés, et \(V_M\to0\). Pour la série signée, la condition \(R_M\mu_M\to0\) suffit par l'inégalité précédente et \(\omega_M\to0\). La masse minoritaire peut donc croître. Au taux critique \(r_n=O(n^{-1/2})\), il suffit que \(\mu_M=o(\sqrt M)\). La construction locale donne un polynôme primitif \(P_M\in\mathbb Z[X]\) à coefficient dominant positif, d'ordre \(j_M<k_M\), avec

\[
k_M=2+\left\lceil
\frac{2(M+L_M)\log\theta}{\log(1/V_M)}
\right\rceil=o(M).
\]

Sa récurrence est exacte sur un intervalle de départs obtenu en retirant \(O(k_M)\) rangs aux bords. Les Hankel contigus d'ordre \(j_M\) sont inversibles à ces départs. L'extraction utilise la norme euclidienne des lignes d'erreur, majorée par \(V_M\) dans le premier déterminant et par \(2V_M\) après décalage et soustraction pour la mesure de Mahler. Enfin \(|P_M(\theta)|\le 2^{j_M}\mathcal M(P_M)V_M/(|\lambda|\theta^t)\) à tout départ \(t\) de la récurrence. Ainsi la mesure de Mahler de \(P_M\) est bornée, et il possède une racine \(\alpha_M\) telle que \(|\alpha_M-\theta|\le e^{-cM}\) pour une constante \(c>0\) uniforme. [Extraction en norme quadratique](Energie-minimale-sur-une-plage.md#extraction-du-polynôme-sur-la-plage-de-petite-énergie) · [Construction de la récurrence et de la racine](Equilibre-des-innovations.md#récurrences-locales-sur-les-plages-à-faible-masse-minoritaire)

## Recollement par les arrondis communs

Supposons que deux plages de départs des récurrences \(P_M,P_N\), d'ordres respectifs \(j,k\), aient au moins \(\max(j,k)\) rangs consécutifs communs. Si \(j<k\), les \(j+1\) premières colonnes d'un Hankel contigu d'ordre \(k\) sur ces rangs seraient liées par \(P_M\), alors que cette matrice est inversible. Le cas \(k<j\) est symétrique. Pour \(j=k\), la différence des polynômes après division par leurs coefficients dominants a degré \(<j\). Elle s'annule par le même argument sur un Hankel d'ordre \(j\). La normalisation primitive à coefficient dominant positif donne donc \(P_M=P_N\).

Ainsi, une chaîne infinie de plages \(I_{M_i}\), avec \(M_i\) strictement croissants, ne peut avoir tous ses recouvrements successifs de longueur proportionnelle à \(M_i\). En effet, sur de tels recouvrements la perte \(O(k_{M_i}+k_{M_{i+1}})\) est négligeable, les polynômes se recollent et un polynôme fixe s'annule en \(\theta\) à la limite. Cette exclusion s'applique en particulier si \(M_{i+1}/M_i\le 1+c_- -\varepsilon\) finalement pour un \(\varepsilon>0\).

Le recollement contraint aussi les plages séparées. Supposons \(M_{i+1}/M_i\le B\) pour un \(B\) fixé. Notons \(J_i=[M_i+L_{M_i},M_{i+1})\cap\mathbb N\) l'interstice, vide si les plages se touchent ou se recouvrent, et \(g_i=|J_i|\). L'enveloppe des deux plages reste de longueur proportionnelle à \(M_i\). Son énergie quadratique est au plus

\[
V_{M_i}^2+V_{M_{i+1}}^2+\sum_{n\in J_i}r_n^2.
\]

Si la norme quadratique totale vaut au plus \(\varepsilon_0\) fixée assez petite, le même choix de \(k\), avec \(\log(1/V)\ge\log(1/\varepsilon_0)\), donne \(k\le\delta M_i\) pour un \(\delta>0\) arbitrairement petit fixé. Hadamard annule encore les déterminants entiers de cet ordre. La perte \(O(k)\) laisse à la récurrence sur l'enveloppe un recouvrement suffisant avec chacune des deux plages initiales, qui ont chacune longueur au moins \(c_-M_i\). Le résultat précédent identifie les trois polynômes. Comme \(V_{M_i}^2+V_{M_{i+1}}^2\to0\), **à chaque changement de polynôme** assez tardif on a, pour un \(c_0>0\) uniforme,

\[
\sum_{n\in J_i}r_n^2\ge c_0,\qquad g_iR_{M_i}^2\ge c_0.
\]

Un interstice vide ne permet donc aucun changement sur la queue. Une enveloppe \(R_{M_i}\) nulle rendrait les restes finalement nuls et \(\theta=a_{n+1}/a_n\) rationnelle. Comme il y a une infinité de changements, il y a une infinité d'interstices de longueur \(\gg R_{M_i}^{-2}\), et même \(\gg M_i\) au taux ponctuel \(r_n=O(n^{-1/2})\).

**Compensation dans les interstices.** À chaque changement, la masse absolue des sinus dans \(J_i\) est au moins \(2c_0/R_{M_i}\). En effet, \(|s_n|\ge2|r_n|\ge2r_n^2/R_{M_i}\). La somme signée a module au plus \(\omega_{M_i}\), si bien que chacun des deux signes porte une masse \(\gg 1/R_{M_i}\) pour \(i\) grand. Chaque groupe consécutif d'un signe, après suppression des zéros, a une masse au plus \(\omega_{M_i}\) par Cauchy. Il y a donc \(\gg 1/(R_{M_i}\omega_{M_i})\) groupes de chaque signe dans \(J_i\). La condition \(\omega_{M_i}=0\) impliquerait \(R_{M_i}=0\) en considérant les termes isolés. Au taux critique, cette borne donne \(\gg\sqrt{M_i}/\omega_{M_i}\) groupes de chaque signe, du même ordre que le minorant déjà établi dans les blocs \([M,BM)\). Ici, la minoration se situe dans l'interstice précis où la récurrence change et vaut sans taux ponctuel. [Énergie et signes sur les blocs \([M,BM)\)](Energie-sur-chaque-queue.md#localisation-au-taux-critique-et-série-signée)

## Séparation des racines pour les plages disjointes

Soient \(\alpha_M,\alpha_N\) deux racines choisies par le résultat local, et \(F_M,F_N\) leurs polynômes minimaux primitifs à coefficient dominant positif. Leurs mesures de Mahler sont bornées par celle des polynômes \(P_M,P_N\), et leurs degrés sont au plus \(j_M,j_N\). Si \(\alpha_M\ne\alpha_N\), prenons le polynôme sans racine multiple \(Q=F_MF_N\) lorsque les facteurs diffèrent, et \(Q=F_M\) sinon. Écrivons \(D=\deg Q\).

Dans le Vandermonde de ses racines, divisons les deux lignes correspondantes par \(z^{D-1}\), puis soustrayons-les. Le vecteur \((z^{-(D-1)},\ldots,z^{-1},1)\) et sa dérivée ont des normes euclidiennes uniformément bornées le long du segment reliant \(\alpha_M\) à \(\alpha_N\), car ce segment reste dans un voisinage fixe de \(\theta>1\). La différence de ces deux lignes coûte donc \(O_\theta(|\alpha_M-\alpha_N|)\). Les \(D-2\) autres lignes ont une norme au plus \(\sqrt D\,\max(1,|z|)^{D-1}\). Le discriminant de \(Q\) est un entier non nul. Hadamard et le facteur dominant du discriminant donnent alors

\[
|\alpha_M-\alpha_N|
\ge c_\theta D^{-(D-2)/2}\mathcal M(Q)^{1-D}.
\]

C'est la borne de type Mahler pour ce couple extérieur. Elle économise les facteurs de degré des deux lignes extérieures et conserve un coût logarithmique d'ordre \(D\log D\). [Inégalité générale de Mahler pour la séparation des racines](https://ems.press/content/book-chapter-files/27425#page=6)

Sur une chaîne avec \(M_i<M_{i+1}\le BM_i\), un changement de racine impose donc \(D\log(2D)\gg M_i\), puisque les deux racines sont à distance \(\le e^{-cM_i}\) de \(\theta\). Or les degrés vérifient \(j_M=O(1+M/\log(1/V_M))\). Il existe donc un exposant \(A>0\), dépendant des constantes de la chaîne et de la base, tel qu'un changement impose \(V_{M_j}>M_j^{-A}\) pour au moins un \(j\in\{i,i+1\}\). En particulier, si \(V_{M_i}\le M_i^{-A}\) finalement, même des plages disjointes donnent une racine fixe sur la queue de la chaîne, donc \(\theta\) algébrique. Pour une base transcendante, il faut ainsi une infinité de plages avec

\[
R_M\left(\frac12\left|\sum_{n\in I_M}s_n\right|+\mu_M\right)>M^{-2A}.
\]

Sur les plages dont la somme signée est \(o(M^{-2A}/R_M)\), cette borne impose une masse minoritaire d'ordre au moins \(M^{-2A}/R_M\) à chacun des rangs où elle s'applique. La convergence seule donne seulement \(\omega_M\to0\).

## Raffinement de la mesure de Mahler locale

Dans la preuve locale, gardons le facteur \((2V_M)^{j_M-1}\) plutôt que de le majorer par \(1\) avant la moyenne logarithmique du déterminant. Avec \(h=L_M-O(k_M)\), cela donne

\[
h\log\mathcal M(P_M)+(j_M-1)\log\frac1{2V_M}
\le (M+L_M)\log\theta+O(\log(j_M+1)).
\]

La racine exponentiellement proche montre que \(\log\mathcal M(P_M)\ge\log\theta-O(e^{-cM})\). Comme \(k_M=o(M)\), on peut retirer la contribution \(L_M\log\theta\) dans la borne sur le degré.

\[
(j_M-1)\log\frac1{V_M}\le M\log\theta+o(M).
\]

Plus généralement, si \(q\) racines comptées avec multiplicité tendent vers \(\theta\), la borne à droite devient \([M-(q-1)L_M]\log\theta+o(M)\). En particulier, lorsque \(L_M\ge(1+\varepsilon)M\) pour un \(\varepsilon>0\) fixé, on peut prendre un disque fixe assez petit autour de \(\theta\) dans lequel il n'y a qu'une seule racine. En effet, deux racines dans \(|z-\theta|<\delta\) imposeraient \(\mathcal M(P_M)\ge(\theta-\delta)^2\), incompatible avec la première estimation pour \(2\log(\theta-\delta)>(1+(1+\varepsilon)^{-1})\log\theta\). Cette racine est réelle et simple. En évaluant la récurrence au dernier départ disponible, \(M+L_M-O(k_M)\), puis en minorant les facteurs correspondant aux autres racines par \(\delta\), on obtient

\[
|\alpha_M-\theta|\le \exp\bigl(-(M+L_M)\log\theta+o(M)\bigr).
\]

## Nombre de plages de signe

Soit \(K(N)\) le nombre de groupes consécutifs de signes des \(s_n\) jusqu'au rang \(N-1\), après suppression des zéros. Pour \(J\) fixé sur la queue, la masse absolue de chaque groupe après \(J\) est au plus \(\omega_J\). Son énergie est donc au plus \(\omega_J^2\), d'où

\[
 \sum_{n<N}s_n^2\le\sum_{n<J}s_n^2+(K(N)+1)\omega_J^2.
\]

La minoration en double logarithme de l'énergie des restes vaut aussi pour les sinus, puisque \(|s_n|\ge2|r_n|\) sur la queue. En divisant par \(\log\log N\), puis en faisant tendre \(J\) vers l'infini, on trouve \(K(N)/\log\log N\to\infty\). Si les restes gardent un signe sur la queue, cette minoration porte directement sur les changements du masque \(\chi^n(-1)^{a_n}\). Une fréquence positive et même périodique des changements de signe est compatible avec le critère analytique de Cauchy, comme le montre la série abstraite de termes \((-1)^n/\sqrt{n+1}\). Ce témoin concerne les signes et les sommes, sans réalisation par des arrondis d'orbite commune. [Minoration de l'énergie en double logarithme](Energie-double-logarithme.md) · [Borne locale au taux critique](Energie-sur-chaque-queue.md#localisation-au-taux-critique-et-série-signée)
