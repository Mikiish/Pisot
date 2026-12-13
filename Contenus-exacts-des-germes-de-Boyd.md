# Quels PGCD peuvent apparaître à un rapport fixé ?

Soit \(R(t)=\lfloor t+1/2\rfloor\). Un germe de Boyd est ici une suite d'entiers positifs vérifiant \(u_{j+2}=R(u_{j+1}^2/u_j)\) dès son premier rang. Sa hauteur est son premier terme, son contenu est le PGCD de tous ses termes, et il est primitif si aucun entier positif ne peut précéder sa paire initiale. Nous fixons son rapport limite \(\beta>2\). Tous les quotients successifs d'un tel germe sont \(>2\), y compris après un prolongement valide. En effet, un quotient \(\le2\) entraîne la même borne pour tous ses successeurs. [Estimations sur les germes](Piles-de-germes-de-Boyd.md)

Les propositions de cette note sont des déductions sur papier. Les deux lemmes locaux sur l'intervalle des prédécesseurs ont aussi été compilés dans Lean.

## Un principe fini sur les contenus exacts

**Proposition.** Si un germe de rapport \(\beta>2\), de hauteur \(A\), a pour contenu \(g\), alors, pour tout \(1\le M\le g\), au moins \(\lceil M/2\rceil\) entiers distincts \(m\in[1,M]\) sont les **contenus exacts** de germes primitifs de ce même rapport. Pour chacun de ces \(m\), la hauteur est au plus \(mA/g\). Si le germe donné ne satisfait aucune récurrence linéaire rationnelle sur une queue, chacun des germes construits a cette propriété.

