# Relever une récurrence par le carré de son polynôme

Soient \(a\) une suite entière, \(S\) le décalage d'un rang et \(p\) un premier. On travaille sur **une même queue** \(b=(a_{N+n})_{n\ge0}\). À chaque niveau \(j\ge1\), on cherche le degré minimal \(t_j=t_{j,N}\) d'un polynôme entier \(P\) ayant au moins un coefficient premier à \(p\) et vérifiant
\[
                    P(S)b\equiv0\pmod {p^j}.
\]
On pose \(t_j=+\infty\) si aucun \(P\) ne convient. Une relation constante primitive est possible exactement quand \(b\equiv0\bmod p^j\), et donne \(t_j=0\). La suite des degrés est croissante au sens large.

**Résultats sur papier.** Le saut de degré au niveau suivant est exactement la complexité linéaire sur \(\mathbb F_p\) d'une seule suite explicite. Pour un choix normalisé \(P_j\) précisé ci-dessous,
\[
                  V_j=\frac{P_j(S)^2 b}{p^j}\bmod p,\qquad
                  t_{j+1}=t_j+\operatorname{lc}_{\mathbb F_p}(V_j).
                  \tag{1}
\]
Le carré est une composition de filtres. La complexité \(\operatorname{lc}\) est le degré du polynôme minimal d'une relation sur **tous** les indices \(n\ge0\), avec la valeur \(+\infty\) si cette relation n'existe pas. Au premier niveau on prend \(t_0=0,\ P_0=1,\ V_0=b\bmod p\). Le calcul s'arrête dès le premier degré infini.

Dans le problème de Pisot, sous \(a_n=\lambda\theta^n+o(1)\), \(\lambda\ne0,\ \theta>1\), on obtient le critère
\[
\boxed{\quad\theta\text{ est de Pisot}\quad\Longleftrightarrow\quad
   \exists\,J_i\to\infty,\ N_i\ge0,\quad
   N_i+\sum_{j=1}^{J_i} t_{j,N_i}=O(p^{2J_i}).\quad}              \tag{2}
\]
Le premier \(p\) peut être fixé d'avance. Les relations à des niveaux différents peuvent être choisies indépendamment. Le terme \(\sum t_{j,N_i}\) remplace \(J_i t_{J_i,N_i}\) du [critère à une seule précision](Rang-et-indice-sur-un-bloc-fini.md#sans-taux-arbitrage-entre-le-début-et-le-degré-dune-récurrence). Il permet de compter une seule fois un saut tardif. Le passage de \(r_n=\lambda\theta^n-a_n\to0\) à l'existence des relations de (2) reste ouvert.

## Les annulateurs réduits et la normalisation

Écrivons \(R_j=\mathbb Z/p^j\mathbb Z\), \(K=\mathbb F_p\). Soient \(I_j=\{P\in\mathbb Z[X]:P(S)b\equiv0\bmod p^j\}\) et \(\overline I_j\) son image dans \(K[X]\). C'est un idéal. S'il est non nul, notons \(H_j\) son générateur unitaire. On choisit \(P_j\in I_j\) relevant \(H_j\). Dans les cas où \(\overline I_j=0\), on écrit \(H_j=0\).

Supposons \(H_j\ne0\), \(j\ge1\). Soit \(M_j=R_j[S]b\subset R_j^{\mathbb N}\) le module engendré par les décalés de \(b\bmod p^j\). L'évaluation sur \(b\) induit
\[
             M_j/pM_j\simeq K[X]/(H_j).
\]
En effet, \(F(S)b\in pM_j\) équivaut à l'existence de \(G\) tel que \(F-pG\in I_j\). Pour \(d=\deg H_j\), les \(d\) premiers décalés engendrent donc \(M_j\) modulo \(pM_j\). Si \(L\) est leur sous-module, on a \(M_j=L+pM_j=L+p^2M_j=\cdots=L\), puisque \(p^jM_j=0\). Ainsi \(M_j\) est fini et on peut exprimer \(S^db\) dans ces \(d\) générateurs. On obtient un \(P_j\) unitaire de degré \(d\) relevant \(H_j\). Toute relation primitive a une réduction non nulle divisible par \(H_j\), donc \(t_j=d\).

## Ce qui peut être corrigé à l'étape suivante

Le noyau de la multiplication par \(p\) dans \(M_j\) a \(p^{t_j}\) éléments, par égalité des cardinaux du noyau et du conoyau d'un endomorphisme d'un groupe fini.

