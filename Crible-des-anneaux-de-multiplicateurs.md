# Éliminer des multiplicateurs par tranches de hauteur

Soient \(\theta>1\), \(0<\rho<1/2\), \(T\ge2\) entier et \(L\ge0\). Notons \(N_\theta(T,L,\rho)\) le nombre d'entiers \(T\le h<2T\) pour lesquels il existe \(s\in[h-\rho,h+\rho]\) vérifiant \(\|s\theta^j\|_{\mathbb Z}\le\rho\) pour \(0\le j\le L\). Chaque entier est compté une seule fois, quelle que soit la largeur de son intervalle de témoins. Écrivons \(A_\theta(\varepsilon)=\{\lambda:\|\lambda\theta^n\|_{\mathbb Z}\le\varepsilon \text{ pour tout }n\ge0\}\).

**Critère de non-existence sur papier.** S'il existe un entier \(D\ge0\), des \(T_i\to\infty\) et des longueurs finies \(L_i\) tels que
\[
 N_\theta(T_i,L_i,\rho)=O((\log T_i)^D),
\]
alors, avec \(k=D+1\),
\[
 A_\theta\!\left(\frac{\rho}{k+\lceil5\theta+1\rceil}\right)=\{0\}. \tag{1}
\]
Une telle borne exclut toute orbite non nulle à restes tendant vers zéro à cette base. En effet, sur une hypothétique orbite, une queue fournirait un multiplicateur non nul de \(A_\theta(\varepsilon)\) pour toute \(\varepsilon>0\). Le critère demande un contrôle à des hauteurs non bornées. Les \(L_i\) peuvent dépendre de \(T_i\).

Pour le prouver, supposons \(\mu>0\) dans \(A_\theta(\rho/(k+\lceil5\theta+1\rceil))\). Pour tout \(T\) assez grand, prenons \(m\ge0\) tel que \(T/(4\theta)<v=\mu\theta^m\le T/4\). Alors \(b=\lceil5T/(4v)\rceil\le\lceil5\theta+1\rceil\) et \(5T/4\le bv\le3T/2\). Choisissons une fois pour toutes un entier \(s\) tel que \(\beta=\theta^s>2\). Ajoutons à \(bv\) des sommes de \(k\) termes distincts \(\mu\beta^j\), avec \(j_0\le j\le\lfloor\log_\beta(T/(4k\mu))\rfloor\). Toutes les amplitudes obtenues sont entre \(5T/4\) et \(7T/4\). À tout rang leurs distances aux entiers sont au plus \((b+k)\rho/(k+\lceil5\theta+1\rceil)\le\rho\), par l'inégalité triangulaire sur le cercle.

Deux sommes différentes sont séparées d'au moins \(\mu\beta^{j_0}(1-1/(\beta-1))\), en isolant le plus grand indice différent et en sommant la progression géométrique des contributions précédentes. Fixons \(j_0\) assez grand pour que ce minorant dépasse \(1\). Les premiers arrondis sont donc tous distincts. Le nombre de choix est \(\binom{\log_\beta T+O_{\theta,\mu,k}(1)}{k}\), avec l'argument supérieur entier. Ainsi, pour chaque \(k\) fixé, on obtient \(\gg_{\theta,k}(\log T)^k\) entiers admissibles **à toute profondeur**, pour tout \(T\) assez grand. Cela contredit l'hypothèse pour \(k=D+1\). Le choix du pas \(s\) rend la preuve valable aussi aux bases algébriques.

En particulier \(\forall\varepsilon>0,\ A_\theta(\varepsilon)\ne\{0\}\) équivaut à
\[
 \forall\,0<\rho<1/2,\ \forall D\ge0,\quad
 \lim_{T\to\infty}\frac{\inf_{L\ge0} N_\theta(T,L,\rho)}{(\log T)^D}=+\infty .
\]
Dans le sens inverse, à toute \(\rho\) on peut choisir un \(T\) où le numérateur est positif. Les ensembles de premiers entiers admissibles sont finis et décroissants en \(L\). Un entier qui survit à tous les \(L\) possède un témoin commun, par compacité des fermés emboîtés du segment \([h-\rho,h+\rho]\). Cette équivalence porte sur des multiplicateurs qui peuvent changer avec la tolérance. Les bases de Salem la vérifient alors qu'aucune de leurs orbites non nulles n'a ses distances aux entiers tendant vers zéro. [Hauteur des multiplicateurs persistants](Espacement-des-multiplicateurs-persistants.md)

## Ce qu'exclut un calcul fini

