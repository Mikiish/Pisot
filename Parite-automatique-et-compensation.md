# Parité des arrondis et compensation des sinus consécutifs

Soient \(\theta>1\) transcendant, \(\lambda=y/\pi\ne0\), \(x=\chi\theta\) avec \(\chi=\pm1\), et \(r_n=\lambda\theta^n-a_n\to0\) avec \(a_n\in\mathbb Z\). Posons \(s_n=\sin(yx^n)\), \(b_n=(-1)^{a_n}\). Les propositions ci-dessous sont démontrées sur papier. Elles utilisent une minoration en double logarithme déjà établie sur papier dans le projet pour toute véritable orbite transcendante. [Borne pour les restes, formule (3)](Energie-double-logarithme.md#spectre-lorsque-lénergie-est-de-lordre-du-double-logarithme)

## Une borne uniforme pour les prédictions de la parité

Fixons une base entière \(k\ge2\) et une borne \(Q\ge1\). On considère les masques de signes \(q\) dont le \(k\)-noyau \(\{(q_{k^e n+j})_{n\ge0}:e\ge0,\ 0\le j<k^e\}\) a au plus \(Q\) éléments. Le théorème du noyau fini caractérise les suites automatiques. Posons
\[
 F_N=\sum_{0\le n<N-1}|s_{n+1}+s_n|^2,\qquad
 M_N=\inf_q\sum_{\substack{0\le n<N\\q_n\ne b_n}}s_n^2 .
\]
Le meilleur prédicteur peut changer avec \(N\). Pour toute puissance \(d=k^e>Q\),
\[
 \boxed{\quad
 \liminf_{N\to\infty}
 \frac{(\sqrt{(d-1)F_N}+2\sqrt{M_N})^2}{\log\log N}
 \ \ge\ \frac{\pi^2}{\theta^{4d}\log25}.\quad} \tag{1}
\]
Ainsi une parité finalement automatique et \(F_N=o(\log\log N)\) excluent toute base transcendante. Par la classification publiée aux abscisses algébriques, ces hypothèses avec \(s_n\to0\) imposent une base de Pisot et la convergence absolue à l'ordonnée initiale. Un cas concret est une série qui satisfait le critère de Leibniz sur sa queue avec parité d'arrondi finalement automatique. Les modules y décroissent vers zéro, donc \(\sum_n |s_{n+1}+s_n|<\infty\). [Noyau fini, Allouche et Shallit, chapitre 6](https://www.cambridge.org/core/books/automatic-sequences/B092437A099192BA22DE4CF638142558) · [Théorèmes de Pisot, Kwapisz](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

**Preuve.** Écrivons \(\alpha=-\chi\), \(v_n=(-1)^ns_n\) et \(t_n=\sin(\pi r_n)=\alpha^n b_n v_n\). Pour chaque \(q\) admissible, deux colonnes \(q_{d\ell+i},q_{d\ell+j}\), \(0\le i<j<d\), sont identiques en \(\ell\). Fixons cette paire et \(\eta=\alpha^{j-i}\). Sur chaque bloc de départ \(l=d\ell\), la valeur
\[
 |t_{l+j}-\eta t_{l+i}|
   = |b_{l+j}v_{l+j}-b_{l+i}v_{l+i}|
\]
est majorée par \(\sum_{h=i}^{j-1}|s_{l+h+1}+s_{l+h}|\) si les deux parités réelles coïncident. Sinon l'un des deux indices, noté \(l+h_\ell\), est mal prédit. Remplacer son signe par l'autre donne le même majorant augmenté de \(2|s_{l+h_\ell}|\). Les blocs sont disjoints. Cauchy–Schwarz sur les \(j-i\) écarts et l'inégalité triangulaire dans \(\ell^2\) donnent, pour les blocs complets dans \([0,N)\), une norme au plus
\[
 \sqrt{(d-1)F_N}+2\left(\sum_{\substack{n<N\\q_n\ne b_n}}s_n^2\right)^{1/2}.
\]
Or \(r_{l+j}-\eta r_{l+i}\) est finalement le reste de multiplicateur \(\lambda(\theta^j-\eta\theta^i)\ne0\) en base \(\theta^d\), également transcendante. Le théorème des accroissements finis et l'imparité du sinus donnent \(|t_{l+j}-\eta t_{l+i}|=(\pi+o(1))|r_{l+j}-\eta r_{l+i}|\). La minoration du projet vaut pour chacune des paires en nombre fini et \(\log\log\lfloor N/d\rfloor\sim\log\log N\). On peut donc choisir la paire et le prédicteur après avoir fixé \(N\). Cela prouve (1).

L'estimation locale à deux sites par l'écart et l'unique erreur de prédiction est compilée dans [Pisot.abs_signed_sub_le_abs_sub_add_prediction_error](Pisot.lean#L1634). L'extraction des colonnes et la minoration arithmétique sont sur papier. La seule convergence ordinaire laisse ouverte la taille de \(F_N\). La [grille de Poisson exceptionnelle](Grilles-de-Poisson.md#inversion-à-la-phase-exceptionnelle) détecte exactement le cas \(\sup F_N<\infty\) par l'énergie de ses accroissements. Le [critère des mineurs de Hankel](Mineurs-et-compensation.md) impose une autre condition sur la parité sous la même hypothèse. La [note sur les décimations](Decimations-des-restes.md#exclusion-par-les-signes-même-avec-des-erreurs-de-codage) traite le codage des signes des restes.

## Récurrences rationnelles pour les angles principaux

Posons \(v_n=\pi^{-1}\arcsin(s_n)=\chi^n b_n r_n\), où l'arcsinus est à valeurs dans \([-\pi/2,\pi/2]\). Fixons un polynôme rationnel non nul \(A\), de degré \(h\), et une puissance \(d=k^e>hQ\). Il existe une constante \(c(\theta,A,d)>0\) telle que
\[
 \liminf_{N\to\infty}\frac{\sum_{n<N}|(A(S)v)_n|^2+M_N}{\log\log N}\ \ge\ c(\theta,A,d).
\]
En particulier une parité finalement automatique exclut toute récurrence rationnelle dont l'erreur quadratique cumulée sur les angles principaux est \(o(\log\log N)\) pour une orbite transcendante. La conclusion porte aussi directement sur \(s_n\) si \(\sum_{n<N}|s_n|^6=o(\log\log N)\), car \(\arcsin(s_n)-s_n=O(|s_n|^3)\). Pour un polynôme \(A\) qui divise \(X^H-\eta\) dans \(\mathbb Q[X]\), \(H\ge1,\ \eta=\pm1\), la conclusion pour \(s_n\) vaut indépendamment de cette condition de sixième puissance. En effet, une erreur petite pour \(A(S)s\) donne la même pour \(s_{n+H}-\eta s_n\), puis pour \(v_{n+H}-\eta v_n\) par imparité et régularité locale de l'arcsinus.

**Preuve.** Pour un prédicteur fixé, \(h+1\) colonnes au moins, d'indices dans \(I\subset\{0,\ldots,d-1\}\), partagent la même prédiction \(\beta_\ell\) au bloc \(d\ell\). Les \(X^i\), \(i\in I\), sont liés modulo \(A\) sur \(\mathbb Q\). Choisir pour chaque \(I\), une seule fois, une combinaison entière non nulle \(C_I=\sum_{i\in I}c_iX^i=A V_I\). Le polynôme \(P_I=\sum_{i\in I}c_i\chi^iX^i\) est non nul. À \(l=d\ell\),
\[
 (P_I(S)r)_l=\chi^l\beta_\ell(C_I(S)v)_l+
       \chi^l\sum_{i\in I}c_i(b_{l+i}-\beta_\ell)v_{l+i}.
\]
La norme quadratique du premier terme sur les blocs complets est au plus \(\|V_I\|_1(\sum_{n<N}|(A(S)v)_n|^2)^{1/2}\), où \(\|V_I\|_1\) est la somme des modules des coefficients. Pour le second, Cauchy–Schwarz sur chaque bloc donne au plus \(2\|c\|_2(\sum_{n<N:q_n\ne b_n}r_n^2)^{1/2}\) après sommation quadratique. Par ailleurs \(|s_n|\ge2|r_n|\). Comme \((P_I(S)r)_{d\ell}\) est finalement le reste de multiplicateur \(\lambda P_I(\theta)\ne0\) en base \(\theta^d\), (1) se généralise par le même argument de finitude des filtres. Par exemple on peut prendre \(c(\theta,A,d)=1/[\theta^{4d}\log25\,\max_I(\|V_I\|_1^2+\|c\|_2^2)]\).

## Rang des mots de parité sur toute progression

Supposons \(F_N=o(\log\log N)\). Posons \(p_n=\alpha^n b_n,\ u_n=p_nr_n\), \(n_\ell=d\ell+v\) pour des entiers fixés \(d\ge1,\ v\ge0\), et \(w_\ell=(p_{n_\ell},\ldots,p_{n_\ell+h-1})\) pour \(h\ge1\). Chaque mot porte la masse \(\sum_{\ell<K:\ w_\ell=w} r_{n_\ell}^2\). Pour tout \(K\) assez grand, il existe \(h\) mots linéairement indépendants dont chacun porte au moins
\[
 \frac{\log\log K}{2^{h+1}C_h^2\,\theta^{4d}\log25},\qquad
 C_1=1,\quad C_h=h(h-1)^{(h-1)/2}\quad(h\ge2).
\]
Le choix des mots peut dépendre de \(K\). La même conclusion vaut pour les mots de parités brutes \((b_{n_\ell+j})_{0\le j<h}\), avec éventuellement un facteur \(2\) supplémentaire au dénominateur. En effet, passer d'un mot brut à \(w_\ell\) applique une même matrice diagonale inversible et un signe global variable. Chacun des mots indépendants précédents se répartit donc entre au plus deux mots bruts, opposés entre eux.

**Preuve.** On a \(\pi u_n=\arcsin((-1)^n s_n)\) pour \(n\) grand. L'inverse du sinus est lipschitzien près de zéro, d'où \(\sum_{n<N}|\Delta u_n|^2=o(\log\log N)\). Pour tout \(j\) fixé, remplacer \(u_{n+j}\) par \(u_n\) coûte donc aussi \(o(\sqrt{\log\log N})\) en norme quadratique sur le préfixe. Si \(P(X)=\sum_{j<h}c_jX^j\) est un polynôme entier non nul, alors \((P(S)r)_{n_\ell}\) est finalement le reste du multiplicateur non nul \(\lambda\theta^vP(\theta)\) en base \(\theta^d\). Comme \(r_{n+j}=p_{n+j}u_{n+j}\), ce reste diffère de \(u_{n_\ell}\langle c,w_\ell\rangle\) d'une erreur de norme \(o(\sqrt{\log\log K})\). La borne en double logarithme donne
\[
 \liminf_K\frac{\sum_{\ell<K} r_{n_\ell}^2|\langle c,w_\ell\rangle|^2}{\log\log K}
 \ge \frac1{\theta^{4d}\log25}.
\]
Tout sous-espace propre engendré par des mots admet un vecteur normal entier \(c\ne0\) avec \(\|c\|_1\le C_h\). Pour un espace de rang \(j\ge1\), prendre \(j\) mots indépendants, \(j\) colonnes pivots et une colonne additionnelle. Le vecteur des cofacteurs a norme \(\ell^1\) au plus \((j+1)j^{j/2}\) par Hadamard. Pour l'espace nul un vecteur coordonné suffit. Les sous-espaces engendrés par des parties du cube sont en nombre fini. Hors de chaque sous-espace propre se trouve donc, simultanément pour tout \(K\) assez grand, une masse \(\ge(\log\log K)/(2C_h^2\theta^{4d}\log25)\). Un des \(2^h\) mots au moins porte la fraction annoncée. En augmentant le sous-espace à chaque choix, on obtient les \(h\) mots.

En particulier la plus petite valeur propre de \(\sum_{\ell<K}r_{n_\ell}^2 w_\ell w_\ell^{\mathsf T}\), avec les mots vus en colonnes, est minorée par la masse ci-dessus multipliée par \(4^{h-1}/h^{2h-2}\). En effet, la matrice carrée des mots indépendants a norme d'opérateur au plus \(h\), et son déterminant non nul est divisible par \(2^{h-1}\), par soustraction de la première ligne aux suivantes.

## Si la parité est codée par une rotation

Toujours sous \(F_N=o(\log\log N)\), supposons \(b_n=g(t_0+n\beta)\) sur une queue, où \(\beta\) est irrationnel modulo \(1\) et \(g\) est à valeurs \(\pm1\), constante sur les intervalles d'une partition finie du cercle. Alors
\[
 \frac{E_N}{\log\log N}\longrightarrow+\infty,\qquad
 E_N=\sum_{n<N}r_n^2 .
\]
Ce résultat concerne les **parités des arrondis** et autorise des changements de signe ou de monotonie des restes.

En effet \(E_N\gg\log\log N\). Les poids \(u_n^2=r_n^2\) normalisés par \(E_N\) définissent des mesures de probabilité sur les points \(t_0+n\beta,\ n<N\). Ils sont asymptotiquement invariants par la rotation puisque
\[
 \sum_{n<N}|u_{n+1}^2-u_n^2|
 \ \le\ \Bigl(\sum_{n<N}|\Delta u_n|^2\Bigr)^{1/2}
       \Bigl(\sum_{n<N}|u_{n+1}+u_n|^2\Bigr)^{1/2}
 =o(E_N).
\]
Les termes de bord sont bornés. Toute limite faible est la mesure de Haar par irrationalité de \(\beta\), comme on le voit sur ses coefficients de Fourier. Pour chaque entier fixé \(h\ge0\), on peut remplacer \(u_{n+h}\) par \(u_n\) dans \(\sum_{n<N}r_nr_{n+h}/E_N\), avec une erreur \(o(1)\) par Cauchy–Schwarz. La limite vaut donc \(\alpha^h\int g(t)g(t+h\beta)\,dt\). Les discontinuités de l'intégrande forment un ensemble fini de mesure nulle.

Par Parseval ces limites sont les moments d'une mesure purement atomique, de masses \(|\widehat g(j)|^2\) aux points \(\alpha e^{2\pi i j\beta}\). Les mesures \(|\sum_{n<N}r_n z^n|^2\,d\sigma(z)/E_N\) convergent vers elle, les erreurs de bord à chaque ordre fixé étant \(o(1)\). Si \(E_N/\log\log N\) restait borné le long d'une sous-suite, on pourrait l'y faire converger vers un scalaire fini strictement positif. La limite pour la normalisation par \(\log\log N\) serait encore purement atomique, en contradiction avec la composante absolument continue imposée par la [minoration spectrale du projet](Energie-double-logarithme.md#spectre-lorsque-lénergie-est-de-lordre-du-double-logarithme).

## Récurrences rationnelles pour les sinus

Soient \(\theta>1\) transcendante, \(\lambda\ne0\), \(s_n\to0\), et \(A\in\mathbb Q[X]\setminus\{0\}\). Fixons la base \(k\) et la borne \(Q\) sur la taille du noyau des prédicteurs de parité qui définissent \(M_N\). Sous l'une des deux hypothèses suivantes,
\[
 \liminf_{N\to\infty}
 \frac{\sum_{n<N}|(A(S)s)_n|^2+M_N}{\log\log N}>0 .
\]

- Toutes les racines de \(A\) de module \(1\) sont des racines de l'unité, de multiplicités quelconques.
- Il existe \(p>0\) tel que \(\sum_{n<N}|s_n|^p=o(\log\log N)\).

**Racines de l'unité.** Choisissons \(H,m\ge1\) pour que \(B(X)=(X^H-1)^m\) annule chaque racine de \(A\) sur le cercle unité avec au moins sa multiplicité. Le quotient \(B/A\) y est borné après prolongement aux zéros communs. Pour \(t_n=s_n\mathbf1_{0\le n<N}\), prolongé par zéro sur \(\mathbb Z\), Parseval donne \(\|B(S)t\|_2\le C_A\|A(S)t\|_2\). Le remplacement de la norme bilatérale d'un filtre fixé sur \(t\) par sa norme sur le préfixe de \(s\) coûte \(O_A(1)\), car seuls des termes de bord en nombre borné sont affectés.

Écrivons \(D=S^H-I\). Pour \(F\) lisse, \(F(0)=0\), et \(\|t\|_\infty\le1\), on a
\[
 \|D^m F(t)\|_2\le C_{m,F}\|D^m t\|_2 .
\]
En effet, posons \(p_j=2m/j\) et \(L_j=\|D^jt\|_{p_j}\) pour \(1\le j\le m\), avec \(L_0=\|t\|_\infty\). Pour \(1\le j<m\), sommons par parties \(\sum_n (Du)_n\varphi((Du)_n)\), où \(u=D^{j-1}t\) et \(\varphi(y)=|y|^{p_j-2}y\). La majoration \(|\varphi(a)-\varphi(b)|\le C_{p_j}|a-b|(|a|^{p_j-2}+|b|^{p_j-2})\) et Hölder donnent \(L_j^{p_j}\le C_m L_{j-1}L_{j+1}L_j^{p_j-2}\). La convexité discrète des logarithmes, à une constante dépendant de \(m\) près, donne \(L_j\le C_m L_0^{1-j/m}L_m^{j/m}\).

Pour chaque \(n\), interpolons multilinéairement sur \([0,1]^m\) les valeurs \(t_{n+H|J|}\) aux sommets \(\mathbf1_J\). Si \(T\) désigne cet interpolant, \(D^m F(t)_n\) est l'intégrale de \(\partial_1\cdots\partial_m(F\circ T)\). Dans la formule de chaîne, chaque partition \(\mathcal P\) des coordonnées fournit le produit de \(F^{(|\mathcal P|)}(T)\) et des dérivées \(\partial_I T\), \(I\in\mathcal P\). Chacune de ces dérivées est une combinaison convexe de décalés de \(D^{|I|}t\). Hölder avec les exposants \(p_{|I|}\) donne au produit une norme quadratique au plus \(C_{m,F}\prod_{I\in\mathcal P}L_{|I|}\le C'_{m,F} L_m\). En choisissant \(F\) égale à \(\arcsin/\pi\) près de zéro, on obtient sur les préfixes le contrôle de \(B(S)v\) par \(A(S)s\), à une constante additive près. Le [critère pour les angles principaux](#récurrences-rationnelles-pour-les-angles-principaux) appliqué à \(B\) conclut.

**Une puissance finie.** Pour \(A\) de degré \(h\ge1\), la matrice compagnon rationnelle \(C\) donne \(x_{n+1}=Cx_n+e_h(A(S)s)_n/a_h\), où \(x_n=(s_n,\ldots,s_{n+h-1})^{\mathsf T}\), \(a_h\) est le coefficient dominant et \(e_h\) le dernier vecteur de base. Prenons un polynôme de Taylor \(F\) de \(\arcsin/\pi\) en zéro dont l'erreur est \(O(|s|^l)\), avec \(2l\ge p\). Pour chaque puissance \(1\le j\le\deg F\), la différence \(x_{n+1}^{\otimes j}-C^{\otimes j}x_n^{\otimes j}\) est \(O_{A,j}(|(A(S)s)_n|)\), par télescopage et bornitude de \(x_n\). Soit \(B\in\mathbb Q[X]\) le polynôme caractéristique de la somme directe des \(C^{\otimes j}\). En itérant la relation sur \(\deg B\) pas, Cayley–Hamilton annule le terme initial. Comme \(F(s_n)\) est une forme linéaire en ces tenseurs, la norme de \(B(S)F(s)\) sur le préfixe est au plus \(C_{A,F}(\sum_{n<N}|(A(S)s)_n|^2)^{1/2}+O_{A,F}(1)\). L'erreur entre \(F(s)\) et \(v\) a une énergie \(o(\log\log N)\), ce qui permet d'appliquer le même critère à \(B\). Pour \(A\) constant, le premier cas s'applique directement.