Un entier positif \(p\) précède \((b,c)\) exactement lorsque
\[
 \frac{b^2}{c+1/2}<p\le \frac{b^2}{c-1/2}. \tag{1}
\]
En particulier \(|p-b^2/c|\le p/(2c)<1/8\) pour un prédécesseur d'un germe de rapport \(>2\), car \(c>2b>4p\). La position des bords de (1) correspond à l'arrondi au demi-entier supérieur. [Intervalle compilé](Pisot.lean#L2768) · [Unicité près d'un entier donné](Pisot.lean#L2787)

**Réduction à une seule suite.** Divisons le germe par \(g\). La suite entière obtenue est de contenu \(1\), et ses multiples par \(1,\ldots,g\) suivent la règle. En effet l'innovation \(I_j=u_{j+2}-u_{j+1}^2/u_j\) appartient à \((-1/2,1/2]\) et se multiplie exactement par le facteur d'échelle. Prolongeons la suite normalisée vers la gauche jusqu'à une racine primitive \(W\). La remontée termine puisque le premier entier décroît strictement. Notons \(N\) le rang où la suite normalisée commence dans \(W\), ainsi \(W_N=A/g\).

Pour \(m\le M\), soit \(n_m\) le premier rang à partir duquel \(mW\) suit la règle. Alors \(0=n_1\le n_2\le\cdots\le n_M\le N\). La suite \(mW\) commençant en \(n_m\) a exactement le contenu \(m\), car elle contient la queue normalisée multipliée par \(m\). Sa hauteur est au plus \(mW_N\). La récurrence sur une queue est invariante par décalage, préfixe fini et multiplication par un rationnel non nul.

Il reste à compter les \(m\) pour lesquels ce départ est primitif. Les valeurs constantes de \(n_m\) partagent \([1,M]\) en intervalles d'entiers.

**Intervalle où \(n_m=0\).** Écrivons \((b,c)=(W_0,W_1)\), \(\alpha=b^2/c\), \(w=b^2/(2c^2)<1/8\), \(v=w/(1-1/(2c))<3/20\). On a \(c\ge3\). Par (1), si \((mb,mc)\) admet un prédécesseur, alors \(\|m\alpha\|_{\mathbb Z}\le v\). Par la primitivité de \((b,c)\),
\[
 z=\|\alpha\|_{\mathbb Z}\ge\frac{w}{1+1/(2c)}\ge\frac57v.
\]
Cela vaut aussi si l'entier le plus proche est zéro, puisque \(\alpha=2cw\).

Il existe \(h\in\{1,2,3\}\) tel que \(\|h\alpha\|_{\mathbb Z}>2v\) et que les indices \(1,\ldots,h\) soient tous dépourvus de prédécesseur. Si \(z>2v\), prenons \(h=1\). Si \(v<z\le2v\), prenons \(h=2\), car \(2v<2z\le4v<1-2v\). Si \(z\le v\), prenons \(h=3\). On a \(2z>v\), \(2z<1/2\) et \(2v<3z<1-2v\). L'indice 1 est primitif par construction. Deux indices distants de \(h\) ne peuvent tous deux admettre un prédécesseur, par l'inégalité triangulaire sur le cercle. Sur chaque classe modulo \(h\), le premier indice est donc bon et deux mauvais ne se suivent pas. Au plus la moitié de chaque préfixe de ce premier intervalle est mauvaise.

**Intervalle où \(n_m=n>0\).** Soit \(L\) son premier indice et \(\delta=|W_{n-1}-W_n^2/W_{n+1}|\). L'innovation au rang \(n-1\) fait échouer le niveau \(L\), donc \(\delta>0\). Le niveau \(L-1\) est encore valide à ce rang, d'où \((L-1)\delta<1/8\) par (1). À chaque niveau \(m\) de l'intervalle, le prédécesseur naturel \(mW_{n-1}\) échoue. Tout vrai prédécesseur est à distance \(<1/8\) du centre \(mW_n^2/W_{n+1}\) et diffère de \(mW_{n-1}\) d'au moins une unité. Ainsi \(|m\delta-k|<1/8\) pour un entier \(k\ge1\).

À un mauvais \(m\), attribuons la cellule \([(m-1)\delta,m\delta]\). Elle est dans \([k-1/8-\delta,k+1/8]\). Ces bandes, pour \(k\ge1\), occupent les derniers \(1/4+\delta<3/8\) de chaque unité à partir de \(1/8\). Les cellules d'un préfixe de l'intervalle commencent à \((L-1)\delta<1/8\). Sa fraction couverte par les bandes est donc au plus \(1/4+\delta\), y compris si le préfixe s'arrête au milieu d'une bande. Cela laisse plus de la moitié de bons indices sur chaque intervalle intérieur. La somme des estimations donne la proposition.

**Conséquence pour la non-existence.** Notons \(C_\beta\) l'ensemble des contenus exacts des germes primitifs non récurrents de rapport \(\beta\). Si pour un seul \(M\) on a \(\#(C_\beta\cap[1,M])<\lceil M/2\rceil\), tout germe non récurrent à ce rapport a un contenu \(<M\). Une orbite homocline en base transcendante \(\beta>2\) donnerait au contraire des contenus arbitrairement grands. En effet, pour ses entiers \(u_j=\lambda\beta^j+o(1)\), les innovations tendent vers zéro. Pour tout \(k\), une queue de \(ku\) suit alors la règle et son contenu est multiple de \(k\). Toute récurrence finale donnerait un polynôme non nul annulant \(\beta\). Une déficience prouvée du spectre à chaque rapport transcendant \(>2\) suffirait donc à la non-existence générale, en prenant une puissance de la base initiale. Un recensement des germes jusqu'à une hauteur fixe laisse ouverte l'existence de contenus supplémentaires à plus grande hauteur.

### Les petits contenus absents ont un diviseur commun

Avec les mêmes hypothèses, posons \(T=\max(2,\beta-1/2)\). Si \(M\le \min(g,T^2)\), il existe un nombre premier \(p\) tel que **tout \(m\le M\) non divisible par \(p\)** est réalisé dans la proposition, avec la même borne de hauteur. En particulier, en base transcendante homocline, au plus un nombre premier \(\le T^2\) peut manquer parmi les contenus exacts des primitifs. Pour un intervalle \([1,M]\) fixé, on peut rendre cette conclusion applicable en prenant une puissance de la base. L'assertion porte alors sur les germes à ce nouveau rapport.

En effet, en tout point d'un germe de rapport \(\beta>2\), le quotient suivant dépasse \(T\), car \(|u_{j+1}/u_j-\beta|<1/(2u_j)\). Tout vrai prédécesseur \(p'\) de \((mb,mc)\) vérifie donc \(|p'-mb^2/c|\le p'/(2mc)<1/(2T^2)\). Sur un intervalle intérieur de la preuve précédente, \((L-1)\delta<1/(2T^2)\). Pour \(m\le M\), on a \(m\delta<1/2\), tandis qu'un autre prédécesseur exigerait \(m\delta>1-1/(2T^2)\). Ainsi tous les échecs de primitivité à examiner sont sur l'intervalle initial.

