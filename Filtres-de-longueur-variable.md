# Filtres complexes de degré croissant sur les blocs de restes

Soient \(\theta>1\) transcendante, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\), avec \(a_n\in\mathbb Z\). Supposons qu'il existe \(A>0\) et \(0<\alpha\le1\) tels que, pour \(n\) assez grand et tout \(1\le L\le n\),

\[
 \sum_{n\le j<n+L}|r_j|^2\le A^2(L/n)^\alpha .
 \tag{1}
\]

C'est la condition locale de diffusité utilisée pour plusieurs progressions. Le taux ponctuel \(r_n=O(n^{-1/2})\) la donne avec \(\alpha=1\). On note \(S r_n=r_{n+1}\) et on écrit \(\|P\|_\infty=\sup_{|z|=1}|P(z)|\). [Condition de diffusité sur les blocs](Energie-locale-de-plusieurs-progressions.md)

## Une borne uniforme pour les filtres complexes normalisés

**Déduction sur papier.** Soit \((P_M)_M\) une famille de polynômes complexes non nuls telle que \(m_M=\deg P_M=o(M)\) et

\[
 \|P_M\|_\infty\le K\mathcal M(P_M)
\]

pour une constante \(K\) fixée, où \(\mathcal M\) est la mesure de Mahler. Fixons \(c>0\), puis \(B>1+2c\) assez grand pour que

\[
 K^2 A^2\left(\frac{c}{B-c}\right)^\alpha
 < H,\qquad H=\theta^{-4-2/c}.
\]

Alors

\[
 \liminf_{M\to\infty}
 \sum_{M\le n<\lfloor BM\rfloor-m_M}
 \left|\frac{(P_M(S)r)_n}{\mathcal M(P_M)}\right|^2
 \ge H.
 \tag{2}
\]

En particulier, un filtre \(X^{k_M}-1\) avec \(1\le k_M=o(M)\) ne peut éteindre l'énergie de l'intérieur de ces blocs. Sa mesure de Mahler vaut \(1\) et sa norme sur le cercle vaut \(2\). Une borne sur la seule mesure de Mahler ne donne pas l'hypothèse de normalisation sur le cercle. Par exemple \((1-X)^k\) a mesure de Mahler \(1\) et norme sur le cercle \(2^k\).

