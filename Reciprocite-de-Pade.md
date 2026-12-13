# Réciprocité des approximants de Padé sur les longues lacunes

Soit $\beta>1$ un entier algébrique réel de polynôme minimal unitaire $P$. Sa mesure de Mahler est $\mathcal M(P)=\prod_{P(\gamma)=0}\max(1,|\gamma|)$. Posons $`P^*(z)=z^{\deg P}P(1/z)`$. On dit que $P$ est réciproque si $`P=\pm P^*`$.

**Lemme de fermeture (déduction sur papier).** Soit une suite $\beta_j>1$ d'entiers algébriques réels, de polynômes minimaux $P_j$ non réciproques. Si

$$
\beta_j\longrightarrow\theta>1,\qquad
\frac{\mathcal M(P_j)}{\beta_j}\longrightarrow1,
$$

alors $\theta$ est un nombre de Pisot.

**Résultats publiés utilisés.** Salem prouve la fermeture de l'ensemble des nombres de Pisot. Dans sa deuxième preuve, il étudie $`P/P^*`$, dont le seul pôle dans le disque unité est alors $1/\beta$, et minore le coefficient de sa partie polaire. Le critère quadratique de Pisot donne la conclusion dès que $`\sum_n\|A\theta^n\|_{\mathbb Z}^2<\infty`$ pour un réel $A\ne0$. Le lemme ci-dessus autorise des pôles supplémentaires et contrôle leur effet collectif par $`\mathcal M(P_j)/\beta_j`$. La preuve qui suit est sur papier, sans vérification Lean. [Salem, *Algebraic Numbers and Fourier Analysis*, chap. I, théorème A, et chap. II, §2, pp. 16–21](https://cuhkfractal.github.io/assets/refs/Salem1963_AlgNumAndFourier.pdf)

## Preuve du lemme

Omettons l'indice $j$. La fonction $`F=P/P^*`$ a des coefficients de Taylor entiers en zéro car $`P^*(0)=1`$. Sa valeur $c=P(0)$ est un entier non nul. Comme $P$ est irréductible et non réciproque, $P$ et $`P^*`$ sont premiers entre eux et $P$ n'a aucune racine sur le cercle unité. En effet, une telle racine aurait son inverse parmi ses conjugués complexes et serait commune aux deux polynômes. Sur le cercle, $|F|=1$.

Pour $0<|a|<1$, prenons le facteur de Blaschke $b_a(z)=(|a|/a)(a-z)/(1-\overline a z)$, qui vérifie $b_a(0)=|a|$. Soit $b=b_{1/\beta}$. Soit $B$ le produit des facteurs associés à tous les autres pôles de $F$ dans le disque. On a

$$
B(0)=\frac{\beta}{\mathcal M(P)},\qquad
(bB)(0)=\frac1{\mathcal M(P)},\qquad
\Vert1-B\Vert_2^2=2(1-B(0)).
$$

La norme est celle de $L^2$ sur le cercle muni de sa mesure de Haar de masse $1$. La dernière égalité suit de $|B|=1$ et de la formule de la moyenne. Posons $\delta=1-B(0)$. La fonction $U=BF$ a un seul pôle dans le disque. Il est simple et situé en $1/\beta$. Il existe donc $A$ tel que

$$
U(z)=\frac{A}{1-\beta z}+h(z),
$$

où $h$ est holomorphe sur un voisinage du disque fermé. Les pôles non réels étant appariés avec leurs conjugués, les facteurs normalisés rendent $A$ réel. Sur le cercle, $(1-\beta z)^{-1}=-\sum_{k\ge1}\beta^{-k}z^{-k}$. Ce terme est orthogonal à $H^2$ et de moyenne nulle. En particulier

$$
\Vert h\Vert_2^2+\frac{|A|^2}{\beta^2-1}=1,\qquad
\int_{\mathbb T}U=h(0)=(1-\delta)c-A. \tag{1}
$$

**Le pôle principal subsiste à la limite.** Puisque $P$ est non réciproque, $F-c$ est non nulle. Son premier coefficient de Taylor non nul est un entier de module au moins $1$. Au même rang, le coefficient de la fonction holomorphe $bB(F-c)$ a donc module au moins $1/\mathcal M(P)$. Par Parseval et par unimodularité des facteurs de Blaschke,

$$
\Vert F-c\Vert_2=\Vert bB(F-c)\Vert_2\ge \frac1{\mathcal M(P)}.
$$

Le rang du premier coefficient peut dépendre de $P$. Comme $`\|U-F\|_2=\sqrt{2\delta}`$, l'inégalité triangulaire et (1) donnent, en écrivant $t_+=\max(t,0)$,

