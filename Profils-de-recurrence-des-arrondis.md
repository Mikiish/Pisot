# Des sauts de degré prescrits sur une même orbite

On note \(t_{j,N}\) le degré minimal d'une relation linéaire entière dont un coefficient au moins est impair, vérifiée modulo \(2^j\) par les arrondis \(a_n\) à tous les rangs \(n\ge N\). Les résultats de cette note sont des déductions sur papier. Le but est de tester la possibilité de borner le passage d'une précision à la suivante dans le [critère de relèvement](Relever-une-recurrence-par-un-defaut-carre.md).

## Énoncé

Fixons une chaîne finie d'entiers positifs
\[
        1=d_1\mid d_2\mid\cdots\mid d_J=D,\qquad D\ge3\text{ impair}.
\]
Les répétitions sont permises. Pour **une même base** \(\theta=\theta_D\in(4,5)\) dépendant seulement de \(D\), et pour chaque \(0<\varepsilon<1/100\), il existe un multiplicateur \(\lambda>0\) tel que ses vrais arrondis \(a_n\) soient tous impairs et vérifient
\[
 \sum_{n\ge0}|\lambda\theta^n-a_n|\le\varepsilon,\qquad
 t_{j,N}=d_j\quad(1\le j\le J,\ N\ge0),\qquad t_{j,N}=D\quad(j\ge J).
 \tag{1}
\]
Ce sont des suites de Boyd dès le premier rang. Les séries aux deux abscisses \(\pm\theta\) et à l'ordonnée \(\pi\lambda\) convergent absolument, avec somme des modules au plus \(\pi\varepsilon\).

En particulier \(d_1=\cdots=d_{J-1}=1,\ d_J=D\) permet un saut arbitraire au rang de précision choisi, même si on écarte un préfixe de longueur arbitraire. On peut aussi imposer une chaîne de sauts sur la même orbite. Cette liberté concerne un nombre fini de précisions et la hauteur du multiplicateur intervient dans son coût.

Pour \(A=\sum_{j=1}^J(D-d_j)\), la hauteur minimale satisfait
\[
 \inf_{\lambda\text{ réalisant (1) avec arrondis impairs}}\log\lambda
   = A\log 2+(D-1)\log(1/\varepsilon)+O(D\log D).                    \tag{2}
\]
Les constantes sont absolues. L'erreur uniforme en \(D\) dans cette formule ne peut pas être remplacée par \(o(D\log D)\).

## Construction des états modulo les puissances de deux

Prenons \(P=X^D-4X^{D-1}-1\). Sur le cercle unité, \(-4X^{D-1}\) domine \(X^D-1\). Par le théorème de Rouché, \(D-1\) zéros sont de module \(<1\). La dernière racine \(\theta\) est réelle entre 4 et 5. Tout facteur unitaire entier non constant ne contenant pas cette racine aurait un terme constant entier non nul de module \(<1\). Donc \(P\) est irréductible et \(\theta\) de Pisot. C'est la famille de la [construction de mots modulo quatre](Periodes-modulaires.md#parité-nulle-et-périodes-arbitraires-modulo-4).

Écrivons \(C\) pour la matrice qui avance l'état colonne \((a_n,\ldots,a_{n+D-1})^{\mathsf T}\) avec \(a_{n+D}=4a_{n+D-1}+a_n\). Elle est inversible sur \(\mathbb Z\). Sur \(R=\mathbb Z/2^J\mathbb Z\), les états forment un module cyclique isomorphe à \(R[X]/(P)\), où \(X\) agit par \(C\). En effet les \(D\) premiers décalés de l'état \((0,\ldots,0,1)^{\mathsf T}\) ont déterminant \(\pm1\), par l'antidiagonale.

