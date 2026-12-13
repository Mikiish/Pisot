# Distribution des premiers arrondis sur une base transcendante fixée

Fixons une base transcendante \(\theta>1\), une tolérance \(\rho>0\) et une longueur \(L+1\), où \(L\ge1\). Pour \(m\in\mathbb Z\), soit
\[
 F_L(m)=\{e\in[-\rho,\rho]:\|(m+e)\theta^j\|_{\mathbb Z}\le\rho
                    \text{ pour }1\le j\le L\},\qquad A_L=\{m:F_L(m)\ne\varnothing\}.
\]
Un multiplicateur normalisé \(t\in[u,v]\), \(0<u<v\), au rang de départ \(J\), correspond à \(t\theta^J=m+e\). À deux entiers de bord près, ses premiers arrondis possibles se comptent donc dans \(A_L\cap[u\theta^J,v\theta^J]\). Dans cette note, la densité \(d(A)\) est la limite de \(\#(A\cap[M,M+N))/N\) lorsque \(N\to\infty\), uniforme en \(M\in\mathbb Z\).

Deux conclusions sur papier portent sur la compatibilité des arrondis. À toute longueur fixée, une proportion explicite et strictement positive des entiers peut commencer un bloc. Mais parmi les entiers qui commencent un bloc de plus en plus long, la proportion qui admet un second début à une distance entière fixée non nulle tend vers zéro. La vitesse de cette perte donne un test pour l’existence d’une orbite à restes tendant vers zéro.

## Densité et largeur de l’intervalle de multiplicateurs

Supposons \(2\rho(1+\theta)<1\). Tout \(F_L(m)\) non vide est un intervalle fermé. En effet, pour deux témoins \(e,e'\), la différence de leurs entiers approchants au rang \(j\) est \(k_j\), avec \(k_0=0\) et \(|(e-e')\theta^j-k_j|\le2\rho\). Ainsi \(|k_{j+1}-\theta k_j|\le2\rho(1+\theta)<1\), donc \(k_j=0\) par récurrence. L’intersection des contraintes utilisant ces mêmes entiers est un intervalle. Sa longueur \(\ell_m\) est au plus \(2\rho\theta^{-L}\).

Pour \(0<w\le2\rho\theta^{-L}\), la densité des \(m\) tels que \(\ell_m\ge w\) vaut
\[
 p_L(w)=\sum_{j=0}^L\theta^j\prod_{\substack{0\le i\le L\\i\ne j}}(2\rho-w\theta^i).
 \tag{1}
\]
À \(w=0\) on compte les \(m\in A_L\), y compris les intervalles réduits à un point. En particulier
\[
 p_L=d(A_L)=(2\rho)^L\sum_{j=0}^L\theta^j,\qquad
 \lim_{L\to\infty}p_L^{1/L}=2\rho\theta<1.
 \tag{2}
\]

