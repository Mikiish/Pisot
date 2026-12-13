# Reconnaître les entiers algébriques à deux ordonnées

**Théorème sur papier.** Fixons \(x\in\mathbb R\) avec \(|x|>1\), \(y\in\mathbb R\setminus\{0\}\) et un pas entier \(h\ge1\). Posons \(t_n=yx^n\). Les conditions suivantes sont équivalentes.

1. \(x\) est un entier algébrique.
2. Il existe un sous-anneau \(A\subset\mathbb C\) de type fini sur \(\mathbb Z\) qui contient tous les \(\sin(t_n)\) et tous les \(\sin(t_{n+h}-t_n)\).
3. Il existe un tel anneau \(A\) pour lequel, à une infinité d'indices \(n\), les trois nombres
   \[
   \sin(t_n),\quad \sin(t_{n+h}),\quad \sin(t_{n+h}-t_n)
   \]
   appartiennent simultanément à \(A\).
4. Il existe un sous-anneau \(A\subset\mathbb C\) de type fini sur \(\mathbb Z\) et une infinité d'indices distincts \(n\) tels que, pour chacun d'eux, il existe un \(m>n\) avec \(\sin(t_n),\sin(t_m),\sin(t_m-t_n)\in A\).

L'anneau est fixé pour tous les indices retenus. Dans les conditions 2 et 3, les deux ordonnées sont \(y\) et \(y(x^h-1)\). Dans la condition 4, le pas \(m-n\) peut varier sans borne. Aucune hypothèse de convergence des séries ou de proximité des phases aux entiers n'entre dans ce théorème.

## Puissances dans un groupe additif de type fini

Si un sous-groupe additif de \(\mathbb R\) de type fini contient \(x^n\) pour une infinité d'indices \(n\), alors \(x\) est un entier algébrique. D'abord le \(\mathbb Q\)-espace engendré par le groupe est de dimension finie. Une relation rationnelle entre des puissances distinctes donne donc l'algébricité de \(x\). Posons \(K=\mathbb Q(x)\). L'intersection du groupe avec \(K\) est encore de type fini comme groupe abélien. Il existe donc un entier \(D\ge1\) qui rend tous ses générateurs entiers dans \(K\). En particulier \(D x^n\) est entier pour une infinité de \(n\). À tout idéal premier \(\mathfrak p\) de \(\mathcal O_K\), on a \(v_{\mathfrak p}(D)+n v_{\mathfrak p}(x)\ge0\) à ces indices. Ainsi \(v_{\mathfrak p}(x)\ge0\) partout et \(x\in\mathcal O_K\).

De même, si les éléments \(\exp(iyx^n)\) appartiennent à un groupe multiplicatif de type fini pour une infinité de \(n\), alors \(x\) est un entier algébrique. Le sous-groupe engendré par ces phases est de type fini et chaque phase est de module \(1\). Choisir un argument réel de chaque générateur montre que les \(yx^n\) considérés appartiennent au groupe engendré par ces arguments et par \(2\pi\). Il suffit de diviser ce groupe par \(y\) et d'appliquer le lemme additif. En particulier, pour \(x\) non entier algébrique et pour tout \(b\in\mathbb R\setminus\{0\}\), la suite \(\sin(bx^n)\) n'a qu'un nombre fini de zéros.

## Reconstruction des phases à partir d'un triple

Pour \(u,v\in\mathbb R\), posons \(a=\sin u,\ b=\sin v,\ d=\sin(v-u)\). En élevant au carré \(b\cos u-d=a\cos v\), on obtient
\[
                 2bd\cos u=b^2+d^2-a^2. \tag{1}
\]
Si le triple appartient à \(A\) et \(bd\ne0\), alors \(\cos u\in\operatorname{Frac}(A)\). Cet élément est entier sur \(A\), car \(\cos^2u=1-a^2\).

