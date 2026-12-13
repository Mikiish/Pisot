# Profondeur et hauteur des premiers arrondis

Fixons \(\theta>1\), une profondeur \(L\ge1\) et une tolérance \(0<2\rho(1+\theta)<1\). Pour \(m\in\mathbb Z\), les témoins \(t\in[m-\rho,m+\rho]\) qui vérifient \(\|t\theta^j\|_{\mathbb Z}\le\rho\) pour \(1\le j\le L\) forment un intervalle fermé, éventuellement vide. On compte les \(m\) qui admettent un témoin dans une tranche de hauteur \([M,M+H)\), avec \(M\in\mathbb Z\), \(H\ge1\) entier. À profondeur variable, une tranche vide ou un écart relatif au volume du corps convexe associé impose un polynôme entier prenant une petite valeur en \(\theta\).

Pour presque toute base \(\theta\), le comptage relatif tend vers \(1\) **uniformément en \(M\)** si \(L\log(2L)=o(\log H)\), même pour des tolérances décroissant comme une puissance de \(L\). On obtient aussi, pour un même multiplicateur, des blocs presque entiers de longueur \(\lfloor 2^i/(\log 2^i)^2\rfloor\) à chaque départ \(2^i\) assez grand. Ce sont des déductions sur papier. [Densité et unicité à profondeur fixée](Distribution-des-multiplicateurs-sur-une-base-fixee.md#densité-et-largeur-de-lintervalle-de-multiplicateurs)

## Le corps convexe à hauteur finie

Notons \(d=L+1,\ v=(1,\theta,\ldots,\theta^L)\). Pour \(0\le w\le 2\rho\theta^{-L}\), désignons par \(A_L(w)\) les premiers arrondis dont l'intervalle de témoins est non vide et de longueur au moins \(w\). Posons
\[
 s_i=\rho-\tfrac12w\theta^i,\quad
 K=[-H/2,H/2]v+\prod_{i=0}^L[-s_i,s_i],\quad y=(M+(H-1)/2)v .
\]
Alors
\[
 \#(A_L(w)\cap[M,M+H))=\#((y+K)\cap\mathbb Z^d),\qquad
 V:=\operatorname{vol}K=H p_L(w)+\prod_{i=0}^L2s_i, \tag{1}
\]
où \(p_L(w)=\sum_{j=0}^L\theta^j\prod_{i\ne j}2s_i\). En particulier \(p_L(0)=(2\rho)^L\sum_{j=0}^L\theta^j\). Un point entier du corps correspond à un paramètre central \(t\in[M-\tfrac12,M+H-\tfrac12]\) avec \(|t\theta^i-m_i|\le s_i\). Ses deux déplacements de \(\pm w/2\) sont alors admissibles et ont les mêmes entiers. Réciproquement, les entiers d'un témoin sont uniques une fois \(m_0\) fixé, y compris entre témoins distincts. En effet, la différence de leurs deux suites d'entiers satisfait \(k_0=0,\ |k_{i+1}-\theta k_i|\le 2\rho(1+\theta)<1\), d'où \(k_i=0\). On peut donc choisir le milieu de n'importe quel segment de témoins de longueur \(w\). Les demi-entiers aux bords sélectionnent exactement \(M,\ldots,M+H-1\), puisque \(\rho<1/2\).

La somme des mineurs des générateurs du zonotope donne le volume de (1). Même pour la largeur maximale, où \(s_L=0\), \(K\) est de dimension \(d\) grâce à \(v\) et aux \(L\) premiers axes. À toutes les largeurs,
\[
 0\le V/(H p_L(w))-1\le 2\rho/(H\theta^L). \tag{2}
\]
Il suffit de conserver le terme \(j=L\) du volume longitudinal.

## Si le comptage échoue, un polynôme en témoigne

À un vecteur entier \(p=(p_0,\ldots,p_L)\ne0\), associons \(P(X)=\sum p_iX^i\). La largeur de \(K\) dans cette direction vaut exactement
\[
 H|P(\theta)|+2\sum_{i=0}^L s_i|p_i|. \tag{3}
\]
Le théorème de platitude de Banaszczyk donne une constante absolue \(c\) telle qu'un corps convexe centralement symétrique de dimension \(d\), ayant un translaté disjoint de \(\mathbb Z^d\), possède une direction entière non nulle de largeur \(\le F_d=c\,d\log(2d)\). Ainsi, dès qu'une tranche est vide, le membre de gauche de (3) est \(\le F_d\) pour un \(P\ne0\). [Banaszczyk, 1996](https://doi.org/10.1007/BF02711514) · [Énoncé de la borne de platitude pour les corps symétriques](https://www.math.ualberta.ca/~alexandr/OrganizedPapers/wwBLPS2503.pdf#page=1)

Plus généralement, si pour au moins un \(M\) le comptage \(N_M\) de (1) vérifie \(|N_M/V-1|>\varepsilon\), \(0<\varepsilon\le1\), il existe \(P\ne0\) tel que
\[
 H|P(\theta)|+2\sum_{i=0}^Ls_i|p_i|
 \le 3d F_d/\varepsilon . \tag{4}
\]
En effet, prenons \(\tau=\varepsilon/(3d)\). Si tous les translatés de \(\tau K\) contiennent un point entier, les cellules de plus proche voisin pour la norme de \(K\) pavent l'espace, ont volume \(1\), et chacune est contenue dans le translaté de \(\tau K\) centré en son site. En cas d'égalité, l'ordre lexicographique des sites donne un choix mesurable compatible aux translations entières. L'union des cellules des points de \(y+K\) contient \(y+(1-\tau)K\) et est contenue dans \(y+(1+\tau)K\). Ainsi \((1-\tau)^d\le N_M/V\le(1+\tau)^d\), ce qui implique \(|N_M/V-1|\le\varepsilon\). Dans le cas contraire on applique la platitude à \(\tau K\).

À \(w=0\), (3) et (4) portent sur la longueur entière \(\|P\|_1=\sum |p_i|\) avec coefficient \(2\rho\). Cette longueur reste contrôlée aux autres largeurs, même lorsque \(s_L=0\). En effet, \(s_i\ge\rho(1-\theta^{-1})\) pour \(i<L\) et
\[
 |p_L|\le\theta^{-L}|P(\theta)|+\theta^{-1}\sum_{i<L}|p_i|.
\]
Ainsi une déviation force \(\deg P\le L\), \(\|P\|_1\le C_\theta d^2\log(2d)/(\rho\varepsilon)\) et \(|P(\theta)|\le 3dF_d/(H\varepsilon)\), uniformément en \(M,w\). Pour un trou, on remplace \(3dF_d/\varepsilon\) par \(F_d\) dans la même preuve. Ces critères finis s'appliquent à une base fixée, avec ses propres petites valeurs de polynômes.

Il existe un obstacle dans l'autre sens. Si \(\theta\) est transcendante et si un polynôme entier non constant vérifie \(H|P(\theta)|+2\rho\|P\|_1<1\), il y a des tranches vides pour \(w=0\) à des départs \(M\) arbitrairement grands. En effet, le projeté du tube sur \(p\) est un intervalle de longueur \(<1\) et son centre \((M+(H-1)/2)P(\theta)\) est dense modulo \(1\) lorsque \(M\) varie, par irrationalité de \(P(\theta)\). On peut loger cet intervalle strictement entre deux entiers. Les seuils de largeur \(1\) et \(F_d\) laissent une marge en dimension variable.

## Un minorant métrique pour toutes les valeurs polynomiales

Pour presque tout \(\theta>1\) il existe \(C_\theta\) tel que, pour tout polynôme entier non constant \(P\) de degré \(r\),
\[
 -\log |P(\theta)|\le C_\theta r\log(2r\,\mathcal M(P)), \tag{5}
\]
où \(\mathcal M(P)=|p_r|\prod_\alpha\max(1,|\alpha|)\) est la mesure de Mahler, racines comptées avec multiplicité.

**Comptage des racines.** Pour \(T\ge1\), le nombre de polynômes entiers de degré \(r\), de coefficient dominant positif, de terme constant non nul et de mesure de Mahler \(\le T\) est au plus \((2T)^{C(r+1)}\) avec \(C\) absolu. Pour les grands \(r\) cela découle de l'inégalité (5) de Dubickas et Konyagin. Pour les degrés bornés restants, les coefficients de rang \(j\) ont module \(\le\binom rj T\). Pour les polynômes irréductibles primitifs \(F\) normalisés ainsi et \(2^k\le\mathcal M(F)<2^{k+1}\), excluons autour de chacune de leurs racines un disque de rayon \(e^{-A r(k+1)}\). Avec \(A\) assez grand, la somme des longueurs de leurs intersections avec l'axe réel, sur \(r\ge1,\ k\ge0\), est finie. Par Borel–Cantelli, pour presque toute \(\theta\) transcendante, \(\operatorname{dist}(\theta,Z(F))\ge e^{-A_\theta r(k+1)}\) pour **tous** ces \(F\), après absorption d'un nombre fini d'exceptions dans \(A_\theta\). [Dubickas et Konyagin, *On the number of polynomials of bounded measure*, inégalité (5)](https://matwbn.icm.edu.pl/ksiazki/aa/aa86/aa8643.pdf#page=4)

**Du zéro à la valeur.** Soit \(\alpha\) une racine de \(F\) la plus proche de \(\theta\). Pour toute autre racine \(\beta\), on a \(|\alpha-\beta|\le2|\theta-\beta|\). Comme les racines de \(F\) sont simples,
\[
 |F(\theta)|\ge 2^{1-r}|\theta-\alpha|\,|F'(\alpha)|.
\]
Si \(r\ge2\) et si \(a_r\) est le coefficient dominant, le Vandermonde privé de \(\alpha\) est majoré par
\[
 (r-1)^{(r-1)/2}\left(\frac{\mathcal M(F)}{|a_r|}\right)^{r-2}
\]
par Hadamard sur les lignes. Le Vandermonde complet a module \(|\operatorname{disc}(F)|^{1/2}/|a_r|^{r-1}\), avec \(|\operatorname{disc}(F)|\ge1\). Leur quotient, multiplié par \(|a_r|\), donne \(|F'(\alpha)|\ge (r-1)^{-(r-1)/2}\mathcal M(F)^{-(r-2)}\). Au degré \(1\), \(|F'|\ge1\). Cela prouve (5) pour \(F\). Pour \(P\) quelconque, factorisons dans \(\mathbb Z[X]\) avec les multiplicités. La mesure de chaque facteur est \(\ge1\) et \(\le\mathcal M(P)\), et la somme de leurs degrés avec multiplicité est \(r\). Le contenu entier a module au moins \(1\) et le facteur \(X\) a valeur \(\theta>1\). La somme des estimations pour les facteurs donne (5).

Quand la mesure de Mahler reste petite, la même estimation des distances donne aussi \(-\log|P(\theta)|\ll_\theta r(1+\log\mathcal M(P))^2\). En effet, pour un irréductible \(F\), les racines à distance \(<\min(1,(\theta-1)/2)\) de \(\theta\) ont module \(>(1+\theta)/2\) si \(1<\theta\le3\), et module \(>\theta-1\ge(1+\theta)/2\) si \(\theta\ge3\). Leur nombre est \(O_\theta(\log\mathcal M(F))\) et le minorant métrique de distance s'applique à chacune. Les autres facteurs linéaires coûtent ensemble \(O_\theta(r)\) dans le logarithme négatif. On somme ensuite sur les facteurs irréductibles comme ci-dessus.

**Profondeurs variables.** Fixons \(A>0\). Pour presque toute \(\theta>1\), quand \(L\to\infty\), on peut prendre uniformément \(L^{-A}\le\rho<1/[2(1+\theta)]\), \(L^{-A}\le\varepsilon\le1\) et toute largeur autorisée. En effet, le polynôme de (4) aurait longueur au plus une puissance fixe de \(L+1\), donc aussi mesure de Mahler au plus cette puissance. Par (5), il est impossible dès que \(\log H\ge C_{\theta,A} L\log(2L)\), avec une constante assez grande. Les polynômes constants non nuls sont également exclus par (4) pour ces hauteurs. Ainsi \(|N_M/V-1|\le\varepsilon\) pour tout \(M\). Avec (2) on obtient le comptage relatif par \(H p_L(w)\), avec erreur \(O(\varepsilon+\rho/(H\theta^L))\). Pour \(\rho=L^{-s}\), \(s>0\), l'échelle \(L\log L\) est nécessaire à constante près : si \(sL\log L\ge(1+\eta)\log H\), \(\eta>0\) fixé, alors \(H p_L(0)\to0\) et aucun entier ne peut l'approcher avec une erreur relative tendant vers zéro. Pour \(\rho\) fixe, ce dernier argument ne donne qu'une obstruction d'ordre \(L\) sur \(\log H\).

## Un même multiplicateur sur des blocs dyadiques prescrits

Pour presque toute \(\theta>1\), posons \(J_i=2^i\) et prenons des entiers \(L_i\to\infty\). Dans tout intervalle ouvert de multiplicateurs positifs, considérons les \(\lambda\) vérifiant
\[
 \max_{0\le j\le L_i}\|\lambda\theta^{J_i+j}\|_{\mathbb Z}\le L_i^{-1}
                       \qquad\text{pour tout }i\text{ assez grand} \tag{6}
\]
Cet ensemble est de mesure de Lebesgue nulle. Il a dimension de Hausdorff \(1\) si et seulement si \(L_i\log(2L_i)=o(J_i)\). Cela vaut en particulier pour \(L_i=\lfloor J_i/(\log J_i)^2\rfloor\).

**Choix imbriqués.** Fixons une base vérifiant (5), un segment initial de longueur positive et supposons \(L_i\log(2L_i)=o(J_i)\). Pour \(H_i=\lceil\exp(\sqrt{J_i L_i\log(2L_i)})\rceil\), chaque tranche de \(H_i\) premiers arrondis contient sur la queue un témoin à tolérance \(1/(2L_i)\). Cela résulte du critère de trou et de (5), puisque \(\log H_i/(L_i\log(2L_i))\to\infty\). Dans chaque cellule de longueur \(s_i=10H_i\theta^{-J_i}\) sur l'axe des \(\lambda\), on peut donc trouver dans le tiers central une amplitude \(\lambda_*\) satisfaisant le bloc à tolérance \(1/(2L_i)\). En effet, après multiplication par \(\theta^{J_i}\) ce tiers contient une tranche entière de longueur \(H_i\) à distance au moins \(1\) de ses bords. Autour de \(\lambda_*\), un segment de longueur \(r_i=(2L_i)^{-1}\theta^{-(J_i+L_i)}\) reste dans la cellule et satisfait (6) au rang \(i\), car l'erreur supplémentaire est au plus \(1/(4L_i)\).

À partir d'un rang assez grand, dans chaque parent de longueur \(r_{i-1}\), conserver \(m_i=\lfloor r_{i-1}/(4s_i)\rfloor\) tels segments de longueur \(r_i\) en utilisant une cellule sur deux. Au premier niveau on utilise la longueur du segment initial à la place de \(r_{i-1}\). Les enfants du niveau \(i\) sont espacés d'au moins \(s_i/2\), également entre parents puisque \(s_i=o(s_{i-1})\). On a
\[
 \log s_i=-J_i\log\theta+o(J_i),\qquad
 \log r_i=-J_i\log\theta+o(J_i).
\]
Le rapport \(r_{i-1}/s_i\) tend donc vers l'infini. La somme des \(\log m_i\) jusqu'au niveau \(i\) est au moins \(J_i\log\theta-o(J_i)\), en sommant les différences des termes principaux et en utilisant \(\sum_{j\le i}o(2^j)=o(2^i)\).

**Dimension.** La mesure qui distribue la masse également entre les \(m_i\) enfants donne à chaque segment de niveau \(i\) une masse \(\le\exp(-J_i\log\theta+o(J_i))\). Pour une boule de rayon \(s_i\le r<s_{i-1}\), l'espacement permet d'en rencontrer \(O(1+r/s_i)\). Sa masse est donc au plus \(r\exp(o(J_i))\). Comme \(\log(1/r)\ge(J_i/2)\log\theta-o(J_i)\), pour chaque \(\xi>0\) cette masse est \(O_\xi(r^{1-\xi})\). Le principe de distribution de masse donne la dimension \(1\). En revanche, sur tout segment borné de \(\lambda\), la condition au seul rang \(J_i\) occupe une longueur \(O(1/L_i+\theta^{-J_i})\), qui tend vers zéro. Cela donne la mesure nulle de l'ensemble vérifiant (6) à partir d'un rang quelconque.

**Nécessité pour la dimension pleine.** Si \(L_i\log(2L_i)/J_i\) a une limite supérieure positive, il existe une sous-suite sur laquelle \(\ell_i=\lfloor cJ_i/\log J_i\rfloor\le L_i\) pour un \(c>0\) que l'on peut prendre arbitrairement petit. Un multiplicateur vérifiant (6) y satisfait le bloc tronqué à profondeur \(\ell_i\) avec tolérance \(1/\ell_i\). Dans un segment fixe de multiplicateurs positifs, les premiers arrondis appartiennent à une tranche de hauteur \(H\asymp\theta^{J_i}\). En prenant \(c\) assez petit pour appliquer la loi de comptage à \(\ell_i,1/\ell_i\) avec erreur relative bornée, on obtient au plus
\[
 O\big(\theta^{J_i}(2\theta/\ell_i)^{\ell_i}\big)
 =\exp((\log\theta-c+o(1))J_i)
\]
premiers arrondis. Chacun impose un intervalle de \(\lambda\) de diamètre \(O(\theta^{-J_i})\) par le seul rang de départ. Pour tout \(\sigma>1-c/\log\theta\), les coûts en dimension \(\sigma\) sont sommables sur la sous-suite. Le limsup de ces recouvrements, qui contient les multiplicateurs de (6), a dimension au plus \(1-c/\log\theta<1\). L'argument ne donne pas sa dimension exacte dans ce régime.

Ces mêmes bases peuvent vérifier le théorème métrique imposant des excursions dans chaque fenêtre \([J,(2-\kappa)J]\). Dans le cas de dimension pleine, les blocs de (6) ont une longueur \(o(J_i)\) et laissent entre eux des intervalles non contrôlés. Ils ne donnent pas une orbite dont tous les restes tendent vers zéro, ni une convergence de la série signée. [Fenêtres métriques des excursions](Fenetres-metriques-des-excursions.md)

## Phases prescrites et dimension au voisinage du seuil

Soient \(J_i=2^i\), \(s>0\), \(b>0\). Dans tout intervalle ouvert de multiplicateurs \(t>0\), considérons les \(t\) tels qu'à tout \(i\) assez grand
\[
       \|t\theta^{J_i+j}-v_{i,j}\|_{\mathbb Z}\le bL_i^{-s}
                    \qquad(0\le j\le L_i). \tag{7}
\]
Les \(v_{i,j}\) forment un tableau réel arbitraire fixé. Pour presque toute \(\theta>1\), il existe \(c_*(\theta,s,b)>0\) tel que, lorsque \(L_i\log(2L_i)/J_i\to c\) avec \(0<c<c_*\), la dimension de Hausdorff de (7) vaut exactement
\[
                         1-\frac{2sc}{\log\theta}. \tag{8}
\]
Si le quotient tend vers zéro et \(L_i\to\infty\), la dimension vaut \(1\). Dans ces énoncés les constantes du comptage sont indépendantes du tableau.

**Comptage avec phases.** On demande \(|t\theta^j-v_j-m_j|\le\rho\). Dans (1), \(v\) désignant toujours le vecteur des puissances, cela translate le tube de \(- (v_0,\ldots,v_L)+v_0v\) pour garder la même première tranche d'entiers. On peut réduire chaque phase modulo \(1\) avant ce calcul. Les volumes, l'unicité à premier entier fixé et le critère (4) sont inchangés. La preuve métrique contrôle tous les translatés du corps, même lorsque celui-ci est remplacé par le tube d'une sous-fenêtre. Le cas \(c=0\) suit ainsi de la même construction emboîtée, avec demi-tolérance \(bL_i^{-s}/2\) et des segments de longueur proportionnelle à \(L_i^{-s}\theta^{-J_i-L_i}\).

**Multiplicité à chaque niveau pour \(c>0\).** Écrivons \(v_*=\log\theta\). Un premier entier au niveau \(i-1\) localise \(t\) dans un intervalle de diamètre \(O(\theta^{-J_{i-1}})\). Après multiplication par \(\theta^{J_i}\), une tranche de hauteur \(\exp((v_*/2+o(1))J_i)\) couvre cet intervalle. À l'inverse, même dans le tiers central d'un parent de longueur \(bL_{i-1}^{-s}\theta^{-J_{i-1}-L_{i-1}}/2\), il tient une tranche entière de cette même hauteur logarithmique. Prenons \(c_*\) assez petit pour appliquer la loi de comptage à ces deux tranches avec erreurs relatives \(\le1/2\), également à demi-tolérance. Comme \(\log p_{L_i}(0)=-scJ_i+o(J_i)\), il y a au plus \(\exp((v_*/2-sc)J_i+o(J_i))\) prolongements du premier entier d'un parent. Chaque parent de la construction inférieure possède au moins autant de prolongements au sens du même exposant logarithmique. En centrant sur chaque témoin à demi-tolérance un segment de longueur \(bL_i^{-s}\theta^{-J_i-L_i}/2\), les segments enfants restent dans le parent et satisfont (7). Les centres de premiers entiers distincts sont séparés de \((1-o(1))\theta^{-J_i}\). On garde le même nombre d'enfants dans tous les parents de chaque niveau. Tous les \(o(J_i)\) utilisés ici sont uniformes en leur position.

Puisque \(\sum_{j\le i}J_j=2J_i+O(1)\), le nombre d'intervalles nécessaires au niveau \(i\) est au plus \(\exp((v_*-2sc)J_i+o(J_i))\). Le premier niveau est fixé arbitrairement, ce qui coûte un facteur constant sur un segment initial borné. Chaque intervalle a un diamètre \(O(\theta^{-J_i})\), d'où la majoration de dimension dans (8), y compris après réunion sur les premiers niveaux. Pour le minorant, la mesure uniforme de l'arbre donne à chaque enfant de niveau \(i\) une masse au plus \(\exp(-(v_*-2sc)J_i+o(J_i))\).

**Échelles intermédiaires.** Prenons un intervalle de longueur \(\theta^{-J_i}\le h<\theta^{-J_{i-1}}\) et posons \(u=J_i^{-1}\log(h\theta^{J_i})\in[0,v_*/2]\). Tous les enfants qu'il rencontre donnent des entiers dans une tranche de hauteur \(H=O(1+h\theta^{J_i})\), que l'on peut choisir comparable à \(1+h\theta^{J_i}\). Fixons une constante \(C=C_{\theta,s,b}\) assez grande pour la loi relative, et prenons le plus grand \(\ell\le L_i\) avec \(C\ell\log(2\ell)\le\log H\), si un tel indice existe. Le préfixe correspondant est admissible à tolérance \(b\ell^{-s}\). Pour \(\ell\) grand son comptage est \(O(H(2b\theta\ell^{-s})^\ell)\). Pour \(\ell\) borné, la borne \(O(H)\) suffit. Ainsi le logarithme du nombre d'enfants rencontrés, lorsqu'il est non nul, est majoré par
\[
   \big[u-s\min(c,u/C)\big]J_i+o(J_i)
\]
uniformément en \(h\) et dans la position de l'intervalle. En effet, passer de \(\ell\) à \(\ell+1\) coûte \(O(\log(2L_i))\) dans \(\ell\log(2\ell)\), et les termes linéaires en \(\ell\) valent \(o(J_i)\). Pour \(c_*<v_*/(2C)\) et \(2sc_*<v_*\), on a \(\min(c,u/C)\ge 2cu/v_*\). La masse de l'intervalle est donc \(\le h^{1-2sc/v_*}\exp(o(J_i))\). Comme \(|\log h|\ge v_*J_i/2\), cela donne la condition de Frostman pour chaque exposant strictement inférieur à (8).

**Pour toute base transcendante fixée.** Il existe une suite \(L_i=L_i(\theta,s,b)\to\infty\) pour laquelle (7) a dimension \(1\) pour chaque tableau. Pour le voir, fixons d'abord \(L\) et une tolérance positive \(\rho\) assez petite. Si une tranche de hauteur \(H\) est vide, la platitude, à \(w=0\), impose \(\|P\|_1\le F_{L+1}/(2\rho)\) et \(|P(\theta)|\le F_{L+1}/H\) pour un polynôme entier non nul de degré \(\le L\). Pour \(\theta\) transcendante, le minimum de ces valeurs sur la famille finie est strictement positif dès qu'elle est non vide. Il existe donc une hauteur \(H(L)\) uniforme dans toutes les phases pour \(\rho=bL^{-s}/2\). On peut prendre \(H(L)\) croissante en la remplaçant par ses maxima successifs. Choisissons \(L_i\to\infty\) si lentement que \(\log H(L_i)+L_i\le\sqrt{J_i}\) pour tout \(i\) assez grand. La construction de dimension pleine s'applique avec des cellules de longueur \(10H(L_i)\theta^{-J_i}\). Ce choix dépend de la base et ne fournit aucune vitesse universelle pour \(L_i\).

À profondeur fixée, la hauteur \(H(L)\) précédente a aussi une preuve élémentaire. Prendre \(t=m+v_0\) impose exactement la première phase. Ensuite \((m\theta,\ldots,m\theta^L)\) modulo \(\mathbb Z^L\) est dense par Kronecker. Un préfixe fini est donc un \(\rho\)-réseau du tore pour la distance du maximum, et tout translaté d'un tel préfixe l'est encore. Cela donne l'uniformité pour toutes les premières tranches et tous les tableaux.

**Deux bases explicites.** Pour \(\theta=\pi\), le corollaire 3.2 de Waldschmidt borne \(-\log|P(\pi)|\) par \(O_A(L^2(\log L)^2)\) pour \(1\le\deg P\le L\) et des coefficients de module \(\le L^A\). Pour \(\theta=e\), son corollaire 3.9 donne \(O_A(L^2(\log L)^3/(\log\log L)^2)\). On applique les mesures de transcendance avec un majorant polynomial de la hauteur des coefficients et \(N=L\) comme majorant du degré. Les directions de platitude à tolérance \(bL^{-s}/2\) ont justement cette hauteur polynomiale. Par conséquent, dans les deux bases on peut imposer dans (7), avec dimension \(1\),
\[
                 J_i=2^i,\qquad L_i=\left\lfloor\frac{2^{i/2}}{i^2}\right\rfloor
\]
aux rangs assez grands. En effet, chacun des deux coûts précédents est \(o(J_i)\), et l'on peut prendre \(\log H_i=o(J_i)\) strictement supérieur à ce coût majoré d'une constante appropriée. Les bornes de Waldschmidt sont publiées ; leur application à des blocs simultanés suit de la construction ci-dessus. [Waldschmidt, corollaires 3.2 et 3.9](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/JAustralMS25-1978-445-465.pdf)

**Sommes signées dans les blocs où tous les termes tendent vers zéro.** Prenons \(0<s<1\), \(b=1/10\), \(\lambda=2t\), et attribuons cycliquement aux \(i\) les quatre couples \((e_i,\delta_i)\in\{-1,1\}^2\). Prescrivons \(v_{i,j}=\delta_i e_i^{J_i+j}L_i^{-s}\). Dans tous les blocs, \(\|\lambda\theta^{J_i+j}\|_{\mathbb Z}\le(11/5)L_i^{-s}\) pour tout \(j\). Pour \(x=e_i\theta\), les sinus à l'ordonnée \(y=\pi\lambda\) satisfont pourtant, aux grands \(i\),
\[
 \delta_i\sin\big(\pi\lambda x^{J_i+j}\big)\ \ge\ c_1 L_i^{-s}
       \quad(0\le j\le L_i),\qquad
 \delta_i\sum_{j=0}^{L_i}\sin\big(\pi\lambda x^{J_i+j}\big)
       \ \ge\ c_1 L_i^{1-s}
\]
avec \(c_1>0\) absolu, par l'encadrement élémentaire de \(\sin z\) près de zéro. Pour le même \(\lambda\), les accroissements des sommes partielles ont ainsi des sous-suites tendant vers \(+\infty\) et vers \(-\infty\), à chacune des deux abscisses. En particulier les sommes partielles sont non bornées. Cela se produit sur un ensemble de dimension (8) pour presque toute base dans le régime indiqué, et de dimension \(1\) pour **chaque** base transcendante avec des longueurs choisies comme au paragraphe précédent. Il s'agit de distances petites sur les blocs indiqués. Le contrôle de tous les rangs, nécessaire au problème de Pisot–Vijayaraghavan, reste ouvert pour une base transcendante exceptionnelle.