Pour chacun de ces échecs, il existe un entier \(k_m\) avec \(|m\alpha-k_m|<1/(2T^2)\), où \(\alpha=W_0^2/W_1\) est le même pour tous. Deux échecs \(m,m'\le M\) donnent \(|m'k_m-mk_{m'}|<(m+m')/(2T^2)\le1\). Ainsi tous les \(k_m/m\) sont une même fraction réduite de dénominateur \(q\). Celui-ci est au moins deux. En effet, si \(k_m/m\) était entier, (1) donnerait \(\|\alpha\|_{\mathbb Z}\le v/m\le v/2\), en contradiction avec \(\|\alpha\|_{\mathbb Z}\ge5v/7\) sur l'intervalle initial. Donc \(q\) divise tous les indices en échec. Un facteur premier de \(q\) convient. Si aucun indice n'échoue, tout premier convient.

### Une infinité de multiplicateurs pour un même petit PGCD

En base transcendante homocline, le comptage sur les contenus reste valable si l'on exige beaucoup plus de chacun des \(m\) comptés. À \(m\) fixé, considérons les multiplicateurs canoniques des germes primitifs de contenu exact \(m\), et les rapports entre deux tels multiplicateurs dans le groupe
\[
 G_\beta=\mathbb R_{>0}/(\mathbb Q_{>0}\,\beta^{\mathbb Z}).
\]
Pour chaque \(M\), il existe au moins \(\lceil M/2\rceil\) entiers \(m\le M\) pour lesquels ces rapports contiennent une famille infinie multiplicativement indépendante dans \(G_\beta\). En particulier **l'un des seuls contenus \(2,3\) doit déjà avoir cette propriété**. Prouver pour ces deux contenus que le groupe engendré par les rapports a rang fini à chaque base transcendante \(>2\) suffirait à exclure les orbites recherchées.

En effet, fixons une orbite de multiplicateur \(\lambda>0\). Toute orbite de multiplicateur \(\lambda|P(\beta)|\), pour \(P\in\mathbb Z[X]\setminus\{0\}\), est encore homocline, en prenant la même combinaison entière des décalages. La construction du principe fini n'utilise ensuite que des changements d'échelle rationnels et des translations entières du rang. Elle produit donc les contenus annoncés avec des multiplicateurs dans la classe \([\lambda|P(\beta)|]\) de \(G_\beta\).