Posons \(A'=A[i]\) et \(B\) sa clôture intégrale dans \(\operatorname{Frac}(A')\). Comme \(A'\) est de type fini sur \(\mathbb Z\), \(B\) est fini comme \(A'\)-module. Le théorème des unités de Roquette donne que \(B^\times\) est un groupe abélien de type fini. Par (1), \(e^{iu}=\cos u+ia\) et son inverse \(\cos u-ia\) appartiennent à \(B\). À chaque triple pour lequel \(bd\ne0\), on obtient donc une unité dans le même groupe. [Finitude de la normalisation](https://stacks.math.columbia.edu/tag/0335) · [Roquette, *Einheiten und Divisorklassen in endlich erzeugbaren Körpern*, p. 3](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN37721857X_0060/LOG_0004.pdf) · [Evertse–Győry, théorèmes 5.1.1 et 5.1.2 et corollaire 5.1.3](https://math.unideb.hu/sites/default/files/upload_documents/version-b160130_cmp.pdf#page=86)

Montrons que 4 entraîne 1. Supposons que \(x\) ne soit pas un entier algébrique. Il y a seulement un nombre fini d'indices \(m\) tels que \(\sin(t_m)=0\), d'après le lemme additif. Comme \(n<m\), ils n'écartent qu'un nombre fini d'indices initiaux \(n\).

Si \(x\) est transcendant, deux annulations de \(\sin(t_m-t_n)\) à des indices initiaux distincts donneraient deux polynômes \(X^m-X^n\) dont les valeurs en \(x\) ont un quotient rationnel non nul. Ces polynômes ont des ordres en zéro distincts. Leur combinaison rationnelle fournirait une équation polynomiale non triviale pour \(x\).

Si \(x\) est algébrique mais non entier, choisissons une valuation finie \(v\) de \(\mathbb Q(x)\) telle que \(v(x)<0\). Une seule annulation de \(\sin(t_m-t_n)\) entraîne \(c=y/\pi\in\mathbb Q(x)\), car \(c(x^m-x^n)\) est un entier non nul. Puis, pour chaque annulation, \(0\le v(c(x^m-x^n))=v(c)+m v(x)\), puisque les deux puissances ont des valuations distinctes. Cela borne \(m\) et donc \(n\).

Dans les deux cas, (1) place \(\exp(iyx^n)\) dans \(B^\times\) à une infinité d'indices initiaux. Le lemme multiplicatif donne la contradiction.

Inversement, si \(x\) est entier algébrique de degré \(d\), son polynôme minimal unitaire exprime chaque \(x^n\) comme combinaison entière de \(1,x,\ldots,x^{d-1}\). L'anneau engendré sur \(\mathbb Z\) par \(i,1/2\) et les \(e^{\pm iyx^j}\), \(0\le j<d\), contient donc chaque \(e^{\pm it_n}\) et chaque \(e^{\pm i(t_m-t_n)}\). La formule du sinus donne 2 pour tout pas fixé. Les implications de 2 vers 3 et de 3 vers 4 sont immédiates.

**Vérifié en Lean 4.34.1.** Dans [Pisot.lean](Pisot.lean), `Pisot.two_mul_sin_mul_sin_sub_mul_cos` établit (1) et `Pisot.cos_mem_of_three_sines` en déduit \(\cos u\in K\) pour tout sous-corps réel \(K\) qui contient les trois sinus, sous les deux hypothèses \(\sin v\ne0\) et \(\sin(v-u)\ne0\). La caractérisation des entiers algébriques ci-dessus est démontrée sur papier.

## Une borne de comptage pour \(x\) transcendant

Soit \(r\) le rang du groupe \(B^\times\) ci-dessus. Pour \(x\) transcendant, **au plus \(r+2\) indices** peuvent donner un bon triple pour un pas \(h\) fixé. La borne est uniforme en \(h\ge1\) et en \(y\ne0\), l'anneau \(A\) étant fixé.

En effet, sur toute collection de \(m\) indices distincts, le groupe engendré par les \(\exp(iyx^n)\) a rang au moins \(m-1\). Le \(\mathbb Q\)-espace des polynômes \(Q\) tels que \((y/\pi)Q(x)\in\mathbb Q\) a dimension au plus un, par injectivité de l'évaluation en \(x\). C'est aussi une borne sur la dimension des relations entre les phases modulo torsion. Les indices où (1) s'applique sont donc au plus \(r+1\). Un indice écarté par \(bd=0\) fournit un monôme \(X^{n+h}\) ou un binôme \(X^n(X^h-1)\) dont la valeur en \(x\) multipliée par \(y/\pi\) est un entier non nul. Pour un pas fixé, tous les polynômes ainsi obtenus aux différents indices sont non proportionnels. Il existe donc au plus un indice écarté.

**Portée pour la série.** Si \(\sin(yx^n)\to0\) et que l'on établit la condition 3, \(x\) est algébrique et \(|x|\) est de Pisot. La classification des multiplicateurs donne alors la convergence absolue à l'ordonnée initiale. En revanche toute suite réelle admet des approximations dans le seul anneau \(\mathbb Z[1/2]\) à erreur \(<2^{-n}\) au rang \(n\). Le même choix d'anneau convient simultanément aux deux séries. L'hypothèse arithmétique qui manque pour appliquer 3 à la conjecture porte donc sur les **valeurs exactes** des sinus. [Kwapisz, théorèmes 1 et 2](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/dynamical-proof-of-pisots-theorem/998C0AE288FD5D69639F71880991BAC5)

**Variante à \(y\) et \(2y\).** L'intégralité algébrique de \(x\) équivaut aussi à l'appartenance de \(\sin(t_n)\) et \(\sin(2t_n)\) à un même anneau \(A\) de type fini sur \(\mathbb Z\) à une infinité d'indices \(n\). Si \(x\) n'est pas entier algébrique, le lemme additif rend \(\sin(t_n)\) finalement non nul. Alors \(\cos(t_n)=\sin(2t_n)/(2\sin(t_n))\in\operatorname{Frac}(A)\) aux indices retenus. Le même argument par les unités s'applique. La réciproque utilise l'anneau de Laurent déjà construit.

## Deux ordonnées reliées par un polynôme

En particulier, si les deux suites aux ordonnées \(y\) et \(2y\) sont exactement \(k\)-régulières sur \(\mathbb C\), alors \(x\) est un entier algébrique, sans aucune hypothèse de convergence. Une représentation linéaire de chacune exprime les termes en utilisant seulement des sommes et produits des entrées d'un nombre fini de matrices et des vecteurs initiaux. Toutes ces entrées engendrent un même anneau de type fini sur \(\mathbb Z\). Avec la seule seconde suite régulière, un autre argument s'applique si les termes à \(y\) tendent vers zéro. [Régularité et décroissance](Decimations-des-restes.md#un-critère-exprimé-avec-les-sinus)

**Déduction sur papier.** Fixons \(P=\sum p_jX^j\in\mathbb Z[X]\) ayant au moins deux monômes non nuls. Pour les mêmes \(x,y\), l'intégralité algébrique de \(x\) équivaut encore à l'existence d'un anneau \(A\) de type fini sur \(\mathbb Z\) contenant, pour tout \(n\) assez grand, \(\sin(yx^n)\) et \(\sin(yP(x)x^n)\). Pour un entier algébrique, l'anneau de Laurent construit plus haut convient puisque \(P\) a des coefficients entiers.

Pour la réciproque, supposons que \(x\) ne soit pas entier algébrique. Si \(x\) est transcendant, gardons le polynôme \(P\) de l'énoncé. Si \(x\) est algébrique et non entier, prenons pour \(P\) son polynôme minimal primitif dans \(\mathbb Z[X]\). Dans ce cas la seconde ordonnée vaut zéro, donc la première suffit déjà. Dans les deux cas, en écrivant \(P=R+pX^d\) avec \(p\ne0\) et \(\deg R<d\), on a \(R(x)\ne0\). Dans le premier cas cela vient de la transcendance, dans le second de \(R(x)=-px^d\).

Soient \(K=\operatorname{Frac}(A)\) et \(z_n=e^{2iyx^n}\). Sur la queue, la trace \(z_n+z_n^{-1}=2-4\sin^2(yx^n)\) est dans \(A\). Posons \(K_n=K(z_n,\ldots,z_{n+d-1})\), \(z=z_{n+d}\), et \(w=e^{2iyR(x)x^n}\in K_n\), car \(w\) est un monôme de Laurent en les phases précédentes. La seconde ordonnée fournit \(wz^p+w^{-1}z^{-p}\in K\). Si \(z\notin K_n\), la conjugaison de l'extension quadratique \(K_n(z)/K_n\) échange \(z\) et \(z^{-1}\). En retranchant l'image de la dernière trace on obtient
\[
                  (w-w^{-1})(z^p-z^{-p})=0.
\]
Or \(R(x)\ne0\) et \(p\ne0\). Le lemme additif, appliqué aux deux multiplicateurs \(2yR(x)/\pi\) et \(2pyx^d/\pi\), exclut \(w^2=1\) et \(z^{2p}=1\) pour tout \(n\) assez grand. Ainsi \(z_{n+d}\in K_n\) sur une queue. Par récurrence toutes les phases de cette queue appartiennent à une seule extension de \(K\) de degré au plus \(2^d\).

Dans chaque cas, la clôture intégrale de \(A\) dans l'extension finie obtenue est de type fini sur \(\mathbb Z\) et contient tous les \(z_n^{\pm1}\) de la queue. Le théorème des unités et le lemme multiplicatif, appliqué à \(2y\), imposent l'intégralité algébrique de \(x\).

## Valeurs algébriques à l'ordonnée initiale

**Déduction sur papier du théorème des six exponentielles.** Pour \(x\) transcendant et \(y\ne0\), posons \(E=\{n\ge0:\sin(yx^n)\in\overline{\mathbb Q}\}\). Chaque pas \(h\ge1\) survient au plus deux fois comme différence positive de deux éléments de \(E\). En effet, pour trois paires \((n_l,n_l+h)\), les nombres \(1,x^h\) sont rationnellement indépendants, de même que les trois \(iyx^{n_l}\). Le théorème des six exponentielles impose qu'au moins un des six \(e^{iyx^{n_l}}\), \(e^{iyx^{n_l+h}}\) soit transcendant. Or une valeur algébrique du sinus rend la phase exponentielle algébrique par l'équation \(Z^2-2i\sin(yx^n)Z-1=0\). En comptant les paires dans \([0,N)\), il vient \(\binom{|E\cap[0,N)|}{2}\le2(N-1)\) pour \(N\ge1\). [Waldschmidt, *Open Diophantine Problems*, pp. 270–271](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/ODP-MoscowMathJ.pdf#page=26)