Modulo deux, \(P=X^D-1\) est sans facteur carré car \(D\) est impair. Décomposons-le en facteurs deux à deux premiers entre eux
\[
 \overline Q_1=X-1,\qquad
 \overline Q_i=(X^{d_i}-1)/(X^{d_{i-1}}-1)\quad(2\le i\le J).
\]
Les facteurs égaux à \(1\) sont ignorés. On peut relever cette factorisation en \(P=\prod_i Q_i\) sur \(R\), avec \(Q_i\) unitaires de mêmes degrés. En effet, si le produit est correct modulo \(2^k\), corrigeons \(Q_i\) par \(2^k B_i\), avec \(\deg B_i<\deg Q_i\). Modulo deux, l'erreur divisée par \(2^k\) doit être \(\sum_i\overline B_i\prod_{l\ne i}\overline Q_l\). La réduction modulo chaque \(\overline Q_i\) détermine \(\overline B_i\), et le degré \(<D\) donne l'égalité. Les identités de Bézout modulo deux se relèvent puisque \(1+2U\) est inversible dans \(R[X]\).

Dans la décomposition chinoise \(\bigoplus_i R[X]/(Q_i)\), imposons à la composante \(i\) d'un état d'être divisible par \(2^{i-1}\). Les états entiers admissibles forment un réseau \(L\) stable par \(C\) et \(C^{-1}\), d'indice
\[
      [\mathbb Z^D:L]=2^{\sum_i(i-1)\deg Q_i}=2^A.
\]
Choisissons un état entier \(v_0\) de composantes \(2^{i-1}\cdot1\). Tout état de \(v_0+2L\) a les mêmes degrés minimaux aux niveaux prescrits. En effet, au niveau \(j\), les composantes \(i>j\) disparaissent, et les autres sont \(2^{i-1}\) fois une unité. Un annulateur entier de l'état modulo \(2^j\) doit donc se réduire modulo deux en un multiple de chaque \(\overline Q_i\) pour \(i\le j\). Inversement, le produit des \(Q_i\) pour \(i\le j\) annule cet état modulo \(2^j\). Ainsi le degré minimal est \(d_j\) et la réduction minimale est \(X^{d_j}-1\).

Annuler l'état revient à annuler la suite entière à partir de ce rang, puisque la récurrence est unitaire. L'inversibilité de \(C\) transporte la propriété à toute queue. Au-delà de \(J\), \(P\) convient toujours et la réduction au niveau \(J\) force le degré \(D\). Au premier niveau on obtient une suite constante non nulle modulo deux, donc tous les \(a_n\) sont impairs, y compris dans le prolongement bilatéral.

## Rendre la somme des erreurs petite

On pourrait décaler un état de la classe construite jusqu'à rendre ses erreurs petites. Pour maîtriser la hauteur dans (2), nous choisissons directement un état proche de la droite géométrique.

Fixons \(\eta=\varepsilon/(32D^2)\), \(H=2^{A+1}\eta^{-(D-1)}\). Par le théorème de Minkowski, \(L\) contient un \(v=(x_i)_{0\le i<D}\ne0\) tel que
\[
              |x_0|\le H,\qquad |x_i-\theta^i x_0|\le\eta\quad(1\le i<D).
\]
La boîte après ce changement de coordonnées de déterminant un a volume \(2^D H\eta^{D-1}>2^D[\mathbb Z^D:L]\). Les \(D\) états \(C^{-k}v\), \(0\le k<D\), sont indépendants sur \(\mathbb R\). Une dépendance serait rationnelle puisque les états sont entiers, et contredirait l'irréductibilité de \(P\) en donnant un polynôme non nul de degré \(<D\) annulant \(v\) sous l'action de \(C\).

Chaque état \(C^{-k}v\) diffère coordonnée par coordonnée d'au plus \(5\eta\) du signal de multiplicateur \(\theta^{-k}x_0\). En effet les termes d'indices \(-l\) pour \(1\le l\le D-1\) se calculent tous directement par \(x_{-l}=x_{D-l}-4x_{D-l-1}\), et la suite géométrique vérifie cette identité. Écrivons \(v_0\) dans cette base et soustrayons le multiple pair le plus proche à chacun de ses coefficients. L'état résultant appartient à \(v_0+2L\), et ses \(D\) valeurs initiales approchent un signal \(\mu\theta^i\) avec
\[
               |\mu|\le H/(1-\theta^{-1}),\qquad
               \max_{0\le i<D}|a_i-\mu\theta^i|\le 5D\eta=:E.
\]

