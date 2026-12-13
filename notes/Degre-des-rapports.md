# Un crible de degré pour les rapports limites des suites d'arrondi

Soit $\theta>1$. On cherche à exclure qu'il soit un nombre de Pisot ou de Salem de degré au plus $d$. Les bornes suivantes sont des déductions sur papier. Leur application à un germe utilise uniquement un nombre fini d'opérations sur des entiers et des rationnels. On teste la base elle-même, indépendamment de la récurrence linéaire éventuelle de la suite qui la définit.

## Congruences de traces et discriminant

Supposons $\theta$ de Pisot ou de Salem, et posons $D=[\mathbb Q(\theta):\mathbb Q]-1$. Notons $`\beta_1,\ldots,\beta_D`$ ses autres conjugués, tous de module au plus $1$, et $`S_\ell=\sum_i\beta_i^\ell`$. Pour chaque nombre premier $p$,

$$
\delta_p=\mathrm{dist}(\theta^p-\theta,p\mathbb Z)
\le |S_p-S_1|\le2D.
$$

En effet, les traces $`t_\ell=\theta^\ell+S_\ell`$ satisfont $`t_p\equiv t_1\bmod p`$. Cela résulte de Frobenius dans l'anneau des entiers du corps de décomposition réduit modulo $p$, puis de $p\mathcal O\cap\mathbb Z=p\mathbb Z$. C'est aussi le cas premier des [congruences de Dold](Congruences-de-Dold.md).

Pour $`0<r<1`$, posons $`E(r)=\sum_{\ell\ge1}(r^\ell/\ell)|S_\ell|^2`$. Le développement de $-\log |1-z|$ donne

$$
E(r)=-\sum_{i,j}\log|1-r\beta_i\overline{\beta_j}|.
$$

Les termes diagonaux contribuent au plus $-D\log(1-r)$. Pour $i\ne j$,

$$
|1-r\beta_i\overline{\beta_j}|^2-r|\beta_i-\beta_j|^2
=(1-r|\beta_i|^2)(1-r|\beta_j|^2)\ge0.
$$

Le discriminant du polynôme minimal unitaire est un entier non nul. On a donc $`\prod_{i<j}|\beta_i-\beta_j|^2\ge(\theta+1)^{-2D}`$ après avoir retiré les $D$ facteurs contenant $\theta$. Il en résulte

$$
E(r)\le 2D\log(\theta+1)-\frac{D(D-1)}2\log r-D\log(1-r).
$$

Soit maintenant $P\ge4$ entier, $K=P^2$, $r=1-1/K$, et $J$ l'ensemble des premiers dans $(P/4,P]$. Écrivons $W=\sum_{p\in J}1/p$. Par l'inégalité triangulaire dans l'espace de norme $`\|v\|^2=\sum_{p\in J}r^p|v_p|^2/p`$, puis par Cauchy–Schwarz,

$$
\sum_{p\in J}\frac{r^p\delta_p^2}{p}
\le\left(\sqrt{\sum_{p\in J}r^p|S_p|^2/p}+\sqrt W\thinspace|S_1|\right)^2
\le (1+W/r)E(r).
$$

Dans la dernière étape, le terme de fréquence $1$ est distinct des termes de fréquences premières. Comme $r^p\ge1-1/P$ et $-\log r\le1/(K-1)$, pour $D\le K$ on obtient le certificat

$$
\left(1-\frac1P\right)\sum_{p\in J}\frac{\delta_p^2}{p}
\le (1+W/r)\thinspace D\thinspace\left(2\log(\theta+1)+\log K+\frac12\right).
$$

Si $`D>K`$, toute minoration de $D$ plafonnée à $K$ est déjà satisfaite.

## Calculer les distances avec un germe entier

Dans $`E(a_0,a_1)`$, la récurrence d'arrondi assure $`|v_{i+1}-v_i|\le 1/(2a_{i+1})`$ pour $`v_i=a_{i+1}/a_i`$. Choisissons $R>1$ avec $`v_0-1/[2a_0(R-1)]\ge R`$. Par récurrence, tous les $v_i$ sont au moins $R$. La somme géométrique des écarts donne l'existence de $\theta=\lim v_i$ et

$$
|\theta-v_s|\le\frac1{2a_s(R-1)},\qquad
\sum_{i\ge s}|\theta/v_i-1|\le \frac{1}{2a_s(R-1)^2}=:u.
$$