**Preuve.** Écrivons \(\alpha=(\theta,\ldots,\theta^L)\) et
\(\Pi(x_0,\ldots,x_L)=(x_j-\theta^jx_0)_{1\le j\le L}\).
Un intervalle de longueur \(w\) est admissible si son milieu \(x_0\) donne des erreurs \(x_i\) satisfaisant \(|x_i|\le\rho-w\theta^i/2\) à tous les rangs, y compris \(i=0\). L’image de cette boîte par \(\Pi\) est un zonotope \(Z(w)\) de \(\mathbb R^L\). La condition cherchée équivaut à \(m\alpha\bmod\mathbb Z^L\in Z(w)\bmod\mathbb Z^L\). Au passage au tore, deux points de \(Z(0)\) différant d’un vecteur entier coïncident. En effet, leur différence s’écrit \(\Pi(x-x')\), avec \(|x_i-x_i'|\le2\rho\). L’argument précédent avec \(k_0=0\) annule les coordonnées entières successives. Le volume du zonotope donne donc aussi sa mesure sur le tore.

Comme \(1,\theta,\ldots,\theta^L\) sont indépendants sur \(\mathbb Q\), la rotation \(m\mapsto m\alpha\) est uniformément répartie sur le tore, uniformément en l’entier initial. Pour tout caractère non constant de fréquence \(k\in\mathbb Z^L\), la somme géométrique normalisée sur \(N\) entiers est de module au plus \(2/(N|1-e^{2\pi i k\cdot\alpha}|)\). L’approximation par polynômes trigonométriques donne l’assertion pour les domaines à frontière de mesure nulle, notamment ces polytopes.

Le volume d’une somme de segments dans \(\mathbb R^L\) est la somme des valeurs absolues des déterminants de ses sous-familles de \(L\) générateurs. On peut le voir en ajoutant un segment de longueur \(s\) à la fois. Par intégration le long des parallèles au segment, l’accroissement de volume est \(s\) fois le volume de la projection orthogonale sur son hyperplan normal. L’induction en dimension donne la formule, par continuité aussi pour des largeurs nulles. Pour \(\Pi\), le mineur qui omet la colonne \(j\) a pour module \(\theta^j\), ce qui donne (1).

**Loi conditionnelle.** Pour \(0\le u\le1\), la proportion des premiers arrondis admissibles de largeur \(\ell_m\ge2\rho\theta^{-L}u\), dans la limite des grands intervalles d’entiers, vaut
\[
 \frac{p_L(2\rho\theta^{-L}u)}{p_L}
    =-\frac{1}{\sum_{k=0}^L\theta^{-k}}\frac{d}{du}
                   \prod_{k=0}^L(1-u\theta^{-k}).
\]
La limite quand \(L\to\infty\) est \(-(1-\theta^{-1})\,\frac{d}{du}\prod_{k\ge0}(1-u\theta^{-k})\). La convergence uniforme du produit et de ses dérivées premières sur \([0,1]\) découle de \(\sum_k\theta^{-k}<\infty\), en dérivant les produits finis. La loi limite a un atome en \(u=1\), de masse
\((1-\theta^{-1})\prod_{k\ge1}(1-\theta^{-k})>0\).
Les premiers arrondis de largeur maximale forment donc une fraction positive des arrondis admissibles, même lorsque \(L\) tend vers l’infini.

## Deux premiers arrondis séparés de \(h\)

Supposons désormais \(4\rho(1+\theta)<1\) et fixons \(h\in\mathbb Z\setminus\{0\}\). Notons
\[
 C_L(h)=d\big(A_L\cap(A_L-h)\big),\qquad R_L(h)=C_L(h)/p_L .
\]
**Pour chaque \(h\ne0\), \(R_L(h)\to0\).** Pour tout entier fixé \(H\ge1\), la proportion des \(m\in A_L\) tels qu’un autre élément de \(A_L\) soit à distance au plus \(H\) tend donc vers zéro. Dans ces énoncés on prend d’abord la densité à \(L\) fixé, puis \(L\to\infty\).

**Calcul exact à longueur fixée.** Posons \(Z=Z(0)\). Pour que \(m,m+h\) soient admissibles, la différence de leurs deux témoins impose
\[
    |s-h|\le2\rho,\qquad |s\theta^j-d_j|\le2\rho\quad(1\le j\le L)
    \tag{3}
\]
pour un réel \(s\) et des entiers \(d_j\). L’ensemble des \(s\) vérifiant (3), avec \(d_0=h\), est vide ou constitue un seul intervalle fermé et les \(d_j\) sont uniques. Appliquer la preuve d’unicité précédente à la tolérance \(2\rho\). Si l’intervalle est vide, \(C_L(h)=0\). Sinon, avec \(v=(h\theta^j-d_j)_{1\le j\le L}\), on a
\[
                  C_L(h)=\operatorname{vol}_L\big(Z\cap(Z-v)\big).
                  \tag{4}
\]
En effet, sur le tore on doit compter les points de \(Z\) dont la translation par \(h\alpha\) se situe aussi dans \(Z\). Toute rencontre avec une translatée par un vecteur entier fournit (3), par différence des deux points de la boîte définissant \(Z\). L’unicité des \(d_j\) donne l’unique intersection euclidienne de (4). L’équidistribution s’applique aussi si elle est de dimension strictement inférieure à \(L\).

Une description par inégalités rend (4) explicite. Adjoignons les coordonnées \(z_0=v_0=0\). Pour appartenir à \(Z\), il faut et il suffit que les intervalles définis par \(|z_i+\theta^i x_0|\le\rho\) pour \(0\le i\le L\) se rencontrent, ce qui équivaut à leurs intersections deux à deux. Par translation du centre de \(Z\cap(Z-v)\) à l’origine, son volume est donc celui du polytope
\[
 \left|\theta^{-i}z_i-\theta^{-j}z_j\right|
 \le \rho(\theta^{-i}+\theta^{-j})-
           \tfrac12\left|\theta^{-i}v_i-\theta^{-j}v_j\right|
               \quad(0\le i<j\le L).
\]

**Calcul du volume par des intégrales en une variable.** Les entiers \(d_i\) nécessaires à toute rencontre sont obtenus à partir de \(d_0=h\) par \(d_{i+1}=[\theta d_i]\), puisque \(2\rho(1+\theta)<1/2\). On vérifie (3) en intersectant les intervalles qu'ils imposent à \(s\). S'il reste une intersection, posons
\[
 u_i=2\rho\theta^{-i},\quad t_i=d_i\theta^{-i}-h,\quad
 g_i(t)=\max(0,1-|t-t_i|/u_i).
\]
Alors \(R_L(h)\) est la moyenne, avec poids \(\theta^j/S_L,\ S_L=\sum_{i=0}^L\theta^i\), des nombres suivants :
\[
 \prod_{i\ne j}g_i(t_j)
 \ +\sum_{l\ne j}\frac1{u_l}
 \int_{[t_j,t_j+u_j]\cap[t_l-u_l,t_l]}
              \prod_{i\ne j,l} g_i(t)\,dt. \tag{12}
\]
Pour le voir, donnons à un point uniforme de \(Z\) le plus petit représentant \(x_0\) compatible avec \(x_i=z_i+\theta^i x_0\in[-\rho,\rho]\). Hors d'un ensemble négligeable, ce représentant se caractérise par un unique indice \(j\) avec \(x_j=-\rho\) (y compris \(j=0\)). La facette correspondante se projette avec jacobien \(\theta^j\). Conditionnellement à cette facette, les \(x_i,\ i\ne j\), sont donc indépendants et uniformes sur \([-\rho,\rho]\).

La seconde phase est admissible si les intervalles de \(t\) définis par \(|x_i+h\theta^i-d_i+\theta^i t|\le\rho\) se rencontrent. Celui de l'indice \(j\) est \([t_j,t_j+u_j]\). Pour \(i\ne j\), sa borne inférieure est uniforme dans \([t_i-u_i,t_i]\), sa longueur est \(u_i\), et la probabilité qu'il contienne un \(t\) fixé vaut \(g_i(t)\). Le premier terme de (12) est la probabilité que la plus grande borne inférieure soit \(t_j\) et appartienne à tous les intervalles. Les autres termes conditionnent sur la borne inférieure de l'indice \(l\) lorsqu'elle est la plus grande. Toutes les égalités entre plusieurs bornes inférieures sont de probabilité nulle. Il suffit donc d'intégrer des polynômes par morceaux, de degré au plus \(L-1\), aux coupures \(t_i-u_i,t_i,t_i+u_i\). Aucun échantillonnage de multiplicateurs n'entre dans (12).

**Comparaison avec les erreurs d’une même amplitude.** Si (3) reste possible à toute longueur, les intervalles sont emboîtés et de longueur au plus \(4\rho\theta^{-L}\). Leur intersection fournit un unique \(s\ne0\) et une suite entière \((d_j)\). Posons \(E_j=s\theta^j-d_j\) pour \(j\ge0\), donc \(E_0=s-h\) et \(|E_j|=\|s\theta^j\|_{\mathbb Z}\le2\rho\). Alors
\[
 R_L(h)\le
   \exp\left(1+\frac{2\theta}{\theta-1}
                       -\sum_{j=0}^L\frac{|E_j|}{2\rho}\right).
 \tag{5}
\]
Si en outre \(\sup_{j\ge0}|E_j|\le2\rho(1-\delta)\) pour un \(\delta>0\), alors
\[
 \prod_{j=0}^L\left(1-\frac{|E_j|}{2\rho}\right)
 \ \le\ R_L(h)\ \le\
 \delta^{-1}\exp\left(\frac{2\theta}{\delta(\theta-1)}\right)
 \prod_{j=0}^L\left(1-\frac{|E_j|}{2\rho}\right).
 \tag{6}
\]

Pour le voir, prenons un point dans l’intersection de (4). Ses erreurs \(x_i\) et celles \(x_i'\) du point translaté sont dans \([-\rho,\rho]\). Par (3) et l’unicité des \(d_i\), \(x_i'-x_i=(h+x_0'-x_0)\theta^i-d_i\). Comme \(s'=h+x_0'-x_0\) et \(s\) vérifient tous deux (3), \(|s'-s|\le4\rho\theta^{-L}\) par le dernier rang. Il en résulte
\[
 x_i\in[-\rho,\rho]\cap
 [-\rho-E_i-4\rho\theta^{i-L},\ \rho-E_i+4\rho\theta^{i-L}].
\]
La largeur de cet intervalle est au plus \(w_i=\min(2\rho,2\rho-|E_i|+4\rho\theta^{i-L})\). Par la formule des mineurs et (2), \(R_L(h)\) est majoré par la moyenne pondérée des \(\prod_{i\ne j} w_i/(2\rho)\), avec les poids \(\theta^j/\sum_{k=0}^L\theta^k\). Chaque terme est majoré par le membre de droite de (5), puisque \(1+x\le e^x\), que \(|E_j|/(2\rho)\le1\) et que \(\sum_{i=0}^L\theta^{i-L}\le\theta/(\theta-1)\).

Pour minorer, imposons directement \(s'=s\). Tout \(x_i\in[-\rho,\rho]\cap[-\rho-E_i,\rho-E_i]\) donne \(x_i'=x_i+E_i\) admissible. L’image par \(\Pi\) de cette boîte de largeurs \(2\rho-|E_i|\) est contenue dans \(Z\cap(Z-v)\). Le volume normalisé est à nouveau une moyenne de produits omettant un facteur, donc au moins le produit de tous les facteurs \(1-|E_i|/(2\rho)\). Avec la marge \(\delta\), chaque facteur de la borne supérieure est au plus \((1-|E_i|/(2\rho))(1+2\theta^{i-L}/\delta)\). Le produit des secondes parenthèses est au plus \(\exp(2\theta/(\delta(\theta-1)))\), et omettre un facteur du premier produit coûte au plus \(1/\delta\). Ceci prouve (6).

Si (3) échoue à une longueur, toutes les corrélations ultérieures sont nulles. Dans l’autre cas, \(\sum_j|E_j|\) diverge. Sa finitude entraînerait la sommabilité des carrés pour \(s\ne0\), donc l’algébricité de \(\theta\) par le théorème quadratique de Pisot. L’inégalité (5) donne \(R_L(h)\to0\), et la somme sur \(0<|h|\le H\) donne la conclusion sur les voisins. [Pisot, chapitre IV, pp. 237–238](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

**Exemple de disparition d’un voisin.** Pour \(\theta=\pi,\rho=1/50,h=1\), on a \(p_1=(1+\pi)/25\). Au premier rang, \(Z\) est un intervalle de cette longueur et le décalage sur le cercle est \(\pi-3\). Donc \(C_1(1)=(1+\pi)/25-(\pi-3)>0\). Au second rang, (3) impose \(s\in[24/25,26/25]\) et \(|s\pi-3|\le1/25\), le seul entier possible étant \(3\). Mais \(157/50<\pi<22/7\) donne
\[
  9+1/25< (24/25)(157/50)^2 <s\pi^2
           \le (3+1/25)(22/7)<10-1/25 .
\]
Ainsi \(C_L(1)=0\) pour tout \(L\ge2\), tandis que \(p_L>0\).

Le calcul par facettes donne aussi des certificats non nuls pour \(\theta=\pi\). À \(\rho=1/25,\ h=2\), on obtient \(0.060983842486776\le R_2\le0.060983842486777\) et \(0.001073984458443\le R_3\le0.001073984458444\). En dimension deux, le calcul indépendant par aire du polygone donne les mêmes bornes. À \(\rho=1/20,\ h=5\), on obtient
\[
 0.000023897913806\le R_7\le 0.000023897913807,\qquad R_8=0.
\]
Les entiers de différence jusqu'au rang 7 sont \(5,16,50,157,493,1549,4866,15287\). Le programme encadre \(\pi\) par la formule de Machin et la série alternée de l'arctangente, puis utilise des boîtes intérieures et extérieures à données rationnelles avant d'intégrer. Il traite aussi un rapport rationnel de contrôle, auquel la conclusion d'équidistribution pour une base transcendante ne s'applique pas. [Programme de calcul exact](verifier_correlation_zonotope.py)

~~~powershell
python verifier_correlation_zonotope.py --theta pi --rho 1/20 --h 5 --length 7
python verifier_correlation_zonotope.py --theta pi --rho 1/20 --h 5 --length 8
~~~

## Un critère équivalent avec une seule tolérance

Fixons \(0<\rho<1/[4(1+\theta)]\) et posons \(R_0(h)=1\). Il existe une orbite non triviale à restes tendant vers zéro pour cette base transcendante **si et seulement si** il existe un \(h\in\mathbb Z\setminus\{0\}\) tel que
\[
 R_L(h)>0\quad(L\ge1),\qquad
 \liminf_{L\to\infty}\frac{R_L(h)}{R_{L-1}(h)}\ \ge 1 .
 \tag{9}
\]
Dans ce cas les rapports tendent vers un pour cet \(h\). Ce critère sur papier distingue des pertes relatives rares de taille fixe et des pertes qui tendent toutes vers zéro. Il laisse ouverte la vérification d'une infinité de pertes de taille fixe pour une base prescrite et tous ses \(h\) survivants.

**Une marge imposée par les rapports.** Omettons \(h\) dans \(R_L\) et posons \(S_j=\sum_{i=0}^j\theta^i\). La positivité à tout ordre fournit déjà une même amplitude \(s\) dans (3), par compacité. Écrivons \(\beta_i=|s\theta^i-d_i|/(2\rho)\in[0,1]\). Dans la preuve de (5), la largeur maximale à l'indice \(i\) est \(2\rho f_i\) avec \(f_i=\min(1,1-\beta_i+2\theta^{i-L})\).

Fixons les \(k-1\) premières coordonnées de phase dans le tore, \(1\le k\le L\), pour une paire survivante. Le relevé euclidien dans \(Z_{k-1}\) est unique par l'absence de recouvrement par les translatées entières. Les valeurs de \(x_0\) admises par le premier membre de la paire forment un intervalle de longueur au plus \(2\rho\theta^{-(k-1)}\), par la contrainte au rang \(k-1\). Pour \(k=1\), c'est l'intervalle de longueur \(2\rho\) du départ. Pour un prolongement de la paire, chaque \(x_i\), \(k\le i\le L\), appartient à l'intervalle de largeur au plus \(2\rho f_i\) construit dans la preuve de (5), indépendamment des coordonnées fixées. La fibre des phases possibles est contenue dans la projection de cette boîte de paramètres, suivie de la réduction modulo un. Par la formule des mineurs, sa mesure divisée par \((2\rho)^{L-k+1}\) est au plus
\[
 \prod_{i=k}^L f_i+
 \sum_{j=k}^L\theta^{j-k+1}\prod_{\substack{k\le i\le L\\i\ne j}}f_i
 \ \le\ S_{L-k+1}f_k+\theta .
\]
Le terme avec \(j=k\) a été majoré séparément. Fubini sur les préfixes, puis la division par \(p_L/p_{k-1}\), donnent
\[
 \frac{R_L}{R_{k-1}}\le
 \frac{\theta}{\theta-1}(1-\beta_k)+
 \left(1+\frac{2\theta}{\theta-1}\right)\theta^{k-L}.
 \tag{10}
\]
En effet \(S_{k-1}/S_L\le\theta^{-(L-k+1)}\). Sous (9), pour chaque \(m\) fixé, \(\liminf_{k\to\infty}R_{k+m}/R_{k-1}\ge1\). Prendre \(L=k+m\) dans (10), puis faire croître \(m\), donne \(\limsup_k\beta_k\le1/\theta\). De plus, (9) et \(R_L\le1\) donnent \(\log R_L=o(L)\). Si un indice \(k\ge1\) vérifiait \(\beta_k=1\), (10) avec ce \(k\) fixé donnerait \(R_L=O_k(\theta^{-L})\). Si \(\beta_0=1\), la majoration globale de (5) par la moyenne pondérée des produits omettant un facteur donne la même conclusion, car \(f_0\le 2\theta^{-L}\) et le poids du terme omettant l'indice zéro est \(1/S_L\). Ainsi \(1-\beta_i\ge\delta>0\) sur toute la suite.

**Pourquoi la marge suffit.** Posons
\[
 B_L=\log R_L-\sum_{i=0}^L\log(1-\beta_i).
\]
La boîte inférieure de (6) donne \(B_L\ge0\). Dans la majoration par les produits de \(f_i\), la division par \(\prod(1-\beta_i)\) fournit le produit de tous les \(f_i/(1-\beta_i)\), multiplié par la moyenne des \(1/f_j\) pour les poids \(\theta^j/S_L\). Puisque \(f_i=1-\beta_i+\min(\beta_i,2\theta^{i-L})\), il vient
\[
 0\le B_L\le \delta^{-1}\sum_{i=0}^L
 \bigl(\min(\beta_i,2\theta^{i-L})+\theta^{i-L}\beta_i\bigr). \tag{11}
\]
En particulier \(B_L\) est borné. Supposons que \(\beta_i\) ne tende pas vers zéro. Par extraction diagonale, il existe \(L_j\to\infty\) et des limites \(\beta_{L_j+i}\to b_i,\ B_{L_j+i}\to D_i\) pour chaque \(i\in\mathbb Z\), avec \(b_0>0\). L'hypothèse (9) donne
\[
 D_i-D_{i-1}\ \ge\ -\log(1-b_i)\ \ge b_i .
\]
La suite \(D\) est bornée et croissante, donc \(b\in\ell^1(\mathbb Z)\). Dans (11), les termes à distance \(l\) de l'extrémité droite sont dominés par \(3\theta^{-l}/\delta\). La convergence dominée donne d'abord (11) sur les profils bilatères, puis \(D_i\to0\) aux **deux** infinis car \(b_i\to0\) aux deux infinis. Ainsi \(D=0\) et \(b=0\), contradiction. On a donc \(\beta_i\to0\), ce qui fournit l'orbite d'amplitude \(s\ne0\).

Réciproquement, pour une orbite non triviale dont les restes tendent vers zéro, prenons un premier arrondi \(h\ne0\) suffisamment tard pour avoir \(\beta_i\le1/2\) à tout rang de sa queue. La minoration dans (6) donne \(R_L>0\). Puis (11) donne \(B_L\to0\) par convergence dominée, et
\(\log(R_L/R_{L-1})=B_L-B_{L-1}+\log(1-\beta_L)\to0\).
Ce dernier argument vaut aussi pour tout \(h\) satisfaisant (9), une fois la convergence de ses \(\beta_i\) établie.

**Détection locale d'un grand reste.** Sous la marge \(1-\beta_i\ge\delta>0\), il existe \(c,C>0\), dépendant seulement de \(\delta,\theta\), tels que \(\beta_k\ge\eta>0\) à un indice \(k\ge1\) force
\[
 -\log(R_j/R_{j-1})\ \ge\ c\,\eta^2/\log(e/\eta)
 \quad\text{à un }j\in[k,k+\lceil C\,\eta^{-1}\log(e/\eta)\rceil].
\]
En effet \(0\le B_i\le C_0\) par (11). Si tous les log-rapports sont au moins \(-\varepsilon\) dans \([k,k+W)\), l'identité des différences donne \(\sum_{i=k}^{k+W-1}\beta_i\le C_0+W\varepsilon\) et \(B_j\ge\beta_k-W\varepsilon\) sur ce bloc. Dans la somme des majorants (11) sur les \(W\) rangs, les indices \(i<k\) coûtent \(O_{\delta,\theta}(1)\) par sommation géométrique. Pour chaque \(i\) du bloc, la somme de ses contributions est \(O_{\delta,\theta}(\beta_i\log(e/\beta_i))\), en coupant la série en \(l\) lorsque \(2\theta^{-l}\) passe sous \(\beta_i\). Par concavité de \(g(t)=t\log(e/t)\) sur \([0,1]\), prolongée par zéro en \(t=0\),
\[
 \beta_k\le W\varepsilon+C_1/W+
        C_1\,g\bigl(\min(1,\varepsilon+C_0/W)\bigr).
\]
Prendre \(W=\lceil A\eta^{-1}\log(e/\eta)\rceil\) avec \(A\) assez grand et \(\varepsilon=c\,\eta^2/\log(e/\eta)\) avec \(c>0\) assez petit donne la contradiction voulue.

## Ce qu’imposerait une orbite pour cette base

Supposons \(r_n=\lambda\theta^n-a_n\to0\), avec \(a_n\in\mathbb Z\), \(\lambda\ne0\). Pour chaque \(n\) assez grand, \(h=a_n\ne0\), et l’amplitude unique de (3) est \(s=\lambda\theta^n\), avec \(E_j=r_{n+j}\) et \(\sup_{j\ge0}|E_j|\le\rho\). Pour ce \(n\) fixé, (6) donne
\[
 -\log R_L(a_n)\ \sim\
             \frac1{2\rho}\sum_{j=0}^L |r_{n+j}|
                         \qquad(L\to\infty). \tag{7}
\]
En effet, l’écart entre le logarithme négatif de la corrélation et la somme des \(-\log(1-|r_{n+j}|/(2\rho))\) reste borné. Chaque terme logarithmique est \(|r_{n+j}|/(2\rho)+O_\rho(r_{n+j}^2)\), et la somme des modules diverge. Comme les restes tendent vers zéro, la somme de leurs carrés est un petit \(o\) de la somme des modules. Ainsi \(R_L(a_n)>0\) à toute longueur, \(R_L(a_n)\to0\) et \(R_L(a_n)^{1/L}\to1\).

On peut aussi lire la somme des carrés en comparant deux tolérances \(0<\rho_1<\rho_2<1/[4(1+\theta)]\). Notons \(R_L^{(\rho)}(h)\) la corrélation normalisée à la tolérance \(\rho\) et posons \(c=\rho_1/\rho_2\). Pour \(n\) fixé assez grand, les deux fenêtres ont la même amplitude \(s=\lambda\theta^n\) et la même suite de restes. Alors
\[
 \log\frac{R_L^{(\rho_2)}(a_n)}{(R_L^{(\rho_1)}(a_n))^{c}}
   \ \sim\ \frac{c(1-c)}{8\rho_1^2}\sum_{j=0}^L r_{n+j}^2
   \ \longrightarrow\ +\infty .
\]
En effet, (6) permet de remplacer les logarithmes par les sommes des logarithmes des facteurs, à erreur bornée. Avec \(x=|r_{n+j}|/(2\rho_1)\), le terme restant est \(\log(1-cx)-c\log(1-x)=c(1-c)x^2/2+O(x^3)\). Le critère de Pisot impose la divergence de la somme quadratique, et \(r_{n+j}\to0\) rend la somme des restes cubiques négligeable devant elle.

En particulier, la condition suivante sur la seule base exclurait **tous** ses multiplicateurs non nuls :
\[
   \forall h\in\mathbb Z\setminus\{0\},\qquad
               \liminf_{L\to\infty}R_L(h)^{1/L}<1 . \tag{8}
\]
Le taux peut dépendre de \(h\) et une sous-suite de longueurs suffit. Pour une base prescrite, par exemple la fraction continue de Fibonacci à interception nulle, (4) et (6) proposent un test de (8). À chaque décalage entier fixé, rechercher soit une longueur qui élimine le décalage par (3), soit des longueurs avec une densité moyenne d’erreurs \((L+1)^{-1}\sum_{j\le L}|E_j|\) minorée par une constante positive. Le second certificat donne une perte exponentielle par (5). L’universalité en \(h\) et les longueurs arbitrairement grandes de (8) restent à établir pour cette interception.

Le crible des quotients partiels élimine simultanément un intervalle de multiplicateurs pour certains cylindres de bases. Le comptage sturmien contrôle les interceptions où persiste un multiplicateur possible sur un bloc. Ici \(\theta\) est fixée jusque dans les lois limites, même si sa phase est exceptionnelle. La formule (2) assure qu’à toute longueur \(L+1\) prescrite, **tous les départs \(J\) assez grands** admettent un multiplicateur de chaque secteur fixé \([u,v]\) qui reste à distance au plus \(\rho\) des entiers sur ce bloc. Ce multiplicateur peut changer avec \(J\). Le test (8) exploite la perte de corrélation entre deux premiers arrondis à longueur croissante. L’existence générale d’une orbite transcendante et la convergence de sa série signée restent ouvertes. [Crible des cylindres](Crible-des-cylindres-continus.md) · [Excursions sturmiennes](Excursions-et-fractions-continues-sturmiennes.md)
