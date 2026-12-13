# Diviseurs communs de trois termes de Boyd en hauteur normalisée

Soient \(u=E(7,15)\), \(R(x)=\lfloor x+1/2\rfloor\) et
\[
J=\left[\frac{u_{65}}{u_{64}}-2^{-53},\,
          \frac{u_{65}}{u_{64}}+2^{-53}\right].
\]
Le rapport de \(u\) appartient à \(J\subset(2,+\infty)\). Pour toute suite de Boyd de rapport \(\beta\in J\), on a \(|a_{n+1}-\beta a_n|<1/2\) à tout rang. [Preuve et définition de la boîte](Germes-de-meme-rapport.md)

**Classification certifiée par calcul exact.** Soit \((a_n)\) une suite de Boyd de rapport dans \(J\). Si un entier \(g\ge2\) divise \(a_n,a_{n+1},a_{n+2}\) et si \(a_n/g\le2^{24}\), alors \(g=2\) et \((a_{n+i})_{i\ge0}=(u_{j+i})_{i\ge0}\) pour l'un des cinq indices suivants. Toutes les lignes sont réalisées.

| \(j\) | \(a_n\) | \(a_n/g\) | Nombre de termes consécutifs divisibles par \(g\) à partir de \(a_n\) |
|---:|---:|---:|---:|
| 13 | 130508 | 65254 | 7 |
| 14 | 277866 | 138933 | 6 |
| 15 | 591608 | 295804 | 5 |
| 16 | 1259600 | 629800 | 4 |
| 17 | 2681830 | 1340915 | 3 |

En particulier, les suites de Boyd **contenant** un tel triplet sont exactement les dix-huit queues de \(u\) commençant en \(u_0,\ldots,u_{17}\). En effet, une paire consécutive admet au plus un prédécesseur dans une suite de rapport supérieur à deux, et la paire \((7,15)\) n'en admet aucun. [Unicité du passé](Germes-de-meme-rapport.md)

La longueur maximale d'un bloc de diviseur commun \(g\ge2\) et de premier terme \(a_n\le 2^{24}g\) est donc **sept**. Le bloc témoin commence en \(u_{13}\) et se termine en \(u_{19}=12157058\), entre les deux termes impairs \(u_{12}=61297\) et \(u_{20}=25883745\). Ainsi, à tout rang de toute suite de Boyd de rapport dans \(J\), le PGCD \(h\) de huit termes consécutifs vérifie
\[
h=1\quad\text{ou}\quad (2^{24}+1)h\le a_n .
\]

## Crible des hauteurs et des échelles

Écrivons le triplet \((gA,gB,gC)\). Soit \(J=[L/D,U/D]\), avec \(D=2^{53}u_{64}\), \(L=2^{53}u_{65}-u_{64}\) et \(U=2^{53}u_{65}+u_{64}\). Pour chaque entier \(1\le A\le2^{24}\), la première contrainte \(|gB-\beta gA|<1/2\) impose \(B=R(\beta A)\). Le calcul vérifie pour chaque \(A\) l'égalité \(R(LA/D)=R(UA/D)\), qui donne l'unique \(B\). Ensuite la règle de Boyd impose
\[
-A/2<gI\le A/2,\qquad I=AC-B^2 .
\]
Comme \(g\ge2\), elle fixe \(C=R(B^2/A)\), y compris aux bornes autorisées.

Pour \(a,b>0\), posons \(d(a,b)=\max(0,Db-Ua,La-Db)\). C'est le numérateur de la distance de \(b\) à \(aJ\). Les deux contraintes de rapport imposent \(2g d(A,B)<D\) et \(2g d(B,C)<D\). Chacune donne, quand \(d>0\), la borne entière \(g\le\lfloor(D-1)/(2d)\rfloor\). Pour \(I>0\) on impose aussi \(g\le\lfloor A/(2I)\rfloor\), et pour \(I<0\), \(g\le\lfloor(A-1)/(-2I)\rfloor\). Les bornes dont le dénominateur est nul sont omises. Le calcul vérifie que \(d(A,B)>0\) sur tout le domaine. Parmi les hauteurs franchissant le premier test \(4d(A,B)<D\), cinq ont \(I=0\) et restent couvertes par les bornes sur les distances.