Si $u<1$, tout produit fini des $\theta/v_i$ à partir de $s$ diffère de $1$ d'au plus $e^u-1\le u/(1-u)$. En prenant $s=P+8$, on dispose donc, pour chaque $p\le P$, de l'encadrement

$$
\left|a_s(\theta^p-\theta)-(a_{s+p}-a_{s+1})\right|
\le \frac{a_{s+p}}{2a_s(R-1)^2-1}+\frac{1}{2(R-1)}.
$$

Le reste centré de $`a_{s+p}-a_{s+1}`$ modulo $pa_s$ fournit une minoration rationnelle de $\delta_p$ après soustraction de cette erreur et division par $a_s$. Le programme arrondit les minorants vers le bas et les majorants vers le haut. Il majore les logarithmes par $0{,}7\lceil\log_2 x\rceil$ pour $x\ge1$, puisque $\log2<0{,}7$. Il garde deux termes courants de la récurrence et le pivot de l'encadrement. [Script Python](../src/cribler_degre.py)

## Certificats finis

| Germe | $P$ | Premier témoin | Minorant de $\delta_p$ | Degré minimal avec ce premier | Degré minimal avec plusieurs premiers |
| --- | ---: | ---: | ---: | ---: | ---: |
| $E(14,23)$ | 32 768 | 32 687 | 15 852,227 | 7 928 | 150 142 |
| $E(10,219)$ | 16 384 | 16 363 | 7 948,085 | 3 976 | 34 558 |

Pour reproduire ces calculs depuis le dossier du projet, exécuter les commandes suivantes.

~~~sh
python3 -B -X utf8 src/cribler_degre.py --p-max 32768 --germe 14 23
python3 -B -X utf8 src/cribler_degre.py --p-max 16384 --germe 10 219
~~~

À $P=4096$, le maximum des deux minorations vaut $2$ pour $E(5,17)$, de degré connu $2$, et $3$ pour $E(14231,24507)$, de degré connu $4$. Boyd a déjà exclu que le rapport de $E(14,23)$ soit de Pisot, tous degrés confondus. Pour ce germe, le certificat contraint donc le degré d'un éventuel nombre de Salem. [Boyd, 1977, §3, pp. 96–97](https://matwbn.icm.edu.pl/ksiazki/aa/aa32/aa32110.pdf#page=5)

## Quand le rapport impose la récurrence

**Déduction sur papier.** Soit $`a=E(a_0,a_1)`$ de rapport limite $\theta>1$. Si $\theta$ est de Pisot et $\theta>2$, ou si $\theta$ est de Salem et $\theta>3$, alors $a$ satisfait finalement une récurrence linéaire entière. Le degré de $\theta$ est arbitraire.

Plus généralement, soit $\theta$ algébrique de polynôme minimal primitif $P\in\mathbb Z[X]$ à coefficient dominant positif. Posons $Q=P/(X-\theta)$. Il suffit que

$$
\ell(Q):=\inf_{G\in\mathbb R[X]\ {\rm unitaire}} L(GQ)<\theta-1,\qquad L(H)=\sum_j|H_j|.
$$

**Preuve.** Écrivons $S$ pour le décalage et $`D_n=a_{n+1}-\theta a_n`$. Le lemme 1 de Boyd donne $a_n=\lambda\theta^n+O(1)$ et $\limsup |D_n|\le1/[2(\theta-1)]$. Cette dernière borne résulte aussi de l'estimation des rapports ci-dessus en prenant sur chaque queue une minoration $R$ arbitrairement proche de $\theta$. Ainsi $h=P(S)a$ est une suite d'entiers bornée, puisque $P(\theta)=0$. Prenons $G$ unitaire réel tel que $L(GQ)<\theta-1$. Alors

$$
\limsup_n |(G(S)h)_n|=\limsup_n|((GQ)(S)D)_n|\le\frac{L(GQ)}{2(\theta-1)}<\frac12.
$$

Si $`G=X^k+\sum_{j<k}g_jX^j`$, l'entier $h_{n+k}$ est donc, à tout rang assez grand, l'unique entier à distance $<1/2$ de $`-\sum_{j<k}g_jh_{n+j}`$. Comme les blocs de $k$ termes prennent un nombre fini de valeurs, deux blocs se répètent et ont toute leur suite en commun. Pour $k=0$, $h$ est finalement nulle. Dans les deux cas il existe $t\ge1$ tel que $(S^t-1)P(S)a=0$ sur une queue. Les coefficients de $G$ peuvent être réels car l'arrondi porte sur $h_{n+k}$, qui est entier. [Boyd, 1987, lemme 1](https://doi.org/10.4064/aa-48-2-191-195)