$$
\left(\frac1{\mathcal M(P)}-\sqrt{2\delta}\right)_+^2
\le \Vert U-c\Vert_2^2
=1-|c|^2+2|c|^2\delta+2\mathrm{Re}(\overline c A).
\tag{2}
$$

Dans la suite considérée, $\mathcal M(P_j)\to\theta$ et $\delta_j\to0$. Les $c_j$ sont des entiers non nuls de module au plus $\mathcal M(P_j)$. Sur toute sous-suite où $|c_j|=1$, (2) donne $\liminf |A_j|\ge1/(2\theta^2)$. Sur toute sous-suite où $|c_j|\ge2$, le terme $`(|c_j|^2-1)/(2|c_j|)`$ donne à lui seul $\liminf |A_j|\ge3/4$. On obtient donc dans tous les cas

$$
\liminf_j |A_j|\ge \frac1{2\theta^2}>0. \tag{3}
$$

**Passage à la limite.** Par (1), les $A_j$ sont bornés et les $h_j$ appartiennent à la boule unité de $H^2$. On peut extraire $A_j\to A\ne0$ et $h_j\to h$ uniformément sur les compacts du disque avec $h\in H^2$, par compacité faible dans $H^2$ et bornitude des évaluations sur les compacts. De plus $B_j\to1$ uniformément sur ces compacts car $`\|1-B_j\|_2\to0`$. Sur un disque fermé de rayon strictement inférieur à $1/\theta$, on a donc pour $j$ assez grand

$$
F_j(z)=\frac{A_j/(1-\beta_j z)+h_j(z)}{B_j(z)}
\longrightarrow \frac{A}{1-\theta z}+h(z).
$$

Les coefficients de Taylor $c_n$ de la limite sont entiers par convergence coefficient par coefficient. Alors $`\sum_{n\ge0}|c_n-A\theta^n|^2=\|h\|_2^2<\infty`$. Le critère quadratique de Pisot s'applique avec le multiplicateur réel $A\ne0$ et achève la preuve.

## Application aux approximants de l'orbite

Soient $\theta>1$ transcendant, $\lambda\ne0$ et $a_n\in\mathbb Z$ avec $\lambda\theta^n-a_n$ borné. Prenons une suite de tailles consécutives $`m<M`$ de déterminants de Hankel principaux non nuls telle que $M/(m\log m)\to\infty$ et $m\to\infty$. Le polynôme de récurrence $Q_m$ obtenu sur la lacune est finalement unitaire entier, et sa racine dominante simple $\beta_m>1$ vérifie $\beta_m\to\theta$ et $`\mathcal M(Q_m)/\beta_m\to1`$. Son polynôme minimal $P_m$ divise $Q_m$ dans $\mathbb Z[X]$, d'où $`1\le\mathcal M(P_m)/\beta_m\le\mathcal M(Q_m)/\beta_m`$. Une sous-suite infinie de $P_m$ non réciproques donnerait $\theta$ de Pisot par le lemme. Ainsi **$P_m$ est réciproque pour tout $m$ assez grand sur la suite choisie**. Les hypothèses portant sur les lacunes sont notamment obtenues pour un module décroissant dont les signes sont codés par une rotation comme dans la note sur les compensations. [Construction des approximants et borne (3a)](Spectre-des-restes.md#polynôme-unitaire-entier-et-mesure-de-mahler-sur-une-longue-lacune) · [Lacunes imposées par le module décroissant](Compensations.md#lacunes-imposées-aux-déterminants-entiers-par-un-module-décroissant)

Pour ces $m$, $\beta_m$ est une unité et $1/\beta_m$ est un conjugué. Les racines de $P_m$ se groupent par paires $`\{\gamma,\gamma^{-1}\}`$ sans point fixe, puisque $\pm1$ ne sont pas racines de ce polynôme irréductible. Ainsi $P_m(0)=1$, son degré est pair, disons $2d$, et

$$
P_m(X)=X^d V_m(X+X^{-1})
$$

pour un polynôme $V_m$ unitaire entier de degré $d$. En effet, $X^{-d}P_m(X)$ est une somme entière d'une constante et de termes $X^k+X^{-k}$, qui sont des polynômes entiers en $X+X^{-1}$ par récurrence. Une factorisation de $V_m$ induirait celle de $P_m$, donc $V_m$ est le polynôme minimal de $`\beta_m+\beta_m^{-1}`$. Tous ses autres zéros sont à distance $o(1)$ de $[-2,2]$, uniformément en la racine. Pour une paire restante, choisir $|\gamma|=\rho\ge1$ donne $`\rho\le\mathcal M(P_m)/\beta_m=1+o(1)`$. Si $\gamma=\rho e^{it}$, alors $|\gamma+\gamma^{-1}-2\cos t|\le(\rho-1)+(1-\rho^{-1})$. Ces estimations autorisent encore des conjugués de $\beta_m$ de module strictement supérieur à $1$.
