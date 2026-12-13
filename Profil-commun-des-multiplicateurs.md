# Un profil de queue commun aux multiplicateurs

Soit \(\theta>1\), et notons \(\|x\|_{\mathbb Z}\) la distance de \(x\) à l'entier le plus proche. Les résultats de cette note sont des déductions sur papier. Ils concernent la convergence des distances aux entiers. La convergence des sommes signées demande un contrôle supplémentaire.

## Une hauteur bornée avant le décalage

Posons
\[
 A_\theta(\rho)=\{\mu\in\mathbb R:\ \forall n\ge0,\ \|\mu\theta^n\|_{\mathbb Z}\le\rho\}.
\]
Fixons \(0<\rho<1/[2(1+\theta)]\). Pour \(0<\sigma\le\rho\), définissons
\[
 K_\theta(\rho,\sigma)=\inf\{\,|\mu|>0:\ \mu\in A_\theta(\rho),\
            \ \theta^N\mu\in A_\theta(\sigma)\ \text{pour un }N\ge0\,\}.
\]
L'infimum vide vaut \(+\infty\). Il existe une orbite non nulle à distances tendant vers zéro si et seulement si \(K_\theta(\rho,\sigma)\) reste borné quand \(\sigma\downarrow0\).

En effet, deux éléments distincts de \(A_\theta(\rho)\) diffèrent d'un élément non nul \(v\) de \(A_\theta(2\rho)\). Si \(|v|\le2\rho\), le premier terme \(|v|\theta^n\) qui dépasse \(2\rho\) se trouve dans \(]2\rho,1-2\rho[\), puisque \(2\rho\theta<1-2\rho\). Sa distance à l'entier le plus proche dépasse \(2\rho\). Les éléments de \(A_\theta(\rho)\) sont donc séparés de plus de \(2\rho\), et il n'y en a qu'un nombre fini à hauteur bornée. Si \(K_\theta(\rho,\sigma)\) reste borné le long d'une suite \(\sigma_j\downarrow0\), un même \(\mu\ne0\) sert de témoin pour une infinité de \(j\). Ses distances aux entiers tendent alors vers zéro. Réciproquement, une queue d'une orbite convergente donne un même \(\mu\in A_\theta(\rho)\setminus\{0\}\) pour toutes les tolérances \(\sigma\).

