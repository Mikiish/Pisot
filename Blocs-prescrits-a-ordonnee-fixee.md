# Blocs de phases prescrits à une ordonnée fixée

Fixons **avant le choix de la base** un réel \(t\ne0\). Posons \(J_i=2^i\). Soient \(L_i\) des entiers tendant vers l'infini tels que \(L_i\log J_i=o(J_i)\), et \(\rho_i=b_* L_i^{-s}\) avec \(s,b_*>0\). Pour chaque tableau \(v_{ij}\in\mathbb R/\mathbb Z\), \(0\le j\le L_i\), l'ensemble des \(\theta>1\) qui vérifient, pour tout \(i\) assez grand,
\[
 \max_{0\le j\le L_i}\|t\theta^{J_i+j}-v_{ij}\|_{\mathbb Z}\le \rho_i                 \tag{1}
\]
est de dimension de Hausdorff \(1\) dans tout intervalle ouvert de \((1,\infty)\). L'ensemble peut dépendre du tableau. On peut en retirer à la fois toutes les bases algébriques et toutes les bases qui admettent un multiplicateur non nul à restes tendant vers zéro.

Il s'agit d'une déduction sur papier. Le paramètre que l'on construit ici est \(\theta\). Le résultat antérieur à \(\theta\) fixé construisait le multiplicateur. [Construction à base fixée](Profondeur-et-hauteur-des-premiers-arrondis.md) · [Loi presque sûre des plus longues plages à ordonnée fixée](Plus-longues-plages-a-ordonnee-fixee.md)

## Les cellules où une phase peut manquer

Travaillons sur \(K=[a,b]\), \(1<a<b<a^2\), et posons \(A=\log a,\ D=\log b\). À l'étage \(i\), abrégeons \(J=J_i,\ L=L_i,\ \rho=\rho_i\). Partageons la droite en cellules de longueur
\[
 S_i=\exp(-AJ+4\eta_i J),\qquad \eta_i=\sqrt{L\log(2J)/J}.
\]
On ne conserve que des cellules entièrement contenues dans \(K\). Pour leur centre \(z\) et \(|h|\le S_i/4\), le vecteur de coordonnées \(t(z+h)^{J+j}\) est, à une erreur uniforme en norme sup au plus \(O_{K,t}(J^2 b^{J+L} S_i^2)\) près,
\[
 (t z^{J+j})_{j=0}^L +tJz^{J-1}h\,\big((1+j/J)z^j\big)_{j=0}^L .
\]
L'erreur est \(o(\rho)\), puisque \(D<2A,\ \eta_i=o(1)\) et \(L=o(J)\).

