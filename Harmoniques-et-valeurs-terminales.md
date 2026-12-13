# Moyennes des valeurs terminales aux ordonnées harmoniques

Soient \(x\) transcendant réel, \(|x|>1\), et \(\mu\in\mathbb R\setminus\{0\}\). Sur le cercle \(\mathbb T=\mathbb R/\mathbb Z\), posons \(\omega_n=\mu x^n\bmod1\) et supposons \(\omega_n\to0\). Écrivons
\[
 S_N(k)=\sum_{n<N}\sin(2\pi k\omega_n).
\]
**Proposition sur papier.** Supposons que \(F(k)=\lim_{N\to\infty}S_N(k)\) existe pour tout entier \(k\ge1\), et que
\[
 \exists C>0,\ \exists B\ge0,\quad
 \forall k\ge1,\ \forall N\ge0,\qquad |S_N(k)|\le C(1+k)^B. \tag{1}
\]
Alors
\[
 \lim_{K\to\infty}\frac1K\sum_{k=1}^K|F(k)|=+\infty. \tag{2}
\]
Pour tout \(A>0\), le même résultat vaut uniformément sur les fenêtres \(\{M+1,\ldots,M+K\}\) d'origine entière \(0\le M\le\exp(AK)\). Il porte sur la valeur achevée de chaque série. La borne (1) porte, elle, sur tous les préfixes. [Critères antérieurs sur les niveaux des sommes partielles](Niveaux-des-harmoniques.md)

## Les fréquences isolées de l'orbite

L'application \(P\mapsto\mu P(x)\) est \(\mathbb Q\)-linéaire et injective sur \(\mathbb Q[X]\). L'espace des polynômes dont l'image est rationnelle est donc de dimension au plus un. Prenons \(n_0=0\) si cet espace est nul et, sinon, \(n_0\) strictement supérieur au degré de son générateur. Toute relation \(\mu P(x)\in\mathbb Q\) impose alors l'annulation de **tous** les coefficients de \(P\) de degrés \(\ge n_0\).

Choisissons \(m\) indices distincts \(n_1,\ldots,n_m\ge n_0\). Chacune des fréquences \(\pm\omega_{n_j}\) est non nulle et n'apparaît qu'une fois parmi les \(\pm\omega_n\), même en incluant les indices \(n<n_0\). En effet, dans une collision, le monôme de degré \(n_j\) doit être annulé par le même monôme avec le bon signe. Plus généralement, une somme signée d'au moins deux des \(\omega_{n_j}\), d'indices distincts et de coefficients \(\pm1\), ne peut être congrue à \(0\) ni à aucune des \(\pm\omega_n\). Un monôme supplémentaire ne peut annuler tous les coefficients de grands degrés. Puisque \(\omega_n\to0\), les points ainsi testés sont à distance positive de tout le reste de \(\{0\}\cup\{\pm\omega_n:n\ge0\}\) après retrait d'un éventuel point coïncident.

## Extraction d'une fréquence et moyenne d'ordre un

Prenons la convention \(e(v)=\exp(2\pi i v)\). Les distributions
\[
 T_N=\frac1{2i}\sum_{n<N}(\delta_{\omega_n}-\delta_{-\omega_n})
\]
vérifient \(\langle T_N,e(k\,\cdot)\rangle=S_N(k)\). Par imparité on dispose des limites et de (1) pour tout \(k\in\mathbb Z\). Les coefficients de Fourier d'une fonction lisse décroissant plus vite que toute puissance, la convergence dominée dans sa série de Fourier donne \(T_N\to T\) au sens des distributions, avec \(\langle T,e(k\,\cdot)\rangle=F(k)\). En particulier \(T\) est d'ordre fini. Sur tout arc fermé évitant zéro la somme des masses est localement finie et stationnaire. En \(\omega_{n_j}\) et en \(-\omega_{n_j}\), les masses de \(T\) sont respectivement \(1/(2i)\) et \(-1/(2i)\).