Les trois filtres laissent **1 969 967** valeurs de \(A\) et **5 081 715** couples \((A,g)\). Le plus grand \(g\) testé est \(2329\) et le plus grand \(gA\) est \(4\,498\,733\,356\). Pour chaque couple, le programme engendre la suite de Boyd depuis \((gA,gB)\). Pour les paires successives \((a_i,a_{i+1})\) aux indices \(i=2,\ldots,119\), il exige \(2d(a_i,a_{i+1})<D\), condition nécessaire à l'existence d'un rapport dans \(J\). Les deux premières paires satisfont déjà cette inégalité par construction. Chaque couple rejeté échoue au plus tard au rang \(23\). Pour les cinq autres, l'égalité de la paire initiale avec \((u_j,u_{j+1})\) prouve l'égalité de toute la queue et certifie ainsi le rapport.

Les arrondis, les comparaisons et les termes des trajectoires sont calculés en entiers `BigInt`. La commande s'exécute depuis le dossier du projet. [Programme du certificat](verifier_diviseurs_de_triplets_boyd.js)

```powershell
node verifier_diviseurs_de_triplets_boyd.js
```

## À toute hauteur, les écarts courts au rapport exact de \(E(7,15)\)

Le lien avec l'orbite canonique fait intervenir les écarts \(2u_n\) et des contenus exacts de plus en plus grands. Le critère porte sur tous les \(n\) d'une queue pour chaque contenu fixé. [Équivalence et ses quantificateurs](Crible-pour-un-contenu-prescrit.md#un-critère-dans-les-deux-sens-pour-une-suite-candidate)

Fixons maintenant le rapport exact \(\beta=\lim u_{n+1}/u_n\) et \(H=2^{24}\). Pour \(g\ge2\), notons \(S_g\) l'ensemble des hauteurs normalisées \(a_0/g\) des germes de ce rapport dont **tous** les termes sont divisibles par \(g\). On a \(S_3\subset S_2\), car si \(3w\) suit la règle de Boyd, les innovations de \(2w\) restent dans l'intervalle d'arrondi.

**Résultat certifié.** Chaque élément de \(S_3\) est à distance \(>H\) de tout élément distinct de \(S_2\). Chaque élément de \(S_2\) possède au plus un autre élément de \(S_2\) à distance \(\le H\). Si une telle paire existe, son écart est l'un des vingt termes \(u_0,\ldots,u_{19}\). Pour un écart \(u_j\), les hauteurs normalisées des deux descendants au rang \(n\) diffèrent exactement de \(u_{j+n}\), à tout \(n\ge0\). Ces affirmations portent sur des hauteurs initiales arbitrairement grandes. En particulier, dès qu'une queue de contenu divisible par trois est donnée, tous les intervalles de rayon \(H\) autour de ses hauteurs normalisées successives excluent toute autre hauteur de \(S_2\).

**Preuve.** Écrivons \(v,w\) pour les suites entières normalisées par \(g,g'\). Elles ont des défauts de premier ordre \(|v_{n+1}-\beta v_n|<1/(2g)\) et des innovations \(|v_{n+2}-v_{n+1}^2/v_n|\le1/(2g)\), et de même pour \(w\). Orientons la différence \(z=v-w\) pour avoir \(z_0=h>0\). Comme \(1/g+1/g'\le1\), on a \(z_{n+1}=R(\beta z_n)\). Si \(S\) est le décalage d'un rang, l'identité
\[
 ((S-\beta)^2v)_n=v_{n+2}-v_{n+1}^2/v_n
                     +(v_{n+1}-\beta v_n)^2/v_n
\]
et \(v_n,w_n\ge2^n\) imposent
\[
 \left|((S-\beta)^2z)_n\right|
 \le\frac{1/g+1/g'}{2}
    +2^{-n}\left(\frac1{4g^2}+\frac1{4g'^2}\right). \tag{1}
\]
Cette condition vaut aussi si l'orientation échange les deux contenus. [Crible des différences de hauteurs normalisées](Ecarts-entre-hauteurs-normalisees.md)

Pour chaque \(1\le h\le H\), le programme calcule la seule suite \(z\) possible et teste (1) jusqu'au rang 60. Il encadre \(\beta\) par \(L/D,U/D=(2u_{141}\mp1)/(2u_{140})\), d'après la majoration du premier défaut. Pour obtenir \(z_{n+1}\) il vérifie que les deux bornes de \(\beta z_n\) donnent le même arrondi. Pour un triplet \((a,b,c)\) de \(z\), il encadre \(D^2(c-2\beta b+\beta^2a)\) entre \(D^2c-2UDb+L^2a\) et \(D^2c-2LDb+U^2a\). Aux contenus \((2,3)\), chaque \(h\) est rejeté au plus tard au rang 18. Aux contenus \((2,2)\), il reste exactement \(u_0,\ldots,u_{19}\), les autres \(h\) étant rejetés au plus tard au rang 23. Pour \(h=u_j\), l'unicité de l'arrondi donne \(z_n=u_{j+n}\) à tous les rangs. Les vingt écarts sont nécessaires pour une paire éventuelle, et leur réalisation reste ouverte.

Pour établir l'unicité du voisin, supposons que trois hauteurs soient ordonnées. Si leur diamètre est \(\le H\), les trois écarts appartiennent à la liste, et le plus grand est somme des deux autres. C'est impossible car \(u_{j+1}>2u_j\). Dans l'autre configuration, la hauteur du milieu a deux voisins à distance \(\le H\), de part et d'autre. La différence des suites aux deux extrémités est alors \(z_n=u_{i+n}+u_{j+n}\) pour \(0\le i\le j\le19\), après avoir éventuellement échangé \(i,j\). Pour chacun des 210 couples, le calcul trouve un rang \(n\le15\) où cette somme viole (1) aux contenus \((2,2)\). Cela exclut également cette configuration. [Certificat entier des écarts et des sommes de queues](verifier_ecarts_de_contenus_boyd.js)

```powershell
node verifier_ecarts_de_contenus_boyd.js
```

### Pourquoi un horizon fixé laisse passer des hauteurs arbitrairement grandes

Soient \(\beta>2\), un voisinage ouvert \(J'\) de \(\beta\), et des entiers \(L\ge2,\ g\ge2,\ M\ge1\). Il existe des entiers \(A\) arbitrairement grands dans \(M\mathbb N\) tels qu'un germe de rapport dans \(J'\), partant de \(gA\), ait ses \(L+1\) premiers termes divisibles par \(g\).

En effet, par approximation simultanée de \(M\beta,\ldots,M\beta^L\), on peut prendre \(A\) arbitrairement grand dans \(M\mathbb N\) avec \(\|A\beta^j\|_{\mathbb Z}<\epsilon\) pour \(1\le j\le L\). Le retour à zéro sur le tore est arbitrairement tardif, y compris si la rotation est périodique. Posons \(v_j=R(A\beta^j)\) et prenons \(\epsilon>0\) tel que \(g(1+\beta)^2\epsilon(1+\epsilon)<1/2\). L'identité de la preuve précédente donne \(|v_{j+2}-v_{j+1}^2/v_j|\le(1+\beta)^2\epsilon(1+\epsilon)\). Donc \(gv_0,\ldots,gv_L\) sont bien le préfixe du germe de Boyd issu de \((gA,gv_1)\). Son premier quotient tend vers \(\beta>2\). Pour \(A\) assez grand ses quotients restent \(>2\) et son rapport limite est à distance \(<1/(2gA)\) du premier quotient. Il appartient donc à \(J'\).

Si \(\beta\) est transcendante, on peut en outre prescrire **toute classe** de \(A\bmod M\) et rendre le germe primitif. En effet, \(1,g/\beta,\beta,\ldots,\beta^L\) sont linéairement indépendants sur \(\mathbb Q\). Sur une classe arithmétique prescrite, l'équidistribution permet d'imposer simultanément les contraintes précédentes et \(\|gA/\beta\|_{\mathbb Z}>1/3\). Le centre de l'intervalle des prédécesseurs de \((gA,gv_1)\) est \(gA^2/v_1\). Il diffère de \(gA/\beta\) d'au plus \(gA\epsilon/(\beta v_1)<1/12\) en réduisant \(\epsilon\). Un prédécesseur devrait être à distance \(<1/8\) de ce centre. Le préfixe obtenu est donc primitif. La construction donne une divisibilité sur toute longueur finie prescrite, tandis que l'appartenance à \(S_g\) demande la divisibilité et le rapport exact sur la suite infinie.

## Les contenus exacts de densité positive détectent le cas de Salem

Soit \(P_g(\beta)\subset S_g\) l'ensemble des hauteurs normalisées des germes **primitifs de contenu exactement \(g\)**. Pour le rapport \(\beta\) de \(E(7,15)\) et chaque \(g\ge2\) fixé, on a la dichotomie suivante, démontrée sur papier.

* Si \(\beta\) est de Salem, alors \(\liminf_{H\to\infty}\#(P_g(\beta)\cap[1,H])/H>0\).
* Si \(\beta\) est hors des classes de Pisot et de Salem, \(S_g\) lui-même a une densité de Banach supérieure nulle. Plus précisément, si \(N\ge1\) de ses éléments sont dans un intervalle de longueur \(H\), alors \(N\exp(c\sqrt{\log N})\le (1+\beta)H+2\) pour une constante absolue \(c>0\).

Dans le cas Salem, la densité inférieure reste strictement positive **dans chaque progression arithmétique prescrite** de hauteurs normalisées. Boyd a exclu le cas Pisot pour \(E(7,15)\). Ainsi une densité de Banach positive de \(P_2(\beta)\), ou de \(P_3(\beta)\), équivaudrait déjà au caractère de Salem de ce rapport. À l'inverse, prouver qu'une seule classe modulo un entier contient seulement un nombre fini de hauteurs de \(P_2(\beta)\) suffirait à exclure Salem. [Boyd, §7](https://doi.org/10.2307/2006349) · [Localisation et statut du rapport](Germes-et-decalages.md)

**Majoration hors Pisot et Salem.** La preuve vaut pour tout \(\beta>2\) hors de ces deux classes. Pour \(t\in S_g\), notons \(v_n=T^n(t)\), \(T(t)=R(\beta t)\), et \(\nu_t=\lim_n v_n/\beta^n\). Le défaut de premier ordre \(<1/(2g)\) donne \(|v_n-\nu_t\beta^n|\le1/[2g(\beta-1)]<1/4\). Deux hauteurs distinctes ont donc des multiplicateurs distincts. Pour les \(t\) d'un même intervalle de longueur \(H\), réunissons ces multiplicateurs dans \(B\). Le théorème de croissance des sommes de dilatés pour les multiplicateurs piégés donne \(|B+\beta B|\ge |B|\exp(c\sqrt{\log|B|})\). D'autre part, la suite entière \(T^n(t)+T^{n+1}(s)\) a un défaut de premier ordre de module \(<1/g\le1/2\). Son entier initial \(t+T(s)\) détermine toute la suite par arrondi, donc également son multiplicateur \(\nu_t+\beta\nu_s\). Ces entiers initiaux occupent un intervalle de longueur au plus \((1+\beta)H+1\), d'où la majoration annoncée. [Conlon et Lim, théorème 1.1](https://arxiv.org/abs/2212.10128) · [Extension aux multiplicateurs piégés d'une base algébrique hors Pisot et Salem](Espacement-des-multiplicateurs-persistants.md#sommes-de-dilatés-et-comptage-à-une-seule-tolérance)

**Construction en toute base de Salem \(\beta>2\).** Soient \(d=[\mathbb Q(\beta):\mathbb Q]\), \(O=\mathbb Z[\beta]\) et \(L=\{\alpha\in\mathbb Q(\beta):\operatorname{Tr}(\alpha O)\subset\mathbb Z\}\). L'application \(\alpha\mapsto(v_0,\ldots,v_{d-1})\), avec \(v_n=\operatorname{Tr}(\alpha\beta^n)\), identifie \(L\) à \(\mathbb Z^d\), par dualité de la base \(1,\ldots,\beta^{d-1}\). La récurrence minimale de \(\beta\) prolonge intégralement ces termes. Le PGCD de la suite \((v_n)_{n\ge0}\) vaut donc un exactement lorsque \(\alpha\) est indivisible dans le réseau \(L\). Comme \(\beta\) est une unité de \(O\), \(v_{-1}\) est également entier.

Notons \(\alpha\) aussi sa valeur principale, \(t\) sa coordonnée au plongement \(\beta\mapsto\beta^{-1}\), et \(z_\zeta\) ses coordonnées aux plongements unitaires. Réservons une boîte intérieure ouverte bornée \(W\) de volume positif, centrée en
\[
 t=\frac{3}{4g\beta(\beta-\beta^{-1})^2},\qquad z_\zeta=0 .
\]
Pour \(\alpha\) principal tendant vers \(+\infty\), on a \(v_n>0\) à tout rang \(n\ge-1\). En rétrécissant \(W\), on obtient uniformément pour \(n\ge-1\)
\[
 \left|g\left(v_{n+2}-\frac{v_{n+1}^2}{v_n}\right)
                -\frac{3}{4\beta^{n+1}}\right|<\frac1{16}. \tag{2}
\]
En effet, l'opérateur \((S-\beta)^2\) sur \(v_n\) fournit \(t(\beta-\beta^{-1})^2\beta^{-n}\) et des contributions \(z_\zeta(\zeta-\beta)^2\zeta^n\) uniformément petites. La correction \((v_{n+1}-\beta v_n)^2/v_n\) tend uniformément vers zéro, car le numérateur est borné et \(v_n\ge \alpha/\beta-O(1)\).

Par (2), \(gv\) suit la règle de Boyd à tous les rangs \(n\ge0\), tandis que son prédécesseur naturel entier \(gv_{-1}\) échoue. Il est à distance \(<1/4\) du centre \(gv_0^2/v_1\) pour \(\alpha\) assez grand. En effet cette distance est \(g(v_{-1}/v_1)|v_1-v_0^2/v_{-1}|\), avec \(v_{-1}/v_1\to\beta^{-2}<1/4\) et facteur d'innovation \(<1\). Tout prédécesseur admissible devrait être à distance \(<1/8\) du même centre, donc coïncider avec \(gv_{-1}\). Le germe est primitif. Lorsque \(\alpha\) est indivisible, son contenu vaut exactement \(g\).

**Combien de points indivisibles dans la boîte ?** Dans l'espace de Minkowski, comptons les \(\alpha\in L\) de coordonnée principale dans \([0,H]\) et d'autres coordonnées dans \(W\), en comptant chaque paire complexe une fois. Pour chaque entier fixé \(m\ge1\), leur nombre dans \(mL\) est asymptotique à
\[
  \frac{H\,\operatorname{vol}(W)}{m^d\operatorname{covol}(L)} .
\]
En effet le flot de la droite principale est équidistribué modulo \(mL\). Un caractère du tore provient par la forme trace d'un élément du réseau dual \(m^{-1}O\). Sa fréquence le long de la droite principale est le plongement réel de cet élément, non nul pour tout caractère non trivial. Intégrer le long du flot l'indicatrice périodisée de \([0,1]\times W\) donne la formule. Les deux tranches terminales contiennent \(O_{m,W}(1)\) points et les bords de la boîte sont de mesure nulle.

Choisissons un entier \(b\ge1\) avec \(bL\) contenu dans les entiers algébriques du corps. Tout \(0\ne\alpha\in mL\) a \(|\mathrm N(\alpha)|\ge(m/b)^d\). Dans notre cylindre, cela impose \(m\ll H^{1/d}\). Appliquée à la différence de deux points de \(mL\) dans le cylindre, la même borne impose une séparation \(\gg m^d\) de leurs coordonnées principales, car leurs autres coordonnées restent bornées. Il y a donc au plus \(1+C_WH/m^d\) points par \(m\). La contribution de tous les \(m>M\) à l'inversion de Möbius est \(O_W(H^{1/d}+HM^{1-d})\). En faisant successivement tendre \(H\), puis \(M\), vers l'infini, le nombre de points indivisibles est asymptotique à \(H\operatorname{vol}(W)/(\zeta(d)\operatorname{covol}(L))\). Finalement \(v_0=\alpha+O_W(1)\), et deux points ainsi construits de même \(v_0\) auraient le même germe par la règle \(T\), puis le même multiplicateur canonique \(g\alpha\). Ces points donnent donc autant de hauteurs normalisées distinctes.

Pour prescrire la classe \(v_0\equiv r\bmod M\), choisissons dans \(L/ML\) la classe de coordonnées de traces \((r,1,0,\ldots,0)\). Son intersection avec \(mL\) est vide si \((m,M)>1\), et constitue une classe modulo \(mML\) sinon. Le même comptage s'applique à ces translatés, avec la même majoration des grandes valeurs de \(m\). La densité dans le cylindre est alors
\[
 \frac{\operatorname{vol}(W)}{M^d\operatorname{covol}(L)}
 \prod_{p\nmid M}(1-p^{-d})>0 ,
\]
où le produit porte sur les nombres premiers. On obtient donc des hauteurs de \(P_g(\beta)\) avec une densité inférieure positive dans la classe prescrite.

## Une borne sur les progressions à toute raison au rapport de \(E(7,15)\)

Au rapport exact \(\beta\) de \(E(7,15)\), si \(a,a+h,\ldots,a+Kh\in S_g\), avec \(h,K\ge1\), alors
\[
                gK\ll_\beta(h+1)^{1/44323} . \tag{3}
\]
La borne est uniforme en \(a,h,g,K\). Le crible du degré, exécuté avec la commande ci-dessous, donne un degré au moins égal à \(44324\) si \(\beta\) est de Pisot ou de Salem. Il utilise le pivot \(s=16392\), la borne simple \(3952\) pour \(p=16073\), et la borne agrégée \(44324\). [Certificat du degré](cribler_degre.py) · [Preuve du crible](Degre-des-rapports.md)

```powershell
python -B cribler_degre.py --germe 7 15 --p-max 16384 --minorant 2
```

En effet, les différences de deux voisins de la progression donnent une même suite d'entiers \(z_n\), avec \(z_0=h\) et \(|z_{n+1}-\beta z_n|<1/(gK)\). Cela résulte de la propagation des secondes différences nulles, puis de la comparaison des extrémités. Par sommation, \(z_n=\nu\beta^n+O(1/[gK(\beta-1)])\), où \(|\nu-h|\le1/[gK(\beta-1)]\). Hors Pisot et Salem, la minoration publiée des multiplicateurs à tolérance constante donne \(gK\ll_\beta 1+\sqrt{\log(h+2)}\), et donc (3). Si \(\nu\le1\), un décalage d'un nombre borné de rangs permet d'appliquer la même minoration à un multiplicateur \(>1\), car \(\nu>1/2\). [Propagation des progressions et déterminant des premières fenêtres libres](Ecarts-entre-hauteurs-normalisees.md#la-longueur-dune-progression-dépend-de-sa-raison) · [Decomps-Guilloux et Grandet-Hugot, corollaire 5.1](https://doi.org/10.4064/aa-50-2-155-170) · [Forme quantitative utilisée](Espacement-des-multiplicateurs-persistants.md)

Dans le cas restant, posons \(m=44324\). Les fenêtres \(V_n=(z_n,\ldots,z_{n+m-1})\) engendrent \(\mathbb Q^m\) car une relation commune donnerait à la limite un polynôme de degré \(<m\) annulant \(\beta\). La première fenêtre a norme \(O_{\beta,m}(h+1)\). Chaque nouvelle fenêtre indépendante est à distance \(\le\sqrt m/(gK)\) de l'espace des fenêtres antérieures, puisque \(\|V_n-\beta V_{n-1}\|_2\le\sqrt m/(gK)\). Le déterminant entier non nul des \(m\) premières fenêtres indépendantes a donc module majoré par \(C_{\beta,m}(h+1)(\sqrt m/(gK))^{m-1}\), d'où (3).

Ce même degré donne au rapport de \(E(7,15)\) la borne inconditionnelle de densité de Banach supérieure
\[
                \overline d_{\mathrm B}(S_g)\le(g\beta)^{-44322}.
\]
En effet, hors Pisot et Salem cette densité est nulle. Dans le cas restant, \(1,\beta,\ldots,\beta^{44323}\) sont linéairement indépendants sur \(\mathbb Q\). Pour \(l=44322\), les \(l+1\) défauts \(e_j=T^{j+1}(t)-\beta T^j(t)\), \(0\le j\le l\), ont donc la loi uniforme produit sur l'intervalle centré lorsque \(t\) parcourt un intervalle entier de longueur croissante, uniformément en son origine. C'est l'équidistribution du vecteur des puissances, suivie du changement de coordonnées triangulaire des arrondis. Si \(t\in S_g\) et \(t>T_0\ge1\), alors \(|e_{j+1}-\beta e_j|\le\delta=1/(2g)+1/(4g^2T_0)\), par l'identité quadratique. Le volume de ces \(l\) contraintes dans le cube unité est \((2\delta/\beta)^l\), en intégrant les coordonnées par ordre croissant, car \(2\delta\le\beta-1\). Les \(t\le T_0\) ont densité nulle, et on fait tendre \(T_0\) vers l'infini. [Équidistribution des défauts et calcul du volume](Ecarts-entre-hauteurs-normalisees.md#les-écarts-occupent-une-proportion-nulle-dans-les-intervalles-translatés)