Pour $\theta$ de Pisot, $Q$ est unitaire et ses racines sont strictement intérieures au cercle unité, donc $\ell(Q)=1$. Pour $\theta$ de Salem, la racine intérieure $\theta^{-1}$ ne change pas la longueur réduite et les autres racines sont sur le cercle unité, d'où $\ell(Q)=2$. Ces deux identités sont publiées. Le critère ci-dessus les applique à la suite $h$. Boyd utilise déjà des multiples entiers et donne notamment des seuils de récurrence qui dépendent du degré. [Schinzel, 2008, proposition 1(iii) et théorème 2](https://doi.org/10.4064/aa133-1-5) · [Boyd, 1986, théorèmes 1 et 2](https://doi.org/10.4064/aa-47-1-13-27)

Par le théorème de densité de Boyd, les rapports des suites $E$ ne satisfaisant aucune récurrence sont denses dans $[(1+\sqrt5)/2,\infty)$. La proposition implique que les rapports de ces suites situés dans $(3,\infty)$ sont tous hors des classes de Pisot et de Salem. La nature algébrique ou transcendante d'un tel rapport et la limite de ses erreurs d'arrondi sont des questions distinctes. [Boyd, 1987, théorème du §3](https://doi.org/10.4064/aa-48-2-191-195)

Le critère s'applique également à certains rapports à plusieurs conjugués extérieurs. Si $P$ a pour coefficient dominant $q$ et si $U$ est le produit des facteurs $X-\beta$ pour les conjugués extérieurs autres que $\theta$, la sous-multiplicativité de $L$ et les mêmes résultats de Schinzel donnent $\ell(Q)\le q c L(U)$, où $c=2$ en présence de conjugués de module un et $c=1$ sinon. Si $qcL(U)<\theta-1$, la suite est récurrente. Le développement en fractions simples de sa série génératrice (ou le résultat de Flor cité par Boyd) impose alors que le rapport soit de Pisot ou de Salem. Par exemple un rapport $\theta>19$ entier algébrique ne peut avoir exactement deux autres conjugués extérieurs de module au plus $2$, tous les conjugués restants étant dans le disque fermé. En effet $cL(U)\le 2(1+2)^2=18$. [Boyd, 1986, introduction et remarque 3.1](https://doi.org/10.4064/aa-47-1-13-27)

## Diamètre des innovations et prédiction à rebours

**Déductions sur papier.** Posons $`e_n=a_{n+2}-a_{n+1}^2/a_n`$, puis $`\Delta=\limsup e_n-\liminf e_n`$. Ainsi $0\le\Delta\le1$. Un développement exact donne

$$
u_n=((S-\theta)^2a)_n=e_n+(a_{n+1}-\theta a_n)^2/a_n.
$$

Le dernier terme tend vers zéro d'après la borne sur $`D_n=a_{n+1}-\theta a_n`$. Les suites $u$ et $e$ ont donc le même diamètre asymptotique.

Reprenons $h=P(S)a$ et $Q=P/(X-\theta)$. Soit $G$ un polynôme réel, soit unitaire, soit de terme constant $1$. La fraction $F=GP/(X-\theta)^2=GQ/(X-\theta)$ a un développement en série de Taylor $`F=\sum_{j\ge0}f_jX^j`$ avec $`\|F\|_1=\sum_{j\ge0}|f_j|<\infty`$. On a $G(S)h=F(S)u$ puisque $(S-\theta)^{-1}=-\sum_{j\ge0}\theta^{-j-1}S^j$ sur les suites bornées, ici appliqué à $u=(S-\theta)D$ avec $D$ bornée. Le diamètre asymptotique de $F(S)u$ est au plus $`\|F\|_1\Delta`$ par l'inégalité triangulaire sur les différences de deux valeurs de la queue de $u$.

Il suffit donc de trouver $G$ tel que $`\|F\|_1\Delta<1`$. Sur une queue, les valeurs de $`(G(S)h)_n`$ appartiennent alors à un intervalle de longueur strictement inférieure à $1$. Si $G$ est unitaire, deux blocs de $k=\deg G$ termes identiques ont des successeurs qui diffèrent d'un entier de module $<1$, d'où la périodicité finale démontrée plus haut. Si $G(0)=1$, le même argument détermine le **prédécesseur** d'un bloc de $k$ termes. Pour $k\ge1$, prenons pour sommets les blocs qui apparaissent infiniment souvent et pour arêtes les transitions entre ces blocs qui apparaissent infiniment souvent. Les ensembles de blocs et de transitions étant finis, toute la queue du parcours appartient à ce graphe. Chaque sommet a au moins une arête entrante et une arête sortante, et le prédécesseur unique donne au plus une arête entrante. Il y a ainsi autant d'arêtes que de sommets, donc exactement une arête sortante en chaque sommet. La queue parcourt un cycle. Pour $k=0$, $G=1$ et la suite entière $h$ est directement constante sur une queue. Dans les deux sens, une période finale $t$ de $h$ donne la récurrence entière $(S^t-1)P(S)a=0$ sur une queue.

Avec $G=(X-\theta)G_0$ pour $G_0$ unitaire, on a $F=G_0Q$. Le résultat de Schinzel cité plus haut donne $`\inf_{G_0}\|F\|_1=1`$ si $\theta$ est de Pisot et $2$ si $\theta$ est de Salem. En particulier, un germe non récurrent de rapport de Pisot doit vérifier $\Delta=1$ même pour $1<\theta\le2$. Les deux seuils $-1/2$ et $1/2$ sont alors valeurs d'adhérence des innovations. Un germe non récurrent de rapport de Salem doit vérifier $\Delta\ge1/2$.

Dans le cas de Salem, la prédiction à rebours donne en outre

$$
a\ \text{non récurrente}\quad\Longrightarrow\quad
\Delta\ \ge\ \max\left(\frac12,\frac{\theta^2}{2(1+\theta)}\right).
$$

En effet, écrivons $P=(X-\theta)(X-\theta^{-1})U$, où $U$ est unitaire, réciproque et a toutes ses racines sur le cercle unité. On a $P(0)=1$. Pour tout $\varepsilon>0$, Schinzel fournit un multiple unitaire réel de $U$ de longueur au plus $2+\varepsilon$. Son polynôme réciproque $W$ est divisible par $U$, vérifie $W(0)=1$ et a la même longueur. Prenons

$$
F=\theta^{-2}(1-\theta X)W,\qquad G=(X-\theta)^2 F/P.
$$

Les facteurs de $P$ se simplifient, donc $G$ est polynomial, et $G(0)=1$. La norme $`\|F\|_1`$ est au plus $\theta^{-2}(1+\theta)(2+\varepsilon)$. Le critère précédent et le passage à $\varepsilon\downarrow0$ donnent la borne. En particulier **tout germe dont le rapport est un nombre de Salem supérieur à $1+\sqrt3$ est récurrent**, puisque $\Delta\le1$. Le théorème de densité de Boyd donne ainsi des rapports de germes non récurrents hors des classes de Pisot et de Salem denses dans $(1+\sqrt3,\infty)$.

**Limites du critère fondé sur la seule borne $\Delta\le1$.** Pour Salem et $G$ unitaire, $B=GQ$ est unitaire de degré $m\ge1$. L'identité $(X-\theta)F=B$ donne $`f_{m-1}-\theta f_m=1`$ et $`f_{j+1}=f_j/\theta`$ pour $j\ge m$. Par suite

$$
\Vert F\Vert_1\ge |f_{m-1}|+\frac{|1-f_{m-1}|}{\theta-1}
\ge\min\left(1,\frac1{\theta-1}\right).
$$

Pour $G(0)=1$, on a de plus $`\|F\|_1\ge2/\theta`$. Pour le voir, prenons la troncature $T_M$ à l'ordre $M$ de la série de Taylor de $(X-\theta)^{-2}$. Les polynômes $`F_M=GPT_M`$ convergent vers $F$ en norme $\ell^1$ et vérifient $F_M(0)=1/\theta^2$. Chacun possède la racine intérieure $\theta^{-1}$ et une racine sur le cercle unité. Son polynôme réciproque a donc $\theta$ parmi ses racines et $1/\theta^2$ pour coefficient dominant. Par invariance de la mesure de Mahler par réciprocité, $M(F_M)\ge1/\theta$. Le théorème 2.1 de Dobrowolski donne $`L(F_M)\ge2M(F_M)`$, d'où la borne après passage à la limite. Pour $1<\theta\le2$, les deux normalisations empêchent ainsi de déduire $`\|F\|_1<1`$ de la seule donnée des racines. Le seuil de Salem supérieur à $1+\sqrt3$ et cette obstruction concernent les suites d'arrondi. Pour un rapport tel que celui de $E(14,23)$, le cas Salem de grand degré et la question des orbites à erreurs tendant vers zéro restent à distinguer. [Dobrowolski, 2012, théorème 2.1](https://doi.org/10.4064/aa155-4-8)

### Un seuil de $8/3$ par les angles des conjugués

Le critère à rebours admet aussi le seuil uniforme $\theta\ge8/3$, par une déduction sur papier qui utilise les angles des conjugués. Voici le détail. Mettons $\alpha=1/\theta$ et prenons un conjugué unitaire $\beta_i$ par paire complexe. Pour tout $A\in\mathbb R[X]$ vérifiant $A(0)=1$, $A(\alpha)=0$, posons $`H=\max_i|A(\beta_i)|`$. Pour tout $\varepsilon>0$, il existe $F_0$ divisible par $(X-\alpha)U$ avec $F_0(0)=1$ et $L(F_0)\le L(A)+H+\varepsilon$. En effet, les vecteurs $`(\beta_i^n)_i`$ sont denses dans le tore sur toute queue. Leur enveloppe convexe fermée est le polydisque fermé. Si $H>0$, une combinaison convexe de ces vecteurs approche $`(-A(\beta_i)/H)_i`$ à précision arbitraire. Elle donne, après multiplication par $H$, un polynôme de coefficients positifs, de longueur $H$, supporté aux grands indices, donc arbitrairement petit en $\alpha$. Ajouté à $A$, ce polynôme donne les valeurs voulues à une erreur arbitrairement petite près. Une interpolation aux points distincts $`0,\alpha,\beta_i,\bar\beta_i`$ corrige exactement ces erreurs à un coût en longueur tendant vers zéro. Les valeurs conjuguées assurent que la correction est réelle. Si $H=0$, prendre $F_0=A$. [Indépendance des rotations de Salem](Temoins-de-Salem.md)

Prenons $F=F_0/\theta^2$ et $G=(X-\theta)^2F/P$ comme dans le critère à rebours. Il suffit donc de $L(A)+H<\theta^2$. Choisissons $A=1-cX-X^2/2$ avec $c=\theta-1/(2\theta)$. Pour $v=\cos u$, on a $|A(e^{iu})|^2=9/4+c^2-cv-2v^2\le (9/4)(1+c^2/2)$. Il suffit donc de $`\theta^2>D(\theta)=3/2+c+(3/2)\sqrt{1+c^2/2}`$. À $\theta=8/3$, on a $c=119/48<5/2$ et $D<4+(3/2)(49/24)<64/9$. Pour $\theta\ge8/3$, on a $D'(\theta)\le(1+1/(2\theta^2))(1+3\sqrt2/4)<3<2\theta$. Cela établit le seuil annoncé. Combiné à la densité publiée par Boyd, il étend à $(8/3,\infty)$ l'intervalle de densité des rapports de germes non récurrents hors des classes de Pisot et de Salem.

## Exclusion de Salem pour le rapport de $E(10,219)$

**Déduction sur papier.** Ici $a_2=4796$. Le critère initial sur les rapports s'applique avec $R=21$ et donne $\theta\ge21$. Si $\theta$ était de Salem, la proposition donnerait une récurrence sur une queue. Ce serait une $T$-récurrence au sens de Boyd puisque son rapport dominant serait de Salem. Pour $\theta>2$, Boyd en établit la pureté, c'est-à-dire que la récurrence minimale est valable dès le premier bloc. Son inégalité nécessaire pour une $T$-récurrence pure donne alors

$$
\frac{33}{73}
=\left\Vert\frac{10(10+4796)}{219}\right\Vert_{\mathbb Z}
\le\frac{1+\theta}{2\theta^2}+\frac1{219}
\le\frac{22}{882}+\frac1{219}<\frac{3}{100},
$$

ce qui est impossible. Ainsi ce rapport n'est de Salem à **aucun degré**. S'il est de Pisot, le calcul fini ci-dessus donne $[\mathbb Q(\theta):\mathbb Q]\ge34558$. La convergence vers zéro de $\lambda\theta^n-a_n$ pour le multiplicateur canonique de ce germe reste ouverte dans ce travail. [Boyd, 1986, remarque 3.3](https://doi.org/10.4064/aa-47-1-13-27) · [Boyd, 1987, §2 et lemme 9](https://doi.org/10.4064/aa-48-2-191-195)
