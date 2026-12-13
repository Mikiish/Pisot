# Un seul test par sous-série pour tous les multiplicateurs

**Déduction sur papier.** Il existe un ensemble fixe et calculable \(A\subset\mathbb N\) tel que
\[
 \#(A\cap[0,N))=o\!\left(\sqrt{\frac{N}{\log\log N}}\right)
\]
et, simultanément pour tous les \((x,y)\in\mathbb R^2\), en posant \(s_n=\sin(yx^n)\),
\[
 (x,y)\in D_{\rm abs}
 \quad\Longleftrightarrow\quad
 s_n\longrightarrow0
 \quad\text{et}\quad
 \sum_{n\in A}s_n\ \text{converge dans l'ordre croissant de }n.
\]
On peut remplacer la convergence de la sous-série par la seule bornitude de ses sommes partielles. À tout point de convergence conditionnelle, la sous-série sur \(A\) et celle sur son complément ont donc toutes deux des sommes partielles non bornées. La preuve donne un algorithme pour décider l'appartenance à \(A\). Elle ne fournit pas d'estimation pratique de son temps de calcul. Le résultat reste compatible avec l'absence de points de convergence conditionnelle.

## Les couples à tester

Lorsque \(|x|<1\), la majoration \(|s_n|\le |y|\,|x|^n\) donne la convergence absolue. Pour \(x=\pm1\), l'annulation à la limite du terme général entraîne \(\sin y=0\). Le cas \(y=0\) est immédiat. Pour \(\theta=|x|>1\) algébrique et \(\lambda=y/\pi\ne0\), si \(s_n\to0\), alors \(\|\lambda\theta^n\|_{\mathbb Z}\to0\). La classification publiée de Pisot donne alors une décroissance géométrique des erreurs et la convergence absolue. [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

Il suffit donc de traiter tous les couples avec \(\theta>1\) transcendant, \(\lambda\ne0\) et \(s_n\to0\). Cet ensemble est dénombrable. En effet, pour les arrondis \(a_n\) de \(\lambda\theta^n\) et les restes \(r_n=\lambda\theta^n-a_n\), on a \(r_n\to0\), \(|a_n|\to\infty\) et
\[
 \frac{a_{n+1}^2}{a_n}-a_{n+2}
 =\theta^2 r_n-2\theta r_{n+1}+r_{n+2}
   +\frac{(\theta r_n-r_{n+1})^2}{a_n}\longrightarrow0.
\]
Ainsi \(a_{n+2}\) est finalement l'arrondi unique de \(a_{n+1}^2/a_n\). Deux entiers consécutifs et leur rang initial déterminent toute la queue, puis \(\theta=\lim a_{n+1}/a_n\) et \(\lambda=\lim a_n/\theta^n\). Il reste deux choix pour le signe de \(x\). Pour chacun de ces candidats, la minoration d'énergie démontrée sur papier et \(\sin^2(\pi r_n)\sim\pi^2 r_n^2\) aux indices où \(r_n\ne0\) donnent, pour tout \(N\) assez grand,
\[
 E_s(N):=\sum_{n<N}s_n^2\ \ge c\log\log N,\qquad c>0.
\]
[Minoration sur tout l'intervalle initial](Energie-double-logarithme.md)

## Une quantité de même signe à prélever sur les blocs

Fixons l'un de ces candidats. Pour \(I_j=[2^j,2^{j+1})\cap\mathbb N\), écrivons \(M_j=2^j\), \(L_j=\log(j+2)\) et \(k_j=\min(M_j,\lceil\sqrt{M_j/L_j}\rceil)\). Retenons provisoirement les \(k_j\) plus grandes valeurs de \(|s_n|\) dans \(I_j\), en départageant les égalités par indice croissant. Notons \(B_j\) leur somme et \(E_j=\sum_{n\in I_j}s_n^2\).

Les valeurs retenues ont somme des carrés au plus \(B_j\) puisque \(|s_n|\le1\). Chacune des valeurs restantes est au plus \(B_j/k_j\). Pour tout \(j\) suffisamment grand, il en résulte
\[
 E_j\le B_j+M_j(B_j/k_j)^2\le B_j+L_jB_j^2.
\]
D'autre part, \(\sum_{j\le J}E_j=E_s(2^{J+1})-s_0^2\gg\log(J+2)\). Par sommation par parties,
\[
 \sum_{j\ge1}E_j/L_j=\infty ,
\]
car \(\sum_{i\le j}E_i\gg\log j\) et \(L_j^{-1}-L_{j+1}^{-1}\sim 1/(j(\log j)^2)\). Si \(\sum B_j\) était finie, \(\sum B_j^2\) le serait aussi, en contradiction avec la majoration de \(E_j/L_j\). Donc \(\sum B_j=\infty\).

Parmi les valeurs retenues sur l'ensemble des blocs, l'un au moins des deux signes porte une somme infinie de modules. Fixons ce signe \(\varepsilon\) pour le candidat, et notons \(B_j^\varepsilon\) sa contribution à \(B_j\). Pour chaque entier \(t\ge1\), gardons dans ce groupe de signe les \(\lceil k_j/t\rceil\) plus grandes valeurs, ou le groupe entier s'il en contient moins. Leur somme de modules est au moins \(B_j^\varepsilon/t\), car la moyenne d'une liste décroissante positive sur un préfixe est au moins sa moyenne totale. Une fois n'importe quel nombre fini de blocs supprimé, ces prélèvements ont donc encore une somme infinie et un même signe.

## Une seule partie pour tous les candidats

Voyons d'abord la sélection en supposant la famille des candidats donnée. Si elle est vide, prenons \(A=\varnothing\). Sinon énumérons ses membres en les répétant de telle sorte que chacun revienne à une infinité de stades. Au stade \(t\), après le dernier bloc utilisé auparavant, appliquons au candidat désigné le prélèvement précédent de taille au plus \(\lceil k_j/t\rceil\) par bloc et de signe \(\varepsilon\). Arrêtons le stade dès que la somme de ses valeurs absolues dépasse \(t\). Cela demande un nombre fini de blocs. Ajoutons à \(A\) les seuls indices ainsi choisis et passons aux blocs suivants.

Pour chaque candidat, à chacun de ses stades, l'intervalle entier situé entre les deux extrémités du stade porte une somme sur \(A\) de module supérieur à \(t\). Les indices de \(A\) dans cet intervalle ont tous le signe choisi pour ce candidat. Au moins une des deux sommes partielles aux extrémités a donc un module supérieur à \(t/2\). Le candidat revient à des stades arbitrairement tardifs. Toute série absolument convergente converge sur \(A\), ce qui prouve l'équivalence pour les deux tests. À un point de convergence conditionnelle, les sommes partielles de la série complète sont bornées, donc celles de la sous-série complémentaire sont aussi non bornées.

Pour vérifier le comptage, notons \(t(j)\) le stade du bloc \(I_j\). On a \(t(j)\to\infty\) et \(\#(A\cap I_j)\le 1+k_j/t(j)\). Comme \(k_{j+1}/k_j\to\sqrt2\), la somme des \(k_j\) jusqu'à \(J\) est \(O(k_J)\). En retirant un préfixe arbitraire, on obtient \(\sum_{j\le J}k_j/t(j)=o(k_J)\), et \(J=o(k_J)\). Pour \(2^J\le N<2^{J+1}\), cela donne le comptage annoncé puisque \(k_J\asymp\sqrt{N/\log\log N}\).

## Calcul de la partie sans oracle sur les candidats

Pour avoir des budgets entiers calculables exactement, remplaçons \(L_j\) par \(\ell_j=\max(1,\lfloor\log_2(j+2)\rfloor)\), et prenons \(k_j\) égal au plus petit entier positif dont le carré multiplié par \(\ell_j\) est au moins \(2^j\). Ces budgets sont comparables aux précédents. La preuve que \(\sum B_j=\infty\) subsiste car \(\ell_j\asymp L_j\) et \(\sum E_j/L_j=\infty\). On a encore \(k_{j+1}/k_j\to\sqrt2\).

Énumérons avec répétitions les données \((a,b,e,K,\chi)\), où \(a,b\) sont des entiers positifs, \(e\) est un rationnel de \(]0,1]\), \(a>e^{-2}\), \(b/a\ge1+2e\), \(K\ge0\) est un entier et \(\chi=\pm1\). Partant de \(u_0=a,\ u_1=b\), posons \(u_{l+2}=\lfloor u_{l+1}^2/u_l+1/2\rfloor\). Avec \(v_l=u_{l+1}/u_l\), on a \(|v_{l+1}-v_l|\le1/(2u_{l+1})\). Tant que \(v_i\ge1+e\), on a \(u_l\ge a(1+e)^l\), et la somme des majorants de \(|v_{l+1}-v_l|\) sur cette plage est au plus \(1/(2ae)<e/2\). L'induction donne donc \(v_l\ge1+e\) pour tout \(l\). La limite \(\beta=\lim v_l\) existe et
\[
 |\beta-v_l|\le\frac{1}{2e u_l},\qquad
 \left|c-\frac{u_l}{\beta^l}\right|
 \le\frac{\beta^{-l}}{2e(\beta-1)},\qquad
 c=\lim_{l\to\infty}\frac{u_l}{\beta^l}>0 .
\]
La seconde estimation résulte de \(|u_{l+1}-\beta u_l|\le1/(2e)\) et d'une somme géométrique. Elle donne \(c\ge a-1/(2e^2)>0\). Ces majorants et \(\beta\ge1+e\) rendent \(\beta,c\) calculables uniformément dans les données. Les termes à tester, aux indices globaux, sont \(z_n=\chi^n\sin(\pi c\beta^{n-K})\). L'énumération de \(K\) conserve le rang de départ de chaque queue. L'imparité du sinus dispense de traiter séparément les multiplicateurs négatifs.

Au stade \(t\), pour les données désignées, on fait progresser en parallèle les trois recherches suivantes, en consacrant successivement du temps à chacune et à chacun de ses essais finis.

1. À partir du premier bloc disponible, énumérer tous les segments finis de blocs et tous les choix d'au plus \(\lceil k_j/t\rceil\) indices par bloc. Chercher un choix \(F\) pour lequel \(\left|\sum_{n\in F}z_n\right|>t\). L'inégalité stricte peut se certifier par approximations rationnelles. Cette recherche évite d'avoir à décider l'égalité de deux valeurs calculables.
2. Chercher \(l\ge0\) tel que \(|u_l-c\beta^l|>1/4\), par la même méthode d'approximation.
3. Chercher un certificat que la suite \(u_l\) coïncide sur une queue avec une récurrence entière dont la racine dominante est de Pisot et dont les autres racines sont de module strictement inférieur à \(1\).

Voici un procédé pour la troisième recherche. Énumérer les rangs \(H\) et les polynômes unitaires irréductibles \(P\in\mathbb Z[X]\) de degré \(d\ge1\), ayant une racine réelle \(\alpha>1\) et tous les autres zéros dans le disque unité ouvert. On peut vérifier ces conditions par arithmétique des nombres algébriques. À partir de \(u_H,\ldots,u_{H+d-1}\), former la continuation entière \(w_l\) suivant \(P\), avec \(w_0=u_H\). Ses racines sont simples, et la résolution du système de Vandermonde donne ses coefficients algébriques. Exiger que le coefficient \(C\) de \(\alpha^l\) soit strictement positif. On peut calculer des rationnels \(0<\rho<1\) et \(B>0\) tels que \(|w_l-C\alpha^l|\le B\rho^l\) pour tout \(l\). Pour \(d=1\), le reste est nul. On obtient une borne effective après laquelle \(w_l>0,\ |w_{l+1}/w_l|\le\alpha+1\), et
\[
 \left|w_{l+2}-\frac{w_{l+1}^2}{w_l}\right|
 \le B(\alpha+\rho)(\alpha+1+\rho)\rho^l<\frac12 .
\]
En effet, \(|w_{l+1}-\alpha w_l|\le B(\alpha+\rho)\rho^l\), et l'innovation se majore en soustrayant les deux erreurs successives, dont la première est multipliée par \(w_{l+1}/w_l\). Avant cette borne, vérifier directement la positivité des dénominateurs et \(w_{l+2}=\lfloor w_{l+1}^2/w_l+1/2\rfloor\) en arithmétique entière. Un certificat accepté assure par récurrence \(w_l=u_{H+l}\) à tous les rangs, puis \(\beta=\alpha\).

Si la première recherche aboutit, ajouter \(F\) à \(A\) et clore le stade après son dernier bloc. Si la deuxième ou la troisième aboutit en premier, clore le stade après un bloc laissé vide. Le premier bloc disponible est consommé même lors d'un tel rejet.

**Terminaison.** Si la première recherche n'aboutit pas, les \(k_j\) plus gros \(|z_n|\) des blocs ont une somme totale finie. En effet, une somme infinie ferait apparaître sur une queue et pour un même signe un prélèvement de somme supérieure à \(t\), par l'argument précédent. En particulier \(z_n\to0\). Si \(\beta\) était transcendant, la minoration d'énergie applicable à \(c\beta^{-K}\ne0\) ferait diverger cette somme des plus gros termes. Donc \(\beta\) est algébrique. Si la deuxième recherche n'aboutit pas non plus, alors \(|u_l-c\beta^l|\le1/4\) pour tout \(l\). Comme \(z_{K+l}\to0\), ces différences tendent vers zéro. Le théorème publié de Pisot donne que \(\beta\) est de Pisot. Pour son polynôme minimal \(P\), la suite entière \(P(S)u_l\), où \(S\) est le décalage, tend vers zéro, donc est finalement nulle. Sur cette queue la continuation à partir des \(d\) premiers termes a un coefficient dominant \(c\beta^H>0\), et elle suit les arrondis par définition des \(u_l\). La troisième recherche trouvera son certificat.

**Couverture des vrais candidats.** Pour un candidat transcendant, on peut prendre \(\lambda>0\) par imparité. Les arrondis de \(\lambda\theta^n\) deviennent positifs et leur rapport tend vers \(\theta>1\). Choisir \(e>0\) rationnel suffisamment petit, puis \(K\) tel que les deux premiers arrondis de cette queue satisfassent les inégalités d'énumération, que la récurrence d'arrondi y soit exacte et que \(|r_{K+l}|<1/8\) pour tout \(l\). Les données correspondantes vérifient \(\beta=\theta,\ c=\lambda\theta^K\). La deuxième recherche ne peut aboutir, et un certificat de la troisième donnerait \(\beta\) algébrique. À chaque visite il se produit donc une excursion de module supérieur à \(t\) pour la vraie suite \(s_n\).

Chaque stade se termine et consomme au moins un bloc. Pour décider \(n\in A\), il suffit de faire avancer la construction jusqu'au stade qui a consommé le bloc contenant \(n\), avec \(0\notin A\). Le comptage déjà démontré ne dépend que des budgets par bloc. Cette construction établit la calculabilité sur papier. L'algorithme n'a pas été exécuté ni formalisé en Lean ici.

## Un tirage indépendant sur toutes les progressions

Il existe aussi un **même tirage** qui décrit les sous-sommes des sinus et celles des restes sur toutes les progressions. Cette version sur papier donne une loi de répartition et traite séparément chaque classe de résidus. La construction calculable des sections précédentes donne une partie plus clairsemée.

Prenons des variables indépendantes \(\xi_n\in\{0,1\}\) de moyennes \(p_n=1/(1+\log\log(n+16))\), et \(A=\{n:\xi_n=1\}\). Avec probabilité un, pour tout \(h\ge1\) et tout \(0\le a<h\),
\[
 \#\{n<N:n\in A,\ n\equiv a\bmod h\}\sim\frac{N}{h\log\log N}.
\]
En effet \(p_n/p_N\to1\) uniformément pour \(\sqrt N\le n\le N\), et la contribution du premier tronçon à l'espérance est \(O(\sqrt N)\). L'inégalité de Hoeffding donne, pour tout \(\varepsilon>0\), une probabilité sommable en \(N\) d'un écart à l'espérance supérieur à \(\varepsilon N/\log\log N\). On conclut par Borel–Cantelli.

Considérons maintenant **toutes** les orbites \(\theta>1\) transcendante, \(\lambda\ne0\), à restes \(r_n=\lambda\theta^n-a_n\to0\), avec \(a_n\) entiers les plus proches. Pour \(x=\pm\theta\), \(y=\pi\lambda\) et \(s_n=\sin(yx^n)\), les assertions suivantes valent simultanément avec probabilité un.

1. Pour chaque \(h\) et chaque entier \(L\ge1\), les vecteurs de sommes partielles
   \[
   \left(\sum_{\substack{n<N,\ n\in A\\ n\equiv a\bmod h}}s_n\right)_{0\le a<h}
       \pmod{L}
   \]
   visitent infiniment souvent toute boîte ouverte du tore \((\mathbb R/L\mathbb Z)^h\). Il en va de même en prenant \(A^c\). En particulier, les sommes partielles sur chaque progression sont non bornées pour chacune des deux parties, même si la série initiale diverge.
2. Pour tous \(d,h\ge1\) et \(0\le a<h\), les vecteurs
   \[
      \sum_{\substack{n<N,\ n\in A\\ n\equiv a\bmod h}}
           (r_n,r_{n+1},\ldots,r_{n+d-1})\pmod1
   \]
   visitent infiniment souvent toute boîte ouverte de \((\mathbb R/\mathbb Z)^d\), et de même pour \(A^c\). Modulo un, ces vecteurs sont aussi les \(d\) décalages consécutifs de la même sous-somme de puissances \(\lambda\sum\theta^n\). Pour une orbite de Pisot à restes tendant vers zéro, toutes ces séries vectorielles de restes convergent absolument.

**Preuve.** Sur chaque progression, l'énergie des sinus jusqu'à \(N\) est \(\gg\log\log N\) pour tout \(N\) assez grand. On applique la minoration sur papier à la base transcendante \(\theta^h\) et au multiplicateur \(\lambda\theta^a\). Pour le vecteur de restes, une projection entière non nulle \((k_0,\ldots,k_{d-1})\) donne la suite \(\sum_jk_j r_{n+j}\). C'est, à un entier près, \(\lambda\theta^n P(\theta)\), avec \(P(X)=\sum_jk_jX^j\). La transcendance donne \(P(\theta)\ne0\) et la somme tend vers zéro. Elle est donc elle-même le vrai reste sur la queue, avec la même minoration d'énergie sur chaque progression. [Minoration de l'énergie](Energie-double-logarithme.md)

Pour une telle projection scalaire \(z_n\), posons \(E(N)=\sum_{n<N}z_n^2\), en mettant zéro hors des rangs testés. Pour le premier vecteur, un caractère du tore prend \(z_n=(k_a/L)s_n\) sur la classe \(a\), avec au moins un \(k_a\ne0\). Dans les deux cas, \(E(N)\gg\log\log N\), \(z_n\to0\), et une sommation par parties donne
\[
 \sum_{n<N}p_n(1-p_n)z_n^2\gg\log\log\log N.
\]
En effet \(1-p_n\) est minoré sur la queue et \(p_n-p_{n+1}\sim1/(n\log n(\log\log n)^2)\). Le module du coefficient de Fourier de l'incrément entre \(M\) et \(N\), pour le caractère choisi, est majoré par
\[
 \prod_{M\le n<N}\left|1-p_n+p_n e^{2\pi i z_n}\right|
 \ \le\ \exp\left(-2\sum_{M\le n<N}p_n(1-p_n)\sin^2(\pi z_n)\right).
\]
Cette borne tend vers zéro à \(M\) fixé, y compris pour le masque complémentaire, qui a le même module. Par le critère de Fourier sur le tore, les lois de ces incréments tendent vers la mesure de Haar.

Pour obtenir les visites sur un même tirage, énumérons les caractères non triviaux et choisissons des extrémités successives \(N_j\) telles que les \(j\) premiers coefficients de Fourier de l'incrément du \(j\)-ième bloc aient module \(\le1/j\). La loi de l'incrément tend alors vers Haar ; pour toute fonction continue, la convergence des intégrales est uniforme sur ses translatées, par approximation trigonométrique. Sur une boîte ouverte, choisissons une fonction continue à valeurs dans \([0,1]\), d'intégrale positive et à support dans la boîte. Conditionnellement aux blocs passés, la probabilité d'atteindre la boîte au bout du bloc suivant est ainsi minorée par une constante positive pour \(j\) assez grand. La probabilité de l'éviter pendant \(k\) blocs est donc au plus \((1-c)^k\). On intersecte les événements de probabilité un pour une base dénombrable de boîtes, pour les paramètres entiers et pour tous les couples candidats, dénombrables par la récurrence d'arrondi. Les temps de bloc peuvent dépendre de l'orbite. Dans le premier résultat, laisser \(L\) parcourir les entiers entraîne la non-bornitude des sommes réelles, car une suite bornée par \(C\) ne peut approcher \(L/2\) modulo un entier \(L>4C\).

En particulier, pour chaque progression \(I=a+h\mathbb N\) et presque tout tirage, on a simultanément
\[
 D_{\rm abs}=
 \{(x,y):s_n\to0,\ \sup_N|\sum_{n<N,\ n\in A\cap I}s_n|<\infty\}
 =
 \{(x,y):s_n\to0,\ \sup_N|\sum_{n<N,\ n\in A^c\cap I}s_n|<\infty\}.
\]
En effet, le cas algébrique avec terme tendant vers zéro relève de la classification publiée, et \(|x|\le1\) ainsi que \(y=0\) se traitent directement. L'équivalence reste vraie en remplaçant \(s_n\to0\) par la convergence de la série complète. Cette loi porte sur les sous-sommes choisies par le tirage. La convergence en ordre naturel pour une véritable orbite transcendante reste ouverte. [Classification aux bases algébriques](https://doi.org/10.4153/CMB-2006-010-9)

## Pourquoi garder le terme général

Pour toute partie \(A\) ayant des trous arbitrairement longs, il existe un exemple à la base entière \(x=3\) dont la sous-série sur \(A\) converge absolument alors que le terme de la série complète ne tend pas vers zéro. Ceci s'applique en particulier à toute partie de densité nulle.

Choisissons des entiers \(m_j\ge1\) croissants, pour \(j\ge1\), tels que \([m_j-j,m_j)\cap A=\varnothing\) et \(m_{j+1}-m_j\to\infty\). On peut à chaque étape placer le nouveau trou après un préfixe arbitraire. Posons \(\lambda=\sum_{j\ge1}3^{-m_j}\) et \(y=\pi\lambda\). Pour tout \(n\ge0\), les indices \(m_j\le n\) fournissent un entier dans \(\lambda 3^n\). Il vient donc
\[
 \sum_{n\in A}|\sin(\pi\lambda3^n)|
 \le\pi\sum_j\sum_{\substack{n\in A\\n<m_j}}3^{n-m_j}
 \le \frac{\pi}{2}\sum_j3^{-j}<\infty .
\]
Au rang \(n=m_j-1\), le chiffre d'indice \(m_j\) donne \(1/3\) modulo les entiers. La somme des chiffres ultérieurs y est \(O(3^{m_j-m_{j+1}})\) par comparaison géométrique. Ainsi \(|\sin(\pi\lambda3^{m_j-1})|\to\sin(\pi/3)>0\). Une sous-série sur une telle partie ne détecte donc pas à elle seule la convergence absolue sur tout \(\mathbb R^2\).