Prenons \(P_i=X^i+2\) pour \(i\ge1\). Ce sont des polynômes irréductibles distincts par le critère d'Eisenstein en \(2\). Pour chaque \(i\), la classe correspondante réalise au moins \(\lceil M/2\rceil\) contenus parmi les \(M\) premiers. Après suppression de toutes les apparitions finies d'un contenu dans cette liste de classes, les \(i\) assez grands en réalisent encore autant. Ainsi au moins \(\lceil M/2\rceil\) contenus apparaissent pour une infinité de \(i\). Pour l'un quelconque de ces contenus, fixons un indice \(i_0\) où il apparaît. Les classes des rapports obtenus contiennent \([P_i(\beta)/P_{i_0}(\beta)]\) pour une infinité d'autres \(i\). Toute relation multiplicative finie donnerait, par transcendance, une identité dans \(\mathbb Q(X)\) dont le membre de droite serait un monôme rationnel \(qX^k\). L'ordre au facteur irréductible \(P_i\) annule séparément chaque exposant. C'est l'indépendance annoncée.

Les mêmes contenus ont des multiplicateurs qui engendrent un espace vectoriel sur \(\mathbb Q\) de dimension infinie, même après un décalage choisi séparément pour chacun. En effet, après division par \(\lambda\), les représentants construits sont \(q_i\beta^{k_i}(\beta^i+2)\). Leurs deux exposants sont distants de \(i\), quel que soit \(k_i\in\mathbb Z\). Si leur espace vectoriel était de dimension finie, on en extrairait une base finie. Tous les polynômes de Laurent de cet espace seraient alors à exposants dans la réunion finie des supports de cette base. La transcendance de \(\beta\) rend la représentation par polynômes de Laurent unique, ce qui contredit \(i\to\infty\). À \(M=3\), l'un de \(2,3\) possède donc simultanément les deux propriétés de rang. En particulier, une borne de dimension finie pour les multiplicateurs de chacun des deux contenus suffirait également à la non-existence.

## Densité pour les échelles d'une même orbite

Soient \(\beta>2\) non entier et \(\lambda>0\). Supposons que des entiers \(u_n=\lambda\beta^n+o(1)\) existent. On peut réindexer une queue pour qu'ils soient tous positifs et que \(u_{n+1}>2u_n\), en absorbant le décalage dans \(\lambda\). Pour chaque entier \(m\ge1\), soit \(B_m\) le premier rang à partir duquel \(mu\) est un germe. Posons
\[
 J_n=\sup_{j\ge n}|I_j|,\qquad
 \mathcal P=\{m\ge1:(mu_{B_m+j})_{j\ge0}\ \text{est primitif}\}.
\]
Les \(B_m\) existent car \(J_n\to0\). Ils croissent au sens large et tendent vers l'infini. Sinon toutes les innovations s'annuleraient sur une queue, dont le rapport constant serait un rationnel \(\beta=s/t\) réduit. L'intégralité de tous les termes y impose \(t=1\). Pour la même raison \(J_n>0\) à tout rang.

**Proposition.** Pour toute progression arithmétique fixée de pas \(d\ge1\), la densité inférieure relative de \(\mathcal P\) est au moins \(1-\beta^{-2}\). La même borne vaut si l'on demande que \(m,m+1,\ldots,m+H\) appartiennent tous à \(\mathcal P\), pour chaque \(H\) fixé. À cette étape, le contenu obtenu à l'échelle \(m\) vaut \(m\,\gcd_{j\ge B_m}u_j\).

**Preuve.** Sur un intervalle non vide où \(B_m=n>0\), posons \(a=u_{n-1},b=u_n,c=u_{n+1}\), \(E=|I_{n-1}|>0\), \(\delta=|a-b^2/c|=(a/c)E\), et \(\ell=1/(2\beta^2)\). Le premier entier de cet intervalle est à une unité près \(1/(2E)\). En effet, on entre dans l'intervalle au premier échec de l'arrondi au rang \(n-1\), puisque tous les rangs ultérieurs restent admissibles jusqu'à la fin de l'intervalle. La convention au demi-entier détermine l'inclusion du bord. Le premier \(m_0\) sur une progression de pas \(d\) dans le même intervalle vérifie donc \(m_0\delta=\ell+o(1)\), car \(a/c\to\beta^{-2}\) et \(\delta\to0\).

