# Approcher la base lorsque le petit facteur change

Soient \(x\) réel avec \(|x|>1\), \(\beta=x^2\), \(\lambda\ne0\), et \(P_1,\ldots,P_q\in\mathbb Z[X]\) de degrés au plus \(D\), tous non nuls en \(x\). Posons
\[
d_{i,n}=\|\lambda P_i(x)\beta^n\|_{\mathbb Z},\qquad \delta_n=\min_i d_{i,n}.
\]
Les déductions ci-dessous sont sur papier. Le choix du facteur réalisant le minimum est libre à chaque rang. L'application à la série utilise \(P_1=X^2-1,\ P_2=X,\ P_3=X-1-X^2\). [Critère de convergence à l'ordonnée décalée](Compensation-sur-deux-termes.md)

## Comparaison rationnelle

Posons \(E=D+2\). Pour un rationnel réduit \(z=u/v\) assez proche de \(x\), avec \(v\ge2\), choisissons au rang \(n\) un indice \(s_n\) réalisant le minimum et un entier \(a_n\) à distance \(\delta_n\) de \(\lambda P_{s_n}(x)\beta^n\). On a \(0<|a_n|\asymp\beta^n\) uniformément pour \(n\) assez grand. Pour \(i=s_n,\ j=s_{n+1}\), formons
\[
F_n(Z)=a_{n+1}P_i(Z)-Z^2 a_n P_j(Z).
\]
En \(Z=x\), les deux termes principaux se compensent. La borne sur la dérivée de ce polynôme dans un voisinage fixe de \(x\) donne
\[
|F_n(z)|\le C\bigl(\delta_n+\delta_{n+1}+\beta^n|x-z|\bigr). \tag{1}
\]
Comme \(v^EF_n(z)\) est entier, un membre de droite strictement inférieur à \(v^{-E}\) force \(F_n(z)=0\).

Supposons \(F_n(z)=0\) sur \(\ell\) rangs consécutifs à partir de \(t\). Les entiers \(B_i=v^D P_i(z)\) sont non nuls dès que \(z\) est assez proche de \(x\), et de module au plus \(C_1 v^D\). En multipliant les rapports successifs on obtient
\[
v^{2\ell}a_{t+\ell} B_{s_t}=u^{2\ell}a_t B_{s_{t+\ell}}.
\]
La coprimalité de \(u,v\) donne donc
\[
v^{2\ell}\mid a_t B_{s_{t+\ell}},\qquad
2\ell\log v\le D\log v+t\log\beta+C_2. \tag{2}
\]
Cette divisibilité concerne aussi les plages où les facteurs changent à tous les rangs.

**Vérifié en Lean.** En posant \(b_j=B_{s_{t+j}}\), les égalités sur les arêtes prennent la forme \(v^2a_{t+j+1}b_j=u^2a_{t+j}b_{j+1}\). Les lemmes compilés \(\texttt{Pisot.squared_ratio_cross_mul_telescoping}\) et \(\texttt{Pisot.pow_dvd_mul_of_squared_ratio_chain}\) donnent respectivement l'égalité aux extrémités et la divisibilité dans (2), sous \(b_j\ne0\) et, pour la seconde conclusion, la coprimalité de \(u,v\). Les estimations de cette note sont des déductions sur papier. [Déclarations Lean](Pisot.lean)

**Proposition 1.** Si \(\delta_n=O(\beta^{-\alpha n})\) pour \(\alpha>0\), il existe \(c>0\) tel que pour tout rationnel réduit de dénominateur assez grand,
\[
|x-u/v|\ge c\,v^{-E(1+1/\alpha)}.
\]
En particulier l'exposant d'irrationalité de \(x\) irrationnel est au plus \(4+4/\alpha\) pour les trois facteurs de la série.

**Preuve.** Prenons \(t=\lceil\log_\beta(Kv^{E/\alpha})\rceil\), avec \(K\) assez grand pour que la contribution des deux erreurs dans (1) soit au plus \(v^{-E}/3\). Fixons un entier \(\ell>(D+E/\alpha)/2\). Si \(|x-z|<c\,v^{-E(1+1/\alpha)}\), choisir \(c>0\) assez petit en fonction de \(K,\ell\) rend la contribution restante inférieure à \(v^{-E}/3\) sur les \(\ell\) arêtes. Or (2) donnerait \(v^{2\ell}\ll v^{D+E/\alpha}\), impossible quand \(v\) est grand.