L'argument prolonge la preuve spectrale pour un filtre complexe fixé. Il transforme une matrice entière par un opérateur triangulaire de déterminant un, même si les coefficients du filtre sont complexes. Le contrôle de norme sert à estimer les bords et à localiser la fenêtre. Une méthode qui travaille directement sur la suite entière \(P_M(S)a\) exploite quant à elle l'intégralité des coefficients et le multiplicateur \(\lambda P_M(\theta)\). Sous une borne sur la longueur \(\ell^1\) des filtres entiers, cette autre méthode peut aussi traiter des degrés \(O(M)\). [Preuve spectrale au filtre fixé](Energie-sur-chaque-queue.md#une-partie-absolument-continue-dans-chaque-limite-spectrale-locale)

**Normalisation du filtre et déterminant.** Réfléchissons chaque racine intérieure de \(P_M\) en remplaçant son facteur \(z-\zeta\) par \(1-\overline\zeta z\). Sur le cercle, les modules sont égaux. Une phase constante et la division par \(\mathcal M(P_M)\) donnent un polynôme \(Q_M\) de degré au plus \(m_M\) tel que

\[
 Q_M(0)=1,\qquad |Q_M(z)|=|P_M(z)|/\mathcal M(P_M)\quad(|z|=1),
 \qquad \|Q_M\|_\infty\le K .
\]

Posons \(d=\lceil cM\rceil\), \(W_n=(a_{M+n+i})_{0\le i<d}\), et \(S_d(u_0,\ldots,u_{d-1})=(u_1,\ldots,u_{d-1},0)\). L'opérateur \(Q_M(S_d)\) est triangulaire de diagonale unité. Sa norme sur \(\ell^2\) est au plus \(K\), car il s'obtient par convolution et projection. On le compose avec

\[
 (Tu)_i=\sum_{j=0}^{d-1-i}\theta^{-j}u_{i+j},
\]

qui est aussi triangulaire de diagonale unité. Les \(W_n\) engendrent \(\mathbb R^d\), car une dépendance du rang fournirait un polynôme rationnel non nul qui annule la suite \(a_n\) sur la queue, donc \(\theta\) par passage à la limite. Prenons chaque fois la première ligne qui augmente le rang. Les lignes ainsi retenues ont un déterminant entier non nul, conservé par \(Q_M(S_d)T\). La première ligne transformée a une norme \(O_{\theta,\lambda,K}(\theta^{M+d})\). En effet, la composante géométrique de \(TW_0\) à l'indice \(i\) est \((d-i)\lambda\theta^{M+i}\), et sa norme se borne par une somme géométrique. La composante d'erreur coûte \(O_{\theta,K}(\sqrt d\,R_M)\) puisque \(T\) a une norme bornée.

Pour une ligne ultérieure, son prédécesseur appartient à l'espace des lignes déjà choisies. Sa distance à cet espace est donc majorée par la norme de la différence transformée. Au départ \(s=M+n\), le télescopage donne

\[
 \big[T(W_{n+1}-\theta W_n)\big]_i
 =\theta r_{s+i}-\theta^{-(d-1-i)}r_{s+d}.
\]

Le second terme a une norme \(O_\theta(R_M)\), où \(R_M=\sup_{n\ge M}|r_n|\), et \(Q_M(S_d)\) ne multiplie ce coût que par \(K\). Pour comparer \(Q_M(S_d)(r_s,\ldots,r_{s+d-1})\) au vrai filtre sur la fenêtre, il ne manque que l'entrée \((r_{s+d},\ldots,r_{s+d+m_M-1})\). La convolution de ce vecteur, puis sa projection sur la fenêtre, a une norme au plus

\[
 K\left(\sum_{s+d\le n<s+d+m_M}|r_n|^2\right)^{1/2}
 \le KA(m_M/M)^{\alpha/2}=o(1).
\]

C'est ici que le degré peut croître. Le majorant est uniforme en \(s\ge M\). Hadamard donne donc, pour une constante \(C\) indépendante de \(M\),

\[
 1\le C\theta^{M+d}
 \left(\theta\sup_{s\ge M}\|(Q_M(S)r)_{[s,s+d)}\|_2+o(1)\right)^{d-1}.
\]

En prenant la puissance \(2/(d-1)\), on obtient une limite inférieure au moins \(H\) pour le supremum des énergies des fenêtres filtrées. [Détail du télescopage et du choix des lignes](Energie-sur-chaque-queue.md#une-transformation-des-colonnes)

**Localisation et bords.** Si une fenêtre de départ \(s\ge M\), avec les \(m_M\) termes utilisés à droite, dépasse \(\lfloor BM\rfloor\), alors \(s\ge (B-c-o(1))M\). La convolution avec \(Q_M\) et (1) donnent, uniformément sur ces fenêtres,

\[
 \sum_{s\le n<s+d}|(Q_M(S)r)_n|^2
 \le K^2\sum_{s\le n<s+d+m_M}|r_n|^2
 \le K^2 A^2\left(\frac{c}{B-c}\right)^\alpha+o(1).
\]

Ce majorant est strictement sous \(H\). L'énergie de \(Q_M(S)r\) sur \([M,\lfloor BM\rfloor-m_M)\) a donc une limite inférieure au moins \(H\).

Soit \(R(z)=\sum_{M\le n<\lfloor BM\rfloor}r_n z^{-n}\). Les produits \(Q_M R\) et \(P_MR/\mathcal M(P_M)\) ont la même norme \(L^2\) sur le cercle. Sur l'intérieur du bloc, leurs coefficients sont ceux des deux filtres appliqués à \(r\). Les coefficients supplémentaires ne dépendent que des \(m_M\) premiers ou des \(m_M\) derniers restes du bloc. La convolution a norme au plus \(K\) et ces deux vecteurs ont des normes \(o(1)\) par (1). Supprimer les bords donne (2).

## Un témoin à phases libres avec limite spectrale de Haar

Pour \(N=2^j\), choisissons un premier impair \(p_j\le N^{1/4}\) avec \(p_j\to\infty\), par exemple le plus grand premier impair sous cette borne pour \(j\) assez grand. Sur le bloc dyadique \([N,2N)\), posons

\[
 r_{N+t}=N^{-1/2}\left(\frac{t}{p_j}\right),\qquad 0\le t<N,
\]

où \((t/p_j)\) est le symbole de Legendre, périodique et nul sur les multiples de \(p_j\). Prenons aux premiers rangs omis des phases nulles. La suite satisfait (1) avec \(\alpha=1\), et l'énergie de chaque bloc tend vers \(1\), car la proportion de zéros est \(1/p_j+O(1/N)\).

Avec un masque constant pair, les sinus sont \(\sin(\pi r_n)\). Ils s'annulent par somme sur chaque période entière, puisque les valeurs \(+1\) et \(-1\) du symbole apparaissent autant de fois. Le reliquat à la fin de chaque bloc et l'excursion à l'intérieur d'une période valent au plus \(O(p_j/\sqrt N)\), ce qui est sommable en \(j\). La série converge donc dans l'ordre naturel, et la masse absolue par bloc est d'ordre \(\sqrt N\).

Pour chaque décalage entier fixé \(h\ne0\), on a \(p_j\nmid h\) pour \(j\) assez grand. La corrélation sur une période vaut \(-1/p_j\). En effet, le nombre de solutions de \(y^2=t(t+h)\) modulo \(p_j\) est \(p_j+\sum_t(t/p_j)((t+h)/p_j)\). L'identité \((2t+h-2y)(2t+h+2y)=h^2\) donne exactement \(p_j-1\) solutions. Sur le bloc tronqué, les périodes incomplètes coûtent \(O(p_j/N)\) à la corrélation normalisée. Les coefficients de Fourier des mesures

\[
 \left|\sum_{N\le n<2N}r_n z^{-n}\right|^2d\sigma(z)
\]

tendent ainsi vers ceux de la mesure de Haar \(\sigma\), et la convergence est faible.

Pourtant \(P_j=X^{p_j}-1\), de mesure de Mahler \(1\) et de norme sur le cercle \(2\), annule exactement le bloc filtré pour \(N\le n<2N-p_j\). Les \(p_j\) derniers rangs coûtent au plus \(4p_j/N\) en énergie même en calculant le vrai décalage. Le témoin réalise une convergence signée et une limite spectrale diffuse malgré l'extinction par un filtre de degré croissant. Il porte sur des phases libres, et chaque bloc a rapport \(2\), alors que la borne (2) utilise des arrondis d'une orbite commune et un rapport \(B\) choisi assez grand.

On peut faire échouer le test pour **tout rapport \(B>1\) fixé** sur la même suite de phases libres. Choisissons cette fois les premiers impairs \(p_j\to\infty\) assez lentement pour que \(p_j\le\log(j+2)\) sur la queue. Sur \([2^j,B2^j)\), prenons pour \(h_j\) le plus petit commun multiple des périodes des blocs d'indices \(j,\ldots,j+\lceil\log_2 B\rceil+1\). Ainsi \(h_j=(\log(j+3))^{O_B(1)}=o(2^j)\). Le décalage de \(h_j\) conserve chaque terme sauf si l'on traverse une frontière dyadique. Les \(O_B(h_j)\) sites concernés coûtent au total \(O_B(h_j/2^j)=o(1)\) en énergie. Les arguments de convergence des sinus et de corrélation à tout retard fixé ci-dessus restent valables. Cette suite abstraite est donc prédite sur chacun de ces blocs, à une erreur tendant vers zéro, par un seul futur décalage de coefficient \(1\). Pour des restes d'orbite commune avec la même majoration locale, l'intégralité donne l'obstruction uniforme suivante. [Prédiction par tous les décalages](Prediction-par-tous-les-decalages.md)

## Filtres infinis et multiplicateurs d'une même orbite

Dans cette section, supposons seulement \(\theta>1\), \(\lambda\ne0\) et \(\|\lambda\theta^n\|_{\mathbb Z}\to0\). Les arrondis \(a_n\) sont pris pour tous les rangs \(n\in\mathbb Z\), et \(r_n=\lambda\theta^n-a_n\). À gauche, \(a_n=0\) dès que \(n\) est assez négatif, donc \(r_n=\lambda\theta^n\) à ces rangs. On note \(B r_n=r_{n-1}\) le décalage en arrière. Les résultats sont sur papier.

### Réduction du critère cubique dans le corps de la base

Pour \(u\in\mathbb R\), écrivons \(u\in M_{\theta,3}\) si \(\sum_{n\ge0}\|u\theta^n\|_{\mathbb Z}^3<\infty\). Le groupe \(M_{\theta,3}\) est stable par multiplication par les éléments de \(\mathbb Z[\theta]\), car les distances aux entiers d'une combinaison entière de décalages sont majorées par la combinaison des modules des restes. Cette dernière appartient à \(\ell^3\) si les restes initiaux y appartiennent. On a ainsi l'équivalence
\[
 M_{\theta,3}\cap\lambda\mathbb Q(\theta)\ne\{0\}
 \quad\Longleftrightarrow\quad
 M_{\theta,3}\cap\lambda\mathbb Z[\theta]\ne\{0\}.
\]
En effet, si \(u=\lambda P(\theta)/Q(\theta)\) est un candidat non nul, choisissons \(P,Q\in\mathbb Z[X]\) avec \(Q(\theta)\ne0\). Alors \(Q(\theta)u=\lambda P(\theta)\ne0\) appartient encore à \(M_{\theta,3}\). La condition \(Q(\theta)\ne0\) vaut aussi lorsque \(\theta\) est algébrique. En particulier, un filtre rationnel évalué sans pôle en \(\theta^{-1}\) qui donne un multiplicateur non nul de \(M_{\theta,3}\) fournit déjà un candidat polynomial par multiplication par le dénominateur.

Pour tout \(u\in M_{\theta,3}\setminus\{0\}\), prenons ses restes centrés \(w_n\) et l'ordonnée \(y=2\pi u(\theta^2-1)\). À la base \(\chi\theta\), \(\chi=\pm1\), le terme vaut \(\chi^n\sin(2\pi(w_{n+2}-w_n))\). Le terme linéaire télescope au pas deux car \(\chi^2=1\). Le reste cubique est absolument sommable puisque \(w_{n+2}-w_n\in\ell^3\). Les deux séries convergent donc à la même ordonnée. Si \(\theta\) est transcendante, la convergence ne peut être absolue. En effet, la convergence absolue à cette ordonnée rendrait les distances de \(2u(\theta^2-1)\theta^n\) aux entiers de carré sommable, ce qui imposerait une base de Pisot. Si \(\theta\) est algébrique, l'hypothèse \(u\ne0\) et \(\|u\theta^n\|_{\mathbb Z}\to0\) impose déjà Pisot, et la décroissance géométrique des restes donne la convergence absolue. [Critères publiés de Pisot et de Pisot–Vijayaraghavan](Recherche.md#théorèmes-publiés)

### Identité du filtre entier et retenues

Soit \(C(z)=\sum_{j\ge0}c_jz^j\) avec \(c_j\in\mathbb Z\) et \(\sum_j|c_j|\theta^{-j}<\infty\). Le filtre donne un unique multiplicateur \(\mu=\lambda C(\theta^{-1})\), et pour chaque rang \(n\),
\[
 \mu\theta^n=\sum_{j\ge0}c_j a_{n-j}+v_n,
 \qquad v_n=(C(B)r)_n=\sum_{j\ge0}c_jr_{n-j}.
\]
La première somme est entière et finie. La seconde converge absolument à rang fixé par la décroissance géométrique à gauche. Ainsi \(\|\mu\theta^n\|_{\mathbb Z}=\|v_n\|_{\mathbb Z}\). Si \(v_n\to0\), le reste centré vaut \(v_n\) sur la queue. En général, il faut retrancher de \(v_n\) son entier le plus proche.

Par exemple, pour \(\theta=3\) et \(\lambda=1\), le filtre entier \(C(z)=2z/(1-z)\) donne \(\mu=1\). Pour chaque \(n\ge0\), son terme entier vaut \(3^n-1\) et sa sortie brute vaut \(1\), alors que le reste centré vaut zéro. L'intégralité des coefficients est elle-même une hypothèse substantielle. Avec les mêmes données, le filtre réel constant \(C=1/2\) donne une sortie brute nulle sur la queue, alors que le multiplicateur \(1/2\) reste à distance \(1/2\) des entiers à chaque rang positif ou nul.

Si le support de \(C\) est infini, la somme des modules \(\sum_j|c_jr_{n-j}|\) ne peut tendre vers zéro. Fixons un \(s\) tel que \(r_s\ne0\). Pour chaque \(j\) actif, elle vaut au moins \(|r_s|\) au rang \(n=j+s\). Les annulations entre les copies de \(r\) jouent donc un rôle nécessaire dans tout contrôle de la sortie brute qui tend vers zéro.

**Échec d'une construction par copies isolées.** Écrivons \(j_1<j_2<\cdots\) pour les indices actifs d'un filtre entier à coefficients bornés. Comme \(R_N=\sup_{n\ge N}|r_n|\to0\), on peut choisir les \(j_k\) successivement de sorte que \(j_k-j_{k-1}>2k\) et \(\sum_{i<k}R_{j_k-j_i-k}\le1/k\). Pour tout \(s\) fixé, les copies antérieures contribuent au rang \(j_k+s\) pour \(O(1/k)\). Les copies ultérieures y contribuent pour \(O_{\theta,\lambda,s}(\theta^{-(j_{k+1}-j_k)})\), par décroissance des restes à gauche. On a donc \(v_{j_k+s}=c_{j_k}r_s+o(1)\). Passons à une sous-suite où \(c_{j_k}=c\ne0\) est constant, puis prenons \(s<0\) assez négatif pour avoir \(0<|c r_s|<1/2\). Il s'ensuit que \(\|\mu\theta^{j_k+s}\|_{\mathbb Z}\) reste séparée de zéro sur cette sous-suite. Ces corrections séparées produisent des excursions à des rangs arbitrairement tardifs. [Autre construction par copies décalées](Niveaux-des-harmoniques.md#un-point-limite-réel-avec-convergence-des-distances-en-densité)

### Factorisation d'un filtre analytique

Supposons que \(C\) soit non nul, analytique au voisinage du disque fermé et que la sortie brute \(C(B)r\) appartienne à \(\ell^3\) sur la queue. Cette sortie décroît géométriquement à gauche. Si tous les zéros de \(C\) sur le cercle unité sont algébriques, il existe un polynôme entier non nul \(Q\) tel que \(Q(B)r\in\ell^3\). En effet, écrivons \(C=P H\), où \(P\) rassemble ces zéros avec leurs multiplicités. Puisque \(H\) ne s'annule pas sur le cercle, \(1/H\) est analytique sur un anneau qui l'entoure, avec des coefficients de Laurent absolument sommables. Sa convolution transforme \(C(B)r\) en \(P(B)r\) et conserve \(\ell^3\). On choisit \(Q\in\mathbb Z[X]\setminus\{0\}\) multiple de \(P\) en prenant les polynômes minimaux des zéros avec des multiplicités suffisantes. Le filtrage fini donne alors \(Q(B)r\in\ell^3\). Si \(\theta\) est transcendante, \(Q(\theta^{-1})\ne0\) et l'ordonnée donnée par le critère cubique provient à nouveau d'un filtre entier fini, après un décalage si nécessaire.
