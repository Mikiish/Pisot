# Espacement des multiplicateurs qui conviennent à tous les rangs

Pour \(\theta>1\) et \(\rho>0\), posons
\[
 A_\theta(\rho)=\{\lambda\in\mathbb R:\ \forall n\ge0,\ 
                   \|\lambda\theta^n\|_{\mathbb Z}\le\rho\},\qquad
 H_\theta(\rho)=\inf_{\lambda\in A_\theta(\rho)\setminus\{0\}}|\lambda|.
\]
L’ensemble \(A_\theta(\rho)\) contient zéro et l’infimum vide vaut \(+\infty\). En base de Pisot ou de Salem de degré \(d\), le premier multiplicateur positif et **tous les écarts entre multiplicateurs consécutifs** sont d’ordre \(\rho^{-(d-1)}\) quand \(\rho\downarrow0\). Dans les autres bases algébriques, il ne reste que zéro dès que \(\rho\) est assez petit. En base transcendante, le minorant publié est exponentiel en \(1/\rho^2\), avec la possibilité que \(H_\theta(\rho)=+\infty\).

## Les traces dès le premier rang

Soient \(\theta>1\) algébrique, \(P\in\mathbb Z[X]\) son polynôme minimal primitif de coefficient dominant \(p_d>0\), \(d=\deg P\), et \(\|P\|_1\) la somme des modules de ses coefficients. Supposons \(0<\rho<1/\|P\|_1\). Si \(\lambda\in A_\theta(\rho)\setminus\{0\}\), alors \(\theta\) est de Pisot ou de Salem. Dans ces deux cas, avec \(K=\mathbb Q(\theta)\) et \(O=\mathbb Z[\theta]\), on a
\[
 \lambda\in O^\vee=\{u\in K:\operatorname{Tr}_{K/\mathbb Q}(uO)\subset\mathbb Z\}
                  =\frac{1}{P'(\theta)}O,\qquad
 a_n=\operatorname{Tr}_{K/\mathbb Q}(\lambda\theta^n)\quad(n\ge0),
 \tag{1}
\]
où \(a_n\) désigne l’entier le plus proche de \(\lambda\theta^n\).

En effet, écrivons \(r_n=\lambda\theta^n-a_n\). Pour le décalage \(S\), l’entier \((P(S)a)_n=-(P(S)r)_n\) a un module au plus \(\rho\|P\|_1<1\). Il s’annule à chaque rang. La matrice compagnon rationnelle de \(P/p_d\) envoie l’état \((a_n,\ldots,a_{n+d-1})^{\mathsf T}\) sur l’état suivant. Le groupe engendré par tous ces états est un sous-groupe libre de \(\mathbb Z^d\). Son espace vectoriel sur \(\mathbb Q\) est non nul puisque \(|a_n|\to\infty\), et invariant par le compagnon. L’irréductibilité de son polynôme caractéristique impose que cet espace soit \(\mathbb Q^d\). Dans une base du groupe libre, le compagnon est donc entier. Son polynôme caractéristique \(P/p_d\) est à coefficients entiers, d’où \(p_d=1\) par primitivité.

Notons \(\alpha_1=\theta,\alpha_2,\ldots,\alpha_d\) les racines de \(P\). La suite vérifie \(a_n=\sum_i c_i\alpha_i^n\), par inversion du Vandermonde \(V=(\alpha_i^j)_{0\le j<d,\,1\le i\le d}\) aux premiers rangs et propagation par la récurrence. L’unicité des coefficients dans le corps de décomposition et la rationalité des \(a_j\) montrent que les automorphismes permutent les \(c_i\) comme les \(\alpha_i\). En particulier \(c_1\in K\). À chaque rang \(n\),
\[
 \big((c_i-\mathbf 1_{i=1}\lambda)\alpha_i^n\big)_i
       =-V^{-1}(r_{n+j})_{0\le j<d}.
\]
Le membre droit est uniformément borné. Alors \(c_1=\lambda\), tous les \(c_i\) sont ses images non nulles et \(|\alpha_i|\le1\) pour \(i>1\). Cela donne précisément Pisot ou Salem. Si une racine est sur le cercle unité, son inverse est sa conjuguée complexe, donc \(P\) et son réciproque partagent une racine et \(P\) est réciproque. La formule de trace vaut dès \(n=0\). Les traces entières pour \(0\le n<d\) donnent l’appartenance à \(O^\vee\) car ces puissances forment une base de \(O\). La forme explicite de la codifférente de cet ordre monogène suit de la base duale des puissances de \(\theta\). [Zaïmi, théorèmes A et B, théorème (i) et lemme 1](https://publi.math.unideb.hu/paper/1669/download/10_5486_PMD_2012_5098.pdf#page=2)

Le résultat publié de Zaïmi traite aussi les hypothèses en limite supérieure. Dans ce cas, le rang de début de la récurrence peut conduire à \(\theta^{-p}O^\vee\), pour un \(p\ge0\). Ici les contrôles à tous les rangs imposent directement (1).

## La fenêtre exacte et le comptage uniforme

Supposons désormais \(\theta\) de Pisot ou de Salem. Dans le plongement de Minkowski \(\iota\), prenons toutes les coordonnées réelles et une coordonnée complexe pour chaque paire de plongements conjugués, avec la mesure \(d\Re z\,d\Im z\). La première coordonnée est le plongement réel choisi de \(\theta\). Écrivons \(\iota(u)=(u,u^\star)\) et \(\Lambda=\iota(O^\vee)\), réseau de dimension réelle \(d\). Dans l’espace des autres coordonnées, de dimension réelle \(d-1\), on complète chaque \(z\) par les coordonnées conjuguées pour écrire
\[
 W=\left\{z:\ \sup_{n\ge0}\left|\sum_{i=2}^{d}z_i\alpha_i^n\right|\le1\right\}.
\]
La somme ainsi complétée est réelle. Pour \(0<\rho<1/\|P\|_1\), l’égalité exacte est
\[
 A_\theta(\rho)=\{u\in O^\vee:\ u^\star\in\rho W\}. \tag{2}
\]
Le sens direct découle de (1). Dans l’autre sens, les traces sont entières et la condition sur \(W\) majore leur différence avec \(u\theta^n\). Le convexe \(W\) est fermé et symétrique. Il contient une boule centrée en zéro car \(|\alpha_i|\le1\) pour \(i>1\). Il est borné car les contraintes \(0\le n<d-1\) bornent toutes ses coordonnées par inversion du Vandermonde des \(\alpha_2,\ldots,\alpha_d\).

**Comptage sur papier.** Pour tout intervalle réel \(I\) de longueur \(T>0\), uniformément en son centre, en \(T\) et en \(0<\rho<1/\|P\|_1\),
\[
 \#(I\cap A_\theta(\rho))
 =\frac{\operatorname{vol}_{d-1}W}{\operatorname{covol}\Lambda}\,T\rho^{d-1}
    +O_\theta\!\left(1+(T\rho^{d-1})^{1-1/d}\right). \tag{3}
\]
Les conventions aux extrémités changent le compte d’au plus deux. Pour \(d=1\), \(\theta\) est entier, \(W=\{0\}\) a volume de dimension zéro égal à \(1\), et (1)–(2) donnent \(A_\theta(\rho)=\mathbb Z\). Supposons \(d\ge2\) dans la preuve qui suit.

Posons \(L=(T\rho^{d-1})^{1/d}\). Multiplions la première coordonnée du réseau par \(L/T\) et chacune des autres coordonnées réelles par \(L/\rho\), avec le même facteur sur les deux composantes d’une coordonnée complexe. Cette transformation a déterminant \(1\). Elle envoie \(I\times\rho W\) sur un translaté de \(L B\), où \(B=[-1/2,1/2]\times W\). Pour chaque \(u\in O^\vee\setminus\{0\}\),
\[
 |\operatorname{N}_{K/\mathbb Q}(u)|\ \ge\ |\operatorname{N}(P'(\theta))|^{-1}
   =|\operatorname{disc}P|^{-1}.
\]
En effet \(P'(\theta)u\in O\) est un entier algébrique non nul. La transformation conserve ce produit des modules, où une coordonnée complexe compte deux fois. Il est donc au plus la puissance \(d\)-ième de la norme euclidienne du vecteur transformé. Le premier minimum de chaque réseau transformé est ainsi minoré uniformément. Son covolume reste fixe. Le second théorème de Minkowski borne alors son dernier minimum uniformément, puisque le produit des \(d\) minima est majoré par une constante fois le covolume. Les \(d\) vecteurs indépendants de longueur bornée ainsi obtenus engendrent un sous-réseau dont le parallélépipède a diamètre borné. Le rayon de recouvrement du réseau transformé est donc au plus une constante \(R_\theta\).

Pavons l’espace par ses cellules de Voronoï. Chaque cellule a le covolume du réseau et est contenue dans la boule de rayon \(R_\theta\) autour de son centre. L’écart entre le volume du corps compté et le volume des cellules de centres intérieurs est majoré par le volume du \(R_\theta\)-voisinage de sa frontière. Celui-ci est \(O_\theta(1+L^{d-1})\) uniformément par translation. En effet, si \(B\) contient la boule de rayon \(b>0\), le voisinage est compris, à translation près, dans la différence des homothétiques \((L+R_\theta/b)B\) et \((L-R_\theta/b)B\) pour \(L>R_\theta/b\), aux bords près. Les petits \(L\) donnent directement \(O_\theta(1)\). La division par le covolume prouve (3). Skriganov obtient des erreurs logarithmiques pour les parallélépipèdes alignés et les réseaux admissibles pour le produit des coordonnées réelles. La preuve de (3) utilise le corps convexe \(B\) et conserve les modules complexes par paires. [Skriganov, *Constructions of uniform distributions in terms of geometry of numbers*](https://www.mathnet.ru/eng/aa459)

**Écarts et premier multiplicateur.** Pour deux éléments distincts, leur différence \(v\in O^\vee\setminus\{0\}\) a \(v^\star\in 2\rho W\). Le minorant de norme et la bornitude de \(W\) imposent \(|v|\gg_\theta\rho^{-(d-1)}\). Réciproquement, (3) donne au moins deux points dans tout intervalle de longueur \(C_\theta\rho^{-(d-1)}\) pour \(C_\theta\) assez grand. Le groupe ambiant est un réseau et (2) est discret sur la droite physique, donc les éléments de \(A_\theta(\rho)\) s’ordonnent dans les deux sens. Le zéro appartient à l’ensemble et le premier élément positif réalise \(H_\theta(\rho)\). En particulier
\[
 H_\theta(\rho)\asymp_\theta\rho^{-(d-1)},\qquad
 v-u\asymp_\theta\rho^{-(d-1)}
 \quad\text{pour tous éléments consécutifs }u<v .
\]
Fan et Schmeling ont déjà obtenu une densité relative via les entiers algébriques dont tous les autres conjugués sont petits. Pour une fenêtre d’intervalles et de disques dans l’espace des autres plongements, le théorème 1 de Bertin et Zaïmi et la formule (4) de sa preuve donnent un rayon de couverture \(O_K(\rho^{-(d-1)})\) pour les entiers du corps. La formule (3) applique la géométrie des nombres à la fenêtre précise des traces et à l’ordre dual de (1). [Zaïmi, discussion de Fan–Schmeling](https://publi.math.unideb.hu/paper/1669/download/10_5486_PMD_2012_5098.pdf#page=3) · [Bertin–Zaïmi, théorème 1 et formule (4)](https://arxiv.org/pdf/2503.21028#page=5)

## Un minimum exact et une limite des tests finis

Pour \(\varphi=(1+\sqrt5)/2\) et \(0<\rho<1/3\), on obtient explicitement
\[
 H_\varphi(\rho)=\frac{\varphi^m}{\sqrt5},\qquad
 m=\left\lceil\frac{\log(1/(\sqrt5\,\rho))}{\log\varphi}\right\rceil .
\]
En effet \(O^\vee=O/\sqrt5\), et (2) demande exactement \(|u'|\le\rho\) au plongement conjugué. Le multiplicateur indiqué convient. Tout multiplicateur positif plus petit aurait \(0<|N(\sqrt5\,u)|<\varphi^m\sqrt5\,\rho<\varphi<2\), donc \(\sqrt5\,u\) serait une unité. Les unités positives de \(O\) sont les puissances de \(\varphi\). Pour le voir, ramener une unité positive par multiplication par une puissance de \(\varphi\) dans \([1,\varphi)\). Si elle y vaut \(v\), sa trace entière vaut \(v+1/v\in[2,\sqrt5)\) ou \(v-1/v\in[0,1)\). Dans les deux cas, \(v=1\). Ainsi toute unité qui donnerait un multiplicateur plus petit aurait un exposant \(<m\) et violerait la contrainte conjuguée.

**En base de Pisot**, le corps \(W\) de (2) est un polytope. Les \(d-1\) premières formes de trace bornent les coordonnées internes par Vandermonde, puis toutes les formes suivantes tendent vers zéro uniformément sur cet ensemble borné. Les formes jusqu'à un rang \(N_\theta\) suffisent donc à définir \(W\). Cela permet un test fini pour les **écarts aux traces** d'un élément de \(O^\vee\). Pour les seules distances aux entiers, un test fini peut accepter à tort un tout petit \(u>0\). En degré \(d\ge2\), \(O^\vee\) contient des éléments positifs arbitrairement petits, et si \(0<u<\rho\theta^{-N}\), tous les rangs jusqu'à \(N\) passent. Pour \((1+\theta)\rho<1\), le premier terme qui dépasse \(\rho\) est dans \(]\rho,1-\rho[\).

**En base de Salem**, \(W\) a pour section sur le plan d'une paire de conjugués unitaires un disque de rayon \(1/2\). En effet, si \(\alpha\) est l'un de ces conjugués, son argument divisé par \(\pi\) est irrationnel, car une racine de l'unité ne pourrait avoir \(\theta>1\) pour conjugué. La rotation dense donne \(\sup_{j\ge0}|2\Re(z\alpha^j)|=2|z|\). Une section plane bornée d'un polytope est polygonale. Aucune liste finie de formes de trace ne définit donc \(W\).

Cette obstruction se réalise sur de véritables multiplicateurs, avec un défaut mesurable. Soient \(N\ge1,\ L=N+1,\ 0<\rho\le1/8\) et \(X\in\mathbb R\). Il existe \(u\in O^\vee\) tel que
\[
 |u-X|\ll_\theta (L^2/\rho)^{d-1},\qquad
 \max_{0\le j\le N}\|u\theta^j\|_{\mathbb Z}\le\rho,\qquad
 \limsup_{j\to\infty}\|u\theta^j\|_{\mathbb Z}
       \ge \rho(1+1/(16L^2)). \tag{5}
\]
De plus, les traces sont les plus proches entiers à **chaque** rang de cet exemple. Pour le construire, les \(L\) directions \(-j\arg\alpha\bmod\pi\), \(0\le j\le N\), laissent un arc vide de longueur au moins \(\pi/L\). Prendre sur le plan choisi un \(z\) dont la direction est le milieu de cet arc et tel que \(2|z|=\rho(1+1/(8L^2))\). Mettre les autres coordonnées à zéro. Aux rangs testés, la forme de trace a module au plus \(2|z|\cos(\pi/(2L))\le\rho(1-3/(8L^2))\), par \(1-\cos t\ge 2t^2/\pi^2\) pour \(|t|\le\pi/2\). Sur des rangs arbitrairement tardifs, son module approche \(2|z|\).

Les formes de trace ont une norme uniformément bornée par \(D_\theta\ge1\) puisque \(|\alpha_i|\le1\) aux places secondaires. Une perturbation interne de rayon \(\rho/(64D_\theta L^2)\) modifie chaque écart d'au plus \(\rho/(64L^2)\). Le rayon de recouvrement uniforme utilisé dans (3), appliqué à la dilatation de facteurs \(t^{d-1}\) et \(t^{-1}\) aux places principale et secondaires, donne un point de \(\Lambda\) dans cette boule interne et à distance physique \(O_\theta((L^2/\rho)^{d-1})\) de \(X\), en prenant \(t\) proportionnel au rayon interne. Toutes ses erreurs de trace restent de module \(<1/2\), et les marges donnent (5).

Un premier défaut \(>\rho\) est même garanti avant \(N+O_\theta(\exp(C_\theta L))\). Pour \(\omega=\arg(\alpha)/\pi\), choisir le premier dénominateur de réduite \(q\ge40\pi L\). À une translation près, ses \(q\) points d'orbite sont à distance \(\le1/q\) d'une permutation de la grille de pas \(1/q\). On atteint donc la direction maximale à distance angulaire \(<1/(8L)\) entre \(N+1\) et \(N+q\), ce qui donne \(>\rho\) même après la perturbation. Si \(q_0\) précède \(q\) et \(m\) est le numérateur correspondant, la norme de \(\theta^{q_0}-(-1)^m\) est un entier non nul. Aux deux places \(\alpha,\bar\alpha\), le produit des modules vaut \(|\alpha^{q_0}-(-1)^m|^2\), et le produit restant est \(\le 2^{d-2}\theta^{q_0}\). La borne \(|\alpha^{q_0}-(-1)^m|\le\pi|q_0\omega-m|<\pi/q\) livre donc \(q\ll_\theta\theta^{q_0/2}\).

## Base transcendante et question ouverte

La fin de cette note donne un majorant de comptage à une seule tolérance qui vaut pour **toute base réelle** hors des deux classes de Pisot et de Salem. Il utilise un théorème de combinatoire additive appliqué aux suites entières d'arrondis.

Pour \(\theta>1\) hors de Pisot et de Salem et \(0<\rho\) assez petit, la contraposée d’un théorème publié donne
\[
 \liminf_{\rho\downarrow0}\rho^2\log H_\theta(\rho)
       \ \ge\ \frac{1}{2e(1+\theta)^4} . \tag{4}
\]
On convient que \(\log(+\infty)=+\infty\). En effet, le corollaire 5.1 de Decomps-Guilloux et Grandet-Hugot avec \(\sigma=1\) s’applique si \(t>1\) et si, pour un \(A<[2e(1+\theta)^4(2+\sqrt{\log t})^2]^{-1}\), toute somme de \(n\) carrés consécutifs est strictement inférieure à \(An\). Si \(t\in A_\theta(\rho)\), on peut prendre n’importe quel \(A>\rho^2\) dans cette condition de somme. Hors des deux classes, il vient donc
\[
 \rho\ \ge\ \frac{1}{\sqrt{2e}\,(1+\theta)^2(2+\sqrt{\log t})}.
\]
Un témoin \(\lambda\) avec \(0<|\lambda|\le1\) fournirait, par décalage, un témoin \(t=|\lambda|\theta^j\in(1,\theta]\). L’inégalité précédente l’exclut pour \(\rho\) assez petit. On peut alors l’inverser directement avec \(t=|\lambda|>1\) et prendre l’infimum. Deux multiplicateurs distincts ont une différence dans \(A_\theta(2\rho)\setminus\{0\}\), donc sont également séparés d’au moins \(H_\theta(2\rho)\). La note sur le spectre applique le même corollaire avec \(0<\sigma<1\) pour minorer les moments des queues. [Decomps-Guilloux–Grandet-Hugot, corollaire 5.1, p. 166](https://matwbn.icm.edu.pl/ksiazki/aa/aa50/aa5026.pdf#page=13) · [Spectre des restes](Spectre-des-restes.md#une-minoration-des-queues-à-chaque-rang)

Si \(\theta\) est transcendante et \(0<2\rho(1+\theta)<1\), la densité supérieure uniforme de \(A_\theta(\rho)\) est nulle :
\[
 \lim_{T\to\infty}\ \sup_{u\in\mathbb R} \frac{\#(A_\theta(\rho)\cap[u,u+T])}{T}=0 .
\]
En effet chaque multiplicateur est à distance au plus \(\rho\) de son premier arrondi \(m\). Deux témoins ayant le même \(m\) diffèrent d’au plus \(2\rho\theta^{-L}\) à toute profondeur \(L\), donc coïncident. Les \(m\) possibles appartiennent pour chaque \(L\) à l’ensemble \(A_L\) de la note liée, dont la densité uniforme est \((2\rho)^L\sum_{j=0}^L\theta^j\). Ce majorant tend vers zéro. Avec (3), cela caractérise les bases de Pisot ou de Salem par une densité supérieure uniforme strictement positive pour une suite de tolérances tendant vers zéro. [Densité des premiers arrondis](Distribution-des-multiplicateurs-sur-une-base-fixee.md#densité-et-largeur-de-lintervalle-de-multiplicateurs)

Une orbite transcendante vérifiant \(\|\lambda\theta^n\|_{\mathbb Z}\to0\), \(\lambda\ne0\), fournirait \(H_\theta(\rho)<\infty\) pour **tout** \(\rho>0\), par décalages d’un même \(\lambda\). Admettre un multiplicateur différent à chaque tolérance est une condition plus faible. L’espacement exponentiel et la densité nulle laissent ouverte la possibilité qu’une base transcendante remplisse cette condition. Le problème II historique de Pisot et Salem demandait un théorème commun aux conditions quadratique et uniforme alors connues. Pour une base de Salem, (3) fournit des multiplicateurs à toute tolérance et le théorème de Pisot–Vijayaraghavan exclut que les distances tendent vers zéro pour un multiplicateur non nul. En particulier les séries de sinus à \(y=\pi\lambda\ne0\), pour l’un ou l’autre signe de la base de Salem, ont un terme général qui ne tend pas vers zéro. Sur une base transcendante candidate, la convergence de la série signée exigerait en plus la convergence de ses sommes partielles. [Pisot–Salem, problème II](https://www.numdam.org/item/CM_1964__16__164_0/) · [Zaïmi, théorèmes A et B](https://publi.math.unideb.hu/paper/1669/download/10_5486_PMD_2012_5098.pdf#page=2)

## Sommes de dilatés et comptage à une seule tolérance

Soit \(\theta>1\) réelle hors des classes de Pisot et de Salem. Il existe une constante **absolue** \(c>0\) telle que, pour \(0<\rho<1/4\) et toute partie finie non vide \(B\subset A_\theta(\rho)\),
\[
 |B+\theta B|\ \ge\ |B|\exp\!\big(c\sqrt{\log |B|}\big).                    \tag{5}
\]
Pour \(\theta\) transcendante, c'est directement le théorème de Conlon et Lim, valable pour toute partie finie de \(\mathbb R\). La déduction sur papier ci-dessous donne (5) également pour une base **algébrique** hors Pisot et Salem, sous l'hypothèse de piégeage sur tous les rangs. Cette extension exige cette hypothèse sur \(B\) car, pour une base algébrique, des pavés de coordonnées dans \(\mathbb Q(\theta)\) ont un quotient \(|B+\theta B|/|B|\) borné. [Conlon et Lim, *Sums of transcendental dilates*, théorème 1.1](https://doi.org/10.1112/blms.12870)

**Lemme sur une récurrence entière.** Si une suite entière \(b_n=t\theta^n+O(1)\), \(t\ne0\), a une génératrice rationnelle sur \(\mathbb Q\), alors \(\theta\) est de Pisot ou de Salem. En effet, sur une queue, ses états de longueur \(d\) sont envoyés sur l'état suivant par une matrice compagnon rationnelle de sa récurrence d'ordre \(d\). Le sous-groupe de \(\mathbb Z^d\) engendré par ces états est libre de rang fini et stable par le compagnon. Son espace réel contient le vecteur \((1,\theta,\ldots,\theta^{d-1})\), par passage à la limite des états divisés par \(t\theta^n\). Ce vecteur est propre de valeur propre \(\theta\) par la même limite. La matrice sur le groupe libre étant entière, \(\theta\) est entier algébrique. La génératrice a un seul pôle dans le disque unité, situé en \(1/\theta\), car l'erreur est bornée. Ses coefficients rationnels imposent que tout autre conjugué de \(\theta\) ait module \(\le1\). Si l'un a module \(1\), l'irréductibilité et la conjugaison complexe rendent le polynôme minimal réciproque, ce qui donne Salem.

**Application aux arrondis.** Écrivons \(f_t(z)=\sum_{n\ge0}a_n(t)z^n\) pour les arrondis de \(t\theta^n\), avec une même convention en cas d'ex æquo. Dans l'espace vectoriel \(V=\mathbb Q((z))/\mathbb Q(z)\) sur le corps \(\mathbb Q(z)\), l'application \(t\mapsto[f_t]\) est injective. Une égalité entre deux classes fournirait une génératrice rationnelle pour la suite entière \((s-t)\theta^n+O(1)\), en contradiction avec le lemme si \(s\ne t\). On a \([f_{\theta t}]=z^{-1}[f_t]\). En outre, pour \(s,t\in B\),
\[
 a_n(s+\theta t)=a_n(s)+a_{n+1}(t)\quad(n\ge0),
\]
car l'entier de droite est à distance \(\le2\rho<1/2\) du nombre à arrondir. Ainsi, en posant \(F=\{[f_t]:t\in B\}\), on a \(|B+\theta B|=|F+z^{-1}F|\). Choisissons un réel transcendant \(\tau\). L'identification \(\mathbb Q(z)\simeq\mathbb Q(\tau)\) qui envoie \(z^{-1}\) sur \(\tau\) permet de plonger l'espace de dimension finie engendré par \(F\) dans \(\mathbb R\), en envoyant une base sur une famille libre sur le corps dénombrable \(\mathbb Q(\tau)\). Le théorème de Conlon et Lim sur l'image de \(F\) prouve (5).

**Comptage uniforme.** Notons \(N_\theta(T,\rho)=\sup_u\#(A_\theta(\rho)\cap[u,u+T])\). Pour tout entier \(k\ge1\) tel que \(2^{k+1}\rho(1+\theta)<1\), on obtient
\[
 N_\theta(T,\rho)\exp\!\big(ck\sqrt{\log N_\theta(T,\rho)}\big)
 \ \le\ 1+\frac{(1+\theta)^k T}{1-2^{k+1}\rho}.                           \tag{6}
\]
En effet, itérons \(B_{i+1}=B_i+\theta B_i\) depuis les points d'un intervalle de longueur \(T\). On a \(B_i\subset A_\theta(2^i\rho)\) dans un intervalle de longueur \((1+\theta)^iT\). En appliquant (5) \(k\) fois, on gagne au moins le facteur affiché. Au dernier rang, deux points distincts de \(A_\theta(2^k\rho)\) sont distants d'au moins \(1-2^{k+1}\rho\). Pour voir cet espacement, si leurs premiers arrondis étaient égaux, l'écart de leurs arrondis suivants, entier et de module au plus \(2^{k+1}\rho(1+\theta)<1\), serait nul à chaque pas par récurrence. La différence des points multipliée par \(\theta^n\) resterait bornée, d'où l'égalité des deux points. [Unicité pour le premier arrondi](Pisot.lean#L2460) · [Espacement vérifié dans Lean](Pisot.lean#L2477)

En particulier \(N_\theta(T,\rho)\ll_{\theta,\rho,k} T\exp(-c' k\sqrt{\log T})\) pour \(T\ge2\), avec \(c'>0\) absolu, en distinguant \(N_\theta(T,\rho)\le\sqrt T\) et le cas contraire. À une seule tolérance \(4\rho(1+\theta)<1\), une suite \(T\to\infty\) avec \(N_\theta(T,\rho)\ge T\exp(-o(\sqrt{\log T}))\) impose donc Pisot ou Salem. Réciproquement, (3) donne un comptage d'ordre \(T\) pour ces deux classes, en prenant au besoin une tolérance plus petite à l'intérieur de \(A_\theta(\rho)\). Le théorème de Meyer sur les ensembles relativement denses dont l'ensemble des différences est uniformément discret donne aussi une caractérisation par une dilatation qui préserve un tel ensemble. [Berthé et Yassawi, théorème 2.2](https://arxiv.org/html/2404.04116)

**Portée pour l'orbite entière.** Si les distances tendent vers zéro uniformément pour \(t\) dans une partie \(U\subset\mathbb R\), alors, pour toute petite tolérance, il existe un même \(M\) avec \(\theta^M U\subset A_\theta(\rho)\). Pour une base hors Pisot et Salem, (6) entraîne donc, pour **chaque** constante \(C>0\),
\[
 \sup_u\#(U\cap[u,u+T])\ \ll_{\theta,U,C}\ T\exp(-C\sqrt{\log T}).
\]
On choisit d'abord \(k\), puis \(\rho\) et \(M\) indépendamment de \(T\). Ceci complète la minoration par toutes les puissances de \(\log T\) déduite d'une seule orbite non nulle pour un profil commun bien choisi. [Minoration pour un profil de queue commun](Profil-commun-des-multiplicateurs.md)

La puissance \(1/2\) dans (5) a une limite précise pour notre démarche. Si une orbite transcendante entière existe, fixons son multiplicateur \(\lambda\ne0\). Pour chaque \(d\) et \(m\), les éléments de \(B=\lambda\{\sum_{i<d}b_i\theta^i:0\le b_i\le m,\ b_i\in\mathbb Z\}\) ont des restes tendant vers zéro. Une même dilatation \(\theta^N\) les place donc tous dans \(A_\theta(\rho)\) sans changer les cardinalités. Par transcendance,
\[
 |B|=(m+1)^d,\qquad
 \frac{|B+\theta B|}{|B|}
 =(m+1)\left(\frac{2m+1}{m+1}\right)^{d-1}.
\]
Pour \(m=2^d\), ce quotient est \(\exp(O(\sqrt{\log|B|}))\). Ainsi, interdire de tels pavés à **toute hauteur** dans les multiplicateurs piégés suffirait pour exclure l'orbite. L'ordre de croissance de (5) reste compatible avec eux. En base transcendante, le même exemple après dilatation fonctionne dès que des multiplicateurs non nuls existent à toute tolérance, même s'ils peuvent varier avec la tolérance (prendre \(t\in A_\theta(\rho/(dm))\) comme facteur du pavé).

## Annexe. Ensembles de Meyer et PGCD des arrondis

Soit \(0<4\rho(1+\theta)<1\). Si \(A_\theta(\rho)\) est relativement dense dans \(\mathbb R\), alors \(\theta\) est de Pisot ou de Salem. En effet, pour \(\delta(1+\theta)<1\), aucun \(t\in A_\theta(\delta)\) ne vérifie \(0<|t|<1-\delta\). Si \(|t|\le\delta\), le premier terme \(|t|\theta^n\) qui dépasse \(\delta\) est au plus \(\theta\delta<1-\delta\), ce qui est impossible. Si \(\delta<|t|<1-\delta\), le rang zéro suffit. Or, en posant \(A=A_\theta(\rho)\), on a \((A-A)-(A-A)\subset A_\theta(4\rho)\). Ainsi \(A-A\) est uniformément discret et le critère de Lagarias fait de \(A\) un ensemble de Meyer. L'inclusion \(\theta A\subset A\) permet alors d'appliquer le théorème 6 de Meyer. [Lagarias, théorème 1.1](https://doi.org/10.1007/BF02102593) · [Meyer, théorèmes 5 et 6](https://doi.org/10.1007/978-3-662-03130-8_1)

Réciproquement, pour les bases de Pisot ou de Salem, \(A_\theta(\rho)\) est relativement dense pour toute \(\rho>0\). Fan et Schmeling le montrent pour Salem au corollaire 1.5. Le même argument par la trace couvre le rang zéro et donne, en base de Pisot, une majoration géométrique uniforme sur un ensemble relativement dense. Pour \(\rho<1/\|P\|_1\), l'inclusion (1) et les \(d\) décalages \(\lambda,\theta\lambda,\ldots,\theta^{d-1}\lambda\) d'un témoin non nul donnent exactement le rang \(d=[\mathbb Q(\theta):\mathbb Q]\) sur \(\mathbb Q\). Pour une base transcendante, un seul témoin non nul donne une famille libre \((\lambda\theta^j)_{j\ge0}\) dans le même \(A_\theta(\rho)\). [Fan–Schmeling, corollaire 1.5 et remarque p. 472](https://www.lamfa.u-picardie.fr/fan/papers/FSalgebra.pdf#page=2)

**Témoin à PGCD exactement \(2\) ou \(3\).** Boyd construit des \(\theta>3\) transcendantes arbitrairement grandes avec un \(\lambda>0\) proche de \(2\) tel que \(\lambda\in A_\theta(\eta)\), où \(\eta=1/((\theta-1)(\theta-3))\). Le texte original n'a pas été accessible lors de cette vérification. La borne, valable dès le rang zéro, est reproduite dans le théorème 1.8 de Schleischitz. [Boyd, 1969, p. 424–427](https://doi.org/10.1090/S0002-9939-1969-0248094-3) · [Schleischitz, théorème 1.8](https://arxiv.org/pdf/1501.07176#page=2)

Soient \(a_j\) les vrais arrondis de \(\lambda\theta^j\) et \(g_j=\gcd(a_j,a_{j+1},\ldots)\). Pour \(m\in\{2,3\}\), posons \(t_{j,m}=m\lambda\theta^j/g_j\). Dès que \(3\eta<1/2\), les vrais arrondis de \(t_{j,m}\theta^n\) sont \(ma_{j+n}/g_j\), car l'erreur est au plus \(m\eta/g_j<1/2\). Leur PGCD vaut exactement \(m\). Pour chaque \(m\), les \(t_{j,m}\) sont rationnellement indépendants, puisque chacun est un multiple rationnel non nul de \(\lambda\theta^j\) et que \(\theta\) est transcendante.

Pour tout entier \(h\ge1\) prescrit, on peut prendre \(\theta\) assez grande pour que \(4h(3\eta)(1+\theta)<1\). La différence de deux éléments de \(hA_\theta(3\eta)-hA_\theta(3\eta)\) appartient à \(A_\theta(4h(3\eta))\), dont zéro est isolé par l'argument précédent. L'ensemble de sommes et différences est donc uniformément discret, alors que les familles de PGCD \(2\) et \(3\) ont chacune rang infini. On peut aussi extraire de chaque famille un sous-ensemble dont tous les ordres additifs sont uniformément discrets. Les \(t_{j,m}\) sont positifs, distincts et contenus dans l'ensemble uniformément discret \(A_\theta(3\eta)\), donc non bornés. Choisissons une sous-suite \((x_i)\) telle que \(x_{i+1}/x_i\to\infty\). Pour chaque ordre fixé, le plus grand indice dont le coefficient entier est non nul domine la somme des autres dès qu'il est assez grand. Les indices restants ne donnent qu'un nombre fini de différences.

Ces déductions sur papier portent sur le PGCD des vrais arrondis. Le critère de rang du projet concerne des suites qui suivent en plus la règle d'arrondi de Boyd dès leur paire initiale et dont cette paire ne possède aucun prédécesseur entier positif admissible. Ces deux conditions supplémentaires restent à établir pour appliquer le témoin à ce critère. [Critère pour les germes primitifs de petit PGCD](Contenus-exacts-des-germes-de-Boyd.md#une-infinité-de-multiplicateurs-pour-un-même-petit-pgcd)