L'intervalle inverse (1) pour \((mb,mc)\) a pour centre de référence \(mb^2/c\) et ses rayons gauche et droit valent
\[
 \frac{b^2}{2c^2}\left(1\pm\frac1{2mc}\right)^{-1}=\ell+o(1)
\]
uniformément en \(m\). L'entier \(ma\) est exclu. Tout \(m\) non primitif satisfait ainsi \(|m\delta-k|\le\ell+o(1)\) pour un entier \(k\ge1\). Fixons \(\epsilon>0\) assez petit. Sur les intervalles assez tardifs, les cellules \([m\delta,(m+d)\delta]\) correspondantes sont contenues dans les bandes \([k-v,k+v]\), \(k\ge1\), avec \(v=\ell+\epsilon+d\delta<1/2\), et \(m_0\delta\le v\). À partir de \(v\), chaque unité se termine par une bande de longueur \(2v\). Toute réunion initiale de cellules contient donc au plus la proportion \(2v\) de cellules mauvaises. Sommer sur les intervalles, même tronqués, et faire tendre \(\epsilon\) vers zéro donne la borne.

Pour les décalages \(0\le j\le H\), si \(m+j\) est mauvais, il se situe à au moins \((1-2\ell-o(1))/\delta\) indices du bord gauche de son intervalle, puisque sa phase doit déjà atteindre \(1-\ell-o(1)\). Pour \(m\) assez grand, il appartient donc au même intervalle que \(m\). Élargir les bandes précédentes de \(H\delta\) suffit pour traiter simultanément tous ces décalages. La limite reste la même.

**Au taux \(O(n^{-1/2})\).** Si la base est transcendante et si \(u_n-\lambda\beta^n=O(n^{-1/2})\), on peut normaliser une seule fois la queue pour que chaque \(m\in\mathcal P\) assez grand soit son contenu exact. Les hauteurs obtenues vérifient alors \(\log(A_m/m)\asymp m^2\). En effet, l'identité quadratique des innovations donne \(J_n=O(n^{-1/2})\), donc \(B_m=O(m^2)\). Posons \(G_n=\gcd_{j\ge n}u_j\). Appliquée au germe \(mu_{B_m+\cdot}\) de hauteur \(A_m=mu_{B_m}\) et de contenu \(mG_{B_m}\), la minoration déterminantielle des hauteurs donne, pour \(m\) assez grand,
\[
 c_\beta(mG_{B_m})^2\ \le\ \log(u_{B_m}/G_{B_m})+2=O(1+B_m).
\]
Ainsi \(G_{B_m}\) est borné. Comme \(B_m\to\infty\) et \(G_n\mid G_{n+1}\), les \(G_n\) se stabilisent. Divisons la queue et son multiplicateur par cette valeur finale et redéfinissons les \(B_m\) sur la suite normalisée. Ses PGCD de queue sont tous égaux à \(1\), sa vitesse d'approximation est conservée et la même borne supérieure sur \(B_m\) s'applique. L'inégalité déterminantielle avec \(G_{B_m}=1\) donne l'autre sens de \(\log(A_m/m)\asymp m^2\). [Borne de hauteur, formule (2a)](Divisibilite-des-combinaisons-d-arrondis.md)

**Quand la proportion exceptionnelle est-elle positive ?** On a exactement
\[
 \overline d(\mathbb N_{>0}\setminus\mathcal P)>0
 \quad\Longleftrightarrow\quad
 \limsup_{n\to\infty}\frac{J_{n-1}}{J_n}>2\beta^2-1 . \tag{2}
\]
Si cette limite supérieure est strictement inférieure au seuil, tous les \(m\) assez grands sont primitifs. Si elle est infinie, la densité supérieure des exceptions vaut \(\beta^{-2}\).