En base de Salem, on peut prendre \(u_j\in A_\theta(2^{-j})\) aussi grand que voulu en lui appliquant des décalages. Écrivons \(u_j=\theta^{N_j}v_j\) avec \(v_j\in[1,\theta[\) et choisissons \(u_j\) pour que \(N_j\to\infty\). Une sous-suite des \(v_j\) converge vers \(v\in[1,\theta]\), et chaque \(v_j\) a des distances aux entiers au plus \(2^{-j}\) à partir de son propre rang \(N_j\). Pourtant, aucun \(v\ne0\) ne donne une orbite convergente en base de Salem. La compacité de l'intervalle de normalisation laisse les rangs de départ \(N_j\) s'échapper. [Multiplicateurs persistants en base de Salem](Espacement-des-multiplicateurs-persistants.md)

## Un test par blocs finis pour la série signée à la même ordonnée

Fixons \(e\in\{-1,1\}\), \(I=[1,H]\), \(H\ge1\), et gardons \(2\rho(1+\theta)<1\). Posons
\[
 I_L=\{t\in I:\|t\theta^n\|_{\mathbb Z}\le\rho,\ 0\le n\le L\},
 \qquad s_n(t)=\sin(\pi t(e\theta)^n).
\]
Pour \(\varepsilon>0\), \(b_L(t,\varepsilon)\) est le nombre maximal d'intervalles entiers non vides et disjoints de \([0,L]\) sur chacun desquels \(|\sum_n s_n(t)|>\varepsilon\). Écrivons \(B_H(\varepsilon,L)=\min_{t\in I_L}b_L(t,\varepsilon)\), en donnant à un minimum vide la valeur \(+\infty\). Alors, **sur papier**, il existe \(t\in I\cap A_\theta(\rho)\) tel que la série signée à \((e\theta,\pi t)\) converge si et seulement si
\[
           \forall j\ge1,\qquad \sup_{L\ge0}B_H(1/j,L)<\infty . \tag{4}
\]
Pour l'existence à une ordonnée non nulle quelconque, on peut prendre la réunion sur les entiers \(H\ge1\). En effet, si la série converge, son terme général tend vers zéro et une queue entre dans la tolérance \(\rho\). Après un décalage d'ordre \(q\) assez grand, \(t=|\lambda|\theta^q\ge1\) et la série en \(t\) est la queue de la série initiale au facteur de signe constant \(\operatorname{sgn}(\lambda)e^q\) près. Pour tester une ordonnée donnée, ce décalage doit être appliqué à son propre multiplicateur.

Pour chaque \(t\), le critère de Cauchy pour la série dans l'ordre naturel équivaut à la finitude du nombre maximal de tels intervalles, à chaque seuil \(1/j\). En cas d'échec à un seuil, on trouve successivement des intervalles disjoints arbitrairement tardifs, en diminuant le seuil si nécessaire. Pour \(j\) fixé, si tous les \(B_H(1/j,L)\) sont majorés par \(K_j\), les ensembles
\[
       \{t\in I_L:b_L(t,1/j)\le K_j\}
\]
sont fermés, emboîtés et non vides. En effet, dépasser \(K_j\) signifie exhiber une famille finie d'intervalles dont toutes les sommes satisfont une inégalité stricte. La compacité fournit \(t_j\in I\cap A_\theta(\rho)\) ayant au plus \(K_j\) intervalles disjoints au seuil \(1/j\), sur tout préfixe. La finitude des ancêtres dans \(I\) impose qu'un même \(t\) revienne pour des \(j\) non bornés. Pour chaque seuil fixé, ce \(t\) a alors un nombre borné d'oscillations disjointes. La réciproque suit en comptant les intervalles pour un témoin convergent. En particulier, \(B_H(\varepsilon,L)\) croît au sens large avec \(L\). À une base transcendante, un point détecté par (4) serait un point de convergence conditionnelle, d'après le critère quadratique de Pisot.

**Un seul représentant par premier entier.** Pour un premier arrondi \(h\) survivant à profondeur \(L\) dans \(I\), les entiers \(a_0=h,\ldots,a_L\) sont uniques. En effet, \(|a_{n+1}-\theta a_n|\le(1+\theta)\rho<1/2\), donc \(a_{n+1}\) est l'entier le plus proche de \(\theta a_n\). On vérifie la survie en intersectant \(I\) avec les segments \(\theta^{-n}[a_n-\rho,a_n+\rho]\). Prenons \(t'_{h,L}=a_L\theta^{-L}\). Tout témoin \(t\) de ce germe est à distance au plus \(\rho\theta^{-L}\) de \(t'_{h,L}\), même si ce représentant sort de l'intersection. Pour tout ensemble d'indices \(E\subset[0,L-m]\), \(0\le m\le L\), on a
\[
 \sum_{n\in E}|s_n(t)-s_n(t'_{h,L})|
       \le \pi\rho\,\theta^{-L}\sum_{n=0}^{L-m}\theta^n
       \le\delta_m:=\frac{\pi\rho\,\theta^{1-m}}{\theta-1}. \tag{5}
\]
Ainsi le nombre d'intervalles au seuil \(\varepsilon\) dans le préfixe utile \([0,L-m]\) est encadré par les comptes du représentant aux seuils \(\varepsilon+\delta_m\) et \(\varepsilon-\delta_m\), ce dernier pour \(\delta_m<\varepsilon\). Il n'y a pas de facteur \(L\) dans l'erreur sur la somme. Pour \(\delta_m<\varepsilon/2\), une seule marge de \(m=O_{\theta,\rho}(1+\log^+(1/\varepsilon))\) rangs suffit à toutes les longueurs.

Plus précisément, pour un seuil \(\varepsilon\) et cette marge fixée, comptons sur \([0,N]\) avec les représentants des germes ayant survécu jusqu'à \(N+m\), et minimisons sur ces germes. Si un témoin permanent converge, tous ces minima sont bornés, à chaque \(\varepsilon\), par son nombre d'intervalles au seuil \(\varepsilon/2\). Réciproquement, si ces minima sont bornés pour tous les \(\varepsilon=1/j\), un témoin fini de chaque germe minimisant donne une borne sur \(B_H(2/j,N)\) pour tout \(N\), grâce à (5). Le critère (4) s'applique. Le calcul du compte pour une suite finie consiste à choisir à chaque fois un intervalle admissible qui termine le plus tôt possible, puis à reprendre après lui. Cet algorithme est optimal en remplaçant le premier intervalle de toute famille optimale par celui qui termine le plus tôt. Le test mathématique est fini à \(N,j\) fixés. Pour des entrées réelles calculables, les comparaisons strictes séparées de leur seuil peuvent se certifier par intervalles. Une égalité au seuil peut demander un traitement exact ; une minoration certifiée permet de retenir uniquement les dépassements strictement démontrés.

Il existe même une procédure uniforme pour **certifier tout minorant vrai** \(B_H(\varepsilon,L)\ge k\), pour \(\theta,\rho,\varepsilon\) calculables, \(\varepsilon>0\), et \(I\) à bornes rationnelles. Pour chaque \(t\in I\), la conclusion équivaut à l'une des deux possibilités suivantes : un des \(L+1\) rangs viole strictement la tolérance \(\rho\), ou \(k\) intervalles disjoints ont des sommes de modules strictement supérieurs à \(\varepsilon\). Ce sont des conditions ouvertes, en nombre fini, dont on peut énumérer les sous-intervalles rationnels certifiés par arithmétique d'intervalles. Une subdivision dyadique de \(I\), combinée à une précision croissante, finit par produire un recouvrement fini dès que le minorant est vrai, par compacité et continuité. Elle peut continuer indéfiniment si le minorant est faux. Cette vérification unilatérale accepte aussi le cas où aucun germe ne survit.

Pour réfuter la convergence signée sur toute une tranche \(I\), il suffit donc de trouver un seuil fixe auquel ces nombres d'intervalles divergent pour tous les germes survivants (avec une marge stricte dans les certificats). Un grand compte à une seule profondeur fournit un minorant fini. L'exclusion sur un intervalle non borné de profondeurs reste à établir pour les bases transcendantes candidates.

**Ce que donne déjà le critère quadratique.** À toute base transcendante fixée, \(\min_{t\in I}\sum_{n\le L}s_n(t)^2\to+\infty\). En effet, pour chaque \(t\in I\) cette série positive diverge par le théorème publié de Pisot ; les sous-niveaux à une hauteur d'énergie fixe sont des compacts emboîtés d'intersection vide. Si un \(t\) donne néanmoins une série signée convergente, posons \(b(t,\varepsilon)=\sup_L b_L(t,\varepsilon)\). Chaque valeur est finie. Les intervalles réduits à un rang donnent pourtant
\[
                         \sum_{j\ge1}4^{-j} b(t,2^{-j})=+\infty .
\]
En effet, chaque terme \(z=|s_n(t)|\in[0,1]\) contribue \(\sum_{j:2^{-j}<z}4^{-j}\gg z^2\) au comptage pondéré des singletons. La divergence de cette quantité autorise encore la finitude du compteur à chaque seuil. La suite abstraite \((-1)^n/\sqrt{n+1}\) en est un exemple, par le critère des séries alternées. Obtenir un seuil fixe à compteur non borné exige donc une propriété supplémentaire de l'orbite géométrique. [Théorème quadratique de Pisot et multiplicateurs](https://doi.org/10.4153/CMB-2006-010-9)

Les lemmes Lean du projet vérifient la finitude à hauteur bornée, l'équivalence pour le terme général et la majoration de l'erreur sur la somme signée de tout sous-ensemble fini dans (5). Pour appliquer le lemme à \(x=e\theta\), l'entier terminal s'écrit \(e^La_L\), ce qui donne le même représentant \(a_L/\theta^L\) aux deux signes. Le critère de comptage (4) et la divergence pondérée ci-dessus sont démontrés sur papier. [Équivalence sur les distances](Pisot.lean#L2208) · [Contrôle de la somme par le dernier entier](Pisot.lean#L2302)

## Hauteur des multiplicateurs avant l'amélioration de la tolérance

Avant le comptage, on peut évaluer la hauteur \(K_\theta\) exactement en ordre de grandeur sur les deux familles algébriques pertinentes. Pour un nombre de Pisot et \(\rho\) assez petit, chaque élément de \(A_\theta(\rho)\) a ses distances tendant vers zéro. Ainsi \(K_\theta(\rho,\sigma)=H_\theta(\rho)\asymp_\theta\rho^{-(d-1)}\), pour tout \(0<\sigma\le\rho\). Ici \(H_\theta\) est la plus petite valeur absolue d'un élément non nul.

Pour un nombre de Salem de degré \(d\), on obtient sur papier, uniformément en \(0<\sigma\le\rho\) assez petits et en \(N\ge0\),
\[
 \inf_{\substack{\mu\ne0,\ \mu\in A_\theta(\rho)\\
                  \theta^N\mu\in A_\theta(\sigma)}}|\mu|
 \asymp_\theta\frac{1}{\sigma^{d-2}\min(\rho,\theta^N\sigma)},\qquad
 K_\theta(\rho,\sigma)\asymp_\theta\frac{1}{\rho\,\sigma^{d-2}}. \tag{3}
\]
En effet, dans les plongements non principaux de la codifférente, la fenêtre définissant \(A_\theta(\rho)\) est \(\rho W\), pour un convexe symétrique contenant et contenu dans des boules de rayons fixes strictement positifs. Pour l'intersection des deux conditions, on la coupe par la préimage de \(\sigma W\) sous le décalage d'ordre \(N\). À la place \(\theta^{-1}\) ce décalage multiplie la coordonnée par \(\theta^{-N}\), et aux places unitaires il agit par rotations. La nouvelle fenêtre contient et est contenue dans des produits d'un intervalle de rayon comparable à \(\tau=\min(\rho,\theta^N\sigma)\) et de disques de rayons comparables à \(\sigma\), avec constantes fixes. La norme algébrique non nulle minore le produit de la hauteur physique par \(\tau\sigma^{d-2}\). Pour le majorant, le corps formé du segment physique symétrique de rayon \(C_\theta/(\tau\sigma^{d-2})\) et du produit intérieur a un volume supérieur à \(2^d\) fois le covolume du réseau pour \(C_\theta\) assez grand. Minkowski y donne un point non nul. Ceci prouve la première estimation. Lorsque \(\theta^N\sigma\ge\rho\), la seconde s'en déduit. [Fenêtre de trace et norme sur la codifférente](Espacement-des-multiplicateurs-persistants.md#la-fenêtre-exacte-et-le-comptage-uniforme)

Une base transcendante qui posséderait un ancêtre de hauteur \(\le H\) répondant au seuil \(\sigma\) après \(N\) décalages satisferait nécessairement \(H\theta^N\ge H_\theta(\sigma)\). Le minorant publié sur \(H_\theta(\sigma)\) oblige donc le rang de début de la queue à croître au moins comme \(c_\theta/\sigma^2-O_{\theta,H}(1)\) à hauteur bornée. Établir la divergence de \(K_\theta(\rho,\sigma)\) pour chaque base transcendante ferait disparaître tous ces ancêtres. [Borne publiée et hypothèses](Espacement-des-multiplicateurs-persistants.md)

## Beaucoup de premiers arrondis sous une même enveloppe

Pour un profil \(\omega_n\in[0,1/2[\), notons \(N_\theta(T,L;\omega)\) le nombre d'entiers \(T\le h<2T\) qui sont le premier arrondi d'un réel \(\mu\) satisfaisant \(\|\mu\theta^n\|_{\mathbb Z}\le\omega_n\) pour \(0\le n\le L\). Supposons qu'une orbite non nulle vérifie
\[
 R_n=\sup_{j\ge n}\|\lambda\theta^j\|_{\mathbb Z}\longrightarrow0.
\]
On peut prendre \(\lambda>0\) par symétrie. Pour tout \(0<a<1\) et tout \(0<\rho<1/2\), le **même profil** \(\omega_n=\rho R_n^a\) vérifie, pour chaque entier \(D\ge0\),
\[
 \lim_{T\to\infty}\frac{\inf_{L\ge0}N_\theta(T,L;\omega)}{(\log T)^D}=+\infty. \tag{1}
\]
En particulier \(a=1/2\) donne un multiple de \(\sqrt{R_n}\). L'existence d'un profil \(\omega_n\to0\) satisfaisant (1) implique réciproquement celle d'une orbite non nulle à distances tendant vers zéro. En effet, pour un \(T\ge2\) fixé où \(\inf_L N_\theta(T,L;\omega)>0\), un même entier \(h\) survit à toutes les profondeurs. Les réels qui témoignent pour \(h\) appartiennent à des fermés non vides et emboîtés du segment \([h-\omega_0,h+\omega_0]\). Leur intersection fournit le multiplicateur voulu. [Comparaison avec le comptage à tolérance constante](Crible-des-anneaux-de-multiplicateurs.md)

**Borne dépendant de la hauteur.** Fixons un entier \(s\ge1\) tel que \(\beta=\theta^s>2\). Pour \(T\) assez grand, prenons
\[
 J_T=\left\lceil\tfrac12\log_\theta T\right\rceil,\qquad
 U_T=\left\lfloor\log_\theta\!\left(\frac{T}{8\lambda}\right)\right\rfloor,
 \qquad \mathcal J_T=[J_T,U_T]\cap s\mathbb Z,
 \qquad M_T=\#\mathcal J_T.
\]
On a \(M_T=(\log T)/(2s\log\theta)+O_{\theta,\lambda,s}(1)\). Choisissons \(m=\lfloor\log_\theta(T/(4\lambda))\rfloor\), \(v=\lambda\theta^m\) et \(b=\lceil5T/(4v)\rceil\). Alors \(m\ge J_T\), \(b\le B=\lceil5\theta+1\rceil\) et \(5T/4\le bv\le3T/2\). À ce terme, ajoutons les sommes des générateurs \(\lambda\theta^j\) pour les sous-ensembles \(F\subset\mathcal J_T\) de cardinal \(k\). Même la somme de tous les générateurs est inférieure à \(T/4\), car le plus grand est au plus \(T/8\) et le rapport géométrique est \(\beta>2\). Les multiplicateurs \(bv+\sum_{j\in F}\lambda\theta^j\) se trouvent donc dans \([5T/4,7T/4]\).

Deux sous-ensembles distincts donnent des amplitudes séparées d'au moins \(\lambda\theta^{J_T}(1-1/(\beta-1))\). On isole le générateur du plus grand indice où ils diffèrent et on majore la somme de tous les plus petits. Ce minorant dépasse \(1\) pour \(T\) assez grand, donc leurs premiers arrondis sont distincts et appartiennent à \([T,2T[\). À chaque rang \(n\), la décroissance de \(R\) et
\[
 R_{n+j}\le\min(R_n,R_j)\le R_n^a R_j^{1-a}
\]
donnent une distance aux entiers d'au plus \((B+k)R_n^a R_{J_T}^{1-a}\), par l'inégalité triangulaire. Ainsi tout entier \(k\le M_T\) vérifiant \((B+k)R_{J_T}^{1-a}\le\rho\) donne
\[
 \inf_{L\ge0}N_\theta(T,L;\omega)\ \ge\ \binom{M_T}{k}. \tag{2}
\]
Cela vaut aussi si \(R_{J_T}=0\), auquel cas tous les générateurs et le terme de recentrage ont des distances nulles à partir du rang zéro. Pour \(T\) assez grand et \(R_{J_T}>0\), on peut prendre
\[
 k=\min\!\left(\left\lfloor\frac{M_T}{2}\right\rfloor,
                \left\lfloor\frac{\rho}{2R_{J_T}^{1-a}}\right\rfloor\right),
\]
puisque \(BR_{J_T}^{1-a}\le\rho/2\). Si \(R_{J_T}=0\), on peut prendre \(k=\lfloor M_T/2\rfloor\). Dans les deux cas, \(k\) tend vers l'infini et ne dépasse pas \(M_T/2\), ce qui donne (1) par comparaison avec \(\binom{M_T}{D+1}\).

Par exemple, si \(R_n=O((n+1)^{-\alpha})\) avec \(\alpha>0\), posons \(\gamma=\alpha(1-a)\). Pour \(0<\gamma<1\), on peut prendre \(k=\lfloor c_0(\log T)^\gamma\rfloor\) dans (2), avec \(c_0>0\) assez petit. L'inégalité \(\binom{M_T}{k}\ge(M_T/k)^k\) donne alors
\[
 \inf_{L\ge0}N_\theta(T,L;\omega)
    \ge \exp\!\big(c(\log T)^\gamma\log\log T\big)
\]
pour un \(c>0\) et tout \(T\) assez grand. Si \(\gamma\ge1\), on peut prendre \(k=\lfloor c_0\log T\rfloor\) avec \(k\le M_T/2\) et l'on obtient un minorant \(T^c\). Les constantes peuvent dépendre de l'orbite et du profil choisi.
