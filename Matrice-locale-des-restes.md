# Énergie des valeurs singulières d'une matrice locale de restes

Soient \(\theta>1\) transcendante, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\), avec \(a_n\in\mathbb Z\). Supposons qu'il existe \(A>0\) et \(0<\alpha\le1\) tels que, pour \(n\) assez grand et tout \(1\le L\le n\),

\[
 \sum_{n\le j<n+L}|r_j|^2\le A^2(L/n)^\alpha .
 \tag{1}
\]

C'est la condition locale de diffusité utilisée pour plusieurs progressions. Elle est satisfaite au taux \(r_n=O(n^{-1/2})\). [Condition de diffusité](Energie-locale-de-plusieurs-progressions.md)

## Une minoration sur une fraction du spectre

**Déduction sur papier.** Fixons \(c>0\) et \(0<\gamma<1\). Posons \(d=\lceil cM\rceil\) et \(k=\lfloor(1-\gamma)d\rfloor\). Il existe \(B>1+c\) et \(\delta>0\) tels que pour tout \(M\) assez grand, la matrice

\[
 H_M=(r_{n+i})_{M\le n<\lfloor BM\rfloor,\ 0\le i<d}
\]

vérifie, avec ses valeurs singulières ordonnées par ordre décroissant,

\[
 \sum_{j>k}\sigma_j(H_M)^2\ \ge\ \delta d.
 \tag{2}
\]

Autrement dit, toute approximation de rang au plus \(k\) laisse un résidu de norme de Frobenius au moins \(\sqrt{\delta d}\). La borne porte sur la somme des carrés. Elle implique par exemple \(\sigma_{k+1}(H_M)^2\ge\delta d/(d-k)\). Comme (1) donne \(\|H_M\|_{\mathrm F}^2=O(d)\), les valeurs singulières d'indices \(j>k\) sont bornées et une proportion positive d'entre elles est minorée. La plus petite valeur singulière et les restes à des rangs prescrits peuvent rester hors de ces minorations. Les constantes, en particulier le rapport \(B\), peuvent dépendre de \(\gamma\).

**Lignes sélectionnées et différence.** Pour \(n\ge M\), écrivons \(W_n=(a_{n+i})_{0\le i<d}\) et \(u_n=(r_{n+i})_{0\le i<d}\). Les \(W_n\) engendrent \(\mathbb R^d\), car dans le cas contraire leurs coordonnées entières donnent une relation rationnelle non nulle sur toute la queue. En divisant cette relation par \(\lambda\theta^n\) et en passant à la limite, on obtiendrait un polynôme rationnel non nul qui s'annule en \(\theta\).

Sélectionnons les \(d\) lignes en prenant à chaque étape la première qui augmente le rang. Les indices sélectionnés sont \(n_0=M<n_1<\cdots<n_{d-1}\), pour \(M\) assez grand. Le déterminant correspondant est un entier non nul. Transformons chaque ligne par l'opérateur triangulaire de déterminant un

\[
 (Tv)_i=\sum_{l=0}^{d-1-i}\theta^{-l}v_{i+l}.
\]

Pour \(j\ge1\), remplaçons ensuite \(TW_{n_j}\) par \(T(W_{n_j}-\theta W_{n_j-1})\). Le prédécesseur \(W_{n_j-1}\) appartient à l'espace engendré par les lignes sélectionnées précédentes, qu'il ait été sélectionné ou non. Ces remplacements simultanés sont donc un changement triangulaire à diagonale unité. Le déterminant est toujours le même entier. La première ligne a une norme \(O_{\theta,\lambda,c}(\theta^{M+d})\) par la somme géométrique des contributions du signal. Pour \(j\ge1\), en posant \(n=n_j-1\), le télescopage donne

\[
 \big[T(W_{n+1}-\theta W_n)\big]_i
 =\theta r_{n+i}-\theta^{-(d-1-i)}r_{n+d}.
 \tag{3}
\]

Les départs \(n=n_j-1\) sont distincts et tous au moins \(M\). Le second terme de (3) a une norme \(O_\theta(R_M)\), où \(R_M=\sup_{n\ge M}|r_n|\to0\). Toutes ces lignes ont une norme au plus une constante \(K\ge1\) indépendante de \(M\) et de \(B\). On peut appliquer (1) aux fenêtres \(u_n\) en les découpant en un nombre borné d'intervalles de longueur au plus \(M\) lorsque \(d>M\). Pour \(n\ge\lfloor BM\rfloor\), la même condition donne directement \(\|u_n\|_2\le A(d/n)^{\alpha/2}\) pour \(M\) grand. [Transformation et télescopage sur une fenêtre](Energie-sur-chaque-queue.md#une-transformation-des-colonnes)

**Rejet d'une approximation de petit rang.** Fixons \(\varepsilon>0\) assez petit, puis \(B\) assez grand pour que \(\|\theta u_n\|_2\le\varepsilon\) si \(n\ge\lfloor BM\rfloor\) et \(M\) est grand. Le terme de bord de (3) a aussi une norme au plus \(\varepsilon\) pour \(M\) grand. Supposons que la somme dans (2) soit strictement inférieure à \(\delta d\). La caractérisation des valeurs singulières par projection sur les \(k\) premières directions singulières à droite donne un sous-espace \(V\) de dimension \(k\) tel que

