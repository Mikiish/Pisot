# Un dénominateur commun pour un bloc de puissances

Fixons \(\beta>1,\ \eta>0\). Pour \(L\ge2\), soit
\[
 Q_\beta(L)=\min\{q\in\mathbb N,\ q\ge1:\ 
       \max_{0\le j<L}\|q\beta^j\|_{\mathbb Z}\le e^{-\eta L}\}.
\]
La tolérance décroît en même temps que croît la dimension. Le principe des tiroirs, sur les \(L-1\) coordonnées \(j=1,\ldots,L-1\), donne
\[
                       Q_\beta(L)\le\lceil e^{\eta L}\rceil^{L-1}. \tag{1}
\]

**Résultats sur papier.**

1. Pour \(\beta\) algébrique, \(\log Q_\beta(L)=O_{\beta,\eta}(L)\). Pour \(\beta\) transcendante, \(\log Q_\beta(L)/L\to\infty\), et
   \[
                 0<\limsup_{L\to\infty}\frac{\log Q_\beta(L)}{L^2}\le\eta .
   \]
2. Plus généralement, pour \(B>1\), il existe \(\delta=\delta(B,\eta)>0\) tel que pour chaque \(\beta\in(1,B]\) transcendante, on trouve des longueurs \(L\) arbitrairement grandes auxquelles
   \[
        \forall t\in[1,e^{\delta L^2}],\qquad
        \max_{0\le j<L}\|t\beta^j\|_{\mathbb Z}>e^{-\eta L}. \tag{2}
   \]
   La longueur est commune à **toutes les amplitudes réelles** de l'intervalle. Elle peut dépendre de la base. Un même exemple explicite de Liouville réalise les deux extrêmes \(0\) et \(\eta\) comme limites inférieure et supérieure de \(L^{-2}\log Q_\beta(L)\).