Soit \(V\) la famille finie de toutes les sommes signées non vides formées avec les \(m\) points choisis, sans réutiliser un indice. Prenons un polynôme \(P(v)=\sum_{j=0}^D p_j e(jv)\), de coefficients positifs ou nuls et de somme des coefficients \(1\), tel que \(P(-v_0)=0\) pour chaque \(v_0\in V\). Pour un seul \(v_0\), posons \(d_0=\|v_0\|_{\mathbb T}>0\) et \(D_0=\lceil1/(2d_0)\rceil\). Les points \(e(-jv_0)\), \(0\le j\le D_0\), parcourent dans un sens ou dans l'autre un arc d'au moins un demi-tour. Les écarts successifs valent \(d_0\), et l'écart de retour \(1-D_0d_0\) est lui aussi au plus \(1/2\). Leur enveloppe convexe contient donc zéro. Des coefficients barycentriques fournissent le polynôme voulu. Le produit des polynômes ainsi obtenus traite toute la famille avec
\[
 D\le\sum_{v_0\in V}\left\lceil\frac1{2\|v_0\|_{\mathbb T}}\right\rceil,\qquad
 \#V\le3^m-1 .
\]

Pour \(K\ge2\), \(J=\lfloor K/2\rfloor\), \(L=\lfloor(K-J)/D\rfloor\) et \(M\ge0\), employons le noyau
\[
 e(Mv)\frac{1}{J}\sum_{a=1}^{J}e(av)\,P(v)^L
 =\sum_{M<k\le M+K}w_{K,k-M}\,e(kv).
\]
Les poids sont positifs ou nuls, de somme \(1\), chacun au plus \(1/J\), par convolution de la moyenne uniforme avec une probabilité. Au point zéro le noyau vaut \(1\).