## Une obstruction qui demande seulement la sommabilité du minimum

**Proposition 2.** Pour \(x\) irrationnel, notons \(u_k/v_k\) ses réduites. Pour tout \(s>0\), en omettant les premiers termes,
\[
\sum_n\delta_n^s<\infty\quad\Longrightarrow\quad
\sum_k\frac{\log v_k}{v_k^{Es}}\log\log v_{k+1}<\infty. \tag{3}
\]

**Preuve.** Écrivons \(b=\log\beta>0\). Prenons les blocs disjoints de bornes \(m=1+\lfloor(\log v_k)/(2b)\rfloor\) et \(N=\lfloor(\log v_{k+1})/(2b)\rfloor\). Pour \(v=v_k,\ v_{k+1}\ge v^{2E}\), la dérive dans (1) vérifie
\[
\beta^N|x-u_k/v|\le (v\sqrt{v_{k+1}})^{-1}\le v^{-E-1}.
\]
Toute arête non nulle de \([m,N)\) touche donc un rang où \(\delta_n\ge c_0 v^{-E}\), avec \(c_0>0\) fixe. Chaque rang touche au plus deux arêtes.

Posons \(d=1+b/(2\log v)\) et \(A=((D+2)\log v+C_2)/b\), quitte à augmenter \(C_2\). Par (2), une plage nulle commençant en \(t\), suivie d'une arête de coupure, avance au plus jusqu'à \(t'\) avec \(t'+A\le d(t+A)\). S'il y a \(B\) coupures, \(N+A\le d^{B+1}(m+A)\), y compris pour la dernière plage, éventuellement vide. Comme \(m+A\ll\log v,\ N+A\gg\log v_{k+1}\) et \(\log d\le b/(2\log v)\), il vient, avec \(C_3>1\) fixe,
\[
\sum_{m\le n\le N}\delta_n^s
\ge \frac{c_0^s}{2v^{Es}}\left[
\frac{2\log v}{b}\log^+\!\left(\frac{\log v_{k+1}}{C_3\log v}\right)-1\right].
\]
Ici \(\log^+t=\max(0,\log t)\). On somme sur les blocs. Remplacer le logarithme tronqué par \(\log\log v_{k+1}\) ajoute au plus \(\log(C_3\log v)\) par logarithme. Aux indices écartés, \(\log\log v_{k+1}\le\log(2E\log v)\). Les corrections pondérées sont sommables puisque les \(v_k\) croissent au moins comme les nombres de Fibonacci. Cela prouve (3). [Cas d'un seul multiplicateur et construction par fractions continues](Approximations-rationnelles.md)

**Application au produit.** Pour les trois polynômes indiqués en tête, \(\delta_n^3\le d_{1,n}d_{2,n}d_{3,n}\). Ainsi la sommabilité du produit impose (3) avec \(Es=12\). Pour \(w=[2;c_1,c_2,\ldots]\) défini par \(c_1=2,\ c_{k+1}=2^{\,2^{\,2^{v_k}}}\), on a \(\log\log v_{k+1}\gg 2^{v_k}\). À cette abscisse, le produit a donc une somme infinie pour **tout** \(\lambda\ne0\). Cela exclut ce mécanisme de convergence à l'ordonnée décalée. La convergence de la série signée et l'existence d'une orbite dont les distances tendent simplement vers zéro restent ouvertes à cette abscisse.

## Comparaison avec les algébriques de degré fixé

**Proposition 3.** Supposons \(\delta_n=O(\beta^{-\alpha n})\), \(\alpha>0\). Pour tout \(d\) fixé, il existe \(A_d<\infty\) tel que
\[
|x-\gamma|\ge H(\gamma)^{-A_d}
\]
pour tout réel algébrique \(\gamma\) de degré au plus \(d\) et de hauteur naïve suffisamment grande, sous l'hypothèse qu'aucun quotient de deux conjugués distincts de \(\gamma\) n'est une racine de l'unité. Ici \(H\) est le maximum des valeurs absolues des coefficients du polynôme minimal primitif entier.

**Preuve.** Fixons le degré exact \(e\le d\), posons \(K=\mathbb Q(\gamma),\ \xi=\gamma^2,\ H=H(\gamma)\) et prenons \(\gamma\) assez proche de \(x\) pour que les \(P_i(\gamma)\) soient non nuls. Soit \(M=W(q,e)\) dans le théorème fini de van der Waerden, avec \(M=1\) pour \(e=1\). Dans tout mot de \(M\) couleurs, les \(M\) éléments
\[
v_j=\xi^j P_{s_{t+j}}(\gamma),\qquad 0\le j<M,
\]
engendrent \(K\) sur \(\mathbb Q\). En effet, sur une progression monochromatique de longueur \(e\) et de pas \(h\), ils contiennent un multiple commun non nul de \(1,\xi^h,\ldots,\xi^{(e-1)h}\). Les images de \(\gamma^{2h}\) par les \(e\) plongements sont distinctes par hypothèse, donc ces puissances forment une base. [Théorème de van der Waerden](https://opentext.uleth.ca/Ramsey/sec_proof_vdW.html)

Travaillons sur des fenêtres de longueur \(M+1\). Dans une base extraite des \(M\) premières colonnes, les coordonnées rationnelles des autres colonnes ont numérateurs et dénominateurs \(O(H^{C})\) pour un \(C\) fixe. En effet, on applique les \(e\) plongements puis la règle de Cramer. Le déterminant de la matrice des plongements d'une base est non nul par séparabilité. Les entrées, les déterminants et leurs inverses non nuls ont hauteur logarithmique absolue \(O(\log H)\), car les tailles des matrices, les exposants \(j\) et les \(P_i\) sont fixés. Pour un rationnel réduit, cette hauteur est le logarithme du maximum du numérateur en module et du dénominateur. En chassant les dénominateurs, on obtient des relations qui engendrent toutes les dépendances sur \(\mathbb Q\), à coefficients entiers \(O(H^{C_0})\), avec \(C_0\) indépendant de la fenêtre. [Propriétés de la hauteur absolue, Waldschmidt, § 3.2](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/dalag.pdf#page=95)

Le remplacement de \(a_{t+j}\) par \(\lambda\beta^t v_j\), pour \(0\le j\le M\), a une erreur
\[
O\bigl(\beta^{-\alpha t}+\beta^t|x-\gamma|\bigr)
\]
par la borne sur \(\delta\) et le théorème des accroissements finis appliqué aux polynômes \(Z^{2j}P_i(Z)\). Si cette quantité multipliée par \((M+1)H^{C_0}\) tend vers zéro, toute relation entière de la famille précédente s'annule aussi sur les \(a_{t+j}\). Il existe alors une forme \(\mathbb Q\)-linéaire \(L_t\) sur \(K\) vérifiant \(L_t(v_j)=a_{t+j}\) sur toute la fenêtre. Deux fenêtres successives ont \(M\) indices communs qui engendrent le corps dans les coordonnées de la seconde. Donc \(L_{t+1}(y)=L_t(\xi y)\).

Écrivons \(L_t(y)=\operatorname{Tr}_{K/\mathbb Q}(\eta_t y)\) grâce à la non-dégénérescence de la trace. Les \(a_{t+j}\) sont non nuls pour \(t\) assez grand, donc \(\eta_t\ne0\). Le même système des plongements, avec cette fois les \(a_{t+j}\) comme second membre, donne
\[
h(\eta_t)\le C_4(\log H+t\log\beta+1),
\]
où \(h\) est la hauteur logarithmique absolue. La constante est indépendante de la longueur d'une plage de fenêtres. Si les fenêtres se recollent de \(T\) à \(T+L\), alors \(\eta_{T+L}=\xi^L\eta_T\) et
\[
2L h(\gamma)\le h(\eta_{T+L})+h(\eta_T)
\le C_4\bigl(2\log H+(2T+L)\log\beta+2\bigr). \tag{4}
\]
La formule de Mahler donne \(e\,h(\gamma)\ge\log H-e\log2\).

Choisissons \(\kappa>(C_0+1)/\alpha\), puis \(T=\lceil\kappa\log H/\log\beta\rceil\). En divisant (4) par \(\log H\), on voit qu'elle est impossible pour \(H\) grand dès que \(L\) est un entier **fixé** avec \(2L/e>C_4(2+2\kappa)\). Prenons un tel \(L\). Si \(|x-\gamma|<H^{-(C_0+\kappa+1)}\), l'erreur de transfert multipliée par \(H^{C_0}\) tend pourtant vers zéro sur toutes ces fenêtres. Cette contradiction conclut pour le degré \(e\). Un maximum sur \(e\le d\) suffit.

**Variante sommable.** Fixons \(s>0\). Sous \(\sum_n\delta_n^s<\infty\), pour toute suite d'approximants satisfaisant la même hypothèse sur les conjugués et tels que \(H\to\infty,\ \varepsilon=|x-\gamma|\to0,\ \varepsilon>0\), on a
\[
(\log H)\log\log(1/\varepsilon)=o(H^{C_0 s}). \tag{5}
\]
On peut prendre le même \(C_0>0\) que pour les relations de fenêtres, augmenté si nécessaire et majoré sur les degrés considérés.

En effet, \(u^s\#\{n:\delta_n>u\}\to0\) lorsque \(u\downarrow0\), en séparant un préfixe fini et une queue de somme arbitrairement petite. Prenons \(u=cH^{-C_0}\) avec \(c>0\) assez petit pour le transfert. Une fenêtre est mauvaise lorsqu'un de ses \(M+1\) indices dépasse \(u\). Il y en a au plus \(B=o(H^{C_0s})\), puisqu'un indice appartient à au plus \(M+1\) fenêtres. Si \(\varepsilon\le H^{-2C_0-2}\), prenons \(N=\lfloor\log(1/\varepsilon)/(2\log\beta)\rfloor\). Pour les fenêtres commençant jusqu'en \(N\), on a \(\beta^N\varepsilon\le H^{-C_0-1}\), et la contribution des erreurs aux relations est \(O(c)\) sur une bonne fenêtre. Les relations y sont donc exactes.

Posons \(a=\log H\). En absorbant le terme \(C_4L\log\beta\) de (4) au moyen de \(e h(\gamma)\ge a-e\log 2\), une plage de bonnes fenêtres commençant en \(t\), suivie d'une coupure, avance d'au plus \(C(1+t/a)\), avec \(C\) fixe. L'ajout d'une unité à \(C\) couvre les plages vides et les extrémités. À partir de \(t_0\) fixé assez grand pour que les arrondis soient non nuls, l'itération donne
\[
a\log\!\left(\frac{N+a}{t_0+a}\right)\le a(B+1)\log(1+C/a)\le C(B+1).
\]
Le passage au membre de gauche de (5) coûte \(O(a\log(a+2))\). Lorsque \(\varepsilon>H^{-2C_0-2}\), ce dernier majorant vaut directement. Ceci prouve (5).

**Une abscisse transcendante d'exposant d'irrationalité fini.** Pour \(x=w+\sqrt2\) avec le \(w\) ci-dessus, les approximants \(\gamma_k=u_k/v_k+\sqrt2\), où \(u_k/v_k\) désigne ici la réduite de \(w\), sont quadratiques. Leurs deux conjugués sont positifs et distincts pour \(k\) grand. Leur polynôme primitif est \((v_kX-u_k)^2-2v_k^2\), de hauteur \(\asymp v_k^2\). Or \(\varepsilon_k<1/(v_kv_{k+1})\), donc \(\log\log(1/\varepsilon_k)\gg 2^{v_k}\), en contradiction avec (5) pour tout \(s>0\). À cette base aussi, pour tout \(\lambda\ne0\), le minimum des trois distances est hors de tous les \(\ell^s\) et le produit a une somme infinie. La condition (3) portant seulement sur les réduites de \(x\) est satisfaite pour tout \(s>0\), car l'exposant d'irrationalité de \(x\) est fini. [Preuve de la borne sur l'exposant d'irrationalité](Approximations-rationnelles.md#un-exemple-que-lapproximation-rationnelle-seule-ne-détecte-pas)
