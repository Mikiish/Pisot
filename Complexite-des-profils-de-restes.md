# Combien de profils distinguent les fenêtres de restes ?

Soient \(\theta>1\) transcendante, \(\lambda\ne0\), \(a_k\in\mathbb Z\) et \(r_k=\lambda\theta^k-a_k\to0\). Fixons un entier \(A\ge1\) et un réel \(\sigma>0\) tels que
\[
 \Delta=\log(A+1)-(1+\sigma)\log\theta>0 .
\]
Pour la largeur \(d\), posons \(N=\lceil\sigma d\rceil\), \(c=1/(1+\theta)\), et considérons les fenêtres réelles
\[
 v_m=(r_{m+i})_{0\le i<d},\quad m\ge N,\qquad
 {\cal V}_d=\{v_m:m\ge N\}.
\]
Deux contraintes sur papier portent sur **chaque** largeur assez grande. Tout recouvrement de \({\cal V}_d\) à un petit rayon fixe en norme \(\ell^1\) a au moins un nombre linéaire de centres. Par ailleurs, une fenêtre échappe à chaque famille prescrite de modèles périodiques dont les sommes de chiffres se codent à un coût sous-linéaire en \(d\). Dans les deux cas, on peut chercher les témoins jusqu’à un rang fini qui dépend des petites valeurs des polynômes en \(\theta\).

## Ce que détectent les progressions de premiers arrondis

