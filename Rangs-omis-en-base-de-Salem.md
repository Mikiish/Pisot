# Quels rangs peut-on omettre en base de Salem ?

Soit \(\theta>1\) un nombre de Salem et \(K=\mathbb Q(\theta)\). Pour toute partie infinie \(G\subset\mathbb N\), on a l'équivalence
\[
 \left(\exists\lambda\in\mathbb R\setminus\{0\},\
 \lim_{\substack{n\to\infty\\n\in G}}\|\lambda\theta^n\|_{\mathbb Z}=0\right)
 \quad\Longleftrightarrow\quad
 \mathbb N\setminus G\text{ contient des intervalles d'entiers de longueur arbitraire}.       \tag{1}
\]
En particulier, un ensemble \(G\) à écarts bornés ne suffit à aucun multiplicateur non nul.

On peut aussi choisir les rangs omis pour contrôler la série signée. Pour toute fonction croissante \(g(N)\to\infty\), il existe **un même** \(E\subset\mathbb N\) de densité nulle, avec \(\#(E\cap[0,N])=o(g(N))\), et un \(K\)-espace vectoriel \(V\subset\mathbb R\) de dimension \(2^{\aleph_0}\) tels que pour tout \(\mu\in V\setminus\{0\}\) et chaque \(\chi\in\{-1,1\}\),
\[
 \begin{split}
 &\|\mu\theta^n\|_{\mathbb Z}\longrightarrow0\quad(n\to\infty,\ n\notin E),\\
 &\sum_{n\notin E}\sin(2\pi\mu(\chi\theta)^n)\quad\text{converge dans l'ordre naturel},\\
 &\sum_{n\notin E}\sin^2(2\pi\mu(\chi\theta)^n)=+\infty .                   \tag{2}
 \end{split}
\]
Sur une même suite \(M_j\in E\), les modules des sinus ont une limite strictement positive pour chaque \(\mu\ne0\) de \(V\). On peut obtenir que tous ces \(\mu\) soient transcendants. Le domaine de convergence de la série **complète** à \(x=\pm\theta\) reste réduit à \(y=0\).

Rauzy appelle fréquence de \(J\subset\mathbb N\) le supremum des \(A\ge1\) tels que \([m,Am)\cap\mathbb N\subset J\) pour des \(m\) arbitrairement grands. Une fréquence infinie implique une densité supérieure égale à un et permet une densité inférieure nulle. Parmi les bases algébriques, Rauzy caractérise les nombres de Pisot et de Salem par l'existence d'un multiplicateur non nul et d'un tel \(J\) sur lequel les distances tendent vers zéro. Pour une base de Salem, il construit un même \(J\) de fréquence infinie qui convient à une famille de multiplicateurs de cardinal continuum, nécessairement transcendants. [Rauzy, définition et corollaire, pp. 175–176](https://www.numdam.org/article/AIF_1966__16_1_159_0.pdf#page=18) · [Rauzy, chap. IV, §4, pp. 198–206](https://www.numdam.org/article/AIF_1966__16_1_159_0.pdf#page=41)

**Statut.** Les preuves sur papier ci-dessous traitent les rangs prescrits dans (1), puis le comptage des omissions et la convergence signée sur un sous-espace commun dans (2). Le critère de Pisot–Vijayaraghavan exclut tout multiplicateur homocline non nul sur une base de Salem. Pour chaque tolérance fixe, le résultat classique de Salem, rapporté par Smyth, donne un multiplicateur qui maintient tous les termes sous cette tolérance. [Kwapisz, théorème 1](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf) · [Smyth, *Seventy years of Salem numbers*, proposition 4](https://arxiv.org/pdf/1408.0195#page=4) · [Lind et Schmidt, groupe homocline de la matrice compagnon, exemple 3.4](https://sites.math.washington.edu/~lind/Papers/HomoclinicPoints.pdf#page=6)

## Les écarts bornés permettent de reconstruire un multiplicateur

Notons \(d=[K:\mathbb Q]\), \(\beta=\theta^{-1}\), et \(\zeta_l,\overline{\zeta_l}\), \(1\le l\le s\), les paires de conjugués de module un. Pour \(\alpha\in K^\times\), \(\operatorname{Tr}(\alpha\theta^h)=\alpha\theta^h+O_\alpha(1)\). Tout hyperplan rationnel de \(K\) est le noyau d'une forme \(\operatorname{Tr}(\alpha\,\cdot)\) avec \(\alpha\ne0\). Il ne contient donc qu'un nombre fini de puissances \(\theta^h,\ h\ge0\).

Supposons que tout intervalle de \(H\) entiers assez tardifs rencontre \(G\). Pour chaque \(n\) assez grand, les puissances \(\theta^h\) telles que \(n+h\in G,\ h\ge0\), engendrent \(K\). La longueur nécessaire pour en extraire une base est bornée uniformément en \(n\) : dans le compact des mots binaires infinis sans plage de \(H\) zéros, les cylindres dont les \(1\) désignent une base dans un préfixe forment un recouvrement ouvert. D'où un horizon \(T(\theta,H)\) fini. Il n'y a qu'un nombre fini de bases extraites à cet horizon. Dans chacune, développons \(1\) avec des coefficients rationnels et effaçons tous les dénominateurs par un même entier \(D\ge1\). Ainsi, à chaque \(n\) tardif,
\[
 D=\sum_{h\in F_n} k_{n,h}\theta^h,\quad
 n+F_n\subset G,\quad F_n\subset[0,T],\quad \sum_h|k_{n,h}|\le C_{\theta,H}.
\]
En multipliant par \(\lambda\theta^n\) puis en prenant la distance à l'entier, la convergence le long de \(G\) donne \(\|D\lambda\theta^n\|_{\mathbb Z}\to0\) sur tous les rangs. Le critère publié exclut \(D\lambda\ne0\), ce qui démontre la nécessité dans (1).

On peut prendre \(T(\theta,H)\le C_\theta H\). En effet, dans la base des puissances inférieures à \(d\), les coordonnées entières de \(\theta^h\) sont \(O_\theta(\theta^h)\), par inversion du Vandermonde des plongements. Si \(k<d\) vecteurs indépendants ont été sélectionnés avec \(h\le m\), les cofacteurs de \(k\) colonnes indépendantes complétées d'une autre colonne donnent une forme entière non nulle qui s'annule sur eux et dont les coefficients sont \(O_\theta(\theta^{km})\). Son représentant \(\alpha\) dans la base duale pour la trace a tous ses conjugués \(O_\theta(\theta^{km})\), et un même entier fixe rend \(\alpha\) entier algébrique après multiplication. Par la norme, \(|\alpha|\gg_\theta\theta^{-(d-1)km}\). Dès lors \(\operatorname{Tr}(\alpha\theta^h)=0\) impose \(h\le dkm+O_\theta(1)\). Un bon rang dans les \(H\) positions suivantes augmente le rang. Après \(d\) choix, le plus grand décalage est \(O_\theta(H)\). Le dénominateur \(D\) peut dépendre de \(H\).

En particulier, pour tout \(\lambda\ne0\) et tout \(H\) fixé, on a \(\limsup_{n\to\infty}\min_{0\le h<H}\|\lambda\theta^{n+h}\|_{\mathbb Z}>0\). Sinon, les minima choisis dans les blocs disjoints de longueur \(H\) fourniraient une partie de bons rangs tendant vers zéro, à écarts au plus \(2H\).

## Prescrire les plongements sauf le contractant

Écrivons \(O=\mathbb Z[\theta]\), \(\sigma_l(\theta)=\zeta_l\) et \(\sigma_-(\theta)=\beta\). La projection
\[
 U\longmapsto (U,\sigma_1U,\ldots,\sigma_s U)
\]
de \(O\) est dense dans \(\mathbb R\times\mathbb C^s\). En effet, sinon une forme réelle non nulle sur cet espace aurait des valeurs entières sur le projeté de \(O\), par la description des sous-groupes fermés de l'espace euclidien. Relevons cette forme à l'espace de Minkowski en lui donnant un coefficient nul à la place \(\beta\). Sur \(K\), elle s'écrit \(\operatorname{Tr}(\alpha\,\cdot)\) avec \(\alpha\in K\), puisqu'elle est rationnelle sur la base de \(O\) et que la trace est non dégénérée. Les vecteurs de Minkowski de cette base engendrent l'espace sur \(\mathbb R\). Son coefficient en \(\beta\) est donc \(\sigma_-(\alpha)=0\), d'où \(\alpha=0\), contradiction.

Pour tout entier \(q\ge1\), la même densité vaut sur chacune des classes de \(O/qO\). Pour une précision donnée et des cibles prises dans un compact, on peut de plus exiger \(|\sigma_-(U)|\le H\), avec une même borne pour toutes les cibles et toutes les classes : choisir un sous-recouvrement fini par des voisinages de projections admissibles dans chacune des classes, puis prendre le maximum sur ces choix finis.

## Construction des multiplicateurs et des rangs omis

Prenons une famille \(\mathcal A\subset(1/4,1/3)\) algébriquement indépendante sur \(\overline{\mathbb Q}\), de cardinal \(2^{\aleph_0}\). Elle existe puisque le corps de base est dénombrable et qu'un corps engendré par une famille infinie a, après clôture algébrique, au plus le cardinal de cette famille augmenté de \(\aleph_0\). Posons \(\epsilon_j=2^{-j}\), \(j\ge1\). Pour chaque \(v\in\mathcal A\) partons de \(\Lambda_{0,v}=0\) et construisons
\[
 \Lambda_{j,v}=\Lambda_{j-1,v}+\theta^{-M_j}U_{j,v}\in j!\,O
\]
avec les conditions
\[
 |U_{j,v}-v|<\epsilon_j^2,\quad
 |\sigma_1\Lambda_{j,v}-\epsilon_j v|<\epsilon_j^2,\quad
 |\sigma_l\Lambda_{j,v}|<\epsilon_j^2\ (l>1),\quad
 |\sigma_- U_{j,v}|\le H_j.                                                   \tag{3}
\]
Pour cela, imposer \(U_{j,v}\equiv-\theta^{M_j}\Lambda_{j-1,v}\pmod{j!O}\), ce qui suffit car \(\theta\) est une unité de \(O\). À la place \(l\), la cible pour \(U_{j,v}\) est \(\zeta_l^{M_j}(\epsilon_j v\mathbf1_{l=1}-\sigma_l\Lambda_{j-1,v})\). Ces cibles restent dans un compact fixe, y compris au premier étage. Le résultat de projection fournit \(H_j\ge1\) **avant** de choisir \(M_j\), uniformément en \(v\), en la classe et en la rotation. On a \(0<U_{j,v}<1\) et \(\lambda_v=\lim_j\Lambda_{j,v}\) existe.

Choisissons un entier \(W_j\ge j\) tel que \((1+H_j)\theta^{-W_j}\le\epsilon_j\). Au moment de choisir \(M_j\), on connaît les rayons jusqu'à \(W_j\). Soient
\[
 E_j=[M_j-W_j,M_j+W_j]\cap\mathbb N,\qquad E=\bigcup_j E_j,\qquad
 I_j=(M_j+W_j,M_{j+1}-W_{j+1})\cap\mathbb N .
\]
On peut prendre les fenêtres disjointes, avec \(|I_{j-1}|\ge\epsilon_{j-1}^{-2}\), et
\[
 \min\bigl(g(M_j-W_j),\,\sqrt{M_j-W_j}\bigr)
       \ \ge j\sum_{i\le j}(2W_i+1).
\]
Entre le début de \(E_j\) et celui de \(E_{j+1}\), ceci donne \(\#(E\cap[0,N])\le\min(g(N),\sqrt N)/j\). On peut également imposer \(H_j\le\theta^{M_j}\) et \(M_{j+1}/M_j\to\infty\). **Si un ensemble \(G\) est prescrit avec des trous de longueur non bornée**, on place chaque \(E_j\) dans un tel trou. Pour chaque largeur fixée il y a de la place arbitrairement tard. Le complément des fenêtres ainsi choisies contient \(G\). On utilisera cette inclusion pour la convergence des distances dans (1). Les assertions de séries de (2) concernent le complément entier de ces fenêtres.

## Une erreur de somme absolue finie sur les intervalles conservés

Prenons des \(v_i\in\mathcal A\) distincts et des \(c_i\in K\) non tous nuls, en nombre fini. Notons
\[
 \mu=\sum_i c_i\lambda_{v_i},\quad A_j=\sum_i c_i\Lambda_{j,v_i},\quad
 u_j=\sum_i c_i U_{j,v_i},\quad u=\sum_i c_i v_i,\quad u'=\sum_i \sigma_1(c_i)v_i .
\]
Alors \(u_j\to u\), et \(u,u'\) sont transcendants sur \(\overline{\mathbb Q}\), par indépendance de la famille et injectivité des plongements. En particulier \(u\notin\frac12\mathbb Z\) et \(u'\ne0\). Pour \(j\) assez grand, \(A_j\in O\) grâce au facteur \(j!\). Le coefficient central \(b_{j,l}=-\sigma_l(A_j)\) vérifie
\[
 b_{j,1}=-\epsilon_j u'+O_{\boldsymbol c}(\epsilon_j^2),\qquad
 b_{j,l}=O_{\boldsymbol c}(\epsilon_j^2)\quad(l>1).
\]
Posons \(f_j(n)=2\Re\sum_l b_{j,l}\zeta_l^n\). Pour \(n\in I_j\), on a l'identité
\[
 \mu\theta^n-\operatorname{Tr}(A_j\theta^n)=f_j(n)+e_n,\qquad
 e_n=\sum_{k>j}u_k\theta^{n-M_k}-\sigma_-(A_j)\theta^{-n}.                   \tag{4}
\]
La suite des \(e_n\) sur la réunion des \(I_j\) est absolument sommable. Pour chaque \(k\), sa contribution future ne touche que les \(n<M_k-W_k\), avec somme des modules \(O_{\boldsymbol c,\theta}(\theta^{-W_k})\). Sa contribution stable est \(-\sigma_-(u_k)\theta^{M_k-n}\) et ne touche que les \(n>M_k+W_k\), avec somme \(O_{\boldsymbol c,\theta}(H_k\theta^{-W_k})\). La somme en \(k\) converge. Les traces sont entières sur toute la queue. Comme \(\sup_n|f_j(n)|=O_{\boldsymbol c}(\epsilon_j)\), cela démontre la convergence vers les entiers hors de \(E\).

Aux centres \(M_j\), utilisons la trace précédente \(\operatorname{Tr}(A_{j-1}\theta^{M_j})\). La nouvelle contribution réelle est \(u_j\), les contributions centrales précédentes sont \(O_{\boldsymbol c}(\epsilon_{j-1})\), et les contributions futures tendent vers zéro car \(M_{j+1}-M_j\to\infty\). La contribution stable précédente tend également vers zéro : pour \(k<j\), majorer le terme par \(O_{\boldsymbol c}(H_k\theta^{-W_k})\), sommable en \(k\), et passer à la limite terme à terme. On obtient
\[
 \mu\theta^{M_j}\longrightarrow u\pmod1,\qquad
 |\sin(2\pi\mu(\pm\theta)^{M_j})|\longrightarrow|\sin(2\pi u)|>0 .            \tag{5}
\]
En particulier, toute combinaison ainsi choisie donne \(\mu\ne0\). Les \(\lambda_v\) sont donc \(K\)-linéairement indépendants. Leur espace engendré a la dimension annoncée. Cela achève aussi la suffisance dans (1).

La transcendance de chaque \(\mu\ne0\) de cet espace suit de la vitesse d'approximation. On a \(\mu-A_j=(u+o(1))\theta^{-M_{j+1}}\ne0\), car \(u_k\to u\ne0\) et les espacements tendent vers l'infini. Tous les conjugués de \(A_j\) sont de module \(\le\exp(O_{\boldsymbol c,\theta}(M_j))\) par \(H_k\le\theta^{M_k}\). Si \(\mu\) était algébrique, rendons \(\mu\) entier algébrique par un dénominateur fixe. La norme de la différence ainsi multipliée, dans \(K(\mu)\), serait un entier non nul pour tout \(j\) assez grand. En majorant tous ses autres facteurs, on en déduit \(|\mu-A_j|\ge\exp(-O_{\mu,\boldsymbol c,\theta}(M_j))\), en contradiction avec \(M_{j+1}/M_j\to\infty\).

## Somme signée et somme des carrés

Pour \(h\in\mathbb Z^s\setminus\{0\}\), posons \(z^h=\prod_l\zeta_l^{h_l}\). Ce produit n'est pas une racine de l'unité. En effet, pour \(h_l\ne0\) un automorphisme du corps de décomposition envoie \(\zeta_l\) sur \(\theta\), son inverse sur \(\beta\), et toutes les autres racines sélectionnées sur des racines unitaires. Le module de l'image est \(\theta^{h_l}\ne1\). De plus, si \(D\) est le degré du corps de décomposition et \(\chi=\pm1\), la norme de l'entier algébrique non nul \(1-\chi z^h\) donne
\[
 |1-\chi z^h|^{-1}\le(2\theta^{\|h\|_1})^{D-1}.                             \tag{6}
\]
En conséquence, les sommes de \(\chi^n(z^h)^n\) sur tout intervalle entier fini sont de module \(\le 2(2\theta^{\|h\|_1})^{D-1}\). [Indépendance des arguments, Akiyama et Tanigawa, lemme 1](https://publi.math.unideb.hu/paper/940/download/10_5486_PMD_2004_2888.pdf#page=3)

Dans le développement de \(f_j(n)^m\), les fréquences sont les \(z^h\) avec \(\|h\|_1\le m\). Pour \(m\) impair aucun \(h\) n'est nul, car la somme de ses composantes est impaire. La somme des modules des coefficients est \(\le(2\sum_l|b_{j,l}|)^m\). En développant le sinus et en appliquant (6), on obtient donc, pour tout sous-intervalle \(I\) de \(I_j\),
\[
 \left|\sum_{n\in I}\chi^n\sin(2\pi f_j(n))\right|
 \le 2^D\sinh\!\left(4\pi\theta^{D-1}\sum_l|b_{j,l}|\right)
 = O_{\boldsymbol c,\theta}(\epsilon_j).
\]
Cette borne est sommable en \(j\) et traite les coupures au milieu d'un intervalle. L'erreur (4) change la somme d'au plus \(2\pi\sum |e_n|<\infty\) en valeur absolue terme à terme, ce qui donne la convergence en ordre naturel.

Au degré deux, les seules fréquences constantes proviennent des deux ordres d'un mode et de son inverse. Tous les autres termes ont des sommes géométriques bornées. Ainsi
\[
 \sum_{n\in I_j} f_j(n)^2
 =2|I_j|\sum_l |b_{j,l}|^2+O_\theta\!\left((\sum_l|b_{j,l}|)^2\right).
\]
Le membre de droite est minoré sur la queue par une constante strictement positive, car \(|I_j|\epsilon_j^2\ge1\) et \(|b_{j,1}|/\epsilon_j\to|u'|>0\). Comme \(\sup|f_j|\to0\), \(\sum_{j,n\in I_j}\sin^2(2\pi f_j(n))=\infty\). L'erreur de (4) est sommable et \(t\mapsto\sin^2(2\pi t)\) est lipschitzienne. La divergence se transporte donc aux sinus réels. Elle implique celle de la somme des modules, ce qui achève (2).

**Étapes vérifiées dans Lean.** Pour \(|z|=1,\ z\ne1\), le projet vérifie la majoration de la somme géométrique sur tout intervalle par \(2/|1-z|\). Pour un seul mode complexe et \(z^2\ne1\), il majore l'écart de \(\sum_{n<N}(\Re(c z^{A+n}))^2\) à \(N|c|^2/2\) par \(|c|^2/|1-z^2|\). Le passage aux différents plongements et la construction du sous-espace sont sur papier. [Somme géométrique](Pisot.lean#L2393) · [Énergie d'un mode](Pisot.lean#L2412)

## Un multiplicateur algébrique impose davantage d'excursions

Soit \(\lambda\ne0\) réel algébrique. Il existe \(\rho>0\) tel que, pour **tout** \(\eta>0\), chaque intervalle \([m,(1+\eta)m]\) assez tardif contienne un \(k\) avec \(\|\lambda\theta^k\|_{\mathbb Z}>\rho\). Par conséquent,
\[
 \frac{1}{\log N}\#\{k\le N:\|\lambda\theta^k\|_{\mathbb Z}>\rho\}\ \longrightarrow\ +\infty.       \tag{7}
\]
Pour \(\lambda\in K^\times\), les écarts entre ces excursions sont même bornés. Ainsi, si les distances tendent vers zéro hors d'un ensemble dont le comptage est \(O(\log N)\), le multiplicateur non nul est nécessairement transcendant.

Soit \(P\) le polynôme minimal de \(\theta\). Pour \(\lambda\) algébrique hors de \(K\), l'assertion locale et (7) découlent déjà du théorème de Rauzy sur les multiplicateurs algébriques. Pour \(0<\rho<1/\|P\|_1\), un ensemble de bons rangs de fréquence supérieure à un avec distances \(\le\rho\) imposerait \(\lambda\in K\). Le même théorème impose une base de Pisot lorsque les distances tendent vers zéro sur un ensemble de fréquence supérieure à un. La preuve par la norme donnée ci-dessous fournit le contrôle des écarts pour \(\lambda\in K^\times\), avec un seuil qui peut dépendre de \(\lambda\). [Rauzy, chap. III, §2, pp. 183–187](https://www.numdam.org/article/AIF_1966__16_1_159_0.pdf#page=26)

Choisissons d'abord \(0<\rho<\min(1/2,1/\|P\|_1)\). Sur une plage \([m,n]\) entière de distances \(\le\rho\), les arrondis \(a_k\) satisfont la récurrence de \(P\) dès que tous les termes qui y interviennent sont dans la plage, puisque le défaut entier a module au plus \(\rho\|P\|_1<1\). Si la plage contient au moins \(d\) termes, les \(d\) premiers imposent un unique \(t\in K\) tel que \(a_k=\operatorname{Tr}(t\theta^k)\) sur la plage, par dualité de la trace puis par récurrence. Comme \(\theta\) est une unité de \(O\), les \(\theta^m,\ldots,\theta^{m+d-1}\) sont une base entière de \(O\). Donc \(t\) appartient au dual de \(O\) pour la trace, réseau fixe à dénominateur entier borné.

Résolvons le Vandermonde des plongements sur les \(d\) premiers puis sur les \(d\) derniers indices. Pour un départ \(k\), ses inconnues sont \((t-\lambda)\theta^k,\,\sigma_-(t)\beta^k,\,\sigma_l(t)\zeta_l^k\) et leurs termes conjugués complexes aux places unitaires. Le second membre est le vecteur des \(a_{k+h}-\lambda\theta^{k+h}\), pour \(0\le h<d\), de norme sup \(\le\rho\). La matrice est fixe. On en tire
\[
 |t-\lambda|\le C_\theta\rho\,\theta^{-n},\qquad
 |\sigma_-(t)|\le C_\theta\rho\,\theta^m,\qquad
 \max_l|\sigma_l(t)|\le C_\theta\rho .                                            \tag{8}
\]
Si \(\lambda\in K^\times\), réduisons \(\rho\) pour que \(C_\theta\rho<\max_l|\sigma_l(\lambda)|\). Alors \(t\ne\lambda\), et la norme entière non nulle de \(D(\lambda-t)\), pour un dénominateur fixe \(D\), est au plus \(C_{\lambda,\theta}\theta^{m-n}\) en valeur absolue. La longueur des plages est donc bornée.

Pour \(\lambda\) algébrique hors de \(K\), appliquons le théorème des sous-espaces dans sa formulation sur \(K\), aux places archimédiennes. Fixons \(D\ge1\) qui rend tous les \(Dt\) entiers algébriques, et prenons le vecteur \((D,Dt)\). À la place réelle de \(\theta\), les deux formes sont \(X,\ Y-\lambda X\), et à toutes les autres places \(X,Y\). Chacune de ces paires est indépendante et ses coefficients sont algébriques. Avec les valeurs absolues normalisées (poids \(1/d\) aux places réelles, \(2/d\) aux places complexes), le produit des modules de ces formes est, par (8), \(\ll\theta^{(m-n)/d}\). La hauteur projective \(H(1,t)\) est \(\ll\theta^{m/d}\), les dénominateurs étant bornés. Si \(n\ge(1+\eta)m\), le produit est inférieur à \(H(1,t)^{-\eta/2}\) pour \(m\) assez grand. Le théorème pour les vecteurs entiers enferme ces vecteurs dans une union finie de droites propres de \(K^2\), donc il n'y a qu'un nombre fini de valeurs de \(t\). Aucune ne peut satisfaire \(|t-\lambda|\ll\theta^{-n}\) pour \(n\) arbitrairement grand. Le passage à \(\lfloor(1+\eta)m\rfloor\) se fait en employant \(\eta/2\) dans cette preuve. [Bilu, théorème 2.5, formulation sur un corps de nombres](https://www.numdam.org/item/AST_2008__317__1_0.pdf#page=7)

Enfin les rangs successifs \(k_j\) d'excursion vérifient \(k_{j+1}/k_j\to1\), en appliquant le résultat depuis \(k_j+1\). Ainsi \((\log k_j)/j\to0\) par moyenne de Cesàro des logarithmes des rapports, ce qui donne (7) pour tout \(N\).

Pour comparaison, Gao et Yip obtiennent un minorant logarithmique pour la distance à l'entier lorsque le multiplicateur est hors de \(K\) et non Liouville sur \(K\). Kaneko contrôle, avec le théorème des sous-espaces, les lacunes entre défauts de la récurrence des parties entières. Son énoncé de comptage porte sur la partie fractionnaire, qui peut être proche de \(1\). La preuve de (7) ci-dessus travaille directement avec la distance à l'entier. [Gao et Yip, théorème 1.4](https://arxiv.org/html/2408.02972v3#Thmtheorem1.4) · [Kaneko, théorème 1.1 et §5](https://math.colgate.edu/~integers/k5/k5.pdf)

## Les autres bases algébriques et le seuil logarithmique

Soit \(\alpha>1\) réelle algébrique, de polynôme minimal primitif entier \(P\), de degré \(d\) et de mesure de Mahler \(M(\alpha)\). Lorsque \(\alpha\) est hors des classes de Pisot et de Salem, \(Q=M(\alpha)/\alpha>1\). En effet, \(M(\alpha)=\alpha\) exige que \(P\) soit unitaire au signe près et que tous les autres conjugués soient de module \(\le1\). Si l'un d'eux est sur le cercle unité, son inverse est aussi son conjugué complexe. L'irréductibilité de \(P\) rend alors \(P\) réciproque, ce qui donne le cas Salem.

Fixons \(0<\rho<\min(1/2,1/\|P\|_1)\). Pour **tout** réel \(\lambda\ne0\), on obtient
\[
 \#\{k\le N:\|\lambda\alpha^k\|_{\mathbb Z}>\rho\}
 \ \ge\ \frac{\log N}{\log(1+\log\alpha/\log Q)}-O_{\alpha,\lambda,\rho}(1).       \tag{9}
\]
Le théorème de Rauzy majore la fréquence \(A\) de l'ensemble des bons rangs par \(1+\log\alpha/\log Q\). L'estimation intermédiaire (9) de sa preuve donne déjà le contrôle de la longueur d'une plage en fonction de son départ, avec un terme additif borné. Voici la preuve par la formule du produit et sa traduction en comptage des excursions. [Rauzy, chap. II, §1, pp. 176–179](https://www.numdam.org/article/AIF_1966__16_1_159_0.pdf#page=19)

Sur une plage \([m,n]\) de distances \(\le\rho\), la récurrence de \(P\) est exacte sur les arrondis \(a_k\). Supposons \(n-m\ge d-1\), et posons \(r=n-m-d+1\). La dualité de la trace sur \(K=\mathbb Q(\alpha)\) donne un unique \(u\in K\) avec \(a_{m+h}=\operatorname{Tr}(u\alpha^h)\) pour \(0\le h<d\), et la récurrence prolonge l'identité jusqu'à \(h=n-m\). Les \(d\) premiers et les \(d\) derniers arrondis étant entiers, \(u\) et \(u\alpha^r\) appartiennent au réseau fixe dual de \(\sum_{h<d}\mathbb Z\alpha^h\) pour la trace. Un entier \(D\ge1\) rend donc \(Du\) et \(Du\alpha^r\) entiers algébriques. Pour \(m\) assez tardif, \(a_m\ne0\) et \(u\ne0\).

Aux deux extrémités, le Vandermonde fixe appliqué aux erreurs \(a_{k+h}-\lambda\alpha^{k+h}\) donne
\[
 |u|\ll_{\alpha,\lambda}\alpha^m,\qquad
 |\sigma u|\ll_{\alpha,\rho}\min(1,|\sigma\alpha|^{-r})
 \quad(\sigma\ne\mathrm{id}).
\]
À chaque place finie \(v\), l'intégralité donne \(|Du|_v\le\min(1,|\alpha|_v^{-r})\). Prenons les valeurs absolues compatibles avec la formule du produit, avec le module au carré aux places complexes et \(N(\mathfrak p)^{-\operatorname{ord}_{\mathfrak p}}\) aux places finies. Le produit des \(\max(1,|\alpha|_v)\) sur les places autres que la place réelle principale est \(M(\alpha)/\alpha\), par la formule de la hauteur. Appliquée à \(Du\ne0\), la formule du produit donne
\[
 r\log Q\ \le\ m\log\alpha+O_{\alpha,\lambda,\rho}(1).
\]
Ainsi les excursions sont infinies et leurs indices successifs \(e_j\) vérifient \(e_{j+1}\le(1+\log\alpha/\log Q)e_j+O_{\alpha,\lambda,\rho}(1)\). L'itération donne (9). Pour les bases rationnelles non entières et pour les bases ayant un autre conjugué archimédien de module \(>1\), le minorant d'ordre logarithmique est aussi donné par Gao et Yip. [Gao et Yip, théorèmes 1.2 et 1.7](https://arxiv.org/html/2408.02972v3#Thmtheorem1.7)

**Lorsque les deux paramètres sont algébriques.** Soient \(\alpha>1\) et \(\lambda\ne0\) réels algébriques. Si les distances ne tendent pas vers zéro sur l'orbite entière, on peut choisir \(\rho>0\) pour lequel le nombre d'excursions divisé par \(\log N\) tend vers \(+\infty\). Ainsi, sur tout complément de \(O(\log N)\) omissions jusqu'au rang \(N\), la convergence des distances équivaut pour ce couple à la convergence sur tous les rangs.

Pour le voir, reprenons la preuve de (7) avec \(w=u\alpha^{-m}\). Soit \(S\) l'ensemble des places archimédiennes, des places finies où \(|\alpha|_v\ne1\) et de celles divisant \(D\). Le vecteur \((D,Dw)\) est \(S\)-entier. À la place principale, \(|w-\lambda|\ll\alpha^{-n}\) par le dernier Vandermonde. Aux autres places de \(S\), on a \(|Dw|_v\ll_v|\alpha|_v^{-m}\) par le premier Vandermonde ou l'intégralité de \(Du\). En revenant aux valeurs absolues normalisées par \(d\), la formule du produit pour \(\alpha\) majore par \(C\alpha^{(m-n)/d}\) le produit des formes du théorème 2.5 de Schlickewei, prises comme dans (8). Les mêmes bornes donnent \(\log H(1,w)=O_{\alpha,\lambda}(m+1)\). Sur des plages \(n\ge(1+\eta)m\), le théorème impose donc un ensemble fini de valeurs de \(w\). Sur une suite de telles plages avec \(m\to\infty\), on aurait finalement \(w=\lambda\) car \(|w-\lambda|\ll\alpha^{-n}\).

Ce dernier cas exige \(\lambda\in\mathbb Q(\alpha)\). Si \(M(\alpha)>\alpha\), une place expansive différente de la principale l'exclut pour \(m\) assez grand, puisque \(|D\lambda|_v\ll_v|\alpha|_v^{-m}\). Pour une base de Salem, choisissons \(\rho\) assez petit comme dans (8) pour exclure un conjugué unitaire non nul de \(\lambda\). Pour une base de Pisot, \(w=\lambda\) entraîne que \(\operatorname{Tr}(\lambda\alpha^{m+h})\) est entier pour \(0\le h<d\), donc pour tout \(h\ge0\) par la récurrence unitaire. Les autres conjugués étant contractants, \(\|\lambda\alpha^k\|_{\mathbb Z}\to0\) sur tous les rangs. Cela achève la preuve, par le même argument de lacunes et de moyenne que pour (7). [Bilu, théorème 2.5](https://www.numdam.org/item/AST_2008__317__1_0.pdf#page=7)

**Classification sur des rangs prescrits.** Soit \(G=\mathbb N\setminus E\), où \(\#(E\cap[0,N])=o(\log N)\). Pour toute base algébrique \(\alpha>1\), il existe \(\lambda\ne0\) avec \(\|\lambda\alpha^n\|_{\mathbb Z}\to0\) sur \(G\) exactement dans les cas suivants.

- \(\alpha\) est de Pisot. L'orbite de multiplicateur \(1\) convient sur tous les rangs.
- \(\alpha\) est de Salem et \(E\) contient des intervalles de longueur arbitraire, par (1).

En effet, dans tous les autres cas hors Pisot et Salem, (9) empêche \(E\) de contenir toutes les excursions tardives. Il suffit même que \(\liminf_{N\to\infty}\#(E\cap[0,N])/\log N=0\). Le théorème B rappelé par Zaïmi caractérise les mêmes deux classes algébriques par le piégeage à toute précision sur tous les rangs, le multiplicateur pouvant dépendre de la précision. [Zaïmi, p. 418, théorème B](https://publi.math.unideb.hu/paper/1669/download/10_5486_PMD_2012_5098.pdf#page=2)

**Une même sous-série pour toutes les bases algébriques.** Pour toute jauge croissante \(g(N)\to\infty\), on peut choisir un seul \(E\) avec comptage \(o(\min(g(N),\log(N+2)))\), tel que pour toute base algébrique \(\alpha>1\), les deux séries de sinus sur \(\mathbb N\setminus E\), aux abscisses \(+\alpha\) et \(-\alpha\), convergent conditionnellement à une même ordonnée \(y_\alpha\ne0\) si et seulement si \(\alpha\) est de Pisot ou de Salem. Dans les deux cas, la somme des carrés diverge à cette ordonnée. Pour les autres bases algébriques, la condition sur le terme général échoue pour toute ordonnée non nulle, par (9) appliquée à \(\lambda=y/\pi\).

Pour le choix commun, énumérons séparément les bases de Salem et de Pisot. À l'étape \(j\), prenons le maximum des largeurs nécessaires pour les \(j\) premières de chaque liste, avec les conditions de la construction (3) et de la construction pour Pisot en fin de note. Chaque base peut entrer à son numéro d'énumération avec somme initiale nulle. Les largeurs sont déterminées avant les centres. Les centres peuvent donc encore satisfaire les conditions de comptage, d'espacement et de parité du bord gauche des fenêtres. La preuve de (2) s'applique à chaque base de Salem sur le même complément. La preuve pour les bases de Pisot figure ci-dessous. Le quantificateur existentiel sur \(y_\alpha\) est important, y compris aux bases de Pisot où certaines autres ordonnées donnent la convergence absolue de la série complète.

## Fenêtres de longueur prescrite pour une base réelle

On peut formuler exactement l'écart de quantificateurs sans imposer l'algébricité de \(\theta>1\). Les assertions suivantes sont équivalentes.

1. Pour tout \(\epsilon>0\), il existe \(t\ne0\) tel que \(\|t\theta^n\|_{\mathbb Z}<\epsilon\) à tout rang \(n\ge0\).
2. Pour toute fonction \(F:\mathbb N\to\mathbb N\) avec \(F(m)\ge m\), un ensemble résiduel de multiplicateurs \(\lambda>0\) vérifie
   \[
   \liminf_{m\to\infty}\max_{m\le n\le F(m)}\|\lambda\theta^n\|_{\mathbb Z}=0.
   \]
3. Pour chaque telle \(F\), au moins un \(\lambda>0\) vérifie la formule précédente.

Sous 1, pour tout \(\epsilon>0\), les multiplicateurs qui restent sous \(\epsilon\) à partir d'un certain rang sont denses dans \((0,\infty)\). En effet, dans un intervalle \((a,b)\), \(0<a<b\), choisissons \(0<\delta<b-a\), puis \(L>\theta b/\delta+1\). Prenons un multiplicateur \(t>0\) piégé à précision \(\epsilon/(2L)\), que l'on peut agrandir par multiplication par une puissance de \(\theta\). Pour un entier \(k\ge0\), on a \(s=t\theta^{-k}\in(\delta/\theta,\delta]\). Un multiple \(qs\in(a,b)\) s'obtient avec \(1\le q\le L\), et ses distances sont \(\le\epsilon/2\) à tout rang \(n\ge k\). Fixons maintenant \(F,j\). L'union sur \(m\ge j\) des ouverts où le maximum des distances sur \([m,F(m)]\) est \(<1/j\) est dense par ce qui précède. Le théorème de Baire donne 2 et donc 3. Une famille dénombrable de prescriptions \(F\) peut même être satisfaite simultanément par un ensemble résiduel de multiplicateurs.

Si 1 échoue, il existe \(\rho>0\) tel que, pour tout \(t>0\) et tout départ \(m\), un \(n\ge m\) satisfait \(\|t\theta^n\|_{\mathbb Z}>\rho\) (réduire de moitié la précision exclue, puis translater l'orbite). Ces ouverts en \(t\) recouvrent \([1/m,m]\) pour \(m\ge1\). Une sous-famille finie donne un dernier rang \(F(m)\) qui détecte une excursion sur tout ce compact. Chaque \(t>0\) appartient à ces compacts pour tout \(m\) assez grand. On obtient la négation de 3.

En revanche, demander **un seul** \(\lambda>0\) convenant à **toutes** les fonctions \(F\) équivaut exactement à \(\|\lambda\theta^n\|_{\mathbb Z}\to0\). En cas d'échec de la limite, il suffit de choisir \(F(m)\) égal au premier rang d'excursion au-delà de \(m\) pour une tolérance fixe. Ainsi, en base de Salem, toute liste dénombrable de croissances de fenêtres peut être satisfaite par un même multiplicateur, tandis que le critère publié exclut la convergence sur l'orbite entière.

**Les fenêtres passent aussi les tests sur la série signée.** Fixons maintenant une base de Salem, une famille dénombrable \(F_i\) telle que \(F_i(m)-m\to\infty\) pour chaque \(i\), et une énumération \(c_1,c_2,\ldots\) de \(K^\times\). Pour un ensemble résiduel de \(\lambda>0\), pour tous \(i,j\ge1\), on trouve des fenêtres \(I=[m,F_i(m)]\) arbitrairement tardives sur lesquelles, simultanément pour \(c=c_1,\ldots,c_j\) et \(\chi=\pm1\), en posant \(s_n=\sin(2\pi c\lambda(\chi\theta)^n)\),
\[
 \max_{n\in I}\|c\lambda\theta^n\|_{\mathbb Z}<1/j,\qquad
 \max_{J\subset I\ \mathrm{intervalle}}\left|\sum_{n\in J}s_n\right|<1/j,\qquad
 \sum_{n\in I}s_n^2>j.                                                       \tag{10}
\]
En particulier, un même multiplicateur transcendant passe tous ces tests. La série complète diverge pour chacune des ordonnées correspondantes, par le critère publié pour une base algébrique.

Pour la densité, donnons-nous un intervalle ouvert de multiplicateurs positifs et choisissons \(D\) tel que \(Dc\in O\) pour les \(j\) coefficients. Par la densité de la projection qui oublie la place contractante, il existe dans cet intervalle un \(t\in DO\) dont toutes les coordonnées centrales sont aussi petites que voulu. Chaque \(ct\) est entier algébrique. Modulo les entiers, \(ct\theta^n\) est la somme des modes centraux de coefficients \(-\sigma_l(ct)\) et du terme \(-\sigma_-(ct)\theta^{-n}\). Par (6) et le développement impair du sinus, les sommes signées des modes sur **tout** sous-intervalle sont de module \(O_\theta(\sum_l|\sigma_l(ct)|)\), dès que cette somme est assez petite. On la choisit assez petite pour tous les \(c\), puis on prend \(m\) assez tardif pour absorber aussi la queue absolument sommable du terme contractant. Cela donne les deux premiers tests avec marge, indépendamment de la longueur.

Pour \(t\) maintenant fixé, les modes de chaque \(ct\) ont une somme des carrés de leurs modules strictement positive puisque \(ct\ne0\). La formule quadratique précédant (7), la minoration de \(|\sin(2\pi u)|\) près de zéro par une constante fois \(|u|\), et l'erreur contractante sommable donnent \(\sum_{n\in I}s_n^2\ge C_{c,t}|I|-O_{\theta,c,t}(1)\) avec \(C_{c,t}>0\). La longueur \(|I|\to\infty\) assure le troisième test pour le même \(m\). Pour chaque \(i,j,N\), la réunion des ensembles satisfaisant (10) avec \(m\ge N\) est donc dense. Elle est ouverte, toutes les inégalités étant strictes et finies pour un \(m\) fixé. Le théorème de Baire conclut, et retirer les multiplicateurs algébriques préserve le caractère résiduel. Cette propriété porte sur des fenêtres choisies arbitrairement tard. La construction (2) donne, elle, le contrôle pour tous les rangs conservés d'un même ensemble de densité un.

### Un test nécessaire pour une solution transcendante, exact sur les bases algébriques

Fixons un signe \(\chi=\pm1\), et pour \(m\ge2\) notons \(I_m=[m,m^2]\cap\mathbb N\). Disons que \((\theta,\lambda)\), avec \(\theta>1,\ \lambda\ne0\), vérifie les trois conditions suivantes le long d'une même suite \(m_j\to\infty\), où \(s_n=\sin(\pi\lambda(\chi\theta)^n)\) :
\[
 \max_{n\in I_{m_j}}\|\lambda\theta^n\|_{\mathbb Z}\to0,\qquad
 \max_{J\subset I_{m_j}\ \mathrm{intervalle}}\left|\sum_{n\in J}s_n\right|\to0,\qquad
 \liminf_j\sum_{n\in I_{m_j}}s_n^2>0.                                      \tag{11}
\]
Toute solution de la série complète à base transcendante vérifie (11) à son ordonnée initiale \(y=\pi\lambda\). En effet, les deux premières conditions découlent du terme général et du critère de Cauchy. Pour la troisième, appliquons (1) de la note sur l'énergie de chaque queue avec \(c=1\). Pour tout \(M\) assez grand, il existe \(m\ge M\) avec \(\sum_{n=m}^{m+M-1}\|\lambda\theta^n\|_{\mathbb Z}^2>\theta^{-6}/2\). Ce bloc est contenu dans \(I_m\). L'inégalité \(\sin^2(\pi t)\ge4\|t\|_{\mathbb Z}^2\) conclut. La seule divergence d'une somme de carrés de termes abstraits ne suffirait pas pour localiser cette énergie. [Estimation sur chaque queue, formule (1)](Energie-sur-chaque-queue.md)

Parmi les bases algébriques \(\theta>1\), **il existe un \(\lambda\ne0\) vérifiant (11) exactement lorsque \(\theta\) est de Salem**. Le sens positif suit de (10), avec \(F(m)=m^2\), \(c=1\) pour les distances et \(c=1/2\) pour les sinus. Lorsque \(M(\theta)>\theta\), la preuve de (9) majore par \(O_{\theta,\lambda}(m+1)\) la longueur d'une plage de distances toutes assez petites au départ \(m\), ce qui exclut déjà la première condition.

Pour le premier test de (11), Rauzy construit en base de Salem des fenêtres précisément de la forme \([m_j,m_j^2]\). Son résultat de fréquence exclut déjà ce test pour les bases algébriques hors des classes de Pisot et de Salem. Les deux autres tests de (11) portent sur les sommes signées et l'énergie des mêmes fenêtres. [Rauzy, corollaire, p. 176](https://www.numdam.org/article/AIF_1966__16_1_159_0.pdf#page=19) · [Choix des fenêtres, p. 201](https://www.numdam.org/article/AIF_1966__16_1_159_0.pdf#page=44) · [Convergence des distances, p. 205](https://www.numdam.org/article/AIF_1966__16_1_159_0.pdf#page=48)

Il reste le cas Pisot. Sur toute plage \([m,n]\) de \(d\) termes ou plus avec \(\|\lambda\theta^k\|_{\mathbb Z}\le\rho<\min(1/2,1/\|P\|_1)\), reprenons la trace \(u\) et \(r=n-m-d+1\) de la preuve de (9). Le dernier Vandermonde donne \(|u-\lambda\theta^m|\le C_\theta\rho\,\theta^{-r}\), le premier donne \(|\sigma u|\le C_\theta\rho\) pour \(\sigma\ne\mathrm{id}\). Par la formule de trace, le module du reste au rang \(m+h\) est majoré par
\[
 C_\theta\rho\left(\theta^{h-r}+\sum_{\sigma\ne\mathrm{id}}|\sigma\theta|^h\right)
 \qquad(0\le h\le r+d-1).
\]
La somme des carrés de cette parenthèse est bornée indépendamment de la longueur, par des séries géométriques prises à partir des deux extrémités. Ainsi \(\sum_{k=m}^n\sin^2(\pi\lambda\theta^k)\le C'_\theta\rho^2\). En appliquant cette borne avec le maximum réel des distances sur chaque fenêtre, les première et troisième conditions de (11) s'excluent. Cette classification montre la portée exacte du test pour une base algébrique, tout en laissant ouverte l'existence d'une orbite transcendante entière.

## Taille métrique et portée de l'exemple

Plus généralement, l'ensemble des **couples** \((\theta,\lambda)\in(1,\infty)\times\mathbb R^\times\) pour lesquels les distances \(\|\lambda\theta^n\|_{\mathbb Z}\) tendent vers zéro en densité naturelle a dimension de packing nulle dans le plan. L'ensemble exceptionnel des indices peut varier avec les deux paramètres. Ses projections sur les deux axes ont également dimension de packing nulle.

En effet, fixons \(1<a\le\theta\le b\) et \(0<c\le\lambda\le C\), le signe opposé s'obtenant par symétrie. À partir d'un rang fixe \(n_0\) tel que \(ca^{n_0}\ge1\), les deux premiers arrondis positifs ont un nombre borné de valeurs. Le comptage d'Erdős–Kahane donne au plus \(M_b\) choix pour l'arrondi suivant après deux arrondis prescrits, et un choix unique lorsque les trois erreurs sont \(\le\rho=1/[8(b+1)^2]\). Pour \(0<\delta<1/2\), un préfixe de longueur \(N\) comptant au plus \(\delta N\) excursions admet donc au plus \(\exp(N[H(\delta)+3\delta\log M_b+o(1)])\) mots d'arrondis, en comptant aussi les positions possibles des excursions. Ici \(H(\delta)=-\delta\log\delta-(1-\delta)\log(1-\delta)\). [Identité d'arrondi et comptage](Approximations-rationnelles.md#une-base-de-liouville-qui-exclut-toute-orbite-tendant-vers-les-entiers) · [Shmerkin, proposition 2.2](https://arxiv.org/pdf/1303.3992#page=9)

Les deux derniers entiers d'un mot localisent \(\theta\) à \(O(a^{-N})\) par leur rapport. Pour deux couples dans la même cellule, \(\lambda\theta^{N-1}\) et \(\lambda'(\theta')^{N-1}\) sont à distance au plus \(1\), donc
\[
 |\lambda-\lambda'|\le a^{1-N}+C\left|\exp((N-1)\log(\theta'/\theta))-1\right|
 =O(Na^{-N}).
\]
Pour \(\delta\) fixé, décomposons l'ensemble selon le rang \(N_0\) à partir duquel **tous** ses préfixes ont au plus \(\delta N\) excursions. À \(N_0\) fixé, les cellules donnent une dimension supérieure de boîte au plus \([H(\delta)+3\delta\log M_b]/\log a\), les diamètres \(O(Na^{-N})\) ayant des échelles consécutives comparables. L'union dénombrable sur \(N_0\) donne la même borne pour la dimension de packing. On fait tendre \(\delta\) vers zéro, puis on réunit les compacts. En particulier, même si on permet une base choisie en fonction de l'ordonnée, les \(y\ne0\) pour lesquels les termes du sinus peuvent tendre vers zéro en densité à une abscisse \(|x|>1\) forment un ensemble de dimension de packing nulle, par \(\lambda=y/\pi\).

À base \(\theta\) fixée, le groupe des multiplicateurs dont les distances tendent vers zéro sur le complément d'un même ensemble de densité nulle a dimension de **packing** nulle. En effet, fixons \(|\mu|\le H\) et un rang à partir duquel \(\|\mu\theta^n\|\le\rho\) pour \(n\notin E\), avec \(2(1+\theta)\rho<1\). L'entier \(a_{n+1}\) est déterminé par \(a_n\) si \(n,n+1\notin E\) sur cette queue, car \(|a_{n+1}-\theta a_n|<1/2\). Aux autres rangs le nombre de choix est borné en fonction de \(\theta\), par \(|a_{n+1}-\theta a_n|\le(1+\theta)/2\) pour les arrondis au plus proche. Il y a donc \(\exp(o(N))\) préfixes à borne et rang initial fixés. Le dernier entier localise \(\mu\) à un intervalle de longueur \(\theta^{-N}\). Ces longueurs étant en progression géométrique, la dimension supérieure de boîte est nulle à borne et rang initial fixés. L'union dénombrable sur ces deux paramètres donne l'assertion de packing. Elle est compatible avec la dimension algébrique dans (2).

Par exemple on peut prendre la racine \(>1\) de \(X^4-X^3-X^2-X+1\). Diviser par \(X^2\) donne \(t^2-t-3\) en \(t=X+X^{-1}\), dont une racine est \(>2\) et l'autre dans \((-2,2)\). La réduction modulo \(2\) est \(\Phi_5\), irréductible car \(2\) est d'ordre \(4\) modulo \(5\). Cette base est donc de Salem. Même une majoration arbitrairement lente du nombre total d'exceptions ne remplace pas l'information locale sur leurs longueurs dans (1). Le problème de Pisot–Vijayaraghavan à base transcendante et celui de la série signée complète à une telle base demeurent ouverts ici.

## Les bases de Pisot sur le même ensemble de rangs

**Déduction sur papier.** Les fenêtres \(E_j=[M_j-W_j,M_j+W_j]\cap\mathbb N\) peuvent être choisies de sorte que, pour **chaque** nombre de Pisot \(\theta>1\), il existe un \(\lambda_\theta\ne0\) tel que pour tout \(P\in\mathbb Z[X]\) vérifiant \(P(\theta)\ne0\) et pour \(\chi=\pm1\), la série
\[
 \sum_{n\in G}\sin\!\bigl(2\pi\lambda_\theta P(\theta)(\chi\theta)^n\bigr),
 \qquad G=\mathbb N\setminus\bigcup_j E_j ,
\]
converge dans l'ordre naturel et la somme de ses carrés diverge. Aux rangs omis, le module du terme général a une limite supérieure strictement positive.

Énumérons les nombres de Pisot. Écrivons \(A_j=M_j-W_j\) et \(J_j=[M_{j-1}+W_{j-1}+1,A_j)\cap\mathbb N\) pour l'intervalle conservé précédant \(E_j\). Au stade \(j\), pour chacune des \(j\) premières bases \(\theta\), posons \(k_j=\lfloor\log j/(2\log\theta)\rfloor\) et choisissons \(\rho_\theta<1\) strictement positif qui majore les modules de ses conjugués autres que \(\theta\). Pour une base entière on peut prendre \(1/2\). Augmentons \(W_j\) pour avoir simultanément \(W_j\ge k_j\) et \(\rho_\theta^{2W_j-k_j}\le 2^{-j}\) pour ces bases. Ce choix précède celui de \(M_j\). Prenons \(A_j\) pair, \(|J_j|\ge j\), et conservons les bornes précédentes sur le comptage. Ces conditions portent à chaque stade sur un ensemble fini de bases.

Fixons \(\theta\) et partons du premier stade \(j_0\ge2\) qui la traite. Posons
\[
 b_j=A_j+k_j,\qquad a_j=\theta^{-k_j},\qquad
 \lambda_\theta=\sum_{j\ge j_0}(-1)^j\theta^{-b_j}.
\]
Les \(b_j\) sont strictement croissants. La série est absolument convergente et sa somme a le signe de son premier terme par regroupement de deux termes successifs. On a \(j^{-1/2}\le a_j<\theta j^{-1/2}\), et \(a_j\) décroît au sens large vers zéro.

Fixons \(p=P(\theta)\ne0\). Sur \(J_j\), la phase \(p\lambda_\theta\theta^n\) est congrue modulo les entiers à
\[
 (-1)^j p\,a_j\theta^{n-A_j}+e_n,
 \qquad \sum_{j\ge j_0}\sum_{n\in J_j}|e_n|<\infty .
\]
En effet, le terme d'indice \(i<j\) a \(n-b_i\ge0\). La trace de \(P(\theta)\theta^{n-b_i}\) est entière, et la somme des autres conjugués a module \(\le C_{\theta,P}\rho_\theta^{n-b_i}\). Pour chaque \(i\), la somme de ces erreurs sur les intervalles postérieurs est donc \(O_{\theta,P}(\rho_\theta^{2W_i-k_i})\). Le terme d'indice \(i>j\) contribue sur tous les \(J_j\) avec \(j<i\) pour \(O_{\theta,P}(\theta^{A_{i-1}-b_i})\) au total, en sommant la progression géométrique jusqu'à \(A_{i-1}-1\). Cette dernière borne est sommable en \(i\) puisque \(A_i-A_{i-1}\ge i\).

On peut ainsi remplacer le sinus sur \(J_j\) par \(2\pi(-1)^j p\,\chi^n a_j\theta^{n-A_j}\), avec une erreur absolument sommable sur \(G\). Le coût cubique de la linéarisation sur \(J_j\) est \(O_{\theta,P}(a_j^3)\). Comme \(A_j\) est pair, la somme du modèle sur cet intervalle vaut
\[
 2\pi p\,(-1)^j a_j\,\frac{\chi}{\theta-\chi}
       \bigl(1-(\chi/\theta)^{|J_j|}\bigr).
\]
L'erreur due à la longueur finie est sommable. La série alternée de terme \((-1)^j a_j\) converge, et toute somme incomplète du modèle dans \(J_j\) est de module \(O_{\theta,P}(a_j)\). Cela donne la convergence à toute coupure naturelle. Au dernier rang \(A_j-1\), le carré du modèle vaut \((2\pi p/\theta)^2 a_j^2\), de somme divergente. Le modèle et les vrais sinus sont bornés et leur différence est absolument sommable, donc la différence de leurs carrés l'est également.

Enfin, choisissons \(h\ge1\) tel que \(0<|p|\theta^{-h}<1/2\). Pour \(j\) assez grand, \(b_j-h\in E_j\) car \(k_j\to\infty\). À ce rang, la contribution d'indice \(j\) vaut \((-1)^j p\theta^{-h}\). Les contributions futures tendent vers zéro par l'espacement des \(b_j\). Les erreurs de trace des contributions antérieures tendent vers zéro par convergence dominée, avec le majorant sommable \(C_{\theta,P}\rho_\theta^{2W_i-k_i}\) pour \(i<j\). Ainsi le module du sinus tend le long de ces rangs vers \(|\sin(2\pi p\theta^{-h})|>0\), pour les deux signes de la base.
