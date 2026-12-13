# Parité des arrondis et sommes par blocs périodiques

Soient \(x=\chi\theta\), \(\chi\in\{-1,1\}\), \(\theta>1\) et \(\lambda\ne0\). Écrivons \(\lambda\theta^n=a_n+r_n\), avec \(a_n\in\mathbb Z\) et \(r_n\to0\). Supposons que \(a_n\bmod2\) est finalement périodique. Choisissons une période \(d\) de cette queue, paire si \(\chi=-1\), de sorte que \(\chi^d=1\). Soit \(b_j\) la parité des \(a_n\) pour les grands rangs \(n\equiv j\pmod d\), prolongée périodiquement. Notons \(S\) le décalage en avant.

## Formule des blocs et critère modulo \(1\)

Pour \(P\in\mathbb Z[X]\), considérons l'ordonnée \(y_P=\pi\lambda P(\theta)\) et posons

\[
u_n=(P(S)r)_n,\qquad q_{P,j}=\chi^j(-1)^{(P(S)b)_j},\qquad
C_P(X)=\sum_{j=0}^{d-1}q_{P,j}X^j.
\]

L'entier \((P(S)a)_n\) et le reste \(u_n\) ont pour somme \(\lambda P(\theta)\theta^n\). Par imparité du sinus, sur la queue on a donc

\[
\sin(y_P x^n)=q_{P,n\bmod d}\sin(\pi u_n).
\]

Si \(u\in\ell^3\), le remplacement du sinus par son terme linéaire laisse une erreur absolument sommable. En particulier, \(r\in\ell^3\) suffit simultanément pour tout \(P\). Comme \(u_n\to0\), les sommes partielles prises aux fins de blocs de longueur \(d\) et celles prises à tout rang ont le même caractère de convergence. Le bloc linéarisé, sans le facteur \(\pi\), vaut

\[
B_m=\sum_{j=0}^{d-1}q_{P,j}u_{dm+j}=\bigl((C_PP)(S)r\bigr)_{dm}.
\]

Puisque les coefficients du polynôme \(C_PP\) sont entiers, pour \(M>m_0\) avec \(dm_0\) dans la queue périodique,

\[
\sum_{m=m_0}^{M-1} B_m\equiv
\rho_P\bigl(\theta^{dM}-\theta^{dm_0}\bigr)\pmod1,
\qquad \rho_P=\frac{\lambda P(\theta)C_P(\theta)}{\theta^d-1}.
\]

**Critère sur papier.** Sous \(P(S)r\in\ell^3\), la série à \(y_P\) converge si et seulement si \(\rho_P\theta^{dM}\) converge dans \(\mathbb R/\mathbb Z\). En effet, \(B_m\to0\). Quand les sommes de blocs convergent modulo \(1\), elles entrent finalement dans les translatés entiers d'un petit intervalle autour d'un représentant de la limite. Pour un intervalle de longueur inférieure à \(1/2\), les sauts \(B_m\to0\) finissent par maintenir les sommes dans un même translaté. Elles convergent donc dans \(\mathbb R\).