Si aucun \(h\) de cet intervalle n'atteint les phases cibles à \(\rho/2\) près, le segment affine de cette formule, épaissi par le cube \([-\rho/4,\rho/4]^{L+1}\) et translaté par \(-v_i\), évite le réseau entier pour \(i\) grand. Le théorème de platitude pour les corps symétriques donne une direction \(p\in\mathbb Z^{L+1}\setminus\{0\}\) où sa largeur est au plus \(C(L+1)\log(2L+2)\). Or cette largeur vaut
\[
 \tfrac12 |t|z^{J-1}S_i\,|Q(z)|+\tfrac{\rho}{2}\|p\|_1,\qquad
 Q(X)=\sum_{j=0}^{L}(J+j)p_j X^j .
\]
Ainsi \(Q\ne0,\ \deg Q\le L,\ \|Q\|_1\le J^{C_s}\) pour \(i\) assez grand, et \(|Q(z)|<\exp(-\eta_i J)\). L'exposant \(C_s\) peut être choisi indépendant de \(i\). Appelons mauvaise toute cellule dont le centre satisfait ces dernières inégalités pour au moins un tel polynôme. Une bonne cellule permet d'atteindre n'importe quelle cible. [Banaszczyk, borne de platitude symétrique rappelée dans l'introduction de Banaszczyk–Litvak–Pajor–Szarek](https://www.math.ualberta.ca/~alexandr/OrganizedPapers/wwBLPS2503.pdf)

**Le limsup des mauvaises cellules a dimension zéro.** Un polynôme constant non nul ne témoigne jamais. Factorisons \(Q\) sur \(\mathbb Z\) en irréductibles primitifs, avec multiplicité. Comme le contenu a module au moins un et que les degrés s'additionnent, l'un des facteurs \(F\), de degré \(d\ge1\), satisfait
\[
 |F(z)|\le \exp(-d\eta_i J/L),\qquad \mathcal M(F)\le \mathcal M(Q)\le\|Q\|_1 .
\]
Cela vaut aussi si \(Q(z)=0\). Le facteur \(X\) est exclu par \(z>1\). Si \(\alpha\) est un zéro de \(F\) le plus proche de \(z\), la comparaison des autres distances avec celles depuis \(\alpha\) donne \(|F(z)|\ge 2^{1-d}|z-\alpha||F'(\alpha)|\). Le discriminant entier non nul et Hadamard donnent \(|F'(\alpha)|\ge(d-1)^{-(d-1)/2}\mathcal M(F)^{-(d-2)}\) pour \(d\ge2\), et \(|F'|\ge1\) pour \(d=1\). Le coût logarithmique est \(O(d\log J)\), tandis que \(\eta_i J/(L\log J)\to\infty\). Ainsi
\[
 |z-\alpha|\le\exp(-d\eta_i J/(2L)).
\]
Le comptage de Dubickas et Konyagin borne par \(\exp(O(d\log J))\) le nombre de facteurs normalisés possibles de degré \(d\). Chacun possède au plus \(d\) racines. Un disque de rayon \(2\exp(-d\eta_i J/(2L))\) recouvre également la cellule concernée, car \(d\le L\) et \(\eta_i\to0\). Pour tout \(u>0\), le coût en dimension \(u\) est donc sommable en \(i,d\) : son terme est majoré par \(O_u(d)\exp(Cd\log J-u d\eta_i J/(2L))\), et \(J=2^i\). Les diamètres maximaux tendent vers zéro. [Preuve de la borne sur la dérivée](Profondeur-et-hauteur-des-premiers-arrondis.md#un-minorant-métrique-pour-toutes-les-valeurs-polynomiales) · [Dubickas et Konyagin, inégalité (5)](https://matwbn.icm.edu.pl/ksiazki/aa/aa86/aa8643.pdf#page=4)

## Construction et dimension

Partons de \(K\) à un étage assez tardif. Dans chaque parent, prenons toutes les cellules de la grille de pas \(S_i\) entièrement contenues dans le parent. Dans une bonne cellule, choisissons un point \(\theta_*\) du demi-intervalle central qui réalise la cible à \(\rho/2\) près. Conservons l'intervalle de longueur
\[
 r_i=\frac{\rho}{4(1+|t|)(J+L)b^{J+L}}
\]
centré en \(\theta_*\). La majoration de la dérivée assure (1) partout sur cet intervalle. Dans une mauvaise cellule, conservons un intervalle de même longueur centré au milieu, sans lui demander de réaliser la cible. Tous ces enfants restent à l'intérieur de leur cellule et deux enfants sont distants d'au moins \(S_i/3\) pour \(i\) grand.

On a \(\log r_i=-DJ_i+o(J_i)\) et \(\log S_i=-AJ_i+o(J_i)\). Comme \(D<2A\), le nombre d'enfants de chaque parent est comparable à \(r_{i-1}/S_i\to\infty\). Partageons la masse de chaque parent également entre ses enfants. Le logarithme de la masse maximale d'un enfant de niveau \(i\) est au plus
\[
 -\sum_{h\le i}(A-D/2)J_h+o(J_i)=-(2A-D)J_i+o(J_i),
\]
où la somme démarre au premier véritable branchement. Un intervalle de longueur \(S_i\le h<S_{i-1}\) touche \(O(1)\) parents et \(O(h/S_i)\) enfants de niveau \(i\). Sa masse est donc majorée à la fois par \(\exp(-(2A-D)J_i/2+o(J_i))\) et par \(h\exp((D-A)J_i+o(J_i))\). Pour \(h\ge r_{i-1}\), utilisons la première borne, et pour \(h<r_{i-1}\), la seconde. Comme \(\log(1/r_{i-1})=DJ_i/2+o(J_i)\), on obtient, pour tout \(u<(2A-D)/D\), une masse \(O_u(h^u)\). Le principe de distribution de masse donne une dimension au moins \((2A-D)/D\).

En retirant le limsup des mauvaises cellules, toutes les branches restantes satisfont (1) à partir d'un certain étage. Dans tout intervalle ouvert imposé on peut faire tendre \(D/A\) vers \(1\) en choisissant \(K\) plus étroit. C'est l'ensemble complet défini par (1) qui a dimension \(1\) dans cet ouvert.

Pour voir qu'on peut exclure toutes les bases portant une orbite convergeant vers les entiers, il suffit même de la dénombrabilité classique. Si \(u_n\) arrondit \(\mu\theta^n\) avec une erreur \(o(1)\), alors \(u_{n+2}-u_{n+1}^2/u_n=o(1)\). En effet, en écrivant \(e_n=u_n-\mu\theta^n\), le quotient vaut \(\mu\theta^{n+2}+2\theta e_{n+1}-\theta^2e_n+(e_{n+1}-\theta e_n)^2/u_n\). À partir d'un rang, deux entiers consécutifs déterminent donc toute la queue par arrondi, puis \(\theta=\lim u_{n+1}/u_n\). Il n'y a qu'un ensemble dénombrable de telles bases. Plus quantitativement, la note sur les excursions permet de garder dimension \(1\) tout en imposant que tout multiplicateur non nul donne une proportion positive de dépassements d'un seuil fixe sur chaque fenêtre \([J,(2-\kappa)J]\) assez tardive, avec constantes choisies sur un compact et seuil de départ pouvant dépendre du multiplicateur. [Résultat sur les excursions, quantificateurs et preuve](Fenetres-metriques-des-excursions.md)

## Ce que peuvent montrer les sinus à l'ordonnée initiale

Soit \(y=2\pi t\ne0\). Prenons \(L_i=\lfloor J_i/\log^2 J_i\rfloor\) pour \(i\) grand et \(0<\alpha<1\). Faisons revenir une infinité de fois chacune des quatre paires \((e_i,\delta_i)\in\{-1,1\}^2\). Choisissons
\[
 v_{ij}=\delta_i e_i^{J_i+j}L_i^{-\alpha},\qquad \rho_i=\tfrac1{10}L_i^{-\alpha}.
\]
Sur la population de bases obtenue ci-dessus, \(\|(y/\pi)\theta^n\|_{\mathbb Z}\le 2.2L_i^{-\alpha}\) sur tous les blocs tardifs. Sur le bloc \(i\), chaque \(\delta_i\sin(y(e_i\theta)^n)\) est \(\gg L_i^{-\alpha}\). La somme sur ce bloc a donc le signe \(\delta_i\) et un module \(\gg L_i^{1-\alpha}\). Chacune des deux abscisses a ainsi des **accroissements** de sommes partielles tendant vers chacun des deux infinis à la même ordonnée fixée au départ. En particulier, même ces longueurs prescrites de petits termes peuvent coexister avec l'exclusion de toute orbite à restes \(o(1)\) pour la base.

## Convergence conditionnelle sur toute la réunion des blocs

À \(y\ne0\) fixé, on peut au contraire réaliser simultanément les deux signatures recherchées dans le problème initial : la sous-série signée converge pour chacune des abscisses \(\pm\theta\), et la somme des carrés diverge, **sur la même réunion prescrite de blocs**. En dehors de ces blocs on peut imposer que tout multiplicateur non nul fasse des excursions. Les bases transcendantes ainsi obtenues ont dimension \(1\) dans tout intervalle ouvert.

Pour \(i\) assez grand, posons
\[
 L_i=\left\lfloor\frac{J_i}{\log J_i\,\log\log J_i}\right\rfloor,\qquad
 \mathcal B=\bigcup_i [J_i,J_i+L_i]\cap\mathbb N.
\]
On a \(L_i\log J_i=o(J_i)\) et \(\sum_i L_i/J_i=\infty\), par comparaison avec \(\sum_i 1/(i\log i)\). Prenons le mot \(4\)-périodique \(\sigma=(1,1,-1,-1)\) et appliquons (1) à \(t=y/(2\pi)\), \(v_{ij}=\sigma_{J_i+j}/\sqrt{J_i}\), \(\rho_i=L_i^{-2}\). Pour \(n\) dans le bloc \(i\), uniformément en \(n\) et \(\chi=\pm1\), on obtient
\[
 \sin(y(\chi\theta)^n)
    =\chi^n\sigma_n\sin(2\pi/\sqrt{J_i})+O(L_i^{-2}).
\]
Les deux mots \(\chi^n\sigma_n\) ont somme nulle sur chaque période, donc leurs sommes sur tous les sous-intervalles sont bornées par \(4\). Toute somme sur un sous-intervalle du bloc a ainsi un module \(O(J_i^{-1/2}+L_i^{-1})\), sommable sur les étages dyadiques. La sous-série converge dans l'ordre naturel, avec contrôle de toutes ses queues. En revanche, pour \(n\in\mathcal B\) assez grand on a uniformément \(|\sin(y(\chi\theta)^n)|\asymp n^{-1/2}\), et la somme des carrés sur le bloc est \((4\pi^2+o(1))L_i/J_i\). En particulier
\[
 \sum_{n\in\mathcal B}\sin(y(\chi\theta)^n)\ \text{converge},\qquad
 \sum_{n\in\mathcal B}\sin^2(y(\chi\theta)^n)=+\infty .
\]
La sous-série n'est donc pas absolument convergente. Le terme général sur **tous** les indices échoue à tendre vers zéro aux deux abscisses dès qu'on a retiré les bases admettant un multiplicateur non nul à restes \(o(1)\). Pour situer également les excursions en dehors de \(\mathcal B\) pour chaque autre multiplicateur, on peut employer la propriété quantitative des fenêtres rappelée plus haut : \(\mathcal B\) occupe \(o(J)\) sites de \([J,2J]\), alors que les dépassements y occupent au moins \(\delta J\) sites. La même construction marche pour \(L_i\log L_i\sim cJ_i\) lorsque \(c>0\) est petit. Le lieu suivant ces cibles précises à la tolérance \(L_i^{-2}\) a alors la dimension \(1-4c/\log b\) sur \([a,b]\), d'après (2) ci-dessous. La dénombrabilité suffit pour y exclure toute base admettant une orbite non nulle à restes \(o(1)\). Pour garder la conclusion quantitative sur les excursions hors des blocs, choisir de plus \(c\) tel que cette dimension dépasse celle de l'ensemble exceptionnel du théorème sur les excursions.

**Simultanéité à toutes les ordonnées \(yP(\theta)\).** On peut changer le tableau pour obtenir, sur la même réunion \(\mathcal B\) et le même ensemble de bases de dimension \(1\), la convergence conditionnelle et la divergence des carrés pour chacun des termes
\[
 b(n)\sin\big(yP(\theta)\theta^n\big),
 \qquad 0\ne P\in\mathbb Z[X],\quad b:\mathbb Z\to\mathbb R
 \text{ périodique non identiquement nul}.
\]
Cela comprend les deux signes de la base. Choisissons sur le cercle unité un \(\zeta\) transcendant sur \(\mathbb Q\), ce qui est possible par dénombrabilité des algébriques. Prescrivons \(\Re(\zeta^n)/\sqrt{J_i}\) pour \(t\theta^n\bmod1\), sur le bloc prolongé jusqu'à \(J_i+L_i+i\), à la précision \((L_i+i)^{-2}\). La marge ajoutée couvre finalement le degré de chaque polynôme fixé. Les entiers d'arrondi disparaissent modulo un après application de \(P(S)\), car les coefficients sont entiers. Ainsi, sur le bloc initial,
\[
 b(n)\sin\big(yP(\theta)\theta^n\big)
 =\frac{2\pi}{\sqrt{J_i}}\,b(n)\Re\big(\zeta^n P(\zeta)\big)
       +O_{b,P}(L_i^{-2}+J_i^{-3/2}).
\]
Si \(p\) est une période de \(b\), les sommes de \(b(n)\zeta^n\) sur tout intervalle sont bornées, en séparant les classes modulo \(p\) et en utilisant \(\zeta^p\ne1\). Les sommes sur tout sous-intervalle du bloc ont donc un module \(O_{b,P}(J_i^{-1/2}+L_i^{-1}+L_iJ_i^{-3/2})\), sommable sur les étages. D'autre part, si \(\langle b^2\rangle=p^{-1}\sum_{h<p,\ h\ge0}b(h)^2\), la somme des carrés sur le bloc vaut
\[
 \left(2\pi^2\,|P(\zeta)|^2\,\langle b^2\rangle+o(1)\right)\frac{L_i}{J_i}.
\]
En effet, le doublement de l'angle fait intervenir des sommes de \(b(n)^2\zeta^{2n}\), uniformément bornées puisque \(\zeta^{2p}\ne1\). L'erreur ponctuelle précédente est \(o(J_i^{-1/2})\), ce qui suffit après élévation au carré. Le coefficient est strictement positif car \(P(\zeta)\ne0\) et \(b\) est non nul. Toutes ces conséquences découlent du seul tableau prescrit, y compris pour les poids réels choisis après la base. Pour une combinaison finie de ces termes, posons \(C(n)=\sum_\ell b_\ell(n)P_\ell(\zeta)\). Le même calcul remplace le coefficient par \(2\pi^2\langle |C|^2\rangle\), grâce à la périodicité de \(C\) et de \(C^2\). Sur \(\mathcal B\), la combinaison converge conditionnellement si \(C\) est non identiquement nul. Si \(C=0\) identiquement, il ne reste que l'erreur ci-dessus, de somme absolue finie.

## Tous les polynômes et tous les poids périodiques sur les mêmes bases

On peut aussi choisir **un seul tableau** de phases tendant uniformément vers zéro qui détecte toute combinaison finie
\[
 f_n=\sum_{\ell=1}^m b_\ell(n)\sin(2\pi t P_\ell(\theta)\theta^n),
\]
où \(P_\ell\in\mathbb Z[X]\) et chaque \(b_\ell:\mathbb Z\to\mathbb R\) est périodique. Les coefficients réels peuvent être choisis après la base. Pour traiter l'abscisse négative, il suffit d'inclure \((-1)^n\) dans le poids de chaque terme concerné.

Écartons les polynômes nuls. Écrivons chaque \(P_\ell=\epsilon_\ell X^{h_\ell}Q_\ell\) avec \(\epsilon_\ell=\pm1,\ Q_\ell(0)>0\). Pour chaque \(Q\) distinct, posons
\[
 b_Q(m)=\sum_{\ell:Q_\ell=Q}\epsilon_\ell b_\ell(m-h_\ell).
\]
Si tous ces poids sont nuls, la somme de \(f_n\) sur tout intervalle se réduit à des termes de bord et reste bornée sur **toute** base. En effet, dans le terme \(\ell\), poser \(m=n+h_\ell\) décale les deux extrémités de \(h_\ell\), pour un coût total au plus \(2\sum h_\ell\|b_\ell\|_\infty\). Sur une orbite vérifiant \(\|t\theta^n\|_{\mathbb Z}\to0\), les termes du bord droit tendent même vers zéro, d'où la convergence dans l'ordre naturel de cette combinaison.

Si l'un des \(b_Q\) est non nul, la construction suivante rend au contraire les accroissements de \(f\) non bornés dans les deux sens. Énumérons, avec répétition infinie de chaque entrée, les mots rationnels \(w\in[-1,1]^q\) de toutes les longueurs \(q\ge1\). Sur le bloc réservé à \(w\), demandons comme cible \(w_{(J_i+j)\bmod q}/\log L_i\), à la précision \(L_i^{-2}\). Le résultat (1) s'applique à ce tableau fixé une fois pour toutes.

Pour une combinaison donnée, choisissons \(q\) multiple des périodes et \(q>2\max_\ell\deg P_\ell+2\). Sur \((\mathbb R/\mathbb Z)^q\), la somme sur une période après regroupement est le polynôme trigonométrique
\[
 G(v)=\sum_Q\sum_{n=0}^{q-1}b_Q(n)\sin\!\left(2\pi\sum_j Q_j v_{(n+j)\bmod q}\right),
 \qquad Q(X)=\sum_jQ_jX^j .
\]
Les vecteurs de fréquences sont distincts même au signe près. Pour un support à plusieurs sites, il y a un unique plus grand écart circulaire entre sites consécutifs, celui qui précède le premier coefficient du polynôme décalé, car l'étendue de son support est \(<q/2\). Pour un singleton, sa position est déjà unique. La position et le coefficient initial positif déterminent le décalage et le signe, puis tous les coefficients déterminent \(Q\). Par indépendance des caractères, \(G\) est non nul. Il existe donc un mot rationnel \(w\in[-1,1]^q\) avec \(G(w)\ne0\). La fonction \(u\mapsto G(uw)\) est analytique impaire et possède un premier coefficient non nul \(c u^k\) en zéro, avec \(k\) impair.

Considérons les blocs tardifs réservés à \(w\), et omettons les \(\max_\ell\deg P_\ell\) derniers indices. Chaque erreur de phase dans un sinus filtré est au plus \(\|P_\ell\|_1 L_i^{-2}\) modulo un. Le coût total sur le bloc est \(O_f(L_i^{-1})\) par l'inégalité de Lipschitz du sinus. Le profil cible est périodique, et sa somme sur une période complète est \(G(w/\log L_i)\), quelle que soit la position du début de période. Les termes d'une période incomplète et ceux éventuellement rétablis au bord coûtent \(O_{f,q}(1)\). La somme sur le bloc entier est donc
\[
 \frac{L_i}{q}\,G(w/\log L_i)+O_{f,q}(1)
   \ \sim\ \frac{cL_i}{q(\log L_i)^k}.
\]
Aux étages réservés à \(-w\) le signe est opposé. Le même ensemble de bases convient à toutes les combinaisons puisque tous les mots rationnels ont déjà été inscrits dans le tableau. La prescription concerne des blocs d'une véritable suite géométrique. L'assertion de convergence vers les entiers à tous les rangs reste la question arithmétique ouverte.

## Dimension exacte à la longueur critique

Soient \(1<a_0<b_0\), \(L_i\log L_i\sim cJ_i\) et \(\rho_i=b_* L_i^{-s}\) comme plus haut. Pour \(c>0\) assez petit en fonction de \(a_0,s\), on a, pour **chaque** tableau,
\[
 \dim_H\{\theta\in[a_0,b_0]:\text{(1) vaut finalement}\}
       =1-\frac{2sc}{\log b_0}.                                                \tag{2}
\]
En particulier (2) s'applique aux cibles identiquement nulles. La dimension est la même après retrait des bases algébriques et des bases admettant une orbite non nulle à restes tendant vers zéro. Le \(2\) vient de l'accumulation des contraintes aux profondeurs dyadiquement successives. Voici les détails du comptage, y compris entre deux échelles successives de la construction.

**Cellules et petites valeurs par degré.** Travaillons sur un sous-intervalle étroit \([a,b]\), de logarithmes extrêmes \(A,D\), et posons \(\Delta=D-A,\ \beta=sc\). Fixons un exposant \(B_s>s+6\), puis une constante \(K_s\) assez grande par rapport à \(B_s,s\). Posons \(\gamma=3K_sc\) et prenons \(S_i=\exp(-(A-\gamma)J)\). Nous supposons \(\gamma<A/2,\ 4K_sc<A,\ D<2(A-\gamma)\), et \(\Delta,c\) assez petits pour que les minorants de dimension ci-dessous dépassent \(1/2\). Ces conditions se réalisent uniformément sur les compacts étroits considérés en prenant d'abord \(c\) assez petit en fonction de \(\log a_0,s\).

Un centre \(z\) est bon si tout \(Q\in\mathbb Z[X]\) de degré \(1\le m\le L\), de longueur \(\|Q\|_1\le J^{B_s}\), vérifie \(|Q(z)|\ge J^{-K_s m}\). Un mauvais centre fournit, par la factorisation précédente, un irréductible \(F\) de degré \(d\le L\), de mesure de Mahler \(\le J^{B_s}\), avec \(|F(z)|<J^{-K_s d}\). La borne sur la dérivée place le centre à distance \(\le J^{-(K_s-C_s)d}\) d'une racine, et il y a au plus \(d J^{C'_s d}\) racines à considérer au degré \(d\). Choisir \(K_s>C_s+2C'_s+4\) rend le coût en dimension \(1/2\) sommable aux étages dyadiques. Le rayon doublé couvre la cellule entière puisque \(L\log J\sim cJ\) et \(K_sc<A-\gamma\). Le limsup des mauvaises cellules a dimension au plus \(1/2\).

**Comptage dans un intervalle.** Dans une bonne cellule de centre \(z\), conservons les coordonnées \(0,\ldots,m\) de la linéarisation, pour \(0\le m\le L\), et un intervalle de paramètres de longueur \(h\) dans la cellule. La direction est \(\alpha_j=(1+j/J)z^j\), la longueur en première coordonnée \(H=|t|Jz^{J-1}h\). Pour un tube de demi-épaisseur \(u=C_*\rho\) avec \(C_*>0\) fixé, son volume et sa largeur dans la direction entière \(p\ne0\) valent
\[
 (2u)^{m+1}+H(2u)^m\sum_{j=0}^m\alpha_j,\qquad
 (H/J)|Q_p(z)|+2u\|p\|_1,\quad Q_p(X)=\sum_{j=0}^m(J+j)p_jX^j .
\]
Si le comptage des points entiers d'un translaté du tube s'écarte de son volume de plus de la moitié de celui-ci, il existe une direction entière de largeur \(O((m+1)^2\log(2m+2))\). En effet, en l'absence d'une telle direction, la platitude assure que les translatés du tube réduit d'un facteur \(1/(6(m+1))\) couvrent l'espace par les centres entiers. Les cellules de plus proche voisin pour sa norme, de volume un, donnent alors l'encadrement du comptage par les volumes du tube dilaté de \(1\pm1/(6(m+1))\). L'argument s'applique à un centre de translation quelconque. [Détail du comptage relatif, formule (4)](Profondeur-et-hauteur-des-premiers-arrondis.md#si-le-comptage-échoue-un-polynôme-en-témoigne)

Une telle direction aurait \(\|Q_p\|_1\le J^{B_s}\) pour \(i\) grand. La bonté du centre, et la borne \(1\) pour une constante entière non nulle, l'excluent donc dès que
\[
 z^J h\ge J^{K_s m+5}.                                                      \tag{3}
\]
En particulier (3) tient pour \(h=S_i/2,\ m=L\). Le reste de Taylor sur la cellule entière est \(o(\rho)\), par \(D<2(A-\gamma)\). Dans le demi-intervalle central, le tube de demi-épaisseur \(\rho/4\) fournit ainsi au moins \(\exp((\gamma-\beta)J+o(J))\) témoins, uniformément dans la bonne cellule et la cible. On utilise le premier terme longitudinal \(H(2u)^L\) du volume. Les témoins ont des premiers entiers distincts. En effet, si deux choix de paramètres ont le même premier entier, leurs différences d'entiers \(k_j\) vérifient \(k_0=0\) et \(|k_{j+1}-(\alpha_{j+1}/\alpha_j)k_j|\le 2u(1+2b)<1\) pour \(i\) grand. Tous les \(k_j\) sont donc nuls. Des premiers entiers distincts donnent des paramètres distants de \(\gg 1/(J b^J)\).

**Mesure pour le minorant.** Comme précédemment prenons une grille par étage et des enfants de longueur \(r_i=\rho/[4(1+|t|)(J+L)b^{J+L}]\). On peut garder le même nombre \(N_i=\exp((\gamma-\beta)J+o(J))\) d'enfants dans chaque cellule complète d'un parent, en prenant la partie entière d'un minorant uniforme du demi-volume. Dans une bonne cellule chaque témoin ci-dessus donne un enfant où (1) tient, et dans une mauvaise cellule on espace les \(N_i\) enfants régulièrement dans sa moitié centrale. La masse maximale d'un enfant est
\[
 \le\exp(-(2A-D-2\beta)J+o(J)).
\]
En effet, le nombre de cellules par parent a pour logarithme \((A-\gamma-D/2)J+o(J)\). On ajoute \(\log N_i\) et on somme les logarithmes sur les étages.

Pour \(S_i\le h\le r_{i-1}\), un intervalle de longueur \(h\) coupe \(O(h/S_i)\) cellules et sa masse est \(\le h\exp((\Delta+\beta)J+o(J))\). Ceci autorise tout exposant de Frostman strictement inférieur à \(1-2(\Delta+\beta)/D\) sur ces échelles.

Pour \(r_i\le h\le S_i\), écrivons \(h=\exp(-(A-\delta)J)\), avec \(-\Delta+o(1)\le\delta\le\gamma\). L'intervalle rencontre \(O(1)\) cellules. Dans une bonne cellule, comptons seulement les premières coordonnées jusqu'à
\[
 m=\min\{L,\lfloor\delta J/(2K_s\log J)\rfloor\}
\]
lorsque \(\delta\ge(\log J)^2/J\). Les centres des enfants rencontrés sont dans un intervalle de longueur au plus \(2h\), qui peut être inclus dans un intervalle de longueur \(2h\) pour le tube affine de même pente. La condition (3) tient pour ce tube. La projection des points entiers sur les \(m+1\) premières coordonnées est injective sur les enfants gardés car leurs premières coordonnées entières sont distinctes. Avec \(\sum\alpha_j\le (L+1)(1+L/J)b^L=\exp(o(J))\), la majoration par le volume donne au plus
\[
 \exp\big((\Delta+\delta-g(\delta))J+o(J)\big),\qquad
 g(\delta)=\min\{\beta,\ s\max(\delta,0)/(2K_s)\}                             \tag{4}
\]
enfants. Le \(o(J)\) est uniforme en \(\delta\) dans cette plage, puisque \(\log L/\log J\to1\). Pour \(\delta<(\log J)^2/J\), compter les premiers entiers directement donne \(O(1+J b^J h)\), d'où (4) encore, car \(\Delta+\delta\ge-o(1)\). Dans une cellule fictive, l'espacement donne \(O(1+hN_i/S_i)\), qui satisfait aussi (4) pour \(K_s>s\).

Sur \([0,\gamma]\) on a \(g(\delta)\ge 2\beta\delta/A\) grâce à \(4K_sc<A\) et \(\gamma<A/2\). Pour \(\delta<0\) la même inégalité tient trivialement. Multiplier (4) par la masse maximale d'un enfant donne un exposant de Frostman au moins
\[
 1-2\beta/A-2\Delta/(A-\gamma)
\]
au sens où tout exposant strictement inférieur convient. En effet, l'exposant de décroissance en \(J\) est \(\ge A-2\Delta-2\beta-\delta+g(\delta)\), à comparer à \(\log(1/h)/J=A-\delta\). Ces deux calculs couvrent l'intervalle entier \([r_i,r_{i-1}]\). Dès que le minimum des deux minorants dépasse \(1/2\), retirer les branches qui traversent infiniment souvent des mauvaises cellules conserve ce minorant. Prenons \(b=b_0\) et faisons croître \(a\) vers \(b_0\). Il vient la borne inférieure de (2).

**Majoration pour tout tableau.** Dans une bonne cellule entière, le tube de demi-épaisseur \(2\rho\) pour les \(L+1\) coordonnées contient un point entier pour chaque suite d'arrondis réalisant la cible. Sa longueur \(H\) est \(\ll J b^J S_i\). Par (3) et le volume, il a au plus \(\exp((\Delta+\gamma-\beta)J+o(J))\) points entiers. Pour chaque premier entier \(m_0\), l'inégalité \(|t\theta^J-v_{i0}-m_0|\le\rho\) limite les bases à un intervalle de longueur \(\ll\rho/(J a^{J-1})=\exp(-AJ+o(J))\). Un tel intervalle venant de l'étage précédent rencontre au plus \(\exp((A/2-\gamma)J+o(J))\) cellules de l'étage courant. En multipliant ces deux bornes, puis en sommant les logarithmes aux étages dyadiques, on obtient un recouvrement par au plus \(\exp((2D-A-2\beta)J+o(J))\) intervalles de longueur \(\exp(-AJ+o(J))\). Cela traite les points réalisant les cibles et présents en bonnes cellules à chaque étage depuis un rang fixé. Prenons l'union dénombrable sur ce rang et rajoutons le limsup des mauvaises cellules. Les points intérieurs au compact sont dans des cellules entières à partir d'un rang, et ses deux extrémités ont dimension zéro.

La dimension sur le compact étroit est ainsi au plus \(\max(1/2,(2D-A-2\beta)/A)\). Subdivisons maintenant \([a_0,b_0]\) en compacts de largeur logarithmique au plus \(\varepsilon\), puis faisons tendre \(\varepsilon\) vers zéro. On obtient \(\max(1/2,1-2\beta/\log b_0)\), égal au second terme pour les petites valeurs de \(c\) considérées. Cela achève (2).

## Une obstruction pour de plus grandes longueurs

Pour \(c>0\) quelconque, sous \(L_i\log L_i\sim cJ_i\), il existe des tableaux avec \(\max_j |v_{ij}|\le1/\log L_i\) pour lesquels le lieu de (1) dans \(K=[a,b]\) a dimension au plus
\[
 \max\{0,\,1-2sc/\log b\}.
\]
Si \(2sc>\log b\), il existe de tels tableaux pour lesquels ce lieu est vide dans \(K\).

En effet, tirons indépendamment toutes les cibles uniformément sur \([-1/\log L_i,1/\log L_i]\) à partir d'un rang où cet intervalle a longueur \(<1/2\). Couvrons \(K\) à l'étage \(i\) par un maillage déterministe de pas \(h_i\asymp \rho_i/((J_i+L_i)b^{J_i+L_i})\). Il a \(\exp((\log b)J_i+o(J_i))\) points. Pour éviter toute hypothèse de monotonie sur \(L_i\), on peut prendre le minimum de ces pas sur les étages précédents, ce qui conserve cette asymptotique logarithmique. Choisir la constante du pas assez petite en fonction de \(t\) assure qu'un point de (1) depuis un étage \(i_0\) a un voisin du maillage qui vérifie toutes les contraintes de \(i_0\) à \(i\) à \(2\rho_h\) près à l'étage \(h\).

Pour un point fixé du maillage la probabilité de cette dernière propriété est au plus
\[
 \prod_{h=i_0}^i \big(\min(1,C\rho_h\log L_h)\big)^{L_h+1}
 =\exp(-2sc J_i+o(J_i)).
\]
Ici \(\sum_{h=i_0}^i J_h=2J_i+O_{i_0}(1)\), et les \(\log\log L_h\) coûtent \(o(J_i)\) après sommation. Pour tout \(u>0\) avec \((1-u)\log b<2sc\), l'espérance du coût en dimension \(u\) des intervalles de rayon \(h_i\) centrés aux voisins admissibles est sommable en \(i\). Presque tout tableau satisfait donc la borne de dimension, en prenant les \(u\) rationnels puis l'union sur les \(i_0\). Si \(2sc>\log b\), la même sommabilité s'applique au nombre même de voisins admissibles. Cette obstruction porte sur certains tableaux tendant vers zéro. Elle ne s'applique pas par ce raisonnement au tableau particulier \(v_{ij}=0\).