\[
 \sum_{M\le n<\lfloor BM\rfloor}
 \operatorname{dist}(u_n,V)^2<\delta d .
\]

Parmi les lignes différenciées dont le départ est dans cet intervalle, il y en a au plus \(\delta d\,\theta^2/\varepsilon^2\) telles que \(\operatorname{dist}(u_n,V)>\varepsilon/\theta\). Prenons \(\delta=\gamma\varepsilon^2/(4\theta^2)\). Il reste au plus \(\gamma d/4\) lignes exceptionnelles et toutes les autres lignes différenciées, y compris celles de départ ultérieur, sont à distance au plus \(2\varepsilon\) de \(V\).

Dans le déterminant, décomposons chacune des lignes non exceptionnelles en sa projection sur \(V\) et son complément orthogonal. Tout terme avec plus de \(k\) facteurs pris dans \(V\) est nul. Si \(b\le\gamma d/4\) lignes sont exceptionnelles, Hadamard donne pour le déterminant entier non nul le majorant

\[
 C\theta^{M+d}\,2^d K^{k+b}(2\varepsilon)^{d-1-k-b}.
\]

Pour \(M\) grand, \(d-1-k-b\ge\gamma d/2\) et \(M/d\le1/c\). On choisit \(\varepsilon\) assez petit, en fonction de \(\theta,c,K,\gamma\), pour que ce majorant tende vers zéro. Cela contredit l'intégralité et démontre (2). Le choix des lignes n'impose aucune proximité entre leurs départs, car (3) s'applique avec le prédécesseur de chaque ligne retenue.

## Transfert à l'ordonnée initiale sous un masque périodique

Prenons \(x=\chi\theta\), \(\chi\in\{-1,1\}\), et \(s_n=\sin(\pi\lambda x^n)\). Avec \(b_n=(-1)^{a_n}\), on a \(s_n=\pi\chi^n b_n r_n+O(|r_n|^3)\). Supposons que pour chaque bloc considéré il existe un masque \(q_{M,n}\in\{-1,1\}\), périodique de période \(p_M\le P\) pour un entier \(P\) fixé, tel que

\[
 \sum_{M\le n<\lfloor BM\rfloor+d}r_n^2
 \mathbf 1_{\{q_{M,n}\ne b_n\}}=o(1).
 \tag{4}
\]

La plage est élargie de \(d\) rangs pour couvrir tous les indices de la matrice. Si \(b_n\) est finalement périodique, on peut prendre exactement son motif. Posons \(G_M=(s_{n+i})_{n,i}\) et \(U_M=(q_{M,n+i}r_{n+i})_{n,i}\), avec les mêmes indices que dans \(H_M\). La matrice \(\widetilde G_M=(\chi^{n+i}s_{n+i})_{n,i}\) a les mêmes valeurs singulières que \(G_M\), par multiplication diagonale orthogonale sur les lignes et les colonnes. De plus \(\|\widetilde G_M-\pi U_M\|_{\mathrm F}=o(\sqrt d)\). En effet, chaque indice apparaît dans au plus \(d\) coefficients. La contribution des erreurs de masque est \(o(d)\) au carré par (4), et celle du terme cubique est \(O(d\sum |r_n|^6)=o(d)\) par \(R_M\to0\) et la borne (1) sur l'énergie de la plage élargie.

Multiplier une matrice coefficient par coefficient par \((q_{M,n+i})_{n,i}\) conserve sa norme de Frobenius et multiplie le rang par au plus \(p_M\). Pour le rang, on décompose ses lignes selon \(n\bmod p_M\). Dans chacun des \(p_M\) groupes, le masque multiplie simplement chaque colonne par un signe fixe. Comme \(q_{M,n+i}^2=1\), une approximation de \(U_M\) de rang au plus \(\lfloor k/P\rfloor\) fournirait une approximation de \(H_M\) de rang au plus \(k\) avec la même erreur.

La borne (2) et l'erreur \(o(\sqrt d)\) donnent ainsi

\[
 \liminf_{M\to\infty}\frac1d
       \sum_{j>\lfloor k/P\rfloor}\sigma_j(G_M)^2\ge \pi^2\delta.
\]

Le transfert porte sur la matrice des termes à l'ordonnée initiale et utilise la petite erreur du motif de parité. Il ne requiert pas la convergence de leurs sommes partielles.

On peut aussi demander (4) seulement sur \([M,\lfloor BM\rfloor)\), en choisissant \(B\) plus grand. Si \(B_0\) suffit pour (2) et \(B>B_0+c\), on applique le transfert aux lignes de départ \(n<\lfloor B_0M\rfloor\), dont tous les indices restent dans la plage où le motif est contrôlé. Ajouter ensuite les autres lignes ne peut diminuer l'erreur minimale d'une approximation du rang prescrit.