Pour la première implication, sur tout intervalle de date \(n\), on a \(mJ_n\le1/2\), donc \(m\delta\le(a/(2c))J_{n-1}/J_n\). Si la limite supérieure est au plus \(2\beta^2-1=1/\ell-1\), les phases ne dépassent pas \(1-\ell+o(1)\). Le seul morceau de bande mauvaise qui puisse subsister est alors de longueur \(o(1)\), tandis qu'il faut parcourir \(1-2\ell-o(1)>0\) depuis la première phase pour l'atteindre. La fraction de mauvaises cellules de tout préfixe tardif tend uniformément vers zéro. En cas d'inégalité stricte, la première bande est finalement hors d'atteinte.

Inversement, soit \(s>2\beta^2-1\) tel que \(J_{n-1}/J_n\ge s\) pour une infinité de \(n\). À ces rangs \(J_{n-1}=E\). Fixons \(1-\ell<t_1<t_2<\min(1+\ell,\ell s)\). Tous les entiers \(m\) avec \(m\delta\in[t_1,t_2]\) ont \(B_m=n\) pour \(n\) assez grand. En effet \(mE>1/2\) et \(mJ_n<1/2\). L'un des deux entiers \(ma\pm1\), choisi dans la direction du centre, est à distance \(|m\delta-1|\) de ce centre. Les deux rayons de (1) tendent vers \(\ell\), donc cet entier est un prédécesseur positif. Jusqu'à \(\lfloor t_2/\delta\rfloor\), la proportion des exceptions est au moins \((t_2-t_1)/t_2-o(1)>0\). Lorsque les rapports ne sont pas bornés, la même preuve couvre toutes les bandes \([k-\ell+\epsilon,k+\ell-\epsilon]\), \(1\le k\le K\), pour tout \(K\) fixé le long d'une sous-suite, en choisissant \(ma\pm k\). En comptant jusqu'à \(\lfloor(K+\ell)/\delta\rfloor\), puis en faisant \(K\to\infty\) et \(\epsilon\downarrow0\), on atteint \(2\ell=\beta^{-2}\).

## Ce que les bases algébriques permettent

**Proposition.** Pour une orbite homocline non nulle en base algébrique non entière \(\beta>2\), toutes les échelles \(m\) assez grandes appartiennent à \(\mathcal P\). De plus, si \(\rho\) est le plus grand module des conjugués de \(\beta\) autres que \(\beta\), alors
\[
 B_m=\frac{\log m}{\log(1/\rho)}+O_{\beta,\lambda}(1). \tag{3}
\]