En divisant ces suites annulées par \(p\) par \(p^{j-1}\), on obtient dans \(K^{\mathbb N}\) l'espace
\[
 B_j=\left\{\frac{W(S)b}{p^{j-1}}\bmod p:\ W(S)b\equiv0\bmod p^{j-1}\right\}.
\]
Par commutation avec \(P_j(S)\), cet espace est inclus dans \(\ker H_j(S)\). Une récurrence unitaire d'ordre \(t_j\) sur des suites à indices positifs ou nuls admet exactement \(p^{t_j}\) solutions, en choisissant les \(t_j\) premières valeurs. Cela vaut aussi lorsque \(H_j(0)=0\). L'inclusion est donc une égalité.

Cette identification se déduit aussi de la dualité des annulateurs publiée par Nechaev pour les modules quasi-frobéniens finis, en appliquant son théorème 0.2 au module des décalés et à la condition supplémentaire d'annulation par \(p\). Le calcul de cardinalité ci-dessus en donne ici une démonstration autonome. [Nechaev, 1995, p. 231](https://www.mathnet.ru/eng/fpm53)

## Le défaut qui mesure exactement le saut

Tout élément de \(\overline I_{j+1}\) est de la forme \(H_j R\). Avec \(\widetilde R\) un relèvement de \(R\), ses relèvements possibles sont \(P_j\widetilde R+pW\). En posant \(U_j=P_j(S)b/p^j\bmod p\), l'existence d'un \(W\) qui annule la suite au niveau \(j+1\) équivaut à
\[
           R(S)U_j\in B_j=\ker H_j(S)
           \quad\Longleftrightarrow\quad R(S)V_j=0.
\]
En effet, \(W(S)b\) doit être divisible par \(p^{j-1}\), puis sa division doit donner \(-R(S)U_j\) modulo \(p\). Ainsi, si \(L(V_j)\) désigne le générateur unitaire de l'idéal des annulateurs sur \(K\), ou zéro pour l'idéal nul,
\[
                      H_{j+1}=H_j L(V_j).
\]
Cela prouve (1), y compris le cas où le prochain degré est infini. La suite \(V_j\) elle-même est indépendante du choix de \(P_j\) relevant \(H_j\) dans \(I_j\). Si \(P'_j-P_j=pW\), alors \((P_j'^2-P_j^2)(S)b=pW(S)(P'_j+P_j)(S)b\) est divisible par \(p^{j+1}\).

Lean vérifie la divisibilité pour deux relèvements, l'indépendance du quotient réduit et le sens nécessaire du test pour \(T=P_j\widetilde R+pW\), au niveau des endomorphismes linéaires entiers de suites. L'existence de la correction via \(B_j\) et le calcul du degré restent sur papier. [Divisibilité](Pisot.lean#L3106) · [Quotients](Pisot.lean#L3128) · [Condition nécessaire](Pisot.lean#L3144)

Exemple élémentaire du rôle du carré, à \(p=2\). Pour \(a_n=3^n\), on peut prendre \(P_1=X-1\). Le premier quotient \(U_1\) est la suite constante \(1\) modulo deux. Il donne pourtant \(V_1=0\), et le degré reste un, avec la relation \(X-3\) à la précision suivante.

**Lien avec la règle d'arrondi.** Si \(t_j=1\) et \(P_j=X-u\), l'entier \(D_n=b_nb_{n+2}-b_{n+1}^2\) satisfait
\[
 D_n=b_n(P_j(S)^2b)_n-((P_j(S)b)_n)^2,\qquad
 (D_n/p^j)\bmod p=(b_n\bmod p)\,V_j(n).
\]
En particulier pour \(p=2\) et des \(b_n\) tous impairs, le bit qui mesure le saut est directement celui de \(D_n/2^j\). Le contrôle réel \(D_n/b_n\to0\) donné par une orbite homocline laisse ici ouverte la complexité de ce bit.

## Le coût cumulé est un cardinal exact

La réduction \(M_j\to M_{j-1}\) est surjective, de noyau \(M_j[p]\). Par conséquent, si les degrés sont finis jusqu'à \(J\),
\[
 \log_p|M_J|
   =\sum_{j=1}^J t_{j,N}
   =\sum_{i=0}^{J-1}(J-i)\operatorname{lc}_{K}(V_i).                \tag{3}
\]
Le module trivial sert de \(M_0\). Si \(M_J\) est fini, deux décalés de \(b\bmod p^J\) coïncident et fournissent une récurrence unitaire, ce qui assure en retour que tous les degrés jusqu'à \(J\) sont finis. Le cardinal compte les combinaisons linéaires des décalés, qui peuvent être plus nombreuses que les décalés eux-mêmes.

**Le départ optimal est le début de la périodicité.** Si \(a\bmod p^J\) est finalement périodique, notons \(b_J\) le plus petit début d'une queue périodique, toutes périodes confondues. Écrivons \(M_{J,N}\) pour le module au départ \(N\). On a
\[
 \min_{N\ge0}\left(N+\sum_{j=1}^J t_{j,N}\right)
     = b_J+\log_p|M_{J,b_J}|.                                           \tag{4}
\]
En effet \(M_{J,N+1}=S M_{J,N}\subset M_{J,N}\), en réindexant chaque queue à zéro. L'égalité vaut exactement quand \(S\) permute le module fini, ce qui équivaut à la périodicité de la suite dès ce départ. Avant \(b_J\), le cardinal perd donc au moins un facteur \(p\) par pas. Le coût total décroît au sens large jusqu'à \(b_J\) puis croît d'une unité à chaque pas. Si la suite est apériodique sur toute queue au module considéré, tous ces coûts sont infinis.

Au départ \(b_J\), on peut calculer \(|M_{J,b_J}|\) sur une seule période de longueur \(T\). C'est le cardinal de l'image de la matrice circulante des \(T\) rotations du mot modulo \(p^J\), car l'observation d'une période est injective sur les suites \(T\)-périodiques. Cette quantité permet de tenir compte des dépendances linéaires entre les rotations.

## Lecture exacte sur les déterminants de Hankel principaux

Soient \(A_h=(b_{u+v})_{0\le u,v<h}\), \(f(h)=v_p(\det A_h)\) avec \(f(0)=0\), \(v_p(0)=+\infty\), et \(T_j=\sum_{i=1}^j t_{i,N}\). Alors
\[
                   T_j=\sup_{h\ge0}\big(jh-f(h)\big).                   \tag{5}
\]
Quand \(T_j\) est fini, le premier indice réalisant ce supremum est \(t_j\), et le dernier est \(t_{j+1}\) si celui-ci est fini. Si \(t_{j+1}\) est infini, les indices réalisant le supremum ne sont pas bornés.

**Premier contact.** Supposons \(j\ge1\) et \(d=t_j<\infty\). L'image de \(A_h\bmod p^j\) est obtenue en restreignant aux \(h\) premières coordonnées les combinaisons des \(h\) premiers décalés. Son cardinal est au plus \(p^{T_j}\) par (3), strictement moins si \(h<d\), car ces décalés n'engendrent même pas \(M_j/pM_j\). Par la forme de Smith, \(jh-f(h)\) est au plus le logarithme en base \(p\) de ce cardinal. Pour \(h=d\), les décalés engendrent tout \(M_j\) et la restriction est injective par la récurrence unitaire \(P_j\). De plus le noyau de \(A_d\bmod p^j\) ne contient aucun vecteur primitif, car il donnerait une relation de degré \(<d\). Tous les facteurs invariants de \(A_d\) ont donc valuation \(<j\), d'où \(f(d)=jd-T_j\) et \(p^j A_d^{-1}\in p\,\mathrm{Mat}_d(\mathbb Z_p)\).

**Contacts suivants.** Dans \(A_{d+l}\), changeons les bases des lignes et des colonnes en remplaçant \(X^{d+i}\) par \(X^iP_j\) pour \(0\le i<l\), en interprétant l'entrée de deux polynômes \(F,G\) comme \((F(S)G(S)b)_0\). Les deux changements sont unitriangulaires. La matrice obtenue est
\[
 \begin{pmatrix} A_d & p^j Z \\ p^j Z^{\mathsf T} & p^j B\end{pmatrix},
 \qquad B\bmod p=(V_j(u+v))_{0\le u,v<l}.
\]
Le complément de Schur donne
\[
 \frac{\det A_{d+l}}{p^{jl}\det A_d}
    =\det(B-p^j Z^{\mathsf T}A_d^{-1}Z)
    \equiv\det(V_j(u+v))_{0\le u,v<l}\pmod p.                         \tag{6}
\]
Pour \(d=0\), on prend simplement le bloc \(B\). Le cas initial \(j=0\) se lit directement avec \(T_0=t_0=0,\ V_0=b\bmod p\). Ainsi \(d+l\) réalise le supremum exactement quand le Hankel de taille \(l\) du défaut est inversible sur \(K\).

Pour une suite sur un corps de complexité linéaire \(r<\infty\), le dernier Hankel principal inversible a taille \(r\), par la récurrence et la détermination par les \(r\) premières coordonnées. Si la complexité est infinie, les tailles inversibles sont non bornées. Pour le voir, partons d'un Hankel inversible de taille \(l\), éventuellement zéro. Il existe un unique polynôme unitaire \(Q\) de degré \(l\) dont le résidu \(Q(S)v\) sur la suite \(v\) s'annule aux \(l\) premiers rangs. Si son premier terme non nul est au rang \(m\ge l\), le Hankel de taille \(m+1\) est inversible. En remplaçant ses colonnes de degrés \(l,\ldots,m\) par \(Q,XQ,\ldots,X^{m-l}Q\), le bloc supérieur droit s'annule et le bloc inférieur droit est inversible par son antidiagonale constante non nulle précédée de zéros. On peut itérer tant qu'aucune récurrence ne vaut sur toute la suite. Cette preuve et (1) donnent le dernier contact annoncé. Enfin, si \(t_j=\infty\), prenons le dernier \(k<j\) de degré fini. Aux contacts non bornés de la pente \(k\), on a \(jh-f(h)=T_k+(j-k)h\to\infty\), ce qui termine (5).

Une lecture sur préfixe fournit donc des **minorants simultanés** de \(T_j\) pour tous les \(j\). Pour identifier un maximum final, il faut en plus justifier l'absence de contact ultérieur. Une famille de [vraies orbites avec plusieurs sauts prescrits](Profils-de-recurrence-des-arrondis.md) montre la latitude sur les premiers niveaux.

## Démonstration du critère de Pisot

Posons \(R_N=\sup_{n\ge N}|r_n|\). Pour une base transcendante et \(N\) suffisamment grand, on a, uniformément en \(J\ge1\),
\[
        \left(N+1+\sum_{j=1}^J t_{j,N}\right)R_N^2
                    \ \ge\ c_{\theta,\lambda,p}\,p^{2J}.            \tag{7}
\]
Supposons la somme finie. Pour toute largeur \(h\), les fenêtres \(W_n=(a_n,\ldots,a_{n+h-1})\) de départs \(n\ge N\) sont de rang \(h\) sur \(\mathbb Q\). Toute relation commune, divisée par \(\theta^n\) puis passée à la limite, annulerait \(\theta\). Prenons les premières lignes qui augmentent le rang jusqu'à \(h\). Leur déterminant \(\Delta\) est entier non nul. La première ligne a norme \(O_{\theta,\lambda}(\theta^{N+h})\). Toute autre ligne sélectionnée a son prédécesseur dans l'espace antérieur. En retranchant \(\theta\) fois ce prédécesseur, on majore la distance à cet espace par \((1+\theta)\sqrt h R_N\). Ainsi
\[
  |\Delta|\le C_{\theta,\lambda}\theta^{N+h}
                           ((1+\theta)\sqrt h R_N)^{h-1}.
\]
Les colonnes de la matrice modulo \(p^J\) sont des restrictions de décalés de \(b\). Elles engendrent un module de cardinal au plus \(|M_J|\). La forme de Smith donne pour l'indice de ce module dans \(R_J^h\) le nombre \(p^{\sum_{\ell=1}^h\min(J,v_p(s_\ell))}\), où \(s_\ell\) sont les facteurs invariants entiers. Cet indice divise \(|\Delta|\). Il en résulte
\[
                 p^{Jh-\sum_{j=1}^J t_{j,N}}\le|\Delta|.
\]
Choisissons \(h=\lfloor\kappa p^{2J}/R_N^2\rfloor\) avec \((1+\theta)\sqrt\kappa\le1/(e\theta)\). Ici \(R_N>0\) par irrationalité de \(\theta\), et \(R_N\to0\). En simplifiant \(Jh\log p\), on obtient
\[
       h-1\le (N+1)\log\theta+
                   \left(\sum_{j=1}^Jt_{j,N}-J\right)\log p+O_{\theta,\lambda}(1),
\]
d'où (7).

Pour \(N=N_i\) quelconque, appliquons (7) au départ \(\max(N_i,L)\) pour \(L\) fixé assez grand. Les degrés n'augmentent pas quand le départ avance. La limite inférieure de \((N_i+\sum_{j\le J_i}t_{j,N_i})/p^{2J_i}\) est donc au moins \(c/R_L^2\), pour chaque tel \(L\). Elle est infinie. Inversement, en base algébrique, le théorème publié de Pisot et Vijayaraghavan donne une base de Pisot. Son polynôme minimal unitaire \(P\) donne \(P(S)a=-P(S)r\to0\) à valeurs entières, donc une relation de degré fixe dès un rang fixe à toute précision. Cela prouve (2). [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Une variante suffit à tous les niveaux. Si, pour chaque \(j\), il existe une relation primitive de degré \(O(p^{2j})\) à partir d'un rang \(O(p^{2j})\), on prend le maximum des rangs jusqu'à \(J\) et on somme géométriquement les degrés. La condition (2) suit. Pour des niveaux sporadiques, (2) utilise les degrés intermédiaires à partir de la même queue.

Les calculs d'un annulateur sur un préfixe et ceux sur une queue infinie ont des quantificateurs différents. Un défaut de rang sur un mot fini peut disparaître quand on le prolonge. Un mineur excluant une relation sur un mot donné exclut en revanche cette relation sur toute queue contenant le mot. [Critères antérieurs par les périodes](Periodes-modulaires.md) · [Modules de décalés](Indice-des-lignes-d-arrondis.md#tous-les-décalages-au-lieu-des-décimations) · [Synthèse sur un mot fini, Reeds et Sloane](https://doi.org/10.1137/0214038)

## Certificat fini sur le germe de Boyd \(E(7,15)\)

Pour le germe \(a_0=7,\ a_1=15,\ a_{n+2}=\lfloor a_{n+1}^2/a_n+1/2\rfloor\), le calcul entier donne
\[
                \forall N\ge0,\qquad N+3t_{1,N}>65\,536
                       \quad (p=2).                                  \tag{8}
\]
En particulier \(N+\sum_{j=1}^Jt_{j,N}>4^J\) pour chaque \(3\le J\le8\) et tout départ \(N\). Pour \(J=1,2\), le premier témoin ci-dessous suffit déjà à exclure \(N+\sum_{j\le J}t_{j,N}\le4^J\). La constante testée est \(1\), et le nombre de précisions est fini. Le calcul porte sur les entiers de Boyd et n'utilise aucune hypothèse de convergence des erreurs.

Au départ \(n\), un Hankel de parités inversible de taille \(h\) impose \(t_{1,N}\ge h\) pour chaque \(N\le n\). En effet une récurrence de degré \(<h\) rendrait ses colonnes dépendantes. Il couvre donc tous les départs de \(\max(0,65\,537-3h)\) à \(n\) pour (8). Les 15 couples \((n,h)\) trouvés sont

~~~text
(21910,21846) (36518,14542) (46256,9673) (52748,6427) (57076,4263)
(59962,2820)  (61886,1858)  (63168,1217) (64022,790)  (64592,505)
(64972,315)   (65221,188)   (65391,105)  (65504,49)   (65580,11)
~~~

Ces intervalles se recouvrent ou se touchent sans lacune jusqu'au-delà de \(65\,536\). Pour \(N>65\,536\) le terme \(N\) suffit. La commande de reproduction depuis le dossier du projet est

~~~powershell
python verifier_complexite_lineaire_boyd.py --cout-binaire 65536
~~~

Les \(65\,601\) parités calculées en arithmétique entière, dans l'ordre et à raison d'un octet \(0\) ou \(1\) par terme, ont pour empreinte SHA-256

~~~text
b6758631b18b02cfc4285ec462aa3c5afc0fc0ccf02151a3d9788341d9813476
~~~

**Vérification d'un mineur.** Soient \(F=\sum_{i=0}^{2h-2}(a_{n+i}\bmod2)X^i\), \(M=X^{2h-1}\). Une relation non nulle entre les colonnes équivaut, en renversant ses coefficients, à un \(Y\ne0\) de degré \(<h\) avec \(YF\bmod M\) de degré \(<h-1\). L'algorithme d'Euclide étendu sur \(M,F\) s'arrête au premier reste \(G=VF+WM\) de degré \(<h-1\), en comptant le reste nul. La paire \((V,W)\) est première entre elle par les transformations unimodulaires de l'algorithme. De plus \(\deg V\le h\), car le degré du coefficient de \(F\) est \(\deg M\) moins le degré du reste précédent, par récurrence dans les divisions. Cela inclut le cas \(G=F\), \(V=1\).

Si \(\deg V<h\), il fournit la relation. Si \(\deg V=h\) et \(Z=YF+UM\) vérifiait les bornes précédentes, \(VZ-YG=(VU-YW)M\) aurait degré \(<2h-1\). Il serait nul, donc \(V\mid Y\), contradiction. C'est le test exact de [la fonction de vérification](verifier_complexite_lineaire_boyd.py). Il a été recoupé par pivot de Gauss sur les \(43\,690\) mots binaires de longueurs impaires de 1 à 15 et par Berlekamp–Massey sur les quinze fenêtres du certificat.
