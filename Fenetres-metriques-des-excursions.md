# Une proportion d'excursions avant le rang \(2J\)

Fixons \(1<a<b\), \(1\le C<\infty\) et \(0<\rho<1/[2(1+b)^2]\). Il existe \(\kappa,\delta>0\) et un ensemble \(\mathcal E\subset[a,b]\) de dimension de Hausdorff strictement inférieure à \(1\) tels que, pour tout \(\theta\in[a,b]\setminus\mathcal E\) et tout entier \(J\) assez grand,
\[
 \min_{1\le t\le C}
 \#\{J\le n\le\lfloor(2-\kappa)J\rfloor :
                   \|t\theta^n\|_{\mathbb Z}>\rho\}\ \ge\delta J. \tag{1}
\]
Le seuil sur \(J\) est commun à tous les \(t\) de l'intervalle. La mesure ici est celle des bases \(\theta\). Le résultat est démontré sur papier. Le comptage classique de type Erdős–Kahane énumère les pas où la prédiction du prochain entier peut échouer. Sur une fenêtre partant de \(J\), le nombre de couples initiaux croît avec \(J\). On contrôle ce nombre en testant une première partie de la fenêtre par des intégrales oscillantes. [Comptage sur un préfixe](Approximations-rationnelles.md#une-base-de-liouville-qui-exclut-toute-orbite-tendant-vers-les-entiers) · [Shmerkin, propositions 2.2 et 2.3](https://arxiv.org/pdf/1303.3992#page=9)

## Les deux premiers arrondis

Écrivons \(t\theta^n=u_n+e_n\), avec \(u_n\) entier le plus proche, \(e_n\in[-1/2,1/2]\), et fixons une convention aux demi-entiers. Les entiers sont positifs. Pour \(J\le n\) et \(\theta\in[a,b]\),
\[
 u_{n+2}-u_{n+1}^2/u_n
   =-e_{n+2}+2\theta e_{n+1}-\theta^2 e_n
       -(\theta e_n-e_{n+1})^2/u_n .
\]
Si les trois restes ont module \(\le\rho\), le défaut a module au plus \((1+b)^2\rho+O_b(a^{-J})<1/2\) sur la queue. Les deux premiers entiers déterminent donc le troisième par arrondi. Sans contrainte sur les trois restes, le nombre de choix est au plus une constante \(M_b\), par la même identité avec \(1/2\) à la place de \(\rho\).

Pour \(u=u_J\) fixé, nécessairement \(a^J/2\le u\le2Cb^J\) pour \(J\) grand et
\[
 \theta\in I_u=[a,b]\cap
 [((u-1/2)/C)^{1/J},(u+1/2)^{1/J}].
\]
La longueur de \(I_u\) est \(O_{a,b,C}(1/J)\), par quotient des extrémités puis logarithme. Comme \(|u_{J+1}-u\theta|\le(1+b)/2\), il y a \(O(1+u/J)=O(u/J)\) valeurs possibles de \(v=u_{J+1}\). Au rang terminal \(N\ge J+1\), le mot entier localise \(\theta\) autour de \(u_N/u_{N-1}\), avec un rayon au plus \((1+b)/(2u_{N-1})\). Pour \(N/J\) dans un compact de \([1,\infty)\), ce rayon est \(O_{a,b,C}(u^{-N/J})\), car \(u_{N-1}\gg \theta^N\) et \(\theta^J\ge(u-1/2)/C\).

Ce premier comptage donne déjà, pour \(N=2J+D\), \(0\le D=O(J)\), une mesure \(O(a^{-D}/(1+D))\) des bases admettant une fenêtre sans excursion. En effet, chaque couple produit un seul mot et on somme \(J^{-1}u^{-1-D/J}\) pour \(a^J/2\le u\le 2Cb^J\). La comparaison avec l'intégrale donne la borne, y compris \(D=0\) où le logarithme du rapport des bornes est \(O(J)\). Borel–Cantelli suffit pour \(D=\lceil K\log J\rceil\) si \(K\log a>1\). Des sous-intervalles à bornes rationnelles donnent la condition locale \(K\log\theta>1\) pour presque toute base. La preuve suivante améliore le coefficient principal \(2\).

## Un exposant d'oscillation indépendant du degré

