# Dérives des moments impairs et choix d'une ordonnée

Soient \(\theta>1\) transcendante, \(\lambda\ne0\) et \(\lambda\theta^n=a_n+r_n\), avec \(a_n\in\mathbb Z\) et \(r_n\to0\). Notons \(S\) le décalage vers l'avant. Les résultats d'application aux orbites sont des déductions sur papier.

## Construire une première ordonnée par des formes impaires

Prenons un polynôme entier non nul \(A\) et posons \(u=(S^2-1)A(S)r\). Supposons \(u\in\ell^{2m+1}\) pour un entier \(m\ge2\). Il suffit notamment que \(r\in\ell^p\) pour un \(p<\infty\), en choisissant \(2m+1\ge p\). L'hypothèse concerne seulement le reste filtré \(u\).

Notons \(V=\mathbb R^{\mathbb N}/\mathcal C\), où \(\mathcal C\) est l'espace des suites qui convergent dans \(\mathbb R\). Pour chaque degré impair \(q\) avec \(3\le q<2m+1\) et chaque tuple de retards \(j=(j_1,\ldots,j_q)\) à valeurs entières non négatives, considérons les deux classes
\[
 M_q(j)=\left(\left[\left(\sum_{n<N}\prod_{\ell=1}^{q}u_{n+j_\ell}\right)_{N}\right],
              \left[\left(\sum_{n<N}(-1)^n\prod_{\ell=1}^{q}u_{n+j_\ell}\right)_{N}\right]\right)\in V^2. \tag{1}
\]

**Critère de rang rationnel.** Supposons que, pour chacun des degrés \(q\), les \(M_q(j)\) engendrent dans \(V^2\) un espace de dimension finie sur \(\mathbb Q\). Alors il existe un polynôme entier non nul \(Q\) tel que la série des sinus converge conditionnellement à l'ordonnée
\[
 y=2\pi\lambda (\theta^2-1)A(\theta)Q(\theta)
\]
et à toutes ses harmoniques entières non nulles, aux deux bases \(\pm\theta\).

Pour le voir, fixons \(d\) et écrivons \(Q(X)=\sum_{j=0}^{d-1}x_jX^j\). La paire de classes des sommes partielles de \((Q(S)u)_n^q\) aux deux signes vaut
\[
 \sum_{0\le j_1,\ldots,j_q<d}x_{j_1}\cdots x_{j_q}M_q(j_1,\ldots,j_q)
 \quad (x_j\in\mathbb Q).
\]
Choisissons une base sur \(\mathbb Q\) pour l'espace des classes de chaque degré. L'annulation de cette paire équivaut à l'annulation des coordonnées, qui sont des formes homogènes de degré impair \(q\) à coefficients rationnels. Le nombre total de formes est borné indépendamment de \(d\). Le théorème de Birch fournit donc un zéro rationnel non nul pour \(d\) assez grand. On chasse les dénominateurs sans changer les annulations. [Birch, *Homogeneous forms of odd degree in a large number of variables*](https://www.cambridge.org/core/journals/mathematika/article/abs/homogeneous-forms-of-odd-degree-in-a-large-number-of-variables/1563D770E73F1BD8343DAC35388E709D) · [Énoncé pour les systèmes dans *Forms in many variables*](https://www.math.purdue.edu/~twooley/publ/1997%20formb.pdf#page=1)

Pour \(v=Q(S)u\), le terme linéaire \(\sum_n\chi^n v_n\) télescope au pas deux, pour chacun des deux signes \(\chi\). Les termes impairs intermédiaires ont des sommes partielles convergentes par (1). Le reste du développement de \(\sin(tv_n)\), de degré \(2m+1\) en \(v_n\) dans la majoration, est absolument sommable pour tout \(t\) fixé puisque \(v\in\ell^{2m+1}\). Pour \(t=2\pi k\), \(k\in\mathbb Z\), l'intégralité des coefficients de \((X^2-1)A Q\) identifie \(\chi^n\sin(tv_n)\) à \(\sin(ky(\chi\theta)^n)\). La transcendance donne \(y\ne0\). Une convergence absolue à \(ky\ne0\) rendrait \(v\) de carré sommable, puisque le sinus est comparable à \(|v_n|\) sur la queue. Cela contredirait le critère quadratique de Pisot appliqué au multiplicateur correspondant. [Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