Notons \(\lambda\) le coefficient de \(\theta^n\) dans la décomposition de la suite selon les racines simples de \(P\). Le vecteur propre gauche \(w=(\theta^{-1},\theta^{-2},\ldots,\theta^{-(D-1)},1)\) donne \(|\lambda-\mu|\theta^{D-1}\le(4/3)E\), puisque \(\|w\|_1\le4/3\) et son produit scalaire avec \((1,\theta,\ldots,\theta^{D-1})\) est au moins \(\theta^{D-1}\). Ainsi \(\max_{i<D}|r_i|\le(7/3)E\). Le reste \(r_n=\lambda\theta^n-a_n\) est dans \(\ell^1\) par les autres racines. Posons \(B=D-1\). La relation \(4r_n=r_{n+1}-r_{n-B}\) pour \(n\ge B\), sommée en module, donne
\[
             \sum_{n\ge0}|r_n|\le\tfrac32\sum_{n<B}|r_n|
                             \le\tfrac72 D E <\varepsilon.
\]
Les entiers étant impairs, \(\lambda\ne0\). Quitte à changer tous les signes, on a \(\lambda>0\) avec \(\lambda\le 2H\), ce qui donne la majoration de (2). Tous les \(a_n\) sont alors positifs et sont les vrais arrondis. Pour \(e_n=a_{n+1}-\theta a_n\), on a \(|e_n|\le6\varepsilon\) et
\[
 |a_{n+2}-a_{n+1}^2/a_n|
  \le |e_{n+1}|+\theta|e_n|+e_n^2/a_n
  \le36\varepsilon+36\varepsilon^2<1/2.
\]
La règle de Boyd vaut donc partout. La majoration \(|\sin(\pi\lambda(\pm\theta)^n)|\le\pi |r_n|\) prouve l'affirmation sur les deux séries.

## Minorations de la hauteur

Pour toute réalisation de (1) à cette base, \(P(S)a=-P(S)r\) a des valeurs entières de module au plus \(4\varepsilon<1\), donc la récurrence vaut dès zéro. Par le [premier contact du déterminant de Hankel](Relever-une-recurrence-par-un-defaut-carre.md#lecture-exacte-sur-les-déterminants-de-hankel-principaux), le déterminant de \(A_D=(a_{i+k})_{i,k<D}\) a valuation \(JD-\sum_{j\le J}d_j=A\) au premier deux. Développons en colonnes de signal et d'erreurs. Les colonnes de signal sont proportionnelles et chaque colonne d'erreurs a norme au plus \(\varepsilon\), donc
\[
         2^A\le|\det A_D|\le\varepsilon^D+C\lambda\theta^{2D}\varepsilon^{D-1}.
\]
Cela donne \(\log\lambda\ge A\log2+(D-1)\log(1/\varepsilon)-O(D)\).

Pour la seconde minoration, prolongeons la suite entière vers les indices négatifs par la récurrence, qui y préserve la parité impaire. L'identité \(r_{n-B}=r_{n+1}-4r_n\) entraîne \(\sum_{n\ge-kB}|r_n|\le5^k\varepsilon\). Sur les \(B\) indices de \([-kB,-(k-1)B)\), chaque entier est de module au moins un, d'où
\[
              B\le 5^k\varepsilon+\lambda\theta^{-(k-1)B}/(\theta-1).
\]
Prenons \(k=\lfloor\log_5(B/(2\varepsilon))\rfloor\). Cela donne
\[
         \log\lambda\ge\frac{B\log\theta}{\log5}\log(B/\varepsilon)-O(D).
\]
Pour \(\varepsilon\) fixé, \(J=2,\ d_1=1,\ d_2=D\), on a \(A=D-1\). Le terme principal de (2) est alors \(O(D)\) et toute réalisation impose \(\log\lambda\gg D\log D\).

Le degré de la base et la hauteur peuvent donc absorber des sauts très importants, même lorsque la somme des erreurs est arbitrairement petite. Pour exclure une orbite transcendante par relèvement, il reste à contrôler les niveaux non bornés d'un même couple fixé.