Si tous les entiers d'une plage \([T,U)\), \(T,U\) entiers et \(U>\theta T+1\), ont été éliminés à une profondeur au plus \(L\), alors pour **chaque** \(0<|\mu|\le U-1\) il y a un \(n\in[q,q+L]\) tel que \(\|\mu\theta^n\|_{\mathbb Z}>\rho\), où
\[
 q=\max\{0,\lceil\log_\theta(T/|\mu|)\rceil\}.
\]
Sinon le premier entier de \(s=|\mu|\theta^q\) survit au test. En effet, si \(q>0\), \(T\le s<\theta T<U-1\), et si \(q=0\), \(s\in[T,U-1]\). La conclusion vaut simultanément pour des amplitudes réelles qui peuvent être arbitrairement proches de zéro. Elle donne une borne inférieure sur \(H_\theta(\rho)=\inf\{|\mu|:\mu\in A_\theta(\rho),\ \mu\ne0\}\), en conservant la même tolérance. Pour \(|\mu|>U-1\), les calculs sur cette plage laissent le comportement de la queue indéterminé.

## Encadrement de la base publiée de Boyd

Soient \(u_0=7,\ u_1=15,\ u_{n+2}=\lfloor u_{n+1}^2/u_n+1/2\rfloor\) et \(\theta=\lim u_{n+1}/u_n\). Boyd a exclu que ce rapport soit un nombre de Pisot. Son appartenance éventuelle aux bases transcendantes reste ouverte. Le plancher \(u_{n+1}/u_n>2\) donne \(|\theta-u_{m+1}/u_m|\le 1/(2u_m)\). Au rang \(m=117\), il certifie \(\theta\in[B/2^{128},(B+1)/2^{128}]\), avec
\[
 B=724499469918838480344666484530689527072 .
\]
[Boyd, §7](https://doi.org/10.2307/2006349) · [Preuve de la borne sur le rapport](Sommes-signees-sur-un-chemin-d-arrondis.md#un-test-à-valeurs-algébriques-pour-le-germe-de-boyd)

Le calcul part de l'intervalle entier de réels \([h-1/10,h+1/10]\). À chaque pas il multiplie les bornes par l'intervalle certifié de \(\theta\), arrondit vers l'extérieur sur une grille de pas \(1/(10\cdot2^{128})\), puis conserve toutes les intersections avec les segments \([k-1/10,k+1/10]\). Une liste vide élimine toutes les amplitudes du premier segment. Pour établir la minimalité d'un horizon, le certificat produit aussi une amplitude rationnelle dont les inégalités jusqu'au rang précédent se vérifient pour **chaque** base de la cellule dyadique. Aucun modèle statistique de la suite n'intervient dans le calcul.

Les horizons minimaux \(L_j\) pour les premiers entiers \(2^j\le h<2^{j+1}\) sont les suivants.

| \(j\) | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(L_j\) | 10 | 10 | 11 | 10 | 14 | 15 | 15 | 15 |

| \(j\) | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(L_j\) | 19 | 18 | 17 | 20 | 19 | 25 | 24 | 21 |

Le calcul sur les \(2^{26}-2^{10}=67\,107\,840\) premiers entiers donne ainsi le résultat certifié
\[
 0<|\mu|\le67\,108\,863
 \quad\Longrightarrow\quad
 \max_{q\le n\le q+25}\|\mu\theta^n\|_{\mathbb Z}>1/10,\qquad
 q=\max(0,\lceil\log_\theta(1024/|\mu|)\rceil).
 \tag{2}
\]
L'horizon \(25\) est optimal dans cette formulation. Par exemple \(s=522571931775354579/34359738368\), de premier arrondi \(15208845\), satisfait les 25 contraintes des rangs \(0,\ldots,24\), avec \(q=0\). L'inégalité (2) impose aussi, au même rang et pour chacun des signes de la base, \(|\sin(\pi\mu(\pm\theta)^n)|>\sin(\pi/10)\). Une excursion dans cet intervalle fini est compatible avec la convergence du terme général sur une queue ultérieure. [Programme du certificat](certifier_annuli_multiplicateurs_boyd.py)

~~~powershell
python -B -X utf8 certifier_annuli_multiplicateurs_boyd.py --min-j 10 --max-j 25
~~~

**Comparaison métrique au même seuil.** Prenons \(2<a<b<\sqrt{10}-1\), par exemple \(a=2{,}12\) et \(b=2{,}14\), de sorte que le rapport de Boyd appartient à cet intervalle. Pour presque toute base \(\beta\in[a,b]\) et tout \(0<\gamma<\log(a/2)\), dès que \(d\) est assez grand, aucun \(s\in[H_0,\exp(\gamma d)]\) ne reste à distance \(\le1/10\) des entiers sur tous les rangs \(0,\ldots,d\). Le seuil \(H_0\) dépend seulement du compact.

En effet, si \(s\beta^j=h_j+e_j\) avec \(|e_j|\le1/10\) et \(h_0=h\) assez grand, le défaut \(h_{j+2}-h_{j+1}^2/h_j\) a module au plus \((1+b)^2/10+O_b(1/h)<1\). Chaque paire n'admet que deux successeurs au plus, et il y a \(O_b(h)\) choix de \(h_1\) à \(h\) fixé. Le dernier rapport localise \(\beta\) dans un intervalle de longueur \(O_b(a^{-d}/h)\). En sommant pour tous les premiers entiers jusqu'à \(\exp(\gamma d)+1\), la mesure exceptionnelle au rang \(d\) est \(O((2e^\gamma/a)^d)\). Borel–Cantelli donne le résultat, d'abord pour les \(\gamma\) rationnels, puis pour tous les \(\gamma\) annoncés par monotonie. Pour la base individuelle définie par \(E(7,15)\), cette preuve ne permet pas de passer des seize anneaux certifiés à des hauteurs non bornées. [Identité du défaut des trois arrondis](Fenetres-metriques-des-excursions.md#les-deux-premiers-arrondis)

## Deux certificats de réseau à plus grande hauteur

Pour la même base de Boyd, chaque ligne garantit que, pour tout \(1\le|\mu|\le H\), au moins un des rangs \(0,\ldots,d\) a un reste strictement supérieur à \(\rho\) en valeur absolue. Plus généralement, pour \(0<|\mu|\le H\), soit \(k\) le premier rang tel que \(|\mu|\theta^{k+d}\ge1\). Une excursion a lieu entre \(k\) et \(k+d\). En effet, si \(k>0\), alors \(|\mu|\theta^k<\theta^{1-d}\le H\), et dans tous les cas la dernière puissance du bloc a une valeur absolue au moins égale à \(1\). Ces deux conditions suffisent pour la majoration de \(Q\) et pour \(q\ne0\) dans la preuve ci-dessous.

| Tolérance \(\rho\) | Hauteur \(H\) | Rang terminal certifié \(d\) | Échelle \(B\) du réseau |
|---:|---:|---:|---:|
| \(1/50\) | \(2^{36}\) | 26 | \(2^{74}\) |
| \(1/100\) | \(2^{72}\) | 42 | \(2^{130}\) |

Supposons \(1\le\mu\le H\) et \(\mu\theta^i=a_i+e_i\) avec \(a_i\in\mathbb Z\) et \(|e_i|\le\rho\) pour \(0\le i\le d\). Au dernier rang \(q=a_d\) est un entier non nul, majoré par \(Q=\lfloor H\theta_+^d+\rho\rfloor\) pour une borne dyadique supérieure \(\theta_+\). L'identité
\[
 q\theta^{-j}-a_{d-j}=e_{d-j}-\theta^{-j}e_d
\]
permet d'encadrer le vecteur entier \((q,qv_1-Ba_{d-1},\ldots,qv_d-Ba_0)\), où \(v_j\) approche \(B\theta^{-j}\) avec une erreur certifiée \(\eta_j\). Sa norme au carré est au plus
\[
 R^2=Q^2+\sum_{j=1}^d
  \left\lfloor B\rho(1+\theta_-^{-j})+Q\eta_j\right\rfloor^2
\]
pour \(\theta_-\) borne inférieure. Ce vecteur est dans le réseau de base \((1,v_1,\ldots,v_d)\), \(Be_1,\ldots,Be_d\), avec \(e_j\) les axes des \(d\) dernières coordonnées. Le programme utilise LLL pour trouver une meilleure base. Il vérifie sur les entiers la transformation unimodulaire et calcule les longueurs de Gram–Schmidt au carré par rapports de mineurs principaux. Leur minimum minore au carré la norme de tout vecteur non nul du réseau, en prenant son dernier coefficient non nul dans la base ordonnée. Pour chacune des deux lignes du tableau, ce minimum dépasse strictement \(R^2\). Le rapport vaut plus de \(1{,}0004\) pour la première et plus de \(1{,}0032\) pour la seconde, avec des comparaisons rationnelles exactes. Plusieurs degrés et échelles ont été essayés. Ces \(d\) sont des horizons suffisants. [Vérificateur](certifier_hauteur_boyd.py) · [Calcul des mineurs et dépendance python-flint](Relations-de-poids-borne.md#extension-par-un-certificat-de-réseau)

~~~powershell
python -B -X utf8 certifier_hauteur_boyd.py --rho 1/50 --height-bits 36 --degree 26 --scale-extra 4
python -B -X utf8 certifier_hauteur_boyd.py --rho 1/100 --height-bits 72 --degree 42 --scale-extra 5
~~~

**Limite de cette méthode.** La forme euclidienne donnée par le rayon ci-dessus inclut aussi des vecteurs de première coordonnée nulle. En particulier, dès que \(d\) est assez grand à \(B\rho\) grand et \(\rho\) fixé, \(R\ge B\), alors que le réseau contient \(Be_1\). Même avant ce seuil, le minimum des longueurs de Gram–Schmidt est au plus leur moyenne géométrique \(B^{d/(d+1)}\). Avec \(B\to\infty\), le rayon est au moins \(\sqrt{Q^2+d(B\rho-1)^2}\). La comparaison ne peut donc pas produire des certificats de cette forme à hauteur non bornée pour une tolérance fixe, même en faisant varier \(d\) et \(B\). En effet, si \(R<B\) et \(B\rho\ge2\), il faut déjà \(d<4/\rho^2\). À \(d\) borné, \(R\ge B\rho-1\) finit par dépasser \(B^{d/(d+1)}\). Le critère de rareté (1) reste disponible pour des exclusions qui utilisent la forme réelle du domaine admissible.