Pour un \(Q\) fixé, l'annulation des classes de chaque degré équivaut à la convergence à toutes les harmoniques entières. Il suffit en effet d'avoir la convergence à \(m-1\) harmoniques de valeurs absolues distinctes et non nulles, pour chaque signe testé. Après soustraction du terme linéaire et du reste sommable, la division par \(k^3\) donne un système de Vandermonde en \(k^2\) qui isole les \(m-1\) moments impairs. [Transfert entre harmoniques d'une ordonnée déplacée](Harmoniques-et-valeurs-terminales.md#comment-obtenir-1-à-partir-de-quelques-ordonnées)

Le quotient dans (1) exige des suites réellement convergentes. Une identité après division des sommes partielles par une divergence commune laisse des écarts qui peuvent encore diverger. De même, un rang fini sur \(\mathbb R\) laisse possibles des coefficients irrationnels dans les formes. Dans le modèle du seuil cubique, les classes de moments cubiques sont toutes proportionnelles sur \(\mathbb R\) à la classe de \(\log N\). Pourtant les dérives de tous les filtres entiers non nuls y sont non nulles. [Modèle de dérives au seuil cubique](Obstruction-cubique.md)

## Rang local dans le cas cubique

Supposons \(u\in\ell^5\). Pour \(d\ge1\), posons
\[
 R_d=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{M_3(i,j,k):0\le i,j,k<d\}.
\]
On utilise ici les paires de classes, ce qui compte une seule équation pour chaque coordonnée dans une base de cet espace joint. Si \(R_d=0\), tout \(Q\) de degré inférieur à \(d\) donne les convergences annoncées. Pour \(R_d>0\), il suffit que
\[
 d>\min\{(10R_d)^5,\ 400000R_d^4\}.
\]
En effet, seules \(R_d\) formes cubiques sont à annuler dans \(d\) variables. Les deux seuils sont respectivement ceux de Schmidt et de Dietmann pour les systèmes quelconques de formes cubiques rationnelles. Pour un seul signe avec une unique forme cubique, \(16\) variables suffisent déjà par Davenport. [Schmidt, *Congruences and equations*, théorème 4](https://www.numdam.org/article/AST_1982__94__165_0.pdf#page=7) · [Dietmann, *On the h-invariant of cubic forms, and systems of cubic forms*](https://academic.oup.com/qjmath/article-abstract/68/2/485/2625383) · [Davenport, *Cubic forms in sixteen variables*](https://doi.org/10.1098/rspa.1963.0054)

Ainsi, l'absence de toute ordonnée commune obtenue par cette voie exige, à chaque \(d\), \(R_d\ge (d/400000)^{1/4}\), ainsi que \(R_d\ge d^{1/5}/10\). En degrés supérieurs, le théorème 1.1 du préprint de Lampert, Snowden et Ziegler donne un seuil polynomial en le nombre de formes pour un degré maximal fixé. Ce résultat porte aussi sur les systèmes d'ordres impairs mélangés du critère précédent. Le préprint rappelle la borne quartique publiée dans le cas cubique et ne donne pas d'exposant plus petit pour ce cas. [Lampert, Snowden et Ziegler, *Polynomial bounds for Birch’s theorem*, préprint, théorème 1.1](https://arxiv.org/html/2512.00697v1)

## Un sous-groupe dense commun aux deux abscisses

Soit \(L\ge2\) fixé. On peut obtenir **un même** \(Q\) qui convienne après multiplication par tout \(B\in\mathbb Z[X]\) de degré \(<L\). Posons \(R_q(D)=\dim_{\mathbb Q}\operatorname{span}\{M_q(j):0\le j_i<D\}\). La conclusion vaut si tous les \(R_q(D)\) sont bornés. Elle vaut aussi si \(R_q(D)=D^{o(1)}\) pour chacun des degrés, en autorisant aussi les rangs nuls ; pour cette dernière assertion il suffit d'exiger \(R_q(D)=O_\varepsilon(D^\varepsilon)\) pour tout \(\varepsilon>0\). Au degré trois, la borne publiée de Dietmann suffit dans ce deuxième cas. Pour les degrés impairs supérieurs, nous utilisons la borne polynomiale du théorème 1.1 du préprint cité ci-dessus.

En effet, écrivons \(v=Q(S)u\) avec \(d\) coefficients inconnus. Pour chaque \(q\) et chaque \(0=t_1\le\cdots\le t_q<L\), imposons l'annulation des deux classes du produit \(v_{n+t_1}\cdots v_{n+t_q}\) dans (1). Ses coordonnées dans une base de l'espace des \(M_q(j)\) de retards \(<d+L-1\) sont des formes rationnelles homogènes de degré \(q\). Il y en a au total au plus
\[
 H(d,L)=\sum_q {L+q-2\choose q-1}R_q(d+L-1).
\]
Un décalage commun \(b\) des retards multiplie la seconde classe par \((-1)^b\) et conserve la première. En effet, la translation d'une somme partielle retranche un préfixe fixe et ajoute un nombre fixe de termes qui tendent vers zéro. Le choix \(t_1=0\) couvre donc tous les produits nécessaires. La borne sur le nombre de formes donne un \(Q\ne0\) dès que \(d\) dépasse le seuil de solubilité correspondant. Sous l'hypothèse de croissance sous-polynomiale, ce seuil est \(O((1+H(d,L))^C)=o(d)\), à \(L\) fixé. Lorsque tous les rangs sont bornés, la version qualitative de Birch suffit.

Dans le cas cubique, il suffit plus généralement que \(R_3(D)=o(D^{1/4})\) pour tout \(L\) fixé, puisque \(d>400000\,[\binom{L+1}{2}R_3(d+L-1)]^4\) finit alors par être vérifié. Pour \(R_3(D)=O(D^\beta)\) avec \(0\le\beta<1/4\), on peut même prendre \(L=\lfloor d^\gamma\rfloor\) pour tout \(0<\gamma<(1-4\beta)/8\).

En développant \((B(S)v)_n^q\), on obtient une somme de ces produits. Le terme linéaire télescope toujours, et \(B(S)v\) appartient à \(\ell^{2m+1}\). Ainsi, pour
\[
 \alpha=2\pi\lambda(\theta^2-1)A(\theta)Q(\theta),
 \qquad G_L=\alpha\bigl(\mathbb Z+\theta\mathbb Z+\cdots+\theta^{L-1}\mathbb Z\bigr),
\]
les séries aux bases \(+\theta\) et \(-\theta\) convergent conditionnellement à **chaque** ordonnée de \(G_L\setminus\{0\}\). On a \(\alpha\ne0\), et la transcendance donne au groupe le rang \(L\) sur \(\mathbb Z\). Il est dense dans \(\mathbb R\), car \(\mathbb Z+\theta\mathbb Z\) l'est. Le filtre \(Q\) peut dépendre de \(L\).

## Décimations du tableau des moments en fonction des retards

Voici une condition suffisante concrète pour la borne de rang précédente. Pour chaque \(q\), considérons le tableau ancré \(F(j_2,\ldots,j_q)=M_q(0,j_2,\ldots,j_q)\) à valeurs dans \(V^2\). Supposons que l'espace sur \(\mathbb R\) engendré par les tableaux \(j\mapsto F(2^e j+\delta)\), où \(e\ge0\) et chaque coordonnée de \(\delta\) parcourt \(\{0,\ldots,2^e-1\}\), soit de dimension finie \(s\). Alors
\[
 R_q(d)=O\big((1+\log d)^t\big),\qquad t\le 2^{q-1}s^2 .
\]
On peut donc appliquer la conclusion sur \(G_L\) pour tout \(L\) fixé.

Pour la preuve, le cas \(s=0\) est immédiat. Choisissons une base \(F_1=F,\ldots,F_s\). L'espace est stable par les \(2^{q-1}\) opérateurs \(f(j)\mapsto f(2j+\varepsilon)\) avec \(\varepsilon\) un vecteur de chiffres binaires. Leurs matrices ont au plus \(t=2^{q-1}s^2\) entrées distinctes. En lisant les chiffres des retards inférieurs à \(d\), on obtient \(F(j)\) en appliquant au plus \(e=\lceil\log_2 d\rceil\) de ces opérateurs puis en évaluant à l'origine. Les valeurs sont dans le sous-espace sur \(\mathbb Q\) engendré par les \(F_i(0)\) multipliés par les monômes de degré au plus \(e\) en ces entrées réelles. Sa dimension est au plus \(s\binom{e+t}{t}\). Pour un tuple quelconque de retards, retranchons son minimum puis permutons ses coordonnées. Le changement de signe possible de la seconde classe ajoute au plus une image du même espace par l'involution \((v,w)\mapsto(v,-w)\). Au total le rang est au plus \(2s\binom{e+t}{t}\).

Une petite dimension réelle pour les **tableaux** peut ainsi suffire même avec une infinité de valeurs indépendantes sur \(\mathbb Q\). Par exemple, le tableau abstrait \(j\mapsto c^{s_2(j)}w\), avec \(c\) transcendant, \(w\ne0\) et \(s_2(j)\) la somme des chiffres binaires, a un espace de décimations de dimension un ; sur \(0\le j<2^e\), ses valeurs ont rang rationnel \(e+1\). L'exemple illustre le calcul de rang. L'hypothèse de décimation reste à établir pour les moments d'une véritable orbite.

## Un témoin sans reste cubiquement sommable après filtre entier

Choisissons \(\zeta\) transcendant sur le cercle unité et un profil \(p_n\) de période trois, de mot \((0,1,3)\). Sur les rangs positifs ou nuls, posons
\[
 r_n=(n+1)^{-1/3}\big(p_n+\operatorname{Re}(\zeta^n)\big).
\]
Soit \(u=(S^2-1)r\). Après avoir figé le poids au rang \(n\) dans chaque fenêtre finie, l'erreur par terme de \(u\) est \(O(n^{-4/3})\). Le profil restant est la somme du mot \(b=(3,-1,-2)\) et du mode \(\operatorname{Re}((\zeta^2-1)\zeta^n)\). Dans un produit de trois translatés, le poids figé est \(1/(n+1)\) et l'erreur est sommable. Les fréquences non nulles en \(\zeta^n\) ont des sommes partielles bornées sur chaque classe modulo six, même avec la pondération \((-1)^n\). Elles donnent donc des séries convergentes par Abel. Les termes mixtes dont la fréquence est nulle ont deux oscillations opposées et un terme de \(b\). Leur moyenne est nulle aux deux signes, car \(b\) est de moyenne nulle sur chaque parité. Il reste les produits de trois termes de \(b\), dont la moyenne est rationnelle au signe positif et nulle au signe négatif. Les dérives sont donc des multiples rationnels de la classe de \((\log N,0)\). Le rang joint est exactement un, car la moyenne de \(b_n^3\) vaut \(6\).

Pourtant, pour tout polynôme entier non nul \(P\),
\[
 (P(S)r)_n=(n+1)^{-1/3}
    \big((P(S)p)_n+\operatorname{Re}(P(\zeta)\zeta^n)\big)+O_P(n^{-4/3}).
\]
On a \(P(\zeta)\ne0\). Dans chaque classe modulo trois, la partie périodique est constante, et l'équidistribution des puissances de \(\zeta^3\) donne une moyenne strictement positive du cube du module du profil. La somme pondérée par \(1/(n+1)\) diverge. Ainsi \(P(S)r\notin\ell^3\), même si le critère par les dérives s'applique à \(u\). Ce témoin concerne les suites libres. L'intégralité couplée d'une orbite géométrique reste une hypothèse distincte, et la seule condition \(r\in\ell^p\) pour \(p>3\) ne donne pas la borne de rang par cet argument.

On peut aussi trancher la question arithmétique pour ce témoin précis. Le polynôme réel
\[
 H(X)=(X^3-1)(X^2-2\operatorname{Re}(\zeta)X+1)
\]
annule exactement le profil sans poids \(p_n+\operatorname{Re}(\zeta^n)\). En figeant le poids sur les six entrées de \(H(S)\), on a donc \((H(S)r)_n=O(n^{-4/3})\). Comme \(H(0)=-1\), le critère par le déterminant des fenêtres pour les filtres à coefficients réels exclut toute réalisation de \(r\) par une orbite de base transcendante. Une base algébrique avec \(r_n\to0\) serait de Pisot et donnerait \(r\in\ell^3\), déjà exclu par \(P=1\). Ce modèle ne peut donc être la suite des restes d'aucune orbite \(\lambda\theta^n\) avec \(\theta>1\) et \(\lambda\ne0\), même sur une queue. [Obstruction aux filtres réels finis](Prediction-par-tous-les-decalages.md#prédiction-par-un-filtre-fixe-sur-la-demi-droite) · [Classification algébrique publiée](https://doi.org/10.4153/CMB-2006-010-9)