Fixons \(1<a_0<a<b<b_0\) et un entier \(D_0\). Il existe \(A<\infty\) et \(\nu>0\), dépendant de \([a_0,b_0]\) et de \(D_0\), tels que pour tout intervalle \(I\subset[a_0,b_0]\), tout \(y\ge2\) et tout polynôme entier non constant \(P\) de degré \(d\) à coefficients de module \(\le D_0\),
\[
 \left|\int_I e^{2\pi i yP(x)}\,dx\right|\le A(d+1)y^{-\nu}. \tag{2}
\]

Écrivons \(P'(x)=d x^{d-1}Q(1/x)\). Le coefficient constant de \(Q\) est le coefficient dominant de \(P\), de module au moins \(1\). Tous les coefficients de \(Q\) ont module \(\le D_0\). Dans la famille de séries réelles \(\sum q_j w^j\) avec ces deux bornes, toute suite possède, par extraction diagonale, une sous-suite convergeant avec toutes ses dérivées sur les compacts du disque unité. Par conséquent, il existe \(m\ge1,\eta>0\) tels que
\[
 \max_{0\le j\le m}|Q^{(j)}(w)|\ge\eta
       \qquad(1/b_0\le w\le 1/a_0)
\]
pour toute la famille. Sinon une limite posséderait un zéro d'ordre infini dans ce segment alors que \(|Q(0)|\ge1\).

Les dérivées jusqu'à l'ordre \(m+1\) sont uniformément bornées sur ce segment. On peut le découper en un nombre borné d'intervalles sur chacun desquels une même dérivée \(Q^{(j)}\), \(j\le m\), garde son module \(\ge\eta/2\). Si \(j=0\), le sous-niveau \(|Q|\le z\) y est vide pour \(0<z<\eta/2\). Si \(j\ge1\) et si ce sous-niveau a mesure \(l>0\), il contient \(j+1\) points séparés deux à deux d'au moins \(l/(4j)\), en supprimant après chaque choix un intervalle de longueur \(l/(2j)\). La différence divisée d'ordre \(j\) en ces points a module \(O_j(z/l^j)\) et vaut \(Q^{(j)}(\zeta)/j!\) pour un \(\zeta\) de l'intervalle. Ainsi le sous-niveau total a mesure \(O(z^{1/m})\). Le changement \(x=1/w\) préserve ce majorant à une constante près.

Prenons \(z=y^{-1/2}\). Sur le complément du sous-niveau, \(|P'|\ge d x^{d-1}z\ge z\). Les frontières intérieures satisfont \(P'(x)=\pm d z x^{d-1}\) et on coupe aussi aux zéros de \(P''\). Cela donne \(O(d+1)\) intervalles sur lesquels \(P'\) est monotone, de signe constant. Les cas de polynômes constants dans ces équations se traitent directement. L'intégration par parties sur chaque intervalle coûte \(O(1/(yz))\), par monotonie de \(1/P'\). On obtient (2), par exemple avec \(\nu=1/(2m)\), en ajustant la constante pour les petites valeurs de \(y\).

## Tester les couples sur les \(\lfloor\gamma J\rfloor\) premiers pas

Choisissons \(b_0>b\) assez proche pour que \(2\rho b_0^2<1\). Il existe \(\tau>0\) et un polynôme trigonométrique réel \(g\ge0\), de degré fixé \(D_0\), tel que
\[
 g(x)\ge1\ \text{si }\|x\|_{\mathbb Z}\le\rho+2\tau,\qquad
 \mu=\int_0^1g(x)\,dx<b_0^{-2}.
\]
Pour le construire, prendre une fonction continue égale à \(1\) sur cet arc, nulle hors d'un arc légèrement plus grand, de moyenne \(<b_0^{-2}\), puis l'approcher uniformément par un polynôme trigonométrique en ajoutant l'erreur uniforme au résultat. Posons \(D_1=\max(1,\sum_j|\widehat g(j)|)\).

Fixons un entier \(H\le J/2\), un ensemble \(S\subset[J,N]\cap\mathbb Z\) de \(s\) rangs autorisés à faire excursion, et \(u=u_J\). Notons \(G=\{j:1\le j\le H,\ J+j\notin S\}\) et supposons \(J+H\le N\). Pour tout \(v\) pouvant apparaître dans un couple pour ce \(S\), il existe \(\theta_v\in I_u\) et \(\xi=e_J\in[-1/2,1/2]\) tels que \(\|(u+\xi)\theta_v^j\|_{\mathbb Z}\le\rho\) pour \(j\in G\). Choisissons une grille des \(\xi'\) de pas \(\le\tau b_0^{-H}\), de cardinal \(O_\tau(b_0^H)\). Pour un point de cette grille voisin de \(\xi\), tout \(x\) à distance \(\le c_\tau/(u H b_0^H)\) de \(\theta_v\) vérifie \(\|(u+\xi')x^j\|_{\mathbb Z}\le\rho+2\tau\) pour \(j\in G\), par le théorème des accroissements finis. Ces petits intervalles restent dans \([a_0,b_0]\) pour \(J\) grand et ont une multiplicité de recouvrement \(O_b(1)\), car \(|v-u\theta_v|\le(1+b)/2\). Leur réunion est contenue dans \(I_u^+\), élargissement de \(I_u\) de ce petit rayon, de longueur \(O(1/J)\).

Pour un point fixé \(\xi'\), le développement de Fourier fini et (2) donnent
\[
 \int_{I_u^+}\prod_{j\in G} g((u+\xi')x^j)\,dx
 \le |I_u^+|\mu^{|G|}+ A'(H+1)D_1^H u^{-\nu}.
\]
En effet, chaque multi-indice de fréquences non nul produit un polynôme non constant \(\sum_{j\in G} h_j X^j\) de coefficients entiers bornés par \(D_0\). Le seul terme constant a coefficient \(\mu^{|G|}\). En sommant sur la grille et en divisant par la longueur des petits intervalles autour des témoins, on majore le nombre de \(v\) par
\[
 O\!\left(uH b_0^{2H}
       [J^{-1}\mu^{H-s}+(H+1)D_1^H u^{-\nu}]\right). \tag{3}
\]

Il existe \(\gamma,c,\delta_0>0\) tels que, avec \(H=\lfloor\gamma J\rfloor\) et \(s\le\delta_0 J\), (3) soit \(\le u e^{-cJ}\) pour \(J\) assez grand, uniformément en \(S,u\). D'abord choisir \(0<\gamma<1/4\) tel que \(\gamma\log(b_0^2D_1)<\nu\log a/2\) pour la seconde contribution. Puis choisir \(0<\delta_0<\gamma/2\) tel que \(\delta_0|\log\mu|<-\gamma\log(b_0^2\mu)/2\) pour la première. Les facteurs polynomiaux en \(J\) sont absorbés par les deux marges exponentielles.

## Recouvrement final et dimension exceptionnelle

Prenons \(N=\lfloor(2-\kappa)J\rfloor\), avec \(0<\kappa<1/4\), et \(0<\delta\le\delta_0\). Le nombre de supports de cardinal \(\le\delta J\) dans les \(N-J+1\le J+1\) rangs est \(\le\exp(J[h(\delta)+o(1)])\), où \(h(\delta)=-\delta\log\delta-(1-\delta)\log(1-\delta)\) pour \(0<\delta<1/2\). Pour un support donné et un couple initial, la prédiction par arrondi ne laisse plusieurs choix qu'aux pas dont le triplet rencontre \(S\). Il y en a au plus \(3s\), d'où au plus \(M_b^{3s}\) mots. Prenons \(\delta\) assez petit pour que \(h(\delta)+3\delta\log M_b<c/4\). Par (3), pour \(u\) fixé il reste au plus \(u e^{-cJ/2}\) mots sur la queue, chacun fournissant un intervalle de longueur \(O(u^{-N/J})\).

Soit \(0<\sigma<1\) assez proche de \(1\). Le coût en dimension \(\sigma\) de ces intervalles est au plus
\[
 O\!\left(e^{-cJ/2}\sum_{a^J/2\le u\le2Cb^J}
                            u^{1-\sigma N/J}\right)
 \ \ll\ J\exp\!\left(-cJ/2+[2-\sigma(2-\kappa)]J\log b\right).
\]
Choisissons d'abord \(\kappa>0\) assez petit, puis \(\sigma<1\) assez proche de \(1\), pour que le dernier exposant soit \(\le-cJ/4\). La série des coûts converge et les diamètres tendent uniformément vers zéro. Le limsup des mauvais ensembles a donc dimension au plus \(\sigma<1\). Hors de ce limsup, tout multiplicateur de \([1,C]\) fait plus de \(\delta J\) excursions dans chaque fenêtre assez tardive, ce qui prouve (1).

Le compromis fourni par ce crible se lit aussi pour une extrémité \(\lfloor \alpha J\rfloor\) fixée, \(1<\alpha<2\). Posons \(A=-\log(b_0^2\mu)>0\) et \(B=\log(b_0^2D_1)>0\). Il suffit que
\[
 (2-\alpha)\log b<
   \sup_{0<\gamma<\alpha-1}\min\{A\gamma,\ \nu\log a-B\gamma\}. \tag{4}
\]
En effet, les deux expressions du minimum sont les gains exponentiels de (3) quand \(s=0\). Une inégalité stricte laisse la place à \(s\le\delta J\), au choix de leurs positions et à une dimension \(\sigma<1\). Le supremum est obtenu, ou approché si c'est une borne de l'intervalle, en prenant \(\gamma=\min(\alpha-1,\nu\log a/(A+B))\). Il dépend du majorant trigonométrique et de l'estimation oscillante utilisés.

Sur \([a,b]\), on peut prendre \(C\ge b\). Tout \(\lambda\ne0\) s'écrit alors en module \(t\theta^h\) avec \(1\le t<\theta\), \(h\in\mathbb Z\). En démarrant la fenêtre normalisée en \(J+h\) et en soustrayant \(h\) aux indices, on obtient (1) pour \(\lambda\), par exemple avec \(\kappa/2,\delta/2\), et un seuil sur \(J\) qui peut dépendre de \(\lambda\). Il en résulte en particulier une obstruction à la convergence de la série \(\sum_n\sin(y(\pm\theta)^n)\) à toute ordonnée \(y\ne0\), par son terme général.

## Limite inférieure donnée par Dirichlet

Lorsque \(C\ge b\), un obstacle à une fenêtre trop courte vaut pour **chaque** base \(\theta\in[a,b]\). Il tient compte de la liberté de choisir un multiplicateur réel. Fixons \(H\ge1\), posons \(v=(1,\theta,\ldots,\theta^H)\) et prenons dans \(\mathbb R^{H+1}\) le corps convexe symétrique
\[
 \mathcal K=[-T,T]v+[-\rho,\rho]^{H+1},\qquad
 T=\frac{2H}{\rho^H\sum_{i=0}^H\theta^i}.
\]
Son volume est \((2\rho)^{H+1}+2T(2\rho)^H\sum_{i=0}^H\theta^i\). En effet, dans la formule du volume d'un zonotope, omettre le générateur du segment redonne le cube ; omettre le générateur de l'axe \(i\) donne le terme \(2T(2\rho)^H\theta^i\). [Formule des mineurs et volume des fenêtres](Distribution-des-multiplicateurs-sur-une-base-fixee.md)

Le réseau des \(m\in\mathbb Z^{H+1}\) tels que \(m_0\in H\mathbb Z\) a covolume \(H\). Comme \(\operatorname{vol}(\mathcal K)>2^{H+1}H\), le théorème de Minkowski fournit un vecteur non nul de ce réseau et un réel \(w\) tels que \(|w|\le T\) et \(|w\theta^i-m_i|\le\rho\) pour \(0\le i\le H\). Si \(m_0=0\), les inégalités \(|m_{i+1}-\theta m_i|\le(1+\theta)\rho<1\) imposent successivement \(m_1=\cdots=m_H=0\). Ainsi \(|w|\ge H-\rho\). Posons \(J=\lfloor\log_\theta|w|\rfloor\) et \(t=|w|\theta^{-J}\). On a \(J\to\infty\), \(1\le t<\theta\le C\) et \(\|t\theta^n\|_{\mathbb Z}\le\rho\) sur toute la fenêtre \([J,J+H]\). Enfin,
\[
 J\le\frac{H\log(1/(\rho\theta))+\log(2H)}{\log\theta}.
\]
Ainsi, pour tout \(\zeta<\log\theta/\log(1/(\rho\theta))\), il existe des départs arbitrairement tardifs où un multiplicateur normalisé évite toute excursion jusqu'à \(\lfloor(1+\zeta)J\rfloor\). Le multiplicateur peut varier avec le départ. Ce minorant et la condition suffisante (4) encadrent le coefficient optimal, dont la valeur reste ouverte ici.

La dépendance de \(\kappa\) au compact est nécessaire à la tolérance \(\rho_B=1/[8(1+B)^2]\) du comptage initial. En effet, sur \([B-1,B]\), la quantité \(\log\theta/\log(1/(\rho_B\theta))\) tend uniformément vers \(1\) quand \(B\to\infty\). Ainsi, pour tout \(0<\kappa<1\) fixé, sur chacun de ces compacts assez grands et pour **toutes** ses bases, certaines fenêtres allant jusqu'à \(\lfloor(2-\kappa)J\rfloor\) restent sans excursion à des départs arbitrairement tardifs, avec \(1\le t<\theta\).