Fixons \(A>0\) et un ordre \(b\) de la distribution \(T\). Pour \(v_0\in V\), appliquons \(T\) au noyau translaté en \(v_0\). Près de l'origine, le module de \(P(v-v_0)\) est au plus \(\rho\), où \(\rho\in(0,1)\) peut être choisi arbitrairement petit en réduisant ce voisinage. Les dérivées jusqu'à l'ordre \(b\) du noyau translaté y sont
\[
 O_{b,P}\big((1+M+K)^b\rho^{L-b}\big).
\]
En effet, dériver les facteurs laisse au moins \(L-b\) copies intactes de \(P(v-v_0)\). Comme \(L/K\to1/(2D)\), on peut prendre \(\rho=\exp(-2D(bA+1))\). La majoration \(\|P'\|_\infty\le2\pi D\) permet de choisir pour toutes les fréquences le voisinage \(\|v\|_{\mathbb T}<\rho/(2\pi D)\), réduit au besoin pour être disjoint de \(V\). Une coupure lisse égale à un près de zéro et portée par ce voisinage donne alors une contribution tendant vers zéro uniformément pour \(0\le M\le\exp(AK)\).

Sur la partie restante du cercle, \(T\) est une somme finie de masses. Au point \(v_0\) le noyau translaté vaut \(1\), tandis qu'en chaque autre masse sa valeur tend vers zéro uniformément en \(M\) par la moyenne géométrique de longueur \(J\) et \(\|P\|_\infty\le1\). On obtient
\[
 \sum_{M<k\le M+K}w_{K,k-M}F(k)e(-kv_0)\longrightarrow c(v_0), \tag{3}
\]
où \(c(v_0)\) est la masse de \(T\) en \(v_0\), nulle en l'absence de masse. Les poids sont communs à tous les \(v_0\in V\), et la limite est uniforme sur les translations autorisées.

Testons simultanément les \(m\) fréquences par le polynôme
\[
 P_m(k)=\operatorname{Im}\prod_{j=1}^m
 \left(1+\frac{i}{\sqrt m}\sin(2\pi k\omega_{n_j})\right),
 \qquad |P_m(k)|\le(1+1/m)^{m/2}\le\sqrt e .
\]
Son terme linéaire est \(m^{-1/2}\sum_j\sin(2\pi k\omega_{n_j})\). Chaque terme restant est un produit d'au moins trois sinus d'indices distincts. Ses fréquences signées ont masse nulle d'après la première partie. La formule (3) donne donc
\[
 \sum_{M<k\le M+K}w_{K,k-M}F(k)P_m(k)\longrightarrow\frac{\sqrt m}{2}.
\]
En effet, pour chaque sinus du terme linéaire, la différence des deux masses divisée par \(2i\), dans l'ordre donné par l'exponentielle du test, vaut \(1/2\). Comme \(K/J\to2\), la limite inférieure de la moyenne de \(|F(k)|\) sur la fenêtre est au moins \(\sqrt m/(4\sqrt e)\). Faire tendre \(m\) vers l'infini prouve (2) et sa version translatée. La longueur nécessaire pour un \(m\) fixé dépend des séparations entre les fréquences testées.

## Comment obtenir (1) à partir de quelques ordonnées

Supposons \(\lambda x^j=a_j+r_j\), \(a_j\in\mathbb Z\), \(r_j\to0\), et prenons \(\mu=\lambda(x-1)\ne0\). Pour \(a=r_{2n}, b=r_{2n+1}, c=r_{2n+2}\), écrivons \(U=c-a,\ V=b,\ W=b-a-c,\ Z_n=UVW,\ H_n=U^2+V^2+W^2\). Fixons un entier \(d\ge1\). Si
\[
 \sum_n|Z_n|H_n^d<\infty \tag{4}
\]
et si la série converge pour **\(d\) entiers positifs distincts** \(k\) aux ordonnées \(2\pi k\mu\), alors elle converge pour tout entier \(k\), et (1) vaut avec \(B=2d+3\). En particulier, (2) s'applique à ces valeurs terminales lorsque \(x\) est transcendant. Dans le cas \(\sum_n|Z_n|<\infty\), on obtient directement toutes les convergences et \(B=3\), sans supposer de convergence à une première ordonnée. [Identité sur deux accroissements](Compensation-sur-deux-termes.md)

En effet, pour tout \(t\in\mathbb R\), la somme des deux sinus des accroissements est
\[
 \sin(tc)-\sin(ta)-4\sin(tU/2)\sin(tV/2)\sin(tW/2).
\]
Le premier terme de différence télescope. Pour \(t=2\pi k\), les sinus des accroissements coïncident avec ceux de l'orbite à l'ordonnée \(2\pi k\mu\). La majoration du dernier terme par \(|t|^3|Z_n|/2\) donne le cas absolument sommable. Plus généralement, ce terme s'écrit
\[
 t^3\sum_{j=0}^{d-1}t^{2j}M_{j,n}
 +O_d\big(|t|^{2d+3}|Z_n|H_n^d\big),\qquad
 M_{j,n}=
 \frac{(-1)^{j+1}Z_n}{2^{2j+1}}
 \sum_{\alpha+\beta+\gamma=j}
 \frac{U^{2\alpha}V^{2\beta}W^{2\gamma}}
 {(2\alpha+1)!(2\beta+1)!(2\gamma+1)!},
\]
où les trois indices de la somme sont positifs ou nuls. Le majorant est valable pour tout \(t\) réel. Pour le voir, extraire \(-t^3Z_n/2\) et écrire le produit des trois sinus cardinaux comme la moyenne de \(\cos(t(Uv_1+Vv_2+Wv_3)/2)\) pour \(v_1,v_2,v_3\) indépendants uniformes sur \([-1,1]\). Le reste du cosinus après le degré \(2d-2\) est majoré par la puissance \(2d\) de son argument divisée par \((2d)!\).

Aux \(d\) fréquences choisies, (4) donne une série de restes absolument convergente. Après division par \(t^3\), la matrice des \(t^{2j}\) est de Vandermonde et inversible. Toutes les séries \(\sum_n M_{j,n}\) convergent donc. Leurs sommes partielles sont bornées, et le même développement fournit à la fois la convergence à tout \(t\) pour les accroissements et la borne uniforme \(O_d(1+|t|^{2d+3})\) en longueur des sommes, avec une constante dépendant aussi de la suite. Un dernier terme non apparié coûte au plus \(1\). Cette implication laisse ouverte l'existence de telles ordonnées pour une orbite homocline transcendante.

## Translations arbitraires en présence d'une somme de puissances

Si, pour un réel \(p>0\), \(\sum_n\|\omega_n\|_{\mathbb T}^p<\infty\), la seule existence de \(F(k)\) pour tout \(k\ge1\) donne la conclusion plus forte
\[
 \lim_{K\to\infty}\inf_{M\ge0}\frac1K
 \sum_{M<k\le M+K}|F(k)|=+\infty ,
 \qquad M\text{ entier}. \tag{5}
\]
Prenons un entier \(\ell\ge1\) tel que \(2\ell\ge p\). Pour les \(m\) fréquences précédentes, choisissons \(D\) assez grand pour que le polynôme
\[
 h(v)=\left(1-\left|\frac{1}{D}\sum_{j=0}^{D-1}e(jv)\right|^2\right)^\ell
\]
vérifie \(h(\omega_{n_j})\ge1/2\) pour chaque \(j\). La somme des modules de ses coefficients de Fourier est au plus \(2^\ell\), par convolution, puisque celle du carré du module normalisé vaut \(1\). Le zéro d'ordre au moins \(2\ell\) à l'origine assure \(\sum_n|h(\omega_n)|<\infty\). Ainsi les masses pondérées \(hT_N\) convergent en variation totale vers une mesure finie. Pour \(h(v)=\sum_l h_l e(lv)\), ses coefficients \(F_h(k)=\sum_l h_l F(k+l)\) se calculent aussi en passant à la limite dans cette somme finie. Ici \(F(0)=0\), \(F(-k)=-F(k)\).

Les moyennes de \(F_h(k)P_m(k)\) sur les intervalles de longueur \(K\) tendent, uniformément en l'origine de l'intervalle, vers \(\sum_j h(\omega_{n_j})/(2\sqrt m)\ge\sqrt m/4\). Cela suit en sommant les progressions géométriques de rapport différent de \(1\) pour toute somme finie d'atomes, puis en contrôlant la queue en variation totale. Soit \(R=\deg h\) le plus grand module d'un indice de Fourier. En prenant d'abord la moyenne sur l'intérieur \(\{M+R+1,\ldots,M+K-R\}\), tous les termes \(F(k+l)\) intervenant restent dans la fenêtre initiale. La borne \(|P_m|\le\sqrt e\) et \(\sum_l|h_l|\le2^\ell\) donnent une limite inférieure au moins égale à \(\sqrt m/(4\sqrt e\,2^\ell)\) dans (5). Le degré \(R\) est fixé avant le passage à la limite en \(K\), et \(m\) est arbitraire.

## D'une série à l'ordonnée initiale à toutes ses harmoniques impaires

Soient \(x,y\in\mathbb R\), \(|x|>1\), \(y\ne0\), \(u_n=yx^n\) et \(s_n=\sin u_n\). Supposons que \(\sum_n s_n\) converge et notons \(T_n=\sum_{j\ge n}s_j\) ses queues. Chacune des hypothèses suivantes assure l'existence de \(L_k=\sum_n\sin(k yx^n)\) pour tout entier impair \(k\ge1\).

- \(\displaystyle\sum_{n\ge1}|T_n|\,|s_n^2-s_{n-1}^2|<\infty\), en particulier si \((s_n^2)_n\) est de variation totale finie.
- \(\displaystyle\sum_n |s_n|^3<\infty\).

Dans les deux cas, il existe une constante \(C\) dépendant de la suite telle que \(\big|\sum_{n<N}\sin(k yx^n)\big|\le Ck^3\) pour tout \(N\) et tout \(k\) impair positif. Si \(x\) est transcendant, alors pour chaque \(A>0\),
\[
 \lim_{K\to\infty}\ \inf_{\substack{M\in\mathbb N\\M\le \exp(AK)}}
 \frac1K\sum_{M<j\le M+K}|L_{2j+1}|=+\infty . \tag{6}
\]
Sous la seconde hypothèse, l'infimum s'étend à **tous** les \(M\ge0\). En particulier (6) s'appliquerait à un point de convergence conditionnelle à l'ordonnée \(y\) satisfaisant l'une de ces hypothèses. En effet, pour \(|x|>1\) algébrique en valeur absolue, la tendance vers zéro du terme non trivial implique une base de Pisot et la convergence absolue à cette même ordonnée. [Classification aux bases algébriques](Recherche.md#théorèmes-publiés)

**Passage aux impaires.** Pour \(k=2h+1\), écrivons \(\sin(ku)=\sin(u)\,G_k(\sin^2u)\). La somme géométrique donne
\[
 G_k(\sin^2u)=1+2\sum_{j=1}^{h}\cos(2ju).
\]
Chaque \(\cos(2ju)\) est un polynôme de degré \(j\) en \(\cos(2u)=1-2\sin^2u\), par la récurrence du cosinus. Ainsi \(G_k\) est polynomial, \(G_k(0)=k\) et \(\|G_k\|_{\infty,[0,1]}\le k\). La dérivée de \(\cos(2ju)\) par rapport à \(\sin^2u\) vaut \(-2j\sin(2ju)/\sin(2u)\), de module au plus \(2j^2\) d'après \(|\sin(jv)|\le j|\sin v|\). Cette borne se prolonge aux extrémités, d'où
\[
 \|G_k'\|_{\infty,[0,1]}\le4\sum_{j=1}^{h}j^2=\frac{k(k^2-1)}6.
\]
Posons \(b_n=G_k(s_n^2)\). Pour \(N\ge1\), la sommation par parties donne
\[
 \sum_{n<N}s_n b_n=T_0 b_0-T_N b_{N-1}
 +\sum_{1\le n<N}T_n(b_n-b_{n-1}).
\]
Le terme de bord en \(N\) tend vers zéro. Sous la première hypothèse, la dernière série converge absolument, et les majorations sur \(G_k,G_k'\) donnent la borne uniforme annoncée. La variation finie de \(s_n^2\) suffit car les \(T_n\) sont bornés. Sous la seconde hypothèse, \(|s_nG_k(s_n^2)-k s_n|\le k(k^2-1)|s_n|^3/6\) donne directement les deux conclusions.

**Valeurs terminales.** Écrivons \(\omega_n=(y/\pi)x^n\bmod1\), \(c_n=\exp(iu_n)\), de module \(1\). La convergence de la série initiale donne \(s_n\to0\), donc \(\omega_n\to0\) puisque \(2\|\omega_n\|_{\mathbb T}\le |s_n|\). Pour tout \(j\in\mathbb Z\),
\[
 \sin((2j+1)u_n)
 =\frac{c_n e(j\omega_n)-\overline{c_n}e(-j\omega_n)}{2i}.
\]
Les limites pour \(j<0\) proviennent de l'imparité du sinus, et les sommes partielles sont \(O((1+|j|)^3)\) sur \(\mathbb Z\). Elles donnent donc les coefficients d'une distribution comme dans la preuve de (3), avec masses \(c_n/(2i)\) et \(-\overline{c_n}/(2i)\) aux points isolés \(\pm\omega_n\) de la queue. L'indépendance des fréquences, y compris vis-à-vis des petits indices, s'applique avec \(\mu=y/\pi\).

Dans le polynôme \(P_m(j)\), remplaçons chacun des sinus par \(\sin(2\pi j\omega_{n_l}+u_{n_l})\). La borne \(\sqrt e\) est conservée. Les termes d'ordre impair au moins trois testent les mêmes fréquences sans masse. Pour le terme linéaire en chaque \(l\), les phases conjuguées se compensent et sa moyenne contre \(L_{2j+1}\) vaut \(|c_{n_l}|^2/2=1/2\) à la limite. Le noyau de (3) donne donc (6). Enfin la seconde hypothèse implique \(\sum_n\|\omega_n\|_{\mathbb T}^3<\infty\). Le polynôme pair \(h\) de la preuve de (5) pondère les deux masses conjuguées par le même facteur et fournit la conclusion pour toutes les translations.