Pour \(4\rho(1+\theta)<1\), reprenons \(A_L^\rho\), l’ensemble des entiers \(h\) tels qu’il existe \(s\) avec \(|s-h|\le\rho\) et \(\|s\theta^j\|_{\mathbb Z}\le\rho\) pour \(1\le j\le L\). Pour chaque \(h\in\mathbb Z\) et tout entier \(q\ge1\), la densité uniforme dans les intervalles d’entiers vérifie l’identité
\[
 d\left(\bigcap_{k=0}^q (A_L^\rho-kh)\right)
        = q^L\, d\left(A_L^{\rho/q}\cap(A_L^{\rho/q}-h)\right).
\]
En effet, le domaine des phases est la projection sur le tore du zonotope \(Z=\Pi([-\rho,\rho]^{L+1})\), où \(\Pi(x)_j=x_j-\theta^jx_0\). Il n’a pas de recouvrement avec ses translatés entiers non triviaux. Chaque arête de pas \(h\) a aussi un unique relèvement \(v=(h\theta^j-d_j)_{1\le j\le L}\) lorsque la rencontre est possible. Deux choix donneraient une suite de différences entières \(k_0=0\) et \(|k_{j+1}-\theta k_j|\le4\rho(1+\theta)<1\), d’où \(k_j=0\) partout. Si aucune arête ne peut se relever, les deux membres sont nuls. Sinon, toutes les arêtes d’une progression utilisent \(v\). Par convexité, \(\bigcap_{k=0}^q(Z-kv)=Z\cap(Z-qv)\). L’homothétie de rapport \(q\) envoie \((Z/q)\cap((Z/q)-v)\) sur cette intersection. L’équidistribution des phases entières sur le tore donne l’identité des densités, y compris si l’intersection est vide ou de volume nul. [Relèvements et covariogramme](Distribution-des-multiplicateurs-sur-une-base-fixee.md#deux-premiers-arrondis-séparés-de-h)

Plus généralement, fixons des pas entiers \(h_i\) et des longueurs entières \(q_i\ge1\), \(1\le i\le s\). Supposons qu’à **chaque** \(L\) on puisse translater dans \(A_L^\rho\) tous les \(\sum_i k_i h_i\), \(0\le k_i\le q_i\), la translation pouvant dépendre de \(L\). Chaque arête de direction \(i\) possède les mêmes différences entières \(d_{i,j}\), \(d_{i,0}=h_i\), compatibles d’une longueur à la suivante. L’intervalle des amplitudes possibles d’une arête a longueur au plus \(4\rho\theta^{-L}\). À la limite, il détermine un \(t_i\) unique et des erreurs \(E_{i,j}=t_i\theta^j-d_{i,j}\) satisfaisant
\[
                         \sup_{j\ge0}\ \sum_{i=1}^s q_i |E_{i,j}|\ \le\ 2\rho .
                         \tag{B}
\]
En effet, pour tout \(j\) fixé, comparons deux sommets de la boîte extrémaux pour \(\sum k_i E_{i,j}\). Les différences de leurs erreurs au rang \(j\) sont de module au plus \(2\rho\). En suivant les arêtes, chaque différence d’erreurs converge vers \(E_{i,j}\) avec le signe d’orientation de l’arête, car l’amplitude d’une arête est à distance au plus \(4\rho\theta^{-L}\) de \(t_i\). À la limite on obtient (B).

Réciproquement, si des amplitudes et des entiers de rang initial \(d_{i,0}=h_i\) satisfont (B) avec une inégalité stricte, chaque longueur admet un ensemble de translations de densité positive. Pour \(0\le j\le L\), on choisit l’erreur de la translation de façon à centrer l’intervalle des valeurs \(\sum_i k_iE_{i,j}\) dans \([-\rho,\rho]\). Les marges sont strictes. La projection par \(\Pi\) de ces choix contient donc un ouvert non vide. L’équidistribution fournit des entiers réalisant simultanément la boîte.

Il y a une contrainte entière si les \(t_i\) sont indépendants sur \(\mathbb Q\). Tous les \(\sum k_i h_i\) sont alors distincts. En effet, en cas de collision, leur différence donnerait des coefficients entiers \(b_i\) non tous nuls, \(|b_i|\le q_i\), avec \(\sum b_i h_i=0\). La suite \(u_j=\sum_i b_i d_{i,j}\) aurait \(u_0=0\) et \(|u_j-(\sum_i b_i t_i)\theta^j|\le2\rho\) par (B). L’inégalité \(|u_{j+1}-\theta u_j|<1\) la maintient en zéro à tout rang. Ainsi \(\sum_i b_i t_i=0\), contradiction. On obtient
\[
               \prod_i(q_i+1)\le 1+\sum_i q_i |h_i| .
\]
Pour des pas \(h_i=a_{n+s_i}\) d’une même orbite transcendante et des décalages distincts \(s_i\ge0\), les amplitudes \(t_i=\lambda\theta^{n+s_i}\) sont indépendantes ; elles sont les relèvements uniques dès que toute la queue des restes est de module \(<2\rho\).

La longueur seule des progressions ne suffit pas en général. Pour toute base de Salem \(\tau\) et tout entier \(q\), le théorème de Salem donne un \(t>0\) tel que \(\sup_{j\ge0}\|t\tau^j\|_{\mathbb Z}<\rho/q\) (il suffit de partir d’une tolérance strictement plus petite). On peut décaler pour que \(t>1\). Avec \(h\) l’entier le plus proche de \(t\), **tous** les \(0,h,\ldots,qh\) appartiennent à \(\bigcap_L A_L^\rho\), par les amplitudes \(kt\). Pourtant \(\tau\) ne possède aucune orbite non nulle à restes tendant vers zéro, par le critère pour les bases algébriques. Le pas peut changer avec \(q\). Cet exemple concerne l’existence de progressions et ne fait pas intervenir la formule de densité pour les bases transcendantes. [Smyth, proposition 4](https://webhomes.maths.ed.ac.uk/~chris/papers/Salem_survey290115.pdf#page=5) · [Kwapisz, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

## Séparation des mots et entropie d’un recouvrement

Soit \(x=(x_i)_{i<d}\in\{0,\ldots,A\}^d\), et posons \(z_x=\lambda\sum_{i<d}x_i\theta^i\). Enregistrons l’intervalle semi-ouvert de longueur \(c\theta^{-N}\) qui contient \(z_x\), sur la grille d’origine zéro. Il y a au plus \(C_{\lambda,\theta,A}\theta^{d+N}\) cases occupées. Deux mots distincts \(x,y\) dans la même case donnent \(0<|z_x-z_y|\theta^N<c\), par transcendance. Au premier rang \(m>N\) où la valeur absolue atteint \(c\), elle est encore strictement inférieure à \(\theta c=1-c\). Puisque les \(a_{m+i}\) sont entiers,
\[
 \left\|(x-y)\cdot v_m\right\|_{\mathbb Z}
   =\left\|(z_x-z_y)\theta^m\right\|_{\mathbb Z}\ \ge c . \tag{1}
\]
Notons \(T_d\) le plus grand de ces premiers rangs sur les paires dans une même case, et \(T_d=N\) s’il n’y en a pas. Tous les résultats de cette note valent déjà pour \(N\le m\le T_d\). Pour un \(d\) fixé, cet horizon est fini. Le premier rang est au plus \(\lceil\log_\theta(c/(|\lambda|D_d))\rceil\), où \(D_d=\min |P(\theta)|\) sur les polynômes entiers non nuls de degré \(<d\) et de hauteur au plus \(A\). Le caractère linéaire en \(d\) de l’horizon demanderait une minoration exponentielle de \(D_d\).

Prenons \(0\le\eta<c/A\), et un entier \(D\) tel que \(1/D<c-A\eta\). Soient \(w_1,\ldots,w_K\in\mathbb R^d\) les centres d’un recouvrement de toutes les fenêtres \(v_m\), \(N\le m\le T_d\), par des boules fermées de rayon \(\eta\) en norme \(\ell^1\). On peut adjoindre à la case de \(z_x\), pour chaque \(w_j\), la case de longueur \(1/D\) sur le cercle qui contient \(\sum_i(x_i-A/2)w_{j,i}\bmod1\). On choisit une case centrée en zéro. Ce code est injectif. En effet, si \(v_m\) sépare deux mots par (1), un centre qui le couvre satisfait
\[
 \|(x-y)\cdot w_j\|_{\mathbb Z}\ge c-A\|w_j-v_m\|_1\ge c-A\eta>1/D .
\]
Il s’ensuit que
\[
        K\log D\ \ge\ d\Delta-O_{\lambda,\theta,A,\sigma}(1). \tag{2}
\]
En particulier toute famille maximale de fenêtres deux à deux distantes de plus de \(\eta>0\) contient au moins ce nombre de centres après division par \(\log D\). Aucune hypothèse de séparation entre leurs indices n’est requise.

Une version pondérée tient compte de l’énergie propre à chaque centre. Pour tout \(p\ge1\) on a
\[
          \sum_{j=1}^K\min\{1,\|w_j\|_2^{2p}\}
               \ \ge\ c_{p,A,D}\bigl(d\Delta-O_{\lambda,\theta,A,\sigma}(1)\bigr). \tag{3}
\]
Pour le voir, choisissons les \(x_i\) indépendants et uniformes. Le code injectif et la sous-additivité de l’entropie donnent \(d\Delta-O(1)\le\sum_j H_j\), où \(H_j\) est l’entropie de la case au centre \(w_j\). Pour \(V=\|w_j\|_2^2>0\), la probabilité \(q\) de quitter la case centrale est au plus \(2\exp[-1/(2D^2 A^2V)]\) par l’inégalité de Hoeffding appliquée à la somme centrée sur la droite. L’entropie vérifie \(H_j\le -q\log q-(1-q)\log(1-q)+q\log(D-1)\) et \(H_j\le\log D\). On en tire \(H_j\le C_{p,A,D}\min(1,V^p)\), aussi pour \(V=0\) où \(H_j=0\). [Hoeffding, théorème 2](https://doi.org/10.1080/01621459.1963.10500830)

Le comptage entropique antérieur enregistre chaque \(m\) jusqu’à \(T_d\). Ici (3) ne paie qu’une fois des fenêtres couvertes par un même centre et s’applique à des centres extérieurs à l’orbite. Il exclut ainsi une concentration du coût entropique dans des répétitions de quelques profils. [Séparation initiale et petites valeurs de polynômes](Spectre-des-restes.md#petites-valeurs-de-polynômes-à-chiffres-bornés)

## Un témoin commun contre plusieurs modèles périodiques

Soit \(\mathscr P_d\) une famille finie non vide de partitions de \(\{0,\ldots,d-1\}\). À chaque partition \({\cal P}\), on associe l’espace \(U_{\cal P}\) des profils réels constants sur chacune de ses classes. Soit \({\cal B}_d\) l’ensemble des classes distinctes apparaissant dans ces partitions. Si
\[
        \sum_{B\in{\cal B}_d}\log(1+A|B|)<d\Delta-O(1), \tag{4}
\]
où la constante soustraite est celle du comptage des cases de \(z_x\), alors il existe **un même** \(m\in[N,T_d]\) tel que
\[
        \operatorname{dist}_{\ell^1}\left(v_m,\ \bigcup_{{\cal P}\in\mathscr P_d}U_{\cal P}\right)
                    \ge c/A . \tag{5}
\]
En effet, enregistrons la case de \(z_x\) et tous les entiers \(\sum_{i\in B}x_i\) pour \(B\in{\cal B}_d\). Il y a au plus \(\prod_B(1+A|B|)\) combinaisons de ces sommes. Sous (4), deux mots distincts partagent les mêmes données. Leur différence est exactement orthogonale à **chacun** des espaces \(U_{\cal P}\). Au rang séparateur de (1), pour tout \(w\) dans leur réunion on a \(c\le|(x-y)\cdot(v_m-w)|\le A\|v_m-w\|_1\).

Pour une partition en \(p\) classes, le coût de (4) est au plus \(p\log(1+Ad/p)\) par concavité. Il est donc \(o(d)\) si \(p=o(d)\). Cela vaut pour les classes de congruence modulo une période \(p=p_d\) qui peut tendre vers l’infini. La même fenêtre peut aussi échapper à **toutes les périodes** \(1\le p\le P_d\). En effet, pour \(P_d\le d\), le coût de la famille entière est au plus \(\sum_{p\le P_d}p\log(1+Ad/p)\le P_d(P_d+1)\log(1+Ad)/2\). Ainsi \(P_d=o(\sqrt{d/\log d})\) suffit. Aux différentes fenêtres, les modèles testés peuvent avoir des périodes et des valeurs entièrement différentes. Aucune borne d’énergie sur les fenêtres n’est utilisée.

## Motifs périodiques par morceaux

Il existe aussi une obstruction lorsque les coupures à l’intérieur des fenêtres sont inconnues. Notons \(R_N=\sup_{j\ge N}|r_j|\). Soient \(p_d,k_d\ge1\) des entiers avec
\[
                    p_d=o(d),\qquad p_d k_d R_N\longrightarrow0 .
                    \tag{6}
\]
Sur \(k_d\) intervalles consécutifs au plus, autorisons un modèle à prendre des valeurs réelles arbitraires selon la classe modulo \(p_d\). Les coupures et les valeurs peuvent dépendre de la fenêtre. Notons \(\mathcal W_d\) la réunion de ces modèles. Alors
\[
 \liminf_{d\to\infty}
   \max_{N\le m\le T_d}\operatorname{dist}_{\ell^1}(v_m,\mathcal W_d)\ \ge\ c/A .
 \tag{7}
\]
L’assertion vaut également le long de toute sous-suite de largeurs sur laquelle (6) est vérifiée.

Choisissons un entier \(b_d\to\infty\) si lentement que \(p_d k_d b_d R_N\to0\) et \(p_d\log(1+A b_d)=o(d)\). Cela est possible par (6), par exemple en imposant en plus \(b_d\le\sqrt{d/p_d}\) sur la queue. Dans chacune des classes modulo \(p_d\), ordonnons les indices et regroupons-les en paquets successifs de \(b_d\) indices, le dernier pouvant être plus court. Il y a au plus \(d/b_d+p_d\) paquets. Enregistrer la somme des chiffres du mot sur chacun coûte au plus \((d/b_d+p_d)\log(1+A b_d)=o(d)\). Deux mots distincts ont ces mêmes sommes et la même case scalaire. Posons \(z=x-y\) et prenons leur rang séparateur \(m\).

Pour \(w\in\mathcal W_d\), tronquons ses valeurs à \([-R_N,R_N]\), ce qui conserve la forme du modèle et ne peut augmenter la distance à \(v_m\). Sur une classe et un morceau du modèle, la somme des \(z_i\) est de module au plus \(2A b_d\) : les paquets complets ont somme nulle et il reste au plus deux bouts de paquets. Ainsi \(|z\cdot w|\le 2A b_d p_d k_d R_N\) pour le modèle tronqué, uniformément en ses coupures. Il en résulte
\[
         c\le |z\cdot v_m|\le A\|v_m-w\|_1+2A b_d p_d k_d R_N .
\]
La limite donne (7). Un test concret consiste donc à contrôler pour chaque fenêtre tardive la meilleure erreur **totale** d’un modèle périodique par morceaux. Si, sur des largeurs arbitrairement grandes satisfaisant (6), toutes ces erreurs sont \(<c/(2A)\), une orbite avec \(r_n\to0\) a nécessairement une base de Pisot. L’exclusion de la transcendance vient de (7), puis le théorème algébrique de Pisot–Vijayaraghavan s’applique. Le critère porte sur l’existence d’une orbite et laisse ouverte la convergence signée à l’ordonnée initiale en l’absence de ces hypothèses. [Théorème algébrique, Kwapisz](https://doi.org/10.4153/CMB-2006-010-9)
