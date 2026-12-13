# Excursions des puissances dans le langage de Fibonacci

Fixons \(\alpha=(\sqrt5-1)/2\) et un entier \(d_0\ge1\). À une interception \(0\le\gamma<1\), associons les quotients partiels
\[
 c_i(\gamma)=1+\lfloor(i+1)\alpha+\gamma\rfloor-\lfloor i\alpha+\gamma\rfloor,\qquad
 \theta_\gamma=[d_0;c_0(\gamma),c_1(\gamma),\ldots].
\]
Ces mots sur \(\{1,2\}\) ont tous le langage de Fibonacci, à échange des deux lettres près. Les fractions continues sont transcendantes pour **chaque** interception, par le théorème publié d'Allouche, Davison, Queffélec et Zamboni appliqué à \(\theta_\gamma-d_0\). [Théorème 7, *Transcendence of Sturmian or Morphic Continued Fractions*](https://doi.org/10.1006/jnth.2001.2669)

Les conclusions sur les excursions ci-dessous sont démontrées sur papier. Prenons des rationnels \(1<a\le\theta_\gamma\le b\) pour toute la famille, par exemple \(a=d_0+1/3,\ b=d_0+1\), et \(\rho=1/[8(1+b)^2]\). Pour presque toute \(\gamma\) **au sens de la mesure de Lebesgue sur les interceptions**, pour tout \(\varepsilon>0\), tout \(\lambda\ne0\) et tout entier \(J\) assez grand, il existe un entier \(n\) tel que
\[
 J\le n\le\left\lceil\theta_\gamma^J J^{2+\varepsilon}\right\rceil+1,\qquad
 \|\lambda\theta_\gamma^n\|_{\mathbb Z}>\rho . \tag{1}
\]
Pour \(1\le\lambda\le b\), le seuil sur \(J\) est commun à tous les multiplicateurs. En particulier, à chacune de ces bases, les séries \(\sum_n\sin(y(\pm\theta_\gamma)^n)\) divergent pour tout \(y\ne0\), puisque \(|\sin(\pi x)|\ge2\|x\|_{\mathbb Z}\). La dénombrabilité classique des bases possédant une orbite approchant les entiers entraîne déjà leur exclusion presque partout dans cette famille injectivement paramétrée. Le contrôle de chaque intervalle de (1) et le choix d'une interception calculable demandent une estimation finie. [Comptage des trajectoires d'arrondis](Approximations-rationnelles.md#une-base-de-liouville-qui-exclut-toute-orbite-tendant-vers-les-entiers)

## Les cellules d'interception

Les sommes partielles des \(c_i-1\) sont les \(\lfloor j\alpha+\gamma\rfloor\), \(1\le j\le m\). Les \(m\) points distincts \(\{-j\alpha\}\) découpent donc \([0,1)\) en \(m+1\) intervalles semi-ouverts, chacun associé à un préfixe distinct de longueur \(m\). Deux cellules distinctes diffèrent par au moins une somme partielle. Par densité de la rotation, chaque orbite de l'interception visite l'intérieur de chaque cellule. Cela donne les mêmes \(m+1\) facteurs de longueur \(m\) pour chaque mot, y compris aux points de coupure.

Toute cellule d'ordre \(m\ge1\) a longueur \(\le6/m\). En effet, soit \(Q\le m\) le plus grand dénominateur de réduite de \(\alpha\) vérifiant cette inégalité. Les dénominateurs sont les nombres de Fibonacci, donc \(Q>m/2\) pour \(m\ge2\). Les \(Q\) points \(\{-j\alpha\}\), \(1\le j\le Q\), sont à distance circulaire \(\le1/Q\) des points distincts de la grille de pas \(1/Q\), grâce à \(|\alpha-P/Q|<Q^{-2}\). Leur plus grand écart circulaire vaut au plus \(3/Q\).

## Combien d'interceptions peuvent rester près des entiers ?

Soient \(J\ge1,\ K\ge J\). Notons \(E_{J,K}\) l'ensemble des \(\gamma\) pour lesquelles il existe \(t\in[1,b]\) avec \(\|t\theta_\gamma^n\|_{\mathbb Z}\le\rho\) à **tous** les rangs \(J\le n\le K+1\). Cet ensemble est borélien. En effet, \(\gamma\mapsto\theta_\gamma\) est limite des réduites, fonctions en escalier, et les bases satisfaisant le test fini forment la projection d'un fermé du rectangle compact \([a,b]\times[1,b]\). Il existe une constante effective \(C_{a,b}\) telle que
\[
 |E_{J,K}|\le C_{a,b}\frac{J b^J}{K}. \tag{2}
\]

**Une graine par premier arrondi.** Choisissons la plus petite longueur \(m\) pour laquelle \(F_{m+1}\ge b^J\), avec \(F_1=F_2=1\). Alors \(m=O_b(J)\) et chaque préfixe de \(m\) chiffres a une réduite \(p/q\) de dénominateur \(q\ge b^J\). Fixons un tel préfixe. Si \(\theta=\theta_\gamma\) lui appartient, \(|\theta-p/q|<1/q^2\). Pour des arrondis \(u_n\) et restes \(e_n=t\theta^n-u_n\) de modules \(\le\rho\), on a \(1\le u_J\le b^{J+1}+\rho\) et
\[
 |u_{J+1}-(p/q)u_J|\le(1+b)\rho+(bq+\rho)/q^2<1/2
\]
pour \(J\) assez grand. Ainsi \(u_J\) détermine \(u_{J+1}\). Les petits \(J\) peuvent être traités en énumérant les deux premiers arrondis, en augmentant la constante de (2).

Comme \(u_{n+1}/u_n\le 2b+1\), les deux identités \(u_{n+1}-\theta u_n=\theta e_n-e_{n+1}\) et
\[
 u_{n+2}-u_{n+1}^2/u_n=(u_{n+2}-\theta u_{n+1})
 -(u_{n+1}/u_n)(u_{n+1}-\theta u_n)
\]
montrent que ce dernier défaut a module \(\le2(1+b)^2\rho<1/2\). Chaque paire suivante s'obtient donc par l'arrondi du rationnel \(u_{n+1}^2/u_n\). Au dernier rang, \(u_K\ge a^K-\rho\) et
\[
 \left|\theta-\frac{u_{K+1}}{u_K}\right|\le 2(1+b)\rho a^{-K}.
\]
Dans l'énumération on peut écarter les dénominateurs nuls et ceux qui violent cette borne inférieure sur \(u_K\). Tout candidat fournit un intervalle terminal de longueur \(\le 4(1+b)\rho a^{-K}\).

**Retour aux cellules.** Prenons \(l\) maximal tel que \(9^l\le a^K\). Pour \(K\) assez grand, \(l\gg_a K\). Chaque cylindre de fraction continue de profondeur \(l\) à chiffres dans \(\{1,2\}\) a longueur \(1/[q_l(q_l+q_{l-1})]\ge 1/(2\cdot9^l)\), puisque \(q_l\le3^l\). Leurs intérieurs sont disjoints. Un intervalle terminal a longueur inférieure à cette longueur minimale et rencontre donc au plus deux intérieurs, ou au plus trois cylindres si l'on conserve tous les bords. Chaque cylindre sturmien retenu correspond à une seule cellule d'interception de mesure \(\le6/l\). Il y avait \(m+1\) préfixes et \(O_b(b^J)\) graines par préfixe. Leur réunion fournit (2) et constitue un majorant fini calculable, avec une constante effective. Pour \(K\) borné, la mesure totale \(1\) suffit.

## Borel–Cantelli et horizon propre à la base

Par (2), le choix \(K_J=\lceil b^J J^{2+\varepsilon}\rceil\) donne \(\sum_J |E_{J,K_J}|<\infty\). Ainsi, pour presque toute interception, à chaque \(J\) assez grand **et simultanément pour tout \(t\in[1,b]\)**, une excursion se produit avant \(K_J+2\). Le quantificateur existentiel sur \(t\) figurait déjà dans la définition de l'ensemble exceptionnel.

On peut aussi garder \(\theta_\gamma^J\) dans l'horizon. Notons \(D_J=1+\lfloor\log_2 J\rfloor\). Pour chacun des \(m+1\) préfixes ci-dessus, soient \(a_I,b_I\) les extrémités de son cylindre de fraction continue intersecté avec \([a,b]\). On ignore les intersections vides. On a \(b_I-a_I\le q^{-2}\le b^{-2J}\), donc \((b_I/a_I)^J\le2\) sur la queue. Prenons
\[
 K_I=\lceil a_I^J J^2D_J^2\rceil .
\]
Les graines correspondant à ce seul préfixe vérifient \(u_J\le b\,b_I^J+\rho\). La preuve de (2), avant sommation sur les préfixes, recouvre donc ses mauvaises interceptions par des cellules de mesure totale \(\le C_{a,b} b_I^J/K_I\). La réunion \(U_J\) des cellules retenues sur les \(m+1\) préfixes satisfait \(|U_J|\le C'_{a,b}/(J D_J^2)\). La série de ces bornes converge, avec un reste effectif par regroupement dyadique. Pour presque toute \(\gamma\), tout \(J\) assez grand et tout \(t\in[1,b]\), une excursion se produit donc entre \(J\) et \(\lceil\theta_\gamma^J J^2D_J^2\rceil+1\).

Pour un \(\lambda\ne0\) quelconque, prenons l'entier \(h\) tel que \(t=|\lambda|\theta_\gamma^h\in[1,\theta_\gamma)\). Appliquer le résultat normalisé au départ \(J-h\), puis ajouter \(h\) au rang de l'excursion, donne (1). En effet \(\theta_\gamma^{-h}\) est un facteur fixe et \((J-h)^2D_{J-h}^2=o(J^{2+\varepsilon})\) pour tout \(\varepsilon>0\). Le seuil sur \(J\) peut alors dépendre de \(\lambda\). La mesure de Lebesgue porte dans toute la preuve sur \(\gamma\). L'image \(\{\theta_\gamma\}\) a même dimension de Hausdorff nulle, puisqu'elle est couverte par \(l+1\) cylindres de diamètre au plus \(F_{l+1}^{-2}\).

## Dimension des phases qui permettent de longues attentes

Pour \(v>1\), considérons les interceptions \(\gamma\) pour lesquelles, à une infinité de départs \(J\), un multiplicateur \(t_J\in[1,b]\) peut garder toutes les distances \(\|t_J\theta_\gamma^n\|_{\mathbb Z}\le\rho\) jusqu'au rang \(\lceil\theta_\gamma^{vJ}\rceil+1\) inclus, à partir de \(J\). Cet ensemble a une dimension de Hausdorff au plus \(1/v\) dans l'espace des interceptions.

En effet, appliquons le même recouvrement à chaque préfixe avec \(K_I=\lceil a_I^{vJ}\rceil\). Il utilise au plus \(C b_I^J\) cellules d'interception, chacune de diamètre au plus \(C/K_I\). Pour tout \(s>1/v\), la somme des puissances \(s\)-ièmes des diamètres, sur les préfixes puis sur \(J\), est donc majorée sur la queue par
\[
 C_s\sum_J J\, a^{-(vs-1)J}<\infty,
\]
car \((b_I/a_I)^J\le2\). Les diamètres tendent uniformément vers zéro. Le recouvrement à partir de tout \(J_0\) majore la mesure de Hausdorff d'ordre \(s\) de l'ensemble limite par une queue de série qui tend vers zéro. Cette borne concerne aussi les attentes produites par des multiplicateurs qui changent avec \(J\).

## Interceptions calculables

Dans tout intervalle rationnel ouvert \(I_0\subset(0,1)\), on peut construire un ensemble de Cantor effectif d'interceptions satisfaisant (1), comportant des interceptions calculables. Voici pourquoi le contrôle des mesures est effectif. Pour chaque niveau \(J\), les préfixes et cellules s'obtiennent en ordonnant les nombres quadratiques \(\{-j\alpha\}\). Les extrémités des cylindres, les graines, le test terminal et les comparaisons entre cylindres fermés et intervalles terminaux sont rationnels. On peut donc fermer puis épaissir en ouverts les cellules retenues dans \(U_J\) avec un excès total de longueur au plus \(2^{-J}\), tout en gardant des extrémités calculables. Les faux positifs de ce recouvrement ne nuisent pas à (1).

Prenons un segment rationnel \(I\subset I_0\) de longueur positive. Choisissons \(J_0\) de sorte que la somme des majorants des ouverts pour \(J\ge J_0\) soit \(<|I|/4\). Retirons aussi de petits ouverts calculables autour des coupures \(\{-j\alpha\}\), de longueurs totales \(<|I|/4\) avec reste effectif. Le complément \(F\) de ces ouverts dans \(I\) est fermé et de mesure positive. Pour tout intervalle rationnel \(V\), la mesure de \(F\cap V\) est calculable, car la mesure des unions finies l'est et le reste est majoré effectivement.

Dans un segment où \(F\) a mesure positive, on peut chercher deux sous-segments rationnels disjoints, intérieurs, de diamètres arbitrairement petits, où cette mesure est encore positive. Ils existent par absence d'atomes et leur positivité est semi-décidable par les estimations précédentes. En répétant avec des diamètres \(\le2^{-j}\) au niveau \(j\), on obtient un arbre binaire calculable. Chaque branche converge vers un point de \(F\) par fermeture. Une branche calculable donne une interception calculable, distincte de toute coupure, donc tous ses quotients partiels et sa base \(\theta_\gamma\) sont calculables. Pour tester une interception prescrite, comme \(\gamma=0\), il resterait à démontrer qu'elle quitte les recouvrements \(U_J\) à tout rang assez grand, ou à obtenir les excursions par un autre argument.

## Certificat fini pour la phase zéro

Fixons \(d_0=1,\ \gamma=0\) et le seuil \(1/10\). Le plus petit entier \(K\) tel que
\[
 \forall J\in\{0,\ldots,32\}\quad\forall t\in[1,2]\quad
 \exists n\in[J,J+K]\cap\mathbb Z\quad \|t\theta_0^n\|_{\mathbb Z}>1/10
\]
est **18**. Sur les seuls départs \(0\le J\le24\), il vaut **14**.

Le calcul majore et minore \(\theta_0\) entre deux réduites obtenues par les parties entières exactes de \(i\alpha\). Si tous les restes du bloc sont de module au plus \(1/10\), l'arrondi \(u_{n+1}\) est à distance au plus \((1+\theta_0)/10<3/10\) de \(\theta_0u_n\). Une approximation dyadique inférieure de \(\theta_0\) d'erreur \(<2^{-p}\) fixe donc son arrondi suivant dès que \(2^{-p}u_n<1/10\), garanti par le choix de \(p\). Le programme énumère tous les premiers arrondis \(u_J\) compatibles avec \(t\in[1,2]\), puis calcule leur unique continuation possible. Une transition trop éloignée ou une intersection vide des intervalles autorisés pour \(t\theta_0^J\) élimine le premier arrondi. Le calcul à \(K=18\) a ainsi traité 98 122 697 premiers arrondis et effectué 1 774 tests d'intersection après le crible des transitions.

L'optimalité à \(K=18\) admet un témoin individuel. Pour \(J=32\) et \(t=2554124466787/2199023255552\), les dix-huit distances des rangs \(32\) à \(49\) sont toutes au plus \(99/1000\), par encadrement rationnel. Les départs qui admettent un témoin à \(K=17\) sont exactement \(29,30,32\). Sur la plage plus courte, \(J=20,\ t=261639193/134217728\) donne quatorze distances au plus \(99/1000\). Le script vérifie les bornes supérieures et produit des témoins rationnels au plus petit horizon qui échoue. Les commandes de recherche de témoins sortent avec le code 1 quand l'énoncé uniforme testé échoue.

~~~powershell
python certifier_excursions_fibonacci.py --max-j 32 --max-k 18 --intersections
python certifier_excursions_fibonacci.py --max-j 32 --max-k 17 --intersections --scan-all
python certifier_excursions_fibonacci.py --max-j 24 --max-k 14 --intersections
python certifier_excursions_fibonacci.py --max-j 24 --max-k 13 --intersections --scan-all
~~~

Il reste ouvert ici d'obtenir des excursions pour une infinité de départs tendant vers l'infini à cette interception précise. [Certificat en arithmétique entière](certifier_excursions_fibonacci.py)