La preuve s'inscrit dans la méthode de Gel'fond sur les petites valeurs de polynômes à des tailles successives. La forme classique de son critère utilise des polynômes de degré au plus \(n\), de hauteur au plus \(e^n\) et de valeur au plus \(e^{-6n^2}\) pour chaque entier \(n\) assez grand. Ci-dessous, on démontre directement par le résultant la version relative nécessaire lorsque \(t\) peut valoir \(1\) aussi bien que \(e^{\delta L^2}\). [Waldschmidt, théorème 11, p. 13](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/miwLangMemorialVolume.pdf#page=13)

## Extraire un polynôme d'un seul bloc

Notons \(\mathcal M(P)\) la mesure de Mahler et \(T(P)=\deg P+\log\mathcal M(P)\) pour \(P\in\mathbb Z[X]\setminus\{0\}\). Sur les polynômes non constants, \(T\ge1\). La quantité \(T\) est additive sur les produits et \(\|P\|_1\le 2^{\deg P}\mathcal M(P)\).

Supposons \(t\ge1\), \(A=\log t\), et choisissons des entiers \(a_i\) tels que \(|a_i-t\beta^i|\le e^{-\eta L}\) pour \(0\le i<L\). Pour \(L\) assez grand et \(0\le A\le\delta_0 L^2\), il existe un polynôme entier primitif non constant \(P\) tel que
\[
       T(P)\le C(1+A/L),\qquad
       |P(\beta)|\le \exp\bigl(-A-\eta L+C(1+A/L)\bigr). \tag{3}
\]
Les constantes \(C,\delta_0>0\) et le premier \(L\) peuvent dépendre de \(B,\eta\) seulement.

**Rang entier.** Prenons \(d=2+\lceil D(1+A/L)\rceil\), où \(D\) est assez grand en fonction de \(B,\eta\), et \(m=\lfloor L/2\rfloor\). Pour \(\delta_0\) assez petit et \(L\) assez grand, \(d<L/8\). Formons la matrice rectangulaire \((a_{i+j})_{0\le i<m,\ 0\le j\le d}\). Chaque mineur d'ordre \(d+1\) est entier. La matrice géométrique est de rang un et ses coefficients sont de module au plus \(e^A B^L\). La perturbation est majorée par \(e^{-\eta L}\) par coefficient. En développant le déterminant suivant les colonnes, puis par Hadamard, le logarithme du module d'un mineur non nul serait au plus
\[
                  A+L\log B-d\eta L+O(d\log(d+1)).
\]
Le choix de \(D\) rend ce nombre strictement négatif, car \(\log(d+1)=o(L)\) uniformément pour \(d<L/8\). Tous ces mineurs sont donc nuls.

**Hauteur de la récurrence.** Soit \(r\le d\) le premier indice tel que les colonnes \(0,\ldots,r\) soient dépendantes. On a \(r\ge1\), puisque \(a_0\ge1\). La dernière colonne est une combinaison rationnelle des précédentes, avec un polynôme primitif \(P=\sum_{i=0}^r p_iX^i\), \(p_r>0\). Soient \(C_P\) la matrice compagnon et \(v_i=(a_i,\ldots,a_{i+r-1})^{\mathsf T}\). Alors \(v_{i+1}=C_Pv_i\) pour \(0\le i<m\). Les \(v_i\), \(0\le i<m\), engendrent \(\mathbb Q^r\) par l'indépendance des premières colonnes. Comme ce sont des itérés d'une même matrice, les \(r\) premiers engendrent déjà cet espace. Ainsi \(H=(v_0,\ldots,v_{r-1})\) est entière et inversible.

Fixons \(h=\lfloor m/2\rfloor\). Chaque \(C_P^jH\) est entière pour \(0\le j\le h\), puisque ses colonnes sont des \(v_i\) de la plage de récurrence. Le déterminant de \((YI+C_P)^hH\) appartient à \(\mathbb Z[Y]\) et vaut \(\det H\,((-1)^rP(-Y)/p_r)^h\). La primitivité de \(P^h\) donne \(p_r^h\mid\det H\). Si \(\alpha_i\) sont les racines de \(P\), alors \(\det((C_P^h-zI)H)=\det H\prod_i(\alpha_i^h-z)\). Pour \(|z|=1\), le coefficient d'indices \(i,j\) de cette matrice est \(a_{i+j+h}-za_{i+j}\). C'est la somme d'un signal de rang un, de module par coefficient au plus \(2e^A B^L\), et d'une perturbation bornée par 2. Le même développement donne la borne \(e^{A+L\log B+O(r\log(r+1))}\) pour le module du déterminant. En prenant la moyenne géométrique sur le cercle et en utilisant la divisibilité, on obtient
\[
                 h\log\mathcal M(P)\le A+L\log B+O(r\log(r+1)).
\]
Comme \(h\asymp L\) et \(r\le d\), cela donne la première borne de (3). La relation exacte au rang zéro donne \(t|P(\beta)|\le\|P\|_1e^{-\eta L}\), d'où la seconde borne. Les deux arguments sur le déterminant s'appliquent aussi lorsque \(p_0=0\). [Argument de mesure de Mahler sur une plage de récurrence](Denominateurs-des-doubles.md#des-plages-de-hankel-nulles-à-une-base-algébrique)

## Comparer deux longueurs successives

Si une sous-suite de blocs a \(A=O(L)\), (3) donne des polynômes de degré et hauteur bornés dont la valeur en \(\beta\) tend vers zéro. Un polynôme fixe revient infiniment souvent et s'annule en \(\beta\). Pour une base transcendante, ceci prouve déjà \(\log Q_\beta(L)/L\to\infty\).

Supposons désormais \(\beta\) transcendante. Par (3), pour \(L\) assez grand, \(-\log|P(\beta)|\ge c_0(A+L)\ge cL T(P)\), avec \(c>0\) uniforme. L'additivité de \(T\) permet de choisir un facteur irréductible primitif \(F\) tel que
\[
            T(F)\le C(1+A/L),\qquad
            0<|F(\beta)|\le e^{-cL T(F)} . \tag{4}
\]
Pour deux polynômes entiers non constants \(F,G\) premiers entre eux, écrivons la matrice de Sylvester de \(F(X+\beta)\) et \(G(X+\beta)\), en ordonnant les colonnes par degré croissant. Son déterminant est, au signe près, le résultant entier de \(F,G\). La colonne constante contient au plus deux entrées non nulles, \(F(\beta)\) et \(G(\beta)\). Les normes des autres lignes se majorent à l'aide de \(\|F(X+\beta)\|_1\le [2(1+B)]^{\deg F}\mathcal M(F)\), et de même pour \(G\). Développement suivant la colonne constante et Hadamard donnent
\[
     1\le |\operatorname{Res}(F,G)|
        \le (|F(\beta)|+|G(\beta)|)\exp(C_B T(F)T(G)). \tag{5}
\]
Si (2) échouait à chaque grande longueur, on pourrait prendre \(A_L\le\delta L^2\) et choisir \(F_L\) par (4). Pour \(L,L+1\), les deux tailles sont au plus \(C(1+\delta(L+1))\). Prenons \(\delta\le\delta_0\) assez petit pour que le coût de (5) soit au plus \((c/2)L\min(T(F_L),T(F_{L+1}))\) pour tout \(L\) assez grand. Le membre de droite de (5) serait alors strictement inférieur à un. Les deux facteurs sont donc associés. En normalisant le signe, on obtient un même polynôme \(F\) sur toute la queue. L'inégalité (4) impose \(F(\beta)=0\), contradiction. Cela démontre (2), puis la minoration du limsup pour \(Q_\beta\).

**Cas algébrique.** Si \(\beta\) est algébrique de degré \(r\), prenons un entier \(a\ge1\) tel que \(\alpha=a\beta\) soit entier algébrique. Le développement de \(\alpha^j\) dans \(1,\alpha,\ldots,\alpha^{r-1}\) a des coefficients entiers de module au plus \(C^{j+1}\) pour une constante \(C\ge1\), par la matrice compagnon. Dirichlet dans la dimension fixe \(r-1\) fournit \(1\le u\le e^{O_{\beta,\eta}(L)}\) tel que \(\|u\alpha^i\|\le e^{-\eta L}/(r(aC)^{L+1})\) pour \(1\le i<r\). En dimension zéro, on prend \(u=1\). Alors \(q=a^Lu\) convient, car \(q\beta^j=a^{L-j}u\alpha^j\). Ainsi \(\beta\) est algébrique si et seulement si \(\log Q_\beta(L)=o(L^2)\), ou, de façon équivalente, si \(\log Q_\beta(L)=O(L)\) sur une sous-suite infinie.

## Quand les blocs exceptionnels existent à un multiplicateur fixe

Pour une base transcendante \(\beta>1\), posons
\[
 \tau_\beta=\limsup_{T(P)\to\infty}
   \frac{\log^+(1/|P(\beta)|)}{T(P)^2},
 \qquad  P\in\mathbb Z[X],\quad \deg P\ge1 .
\]
Ce quotient relève de la fonction d'ordre de Mahler. La taille \(T(P)\) est comparable à \(\deg P+\log H(P)\), ou à \(\deg P+\log\|P\|_1\). Nesterenko a démontré que la fonction d'ordre est comparable au carré du logarithme pour presque tout réel. Le critère ci-dessous porte sur les blocs de l'orbite. [Mahler, *On the order function of a transcendental number*](https://doi.org/10.4064/aa-18-1-63-76) · [Nesterenko, théorème 1](https://www.mathnet.ru/eng/mzm7361)

**Équivalence sur papier.** Pour chaque \(\eta>0\), les trois propriétés suivantes sont équivalentes.

- \(\tau_\beta=\infty\).
- \(\liminf_{L\to\infty} L^{-2}\log Q_\beta(L)=0\).
- Il existe **un même** \(\lambda>0\) et des blocs de départs \(n_i\to\infty\), de longueurs \(L_i\) telles que \(L_i/\sqrt{n_i}\to\infty\), vérifiant
  \[
                \max_{0\le j<L_i}\|\lambda\beta^{n_i+j}\|_{\mathbb Z}
                      <e^{-\eta L_i}. \tag{6}
  \]

Lorsque ces propriétés ont lieu, les multiplicateurs qui satisfont (6) pour chaque entier \(\eta\ge1\) et pour lesquels \(\limsup_n\|\lambda\beta^n\|_{\mathbb Z}=1/2\) forment un \(G_\delta\) dense de \((0,\infty)\). Pour ces mêmes multiplicateurs, les sommes partielles de sinus varient de moins de \(\pi L_i e^{-\eta L_i}\) à l'intérieur des blocs, alors que le terme général a une limite supérieure en module égale à 1.

**Du bloc au polynôme.** Si \(t_i\ge1\), \(\log t_i=o(L_i^2)\) et les \(L_i\) puissances ont leurs restes au plus \(e^{-\eta L_i}\), (3) donne \(T(P_i)\le C(1+\log t_i/L_i)\) et \(-\log|P_i(\beta)|\gg L_i+\log t_i\). Ces tailles tendent vers l'infini par transcendance. Le rapport \(-\log|P_i(\beta)|/T(P_i)^2\) est donc minoré par une constante fois \(L_i^2/(L_i+\log t_i)\to\infty\). Cela s'applique à \(t_i=Q_\beta(L_i)\) comme à \(t_i=\lambda\beta^{n_i}\) dans (6).

**Du polynôme au dénominateur entier.** Supposons \(\tau_\beta=\infty\). Prenons \(P\) de degré \(d\), de taille \(T\to\infty\), avec \(-\log|P(\beta)|\ge\kappa T^2\), \(\kappa\to\infty\). Fixons \(L=\lfloor\sqrt{\kappa}\,T\rfloor\), donc \(d<L\). Pour chaque entier \(h\) entre zéro et \(H=\lceil e^{C_0 LT}\rceil\), arrondissons les coordonnées de \(h(1,\beta,\ldots,\beta^{L-1})\) en un vecteur entier \(v(h)\), de reste \(r(h)\) dans le cube de rayon \(1/2\) pour la norme du maximum. L'application \(P(S):\mathbb R^L\to\mathbb R^{L-d}\) désigne le filtre restreint aux fenêtres entières du bloc. Le mot entier \(P(S)v(h)\) a au plus \((4+\|P\|_1)^L\) valeurs possibles. En effet, au rang \(j\), sa différence d'avec \(-[P(S)r(h)]_j\) est \(h\beta^j P(\beta)\), de module au plus un pour \(\kappa\) assez grand et tout \(h\le H\), quel que soit \(C_0\) fixé.

À mot entier fixé, les vecteurs \(P(S)r(h)\) appartiennent à une même droite affine, dirigée par \((1,\beta,\ldots,\beta^{L-d-1})\). Le noyau a dimension \(d\) par le coefficient dominant non nul de \(P\). Les \(r(h)\) correspondants sont donc dans un sous-espace affine de dimension au plus \(d+1\), et à distance mutuelle au plus un. Dans la norme induite par celle du maximum, le nombre de points séparés de plus de \(\epsilon=e^{-\eta L}\) est au plus \((1+2/\epsilon)^{d+1}\). Cela suit en comparant les volumes des boules de rayon \(\epsilon/2\) centrées aux points avec une boule de rayon \(1+\epsilon/2\) dans cet espace. Le logarithme du produit des deux bornes de comptage est \(O_\eta(LT)\). Choisissons \(C_0\) plus grand que la constante de ce majorant. Deux indices distincts ont le même mot et des restes à distance au plus \(\epsilon\). Leur différence en module est un entier admissible pour \(Q_\beta(L)\). Ainsi \(\log Q_\beta(L)/L^2=O_\eta(T/L)\to0\).

**Comparaison quantitative.** Pour \(1<\beta\le B\) transcendante, les mêmes preuves donnent, avec \(1/(1+\infty)=0\),
\[
        \liminf_{L\to\infty}\frac{\log Q_\beta(L)}{L^2}
                          \asymp_{B,\eta}\frac{1}{1+\tau_\beta}.
\]
Pour le minorant, si le liminf est inférieur à \(\delta_0\), appliquer (3) le long d'une sous-suite le réalisant. Les tailles des polynômes extraits tendent vers l'infini et le quotient définissant \(\tau_\beta\) est au moins \(cL^2/(L+\log Q_\beta(L))\). Si le liminf est au moins \(\delta_0\), le minorant est immédiat. Pour le majorant, prenons un \(\kappa<\tau_\beta\) suffisamment grand et une infinité de \(P\) avec \(-\log|P(\beta)|\ge\kappa T^2\). Dans l'argument de volume, prendre cette fois \(L=\lfloor\kappa T/D\rfloor\) avec \(D>2(C_0+\log B+1)\) et \(\kappa>2D\). L'inégalité \(H B^L|P(\beta)|\le1\) subsiste pour \(T\) grand et \(\log Q_\beta(L)/L^2\le C_0 D/\kappa+o(1)\). Faire croître \(\kappa\) jusqu'à \(\tau_\beta\) et utiliser (1) lorsque \(\tau_\beta\le 2D+1\).

**Fixer le multiplicateur.** La construction de dénominateurs vaut en particulier à précision \(e^{-2\eta L_i}\). Écrivons \(q_i\) pour les dénominateurs correspondants, avec \(\log q_i=o(L_i^2)\). Dans un intervalle ouvert borné \(J\subset(0,\infty)\), fixons \(u\in J\). Posons \(n_i=\lceil\log_\beta(q_iL_i/u)\rceil\). Le pas \(q_i\beta^{-n_i}\) est entre \(u/(\beta L_i)\) et \(u/L_i\). Un entier positif \(h_i=O_{J,\beta}(L_i)\) place \(\lambda_i=h_i q_i\beta^{-n_i}\) dans \(J\). Au centre \(\lambda_i\), les erreurs sur le bloc sont au plus \(h_i e^{-2\eta L_i}<e^{-\eta L_i}\), et l'inégalité persiste dans un voisinage. On a \(n_i\to\infty,\ n_i=o(L_i^2)\). Pour chaque \(m\), l'union des conditions ouvertes (6) à \(n\ge m,\ L>m\sqrt n\) est donc dense. Les ouverts imposant, à un rang \(n\ge m\), une distance à l'entier supérieure à \(1/2-1/m\) sont également denses, car les centres \((k+1/2)\beta^{-n}\) remplissent toute portion ouverte pour \(n\) grand. Le théorème de Baire, y compris pour l'intersection sur les \(\eta\) entiers, donne l'assertion.

Pour la base de Liouville calculable ci-dessous, on peut de plus choisir un \(\lambda\) calculable. Dans un intervalle rationnel compact d'intérieur non vide contenu dans \((0,\infty)\), construire des intervalles dyadiques fermés emboîtés de longueurs au plus \(2^{-m}\). À l'étape \(m\), rechercher à l'intérieur de l'intervalle précédent un intervalle entier satisfaisant strictement les deux conditions ouvertes, avec \(\eta=m,\ n\ge m,\ L>m\sqrt n\) pour le bloc et un rang éventuellement différent pour la distance \(>1/2-1/m\). Énumérer en parallèle les intervalles, les témoins et les précisions rationnelles. Les puissances de \(\beta\) sont calculables, donc un intervalle dont l'image reste strictement à l'intérieur des bornes peut être certifié par encadrement rationnel. La densité et l'ouverture assurent que chaque recherche termine. L'unique réel des intervalles vérifie (6) et les excursions prescrites.

Pour \(\beta\) fixé, l'ensemble des \(\lambda\) satisfaisant (6) est de mesure de Lebesgue nulle. En effet, sur tout intervalle compact de \(\lambda>0\), la seule condition \(\|\lambda\beta^{n+L-1}\|<e^{-\eta L}\) porte sur un ensemble de mesure \(O(e^{-\eta L})\), uniformément en \(n,L\), par découpage en périodes. Il y a au plus \(L^2+1\) départs \(n\le L^2\). La somme en \(L\) est finie et le premier lemme de Borel–Cantelli s'applique.

La condition \(\tau_\beta=\infty\) se conserve aussi entre deux bases transcendantes algébriquement dépendantes. Soit \(H(\beta,\gamma)=0\) avec \(H(X,Y)\in\mathbb Z[X,Y]\) irréductible dépendant des deux variables. Pour un témoin \(P\) de petite valeur en \(\gamma\), prendre \(R(X)=\operatorname{Res}_Y(H(X,Y),P(Y))\). C'est un polynôme entier non nul par irréductibilité et le fait que \(H\) dépend de \(X\). On a \(\deg R\le(\deg_X H)\deg P\) et \(T(R)\ll_H T(P)\) si \(R\) est non constant. En effet, sur \(|X|=1\), dans le déterminant de Sylvester, \(\deg P\) lignes ont une norme bornée en fonction de \(H\), et \(\deg_Y H\) lignes ont norme au plus \(\|P\|_1\). La borne sur le cercle majore aussi la mesure de Mahler. En \(X=\beta\), la formule du résultant en fonction des racines de \(H(\beta,Y)\) donne \(|R(\beta)|\le e^{O_{H,\beta}(T(P))}|P(\gamma)|\), car l'une de ces racines vaut \(\gamma\) et le coefficient dominant reste non nul. Si \(\tau_\gamma=\infty\), ces \(R\) sont finalement non constants, ils ont des tailles tendant vers l'infini et témoignent de \(\tau_\beta=\infty\). L'argument est symétrique. Il s'applique en particulier au changement de pas \(\beta\mapsto\beta^s\).

## Applications à l'orbite et à la série

**Bases exceptionnelles pour la borne à toutes les longueurs.** Pour \(0<\delta\le\delta_0\), notons \(E_\delta\subset(1,B]\) l'ensemble des bases pour lesquelles une infinité de longueurs \(L\) admettent un \(t\in[1,e^{\delta L^2}]\) avec tous les restes de module au plus \(e^{-\eta L}\). Pour un \(C_1=C_1(B,\eta)\), on a
\[
                          \dim_{\mathrm H} E_\delta\le C_1\delta .
\]
En particulier l'ensemble où \(\liminf_L L^{-2}\log Q_\beta(L)=0\) a dimension de Hausdorff nulle. Ce calcul porte sur les blocs finis, pour lesquels l'amplitude peut changer à chaque longueur.

On peut retirer les bases algébriques, qui forment un ensemble dénombrable. Pour chaque base restante et chaque bloc exceptionnel, (4) fournit \(F\) irréductible de taille \(T\le C(1+\delta L)\), de valeur au plus \(e^{-cLT}\). Soit \(\alpha\) sa racine la plus proche de \(\beta\). La majoration de Diaz–Mignotte, appliquée à une racine simple, donne
\[
   |\alpha-\beta|\le d^{3d-2} H(F)^{2d}|F(\beta)|
                       \le \exp(C_2 T^2-cLT),\qquad d=\deg F.
\]
Pour \(\delta\) assez petit et \(L\) grand, cette distance est au plus \(e^{-cLT/2}\). Pour \(j\le T<j+1\), \(j\ge1\), les coefficients entiers ont hauteur au plus \(\exp(C_3j)\) et le degré est au plus \(j+1\). On compte donc au plus \(\exp(C_4 j^2)\) racines, multiplicités comprises. Chaque racine fournit sur la droite réelle un intervalle de longueur au plus \(2e^{-cLj/2}\). Pour tout exposant \(p>C_5\delta\), la somme des puissances \(p\) des longueurs sur \(L\) grand et \(1\le j\le C(1+\delta L)\) est finie. En effet, en prenant \(C_5\) assez grand, l'exposant \(C_4j^2-pcLj/2\) est au plus \(-pcLj/4\) sur la queue. Cela établit la borne de dimension, en élargissant la constante pour les \(\delta\) restants. [Diaz–Mignotte, inégalité reproduite dans Waldschmidt, lemme 10](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/miwLangMemorialVolume.pdf#page=12)

Pour une base transcendante \(\theta>1\), appliquons (2) à \(\beta=\theta^s\), avec \(s\ge1\) fixé. À chacune des bonnes longueurs \(L\), pour **tout** départ \(n\) et tout \(\lambda\) satisfaisant \(1\le |\lambda|\theta^n\le e^{\delta L^2}\), on a
\[
             \max_{0\le j<L}|\sin(\pi\lambda(\pm\theta)^{n+sj})|
                         >2e^{-\eta L}.
\]
Cela découle de \(|\sin(\pi v)|\ge2\|v\|_{\mathbb Z}\) et concerne les modules des termes. En particulier, pour un multiplicateur fixé, ces mêmes \(L\) contrôlent simultanément tous les départs admissibles jusqu'à un rang d'ordre \(L^2\). Un contre-exemple à Pisot–Vijayaraghavan pourrait encore avoir des restes qui tendent vers zéro bien plus lentement que le seuil exponentiel ici testé.

Pour une orbite avec \(r_n\to0\), le critère à deux pas transforme la petitesse des accords sur un bloc en petitesse des vrais restes sur sa première moitié. Son application donne des coquilles arbitrairement tardives \([M,2M)\) où chaque fenêtre de \(O(\sqrt M)\) rangs porte un accord strict d'amplitude \(>e^{-C\sqrt M}\). La note sur les lacunes établit aussi une contrainte après **chaque** long bloc en fonction de l'enveloppe des restes. [Accords à deux pas](Courbures-a-deux-pas.md) · [Lacunes et termes ultérieurs](Lacunes-des-accords.md)

## Deux contrôles du changement d'échelle

**Une base de Liouville.** Prenons \(k_1=2,\ k_{i+1}=k_i^4\) et \(\beta=2+\sum_i2^{-k_i}\). Les troncatures \(u_i/b_i\), \(b_i=2^{k_i}\), sont distinctes et donnent \(|\beta-u_i/b_i|\le2^{1-k_i^4}\), donc \(\beta\) est de Liouville. Pour \(L_i=k_i^2\), \(q_i=b_i^{L_i-1}\) rend \(q_i(u_i/b_i)^j\) entier pour \(j<L_i\). Comme \(\beta<3\),
\[
        \|q_i\beta^j\|\le q_i L_i3^{L_i}2^{1-k_i^4}\le e^{-\eta L_i}
\]
pour tout \(i\) assez grand. Par conséquent \(\log Q_\beta(L_i)/L_i^2\le(\log2)/k_i\to0\).

Aux longueurs \(J_i=\lceil\log(16b_i)/\eta\rceil\), on a exactement \(Q_\beta(J_i)=b_i^{J_i-1}\) pour \(i\) assez grand. En effet, uniformément pour \(q\le b_i^{J_i-1}\), remplacer \(\beta\) par \(u_i/b_i\) dans \(q\beta^j,\ j<J_i\), coûte au plus \(b_i^{J_i-1}J_i3^{J_i}2^{1-k_i^4}\le e^{-\eta J_i}\). Le plafond \(b_i^{J_i-1}\) est donc admissible. Si \(q\) est admissible sous ce plafond, ses arrondis \(a_j\) sont à \(2e^{-\eta J_i}\) près de \(q(u_i/b_i)^j\). Ainsi les entiers \(b_i a_{j+1}-u_i a_j\) ont module inférieur à un, car \(u_i<3b_i\) et \(e^{-\eta J_i}\le1/(16b_i)\). Ils sont tous nuls. Le numérateur \(u_i\) est impair et \(a_0=q\), donc \(b_i^{J_i-1}\mid q\). L'équivalence \(J_i\sim\log b_i/\eta\) donne la limite supérieure \(\eta\) par (1). Les multiplicateurs employés ici varient avec la longueur.

**Un bloc certifié à un même multiplicateur.** Pour cette base explicite, posons \(\alpha=147457/65536\), \(q=2^{4080}\), \(N=3487\), \(\lambda_0=q\beta^{-N}\). On a \(0<\beta-\alpha<2^{-65535}\). Pour chaque \(\lambda=\lambda_0(1+v)\) avec \(|v|\le 2^{-70000}\),
\[
 \max_{0\le j<256}\|\lambda\beta^{3487+j}\|_{\mathbb Z}<2^{-61040},
 \qquad \|\lambda\beta^{3483}\|_{\mathbb Z}>\tfrac38 .
\]
En effet \(q\alpha^j\) est entier pour \(j\le255\) et \(q\cdot256\cdot3^{255}<2^{4493}\). La variation due à \(\beta-\alpha\) est donc inférieure à \(2^{-61042}\), et celle due à \(v\) est au plus \(2^{-70000}q3^{255}\). Au rang \(N-4\), \(q/\alpha^4=2^{4144}/147457^4\) est à distance \(180865976603413532721/472782699316931788801\) de l'entier le plus proche, soit plus de \(3/8+1/200\). Le remplacement de \(\alpha\) par \(\beta\) coûte au plus \(4q\,2^{-65535}\), et la perturbation relative coûte au plus \(q\,2^{-70000}\). L'intérieur de cet intervalle de \(\lambda\) peut servir au démarrage de la construction emboîtée. Les vérifications finies utilisent uniquement des entiers. Voici le contrôle reproductible en Python.

~~~python
a, b, q, n = 147457, 65536, 2**4080, 3487
assert (q * 256 * 3**255).bit_length() == 4493
assert ((a << 16) + 1)**n < q * (2**32)**n
assert q * b**(n+1) < a**(n+1)
modulus = a**4
residue = pow(2, 4144, modulus)
distance_numerator = min(residue, modulus - residue)
assert 200 * (8 * distance_numerator - 3 * modulus) > 8 * modulus
~~~

**Entier algébrique quadratique.** Soit \(\beta>1\) entier algébrique de degré deux, de conjugué \(\beta'\), et \(R=\max(\beta,|\beta'|)\). Écrivons \(\beta^2=u\beta+v\), \(u,v\in\mathbb Z\). Dès que \((1+|u|+|v|)e^{-\eta L}<1\), les arrondis \(a_j\) d'un bloc admissible vérifient exactement la même récurrence. Avec \(a_0=q\), les erreurs sont \(S_j(q\beta-a_1)\), pour \(S_j=(\beta^j-\beta'^j)/(\beta-\beta')\). En sens inverse, si \(\|q\beta\|\max_{j<L}|S_j|\le e^{-\eta L}\), la récurrence entière initialisée par \(q\) et l'arrondi de \(q\beta\) réalise ce bloc. Le maximum est \(\asymp_\beta R^L\), y compris pour \(\beta'=-\beta\) en prenant le plus grand \(j\) impair. La norme de \(q\beta-a_1\) est un entier non nul, donc \(\|q\beta\|\gg_\beta q^{-1}\). La borne réciproque sur le plus petit \(q\) à précision prescrite vient de Dirichlet en dimension un. On obtient
\[
                      \log Q_\beta(L)=(\eta+\log R)L+O_\beta(1)
\]
sur la queue. Pour \(\beta=(1+\sqrt5)/2,\ \eta=\log2\), le test est \(\|q\beta\|\le 2^{-L}/F_{L-1}\). Les meilleures approximations de seconde espèce sont les convergents de dénominateurs \(F_m\), avec \(\|F_m\beta\|=\beta^{-m}\) pour \(m\ge2\). Pour \(L=4,8,12,16,24\), le calcul entier donne respectivement \(Q_\beta(L)=21,1597,196418,24157817,225851433717\). Pour reproduire la comparaison exacte, prendre le premier \(m\ge2\) tel que \(\beta^m\ge 2^L F_{L-1}\). Écrire \(\beta^m=F_m(1+\sqrt5)/2+F_{m-1}\) et comparer les carrés des deux membres positifs après isolement de \(\sqrt5\).