Par les théorèmes publiés de Pisot et Vijayaraghavan, \(\beta\) est de Pisot, \(\lambda\in\mathbb Q(\beta)\), et les arrondis sont finalement les traces \(u_n=\sum_\gamma\lambda_\gamma\gamma^n\), où \(\lambda_\gamma\) est l'image de \(\lambda\) par le plongement envoyant \(\beta\) sur \(\gamma\). Smyth a démontré que deux conjugués distincts d'un nombre de Pisot ayant le même module sont complexes conjugués. [Kwapisz, théorèmes 1 et 2 et formule (3)](https://doi.org/10.4153/CMB-2006-010-9) · [Smyth, problème 5931](https://doi.org/10.2307/2319148) · [Zaïmi, lemme 2](https://doi.org/10.1017/S0017089511000462)

L'identité
\[
 I_n=(S-\beta)^2u_n-\frac{(u_{n+1}-\beta u_n)^2}{u_n}
\]
donne \(I_n=f_n+o(\rho^n)\), où \(f_n=\sum_{|\gamma|=\rho}\lambda_\gamma(\gamma-\beta)^2\gamma^n\). Les coefficients de ces modes sont non nuls. Si le mode dominant est réel, le quotient \(J_{n-1}/J_n\) est au plus \(1/\rho+o(1)\le\beta+o(1)\), par la norme entière non nulle de \(\beta\).

Dans le cas d'une paire \(\gamma,\bar\gamma\), on a \(\max(|f_n|,|f_{n+1}|)\gg\rho^n\), car les deux formes en \(\cos(n\arg\gamma)\) et \(\sin(n\arg\gamma)\) sont indépendantes. La relation \(\rho^2f_{n-1}=2\Re(\gamma)f_n-f_{n+1}\) donne
\[
 \limsup_{n\to\infty}\frac{J_{n-1}}{J_n}
 \le 2/\rho+1/\rho^2\le2\sqrt\beta+\beta<2\beta^2-1.
\]
La deuxième inégalité suit de \(1\le|\mathrm N(\beta)|\le\beta\rho^2\). Les mêmes estimations donnent \(J_n\asymp\rho^n\) dans les deux cas. Les seuils \(mJ_n<1/2\) et \(mJ_n>1/2\) encadrent \(B_m\) et donnent (3). Le rang à partir duquel toutes les échelles sont primitives dépend du germe, même quand la base reste fixée. [Témoin de degré 14 et certificat exact](Temoin-fini-de-predecesseur-de-Boyd.md)

Cela fournit un critère suffisant de construction qui ne présuppose pas de multiplicateur homocline. Si un germe de rapport non entier \(\beta>2\) a \(J_n>0\) à tout rang et \(\limsup J_{n-1}/J_n>\beta+2\sqrt\beta\), alors \(\beta\) est transcendante et son multiplicateur canonique est homocline. En effet cette condition force \(J_n\to0\), car une suite décroissante de limite strictement positive aurait des rapports tendant vers un. L'inversion de \((S-\beta)^2\) sur les erreurs bornées donne l'homoclinie et la borne précédente exclut une base algébrique. Vérifier une chute de \(J_n\) exige une borne sur toute la queue. [Identité et inversion pour un germe](Germes-et-decalages.md)

## Les dates et la série signée

Pour chaque \(p>0\), on a les équivalences de finitude
\[
 \sum_n J_n^p<\infty
 \quad\Longleftrightarrow\quad
 \sum_{m\ge1}\frac{B_m}{m^{p+1}}<\infty
 \quad\Longleftrightarrow\quad
 \sum_{m\in\mathcal P}\frac{B_m}{m^{p+1}}<\infty .
\]
En effet \(B_m\) compte les \(n\ge0\) où la règle échoue encore quelque part dans la queue. Pour un \(n\) fixé, cet échec est certain si \(m>1/(2J_n)\) et impossible si \(m<1/(2J_n)\). La somme en \(m\) des poids \(m^{-p-1}\) sur les échecs est donc comparable à \(J_n^p\) sur toute queue. Pour la dernière équivalence, sur chaque intervalle tardif où \(B_m\) est constant, une fraction uniformément positive de chaque préfixe appartient à \(\mathcal P\), par la preuve de densité. Une sommation par parties donne la même comparaison avec les poids décroissants \(m^{-p-1}\).

À \(p=3\), il s'ensuit sous la condition de finitude que les restes \(r_n=\lambda\beta^n-u_n\) sont de cube sommable, par l'identité précédente et l'inverse géométrique sommable de \((S-\beta)^2\). À l'ordonnée \(y_*=2\pi\lambda(\beta^2-1)\), les sinus aux deux abscisses \(x=\pm\beta\) valent \(\chi^n\sin(2\pi(r_{n+2}-r_n))\), avec \(\chi=\operatorname{sgn}x\). La partie linéaire télescope au pas deux et l'erreur cubique est sommable. Si \(\beta\) est transcendante, les deux convergences seraient conditionnelles par le théorème quadratique de Pisot. La condition sur les dates est suffisante. La convergence à l'ordonnée initiale \(\pi\lambda\) reste une question distincte. [Télescopage aux deux signes](Filtres-de-longueur-variable.md) · [Critère quadratique de Pisot, 1938](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf)