Lean vérifie le relèvement pour toute suite réelle dont les accroissements tendent vers zéro. Son application à la congruence ci-dessus et la comparaison cubique sont ici démontrées sur papier. [Déclaration compilée](Pisot.lean#L1399)

La limite dans le cercle peut être non nulle. Avec \(\theta=3\), \(\lambda=1\), \(\chi=1\), \(d=1\) et \(P=1\), on a \(C_1=-1\) et \(\rho_1=-1/2\). Tous les sinus sont nuls, tandis que \(\rho_1\theta^M\equiv1/2\pmod1\).

## Classification des polynômes à période fixée

Posons \(R_d=\mathbb Z[X]/(X^d-1)\). Pour l'orbite considérée, définissons

\[
L_d=\left\{[Q]\in R_d:\sum_{m\ge0}(Q(S)r)_{dm}\text{ converge}\right\}.
\]

Cette définition est indépendante du représentant. Ajouter \((X^d-1)H\) à \(Q\) ajoute une différence télescopique de \((H(S)r)_{dm}\), qui tend vers zéro. Le groupe additif \(L_d\) est saturé dans \(R_d\). Si \(k[Q]\in L_d\) pour un entier \(k\ne0\), la division des sommes partielles par \(k\) donne \([Q]\in L_d\). Le passage de \([Q]\) à \([XQ]\) change les résidus de rang échantillonnés. La stabilité de \(L_d\) par cette opération ne découle pas de la translation des blocs.

Sous \(r\in\ell^3\), la classification sur l'orbite est

\[
\sum_n\sin(y_Px^n)\text{ converge}
\quad\Longleftrightarrow\quad [C_PP]\in L_d.
\]

Le masque \(C_P\) dépend de la classe de \(P\) modulo \((2,X^d-1)\). Pour une telle classe fixée et son masque \(C\), il reste à tester la classe entière de \(P\) modulo \(X^d-1\) par l'application \([P]\mapsto[CP]\). La fibre est vide ou constitue une classe affine du groupe \(2R_d\cap\{[Q]:[CQ]\in L_d\}\). En particulier, un même mot de parité du filtre ne suffit pas à décider la convergence.

Lorsque l'ordonnée initiale \(\pi\lambda\) est convergente, \([C_1]\in L_d\). La saturation donne alors la garantie

\[
[C_PP]\in\mathbb Q\cdot[C_1]
\quad\Longrightarrow\quad \sum_n\sin(y_Px^n)\text{ converge},
\]

où la droite est prise dans \(\mathbb Q[X]/(X^d-1)\). En particulier, si \(P\equiv cX^i\pmod{X^d-1}\) avec \(c\) impair, le masque vérifie \([C_P]=\chi^i X^{-i}[C_1]\). On obtient \([C_PP]=c\chi^i[C_1]\). La classe nulle \([C_PP]=0\) donne aussi la convergence sans hypothèse sur l'ordonnée initiale.

**Portée exacte sur les phases libres.** Fixons le mot \(b\) et omettons la relation géométrique entre \(a_n\) et \(r_n\). Parmi les suites abstraites \(r\in\ell^3\) pour lesquelles la série masquée initiale converge, la garantie précédente vaut pour tout \(r\) exactement lorsque \([C_PP]\in\mathbb Q\cdot[C_1]\). Sinon, les vecteurs rationnels de coefficients de ces deux classes ne sont pas proportionnels. On peut choisir \(v\in\mathbb R^d\) orthogonal au vecteur de \([C_1]\) et avec \(\langle[C_PP],v\rangle\ne0\). Prenons \(r_{dm+j}=v_j(m+1)^{-1/2}\), en réduisant l'échelle de \(v\) si nécessaire. Pour tout polynôme fixe \(Q\), on a

\[
(Q(S)r)_{dm}=\langle[Q],v\rangle(m+1)^{-1/2}+O_Q((m+1)^{-3/2}).
\]

En effet, chaque décalage fixe de bloc modifie \((m+1)^{-1/2}\) de \(O((m+1)^{-3/2})\). Les blocs linéarisés initiaux ont une série convergente et ceux du filtre \(P\) divergent. Par exemple, pour \(d=3\), \(\chi=1\), \(C_1=1+X-X^2\) et \(v=(1,1,2)\), le groupe abstrait \(L_d\) contient \([C_1]\), tandis que \(\langle[XC_1],v\rangle=2\). Cet exemple justifie la distinction entre saturation et stabilité par \(X\), sans établir ce que peut faire une orbite arithmétique.

## Garantie indépendante du mot de parité

Fixons \(P\) et \(d\). Soit \(e\mid d\) la plus petite période commune des vecteurs de \(V=\operatorname{im}(P(S)\colon\mathbb F_2^d\to\mathbb F_2^d)\). De façon équivalente, \(e\) est le plus petit diviseur de \(d\) tel que

\[
X^d-1\mid(X^e-1)\overline P\quad\text{dans }\mathbb F_2[X],
\]

où \(\overline P\) est la réduction modulo \(2\). Alors \([C_PP]=0\) pour tout mot de parité de période divisant \(d\) si et seulement si \(X^e-\chi^e\mid P\) dans \(\mathbb Z[X]\).

En effet, les coordonnées \(v\mapsto v_j\) de \(V\) sont égales exactement quand les indices ont la même classe modulo \(e\), par invariance cyclique. Les caractères associés \(v\mapsto(-1)^{v_j}\), distincts pour les \(e\) classes, sont orthogonaux sur \(V\). Les masques \((\chi^j(-1)^{v_j})_j\), pour \(v\in V\), engendrent donc tous les vecteurs de la forme \((\chi^j f(j\bmod e))_j\). Dans la transformée de Fourier discrète, ce sous-espace a précisément pour fréquences les racines \(\zeta\) telles que \(\zeta^e=\chi^e\). La multiplication par \(P\) annule tous les masques modulo \(X^d-1\) si et seulement si \(P(\zeta)=0\) à ces fréquences, ce qui donne la divisibilité. Lorsque tous les coefficients de \(P\) sont pairs, on retrouve \(e=1\) et la condition \(P(\chi)=0\).

## Un écart au seuil cubique

La linéarisation n'exige que \(P(S)r\in\ell^3\) pour le filtre testé. Une autre condition suffit à comparer deux filtres congrus. Si \(P-Q=(X^d-1)H\), leurs masques coïncident et la série des blocs de la différence linéaire télescope. Écrivons \(u=P(S)r\), \(v=Q(S)r\) et \(e=u-v\). Alors

\[
|\sin(\pi u_n)-\sin(\pi v_n)-\pi e_n|\le C|e_n|(|u_n|+|v_n|)^2.
\]

Si ce majorant est sommable, les deux séries ont le même caractère de convergence, même en l'absence de \(r\in\ell^3\).

**Témoin abstrait.** Prenons \(d=1\), \(\chi=1\), un mot de parité constant pair et des blocs de cinq restes

\[
(r_{5m},\ldots,r_{5m+4})=w_m(0,1,2,-1,-2),\qquad
w_m=\tfrac18(m+1)^{-1/3}.
\]

Pour \(P_0=1\), chaque bloc de sinus s'annule exactement. Pour \(P_1=2X-1\), les blocs de \(P_1(S)r\) sont \(w_m(2,3,-4,-3,2)\). Leurs termes ont somme nulle et la somme de leurs cubes vaut \(-48w_m^3\). Le bloc des sinus vaut donc \(8\pi^3w_m^3+O(w_m^5)\), et la série diverge. Pourtant \(P_0\) et \(P_1\) ont les mêmes réductions modulo \(2\) et modulo \(X-1\). Les restes sont de l'ordre du seuil cubique et ne sont pas dans \(\ell^3\).

Les zéros aux rangs \(0\) et \(5\) forceraient \(\theta^5\in\mathbb Q\) pour une réalisation par une orbite commune. Comme les restes tendent vers zéro, une telle base algébrique serait de Pisot et les erreurs décroîtraient géométriquement. Le témoin fixe donc la limite de la classification analytique sans contrôle cubique et laisse ouverte son extension à une véritable orbite. [Cas algébrique du théorème de Pisot](Recherche.md#théorèmes-publiés)

## Phase affine et demi-phase

Posons \(\beta=\theta^d\), et reprenons la notation \(\rho_P\) de la formule des blocs. Sous \(P(S)r\in\ell^3\), la convergence à \(y_P\) équivaut à l'existence de la phase \(\lim_m \rho_P\beta^m\) dans \(\mathbb R/\mathbb Z\).

**Somme linéarisée dans le cas Pisot.** Si \(\theta\) est de Pisot, dans le corps \(K=\mathbb Q(\theta)\) on a sur la queue \(a_n=\operatorname{Tr}_{K/\mathbb Q}(\lambda\theta^n)\). En sommant les contributions géométriques des plongements autres que l'identité, pour \(dm_0\) dans cette queue et celle de la parité, on obtient

\[
\sum_{m\ge m_0}B_m
=\operatorname{Tr}_{K/\mathbb Q}(\rho_P\beta^{m_0})-\rho_P\beta^{m_0}.
\]

En effet, \(B_m=-\sum_{\sigma\ne\mathrm{id}}\sigma(\lambda P(\theta)C_P(\theta)\beta^m)\). Les accroissements de \(\operatorname{Tr}_{K/\mathbb Q}(\rho_P\beta^m)\) sont entiers sur la queue, donc la phase vaut \(\operatorname{Tr}_{K/\mathbb Q}(\rho_P\beta^{m_0})\bmod 1\). La formule porte sur les blocs linéarisés, avec la normalisation sans facteur \(\pi\). [Formule de trace de Pisot–Vijayaraghavan, exposée par Kwapisz](https://doi.org/10.4153/CMB-2006-010-9)

**Phases possibles en base algébrique.** Soient \(\rho\ne0\) et \(\beta>1\) algébrique. Si \(\rho\beta^m\to\alpha\) dans \(\mathbb R/\mathbb Z\), les différences successives montrent que \(\|(\beta-1)\rho\beta^m\|_{\mathbb Z}\to0\). Le théorème de Pisot–Vijayaraghavan impose donc que \(\beta\) soit de Pisot. Notons \(p_\beta\) son polynôme minimal et choisissons des entiers \(k_m\) tels que \(\rho\beta^m-k_m\to\alpha_0\), où \(\alpha_0\) représente \(\alpha\). Alors \(p_\beta(S)k_m\to-p_\beta(1)\alpha_0\). Le membre de gauche étant entier, \(p_\beta(1)\alpha=0\) dans le cercle. [Kwapisz, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

Réciproquement, pour chaque base de Pisot \(\beta\), la construction publiée de Dubickas prend \(\rho_*=[p_\beta'(\beta)(\beta-1)]^{-1}\). La décomposition en fractions simples donne

\[
\operatorname{Tr}_{\mathbb Q(\beta)/\mathbb Q}(\rho_*\beta^j)
=-\frac{1}{p_\beta(1)}
\qquad (0\le j<\deg p_\beta).
\]

La récurrence unitaire conserve cette classe modulo \(1\), et les contributions des conjugués tendent vers zéro. Les multiples entiers de \(\rho_*\) réalisent donc toutes les classes annulées par \(p_\beta(1)\), y compris la classe nulle, obtenue avec \(|p_\beta(1)|\rho_*\). Il s'agit des limites dans le cercle, où les deux extrémités de l'intervalle des parties fractionnaires représentent la même classe. [Dubickas, théorèmes 2–4 et formule (5)](https://www.dml.cz/bitstream/handle/10338.dmlcz/107991/ArchMathRetro_042-2006-2_6.pdf)

**Demi-phase à l'ordonnée initiale.** Prenons \(P=1\), écrivons \(\rho=\rho_1\) et notons \(\kappa=\sum_{j<d} b_j\) le nombre d'arrondis impairs dans un cycle. Le bloc des entiers signés

\[
A_m=\sum_{j<d}\chi^j(-1)^{b_j}a_{dm+j}
\]

vérifie \(A_m\equiv\kappa\pmod2\), tandis que \(\rho(\beta^{m+1}-\beta^m)=A_m+B_m\). Si \(\rho\beta^m\) converge dans le cercle, prenons un relèvement \(\rho\beta^m-k_m\to\alpha_0\) comme ci-dessus. Alors \(k_{m+1}-k_m=A_m\) sur la queue, car leur différence est entière et tend vers zéro. Ainsi \(k_m-\kappa m\) a finalement une parité constante, et

\[
\frac{\rho}{2}\beta^m-\frac{\kappa m}{2}
\quad\text{converge dans }\mathbb R/\mathbb Z.
\]

La réciproque suit en multipliant par \(2\). Lorsque \(\kappa\) est pair, la demi-phase \((\rho/2)\beta^m\) converge. Lorsque \(\kappa\) est impair, ses deux sous-suites de rang pair et impair ont des limites séparées par \(1/2\) dans le cercle.

**Répétition sur un segment fini.** Supposons seulement qu'un mot de parité \(w\in\{-1,1\}^h\) se répète \(L\) fois à partir du rang \(N\), au sens où \((-1)^{a_{N+\ell h+j}}=w_j\) pour \(0\le\ell<L\) et \(0\le j<h\). Posons

\[
D_w(X)=\sum_{j<h}w_jX^j,\qquad
\rho_w=\frac{\lambda x^N D_w(x)}{x^h-1},\qquad
z_\ell=\rho_w(x^{h\ell}-1),\qquad
\kappa_w=\#\{j:w_j=-1\}.
\]

Le préfixe linéarisé au bout de \(\ell\) blocs est

\[
S_\ell=\sum_{i<\ell h}\chi^{N+i}w_{i\bmod h}r_{N+i}.
\]

La somme géométrique donne \(S_\ell\equiv z_\ell-\ell\kappa_w\pmod2\), car chaque bloc d'entiers pondérés a parité \(\kappa_w\). La formule utilise \(x\) et vaut aussi quand \(x<0\) et \(h\) est impair.

Soient \(R=\max_{N\le n<N+hL}|r_n|\), \(E=\sum_{N\le n<N+hL}|r_n|^3\), et \(0\le\varepsilon<1\). Si \(\operatorname{dist}(z_\ell,\ell\kappa_w+2\mathbb Z)\le\varepsilon\) pour tout \(0\le\ell\le L\) et \(hR<2-2\varepsilon\), alors \(|S_\ell|\le\varepsilon\) pour tout \(\ell\). En effet, \(S_0=0\), chaque \(S_\ell\) appartient à un translaté de \([-\varepsilon,\varepsilon]\) par \(2\mathbb Z\), et un saut d'au plus \(hR\) ne peut atteindre un autre translaté. En posant \(T_i=\sum_{n=N}^{N+i-1}\sin(\pi\lambda x^n)\), on obtient

\[
\max_{0\le i\le hL}|T_i|
\le\pi\varepsilon+\pi hR+\frac{\pi^3}{6}E.
\]

Le terme \(\pi hR\) couvre un éventuel bloc incomplet et \(\pi^3E/6\) est l'erreur de linéarisation. Inversement, à chaque fin de bloc,

\[
\operatorname{dist}(z_\ell,\ell\kappa_w+2\mathbb Z)
\le \frac{|T_{\ell h}|}{\pi}+\frac{\pi^2}{6}E.
\]
