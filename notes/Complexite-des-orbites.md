# Une obstruction par le coût des approximations rationnelles

**Déduction sur papier.** Soit $\mathcal C_3$ l'ensemble des réels $t$ pour lesquels une machine de Turing déterministe multibande, recevant $m$ en unaire, produit un dyadique $u/2^m$ à distance $\le 2^{-m}$ de $t$ en $O(m^3)$ opérations binaires. L'algorithme et la constante du $O$ peuvent dépendre de $t$. Posons, pour $\theta>1$,

$$
L_\theta=\min_{h\in\mathbb Z,\ h\ge2}
 \left(1+\frac{h\theta+\theta^h}{h-1}\right).
$$

Pour toute base $\theta>1$ extérieure à $\mathcal C_3$, tout $\lambda\ne0$ et toute phase $s\in\mathbb R$, on a

$$
\boxed{\displaystyle
\limsup_{n\to\infty}\Vert\lambda\theta^n-s\Vert_{\mathbb Z}\ \ge\ \frac{1}{2L_\theta}.}
\tag{1}
$$

La constante est uniforme en $\lambda$ et $s$. La même borne vaut si c'est $\lambda$ qui est extérieur à $\mathcal C_3$, pour toute base $\theta>1$. À $s=0$, elle exclut la convergence vers les entiers et donne $`\limsup_n|\sin(\pi\lambda(\pm\theta)^n)|\ge\sin(\pi/(2L_\theta))`$. La récurrence d'arrondi au pas ordinaire et l'existence de son rapport limite sont des résultats classiques. L'argument ci-dessous emploie aussi des prédictions à plusieurs pas pour tenir compte d'un décalage arbitraire de la phase. [Boyd, *Which rationals are ratios of Pisot sequences?*, §1](https://doi.org/10.4153/CMB-1985-041-6)

## Prévoir le prochain entier à partir du bloc connu

Supposons le membre de gauche de (1) strictement inférieur à $1/(2L_\theta)$. La symétrie $`\|-t\|_{\mathbb Z}=\|t\|_{\mathbb Z}`$ autorise $\lambda>0$, en remplaçant aussi $s$ par $-s$ si nécessaire. Fixons un entier $h$ réalisant le minimum, qui existe puisque $\theta^h/(h-1)\to\infty$. Il y a des entiers $a_n$ et un nombre $\eta<1/(2L_\theta)$ tels que $`\lambda\theta^n=a_n+r_n`$ avec $|r_n-s|\le\eta$ sur une queue. Les $a_n$ y sont positifs et

$$
v_n=\frac{a_{n+1}}{a_n}=\theta+O(\theta^{-n}).
$$

Définissons pour $v>0$ le polynôme

$$
P_v(X)=X^h-\frac{hv}{h-1}X^{h-1}+\frac{v^h}{h-1}.
$$

Comme $`P_v(v)=P_v'(v)=0`$, Taylor sur un voisinage compact de $\theta$ donne $`\lambda\theta^nP_{v_n}(\theta)=O(\theta^{-n})`$. Pour le décalage $S$ des suites et en gardant $v_n$ fixé dans chaque évaluation,

$$
(P_{v_n}(S)a)_n=-sP_\theta(1)+E_n,\qquad
\limsup_n |E_n|\le\eta L_\theta<1/2.
$$

En effet la contribution de $r-s$ est majorée par $\eta$ fois la somme des modules des coefficients de $`P_{v_n}`$, laquelle tend vers $L_\theta$. Choisissons un rationnel $c$ tel que le défaut $`(P_{v_n}(S)a)_n`$ soit strictement compris entre $c-1$ et $c$ à tout rang assez grand. On peut donc poursuivre les $h$ premiers entiers d'une queue par la règle entièrement rationnelle

$$
a_{n+h}=\left\lfloor
\frac{h v_n a_{n+h-1}- v_n^h a_n}{h-1}+c
\right\rfloor,\qquad v_n=a_{n+1}/a_n.
$$

La graine, $h$ et $c$ sont des constantes finies de l'algorithme. À l'étape $n$, les entiers ont $O(n+1)$ bits et les numérateurs et dénominateurs intermédiaires aussi, puisque $h$ est fixé. La multiplication et la division scolaires coûtent $O((n+1)^2)$ opérations binaires. Des entiers constants $A,B$ assurent $|v_{Am+B}-\theta|<2^{-m-2}$ pour tout $m$, d'après l'estimation géométrique. Le calcul des $O(m)$ premiers termes de la queue puis l'arrondi du rapport sur la grille dyadique coûtent $O(m^3)$. Ceci donne $\theta\in\mathcal C_3$, prouvant (1).

Le multiplicateur est aussi dans $\mathcal C_3$. En gardant leur indexation initiale, les mêmes entiers vérifient $`a_n^2/a_{2n}=\lambda+O(\theta^{-n})`$ par $a_j=\lambda\theta^j+O(1)$. Les rangs $n,2n$ sont tous deux sur la queue pour $n$ grand et l'indice initial est une constante de la machine. Le calcul conserve le coût cubique. En cas de multiplicateur négatif on rétablit le signe.

Le choix $h=2$ donne $L_\theta\le(1+\theta)^2$. Le choix $h=3$ améliore strictement cette borne lorsque $1<\theta<1+\sqrt2$. Plus généralement, $L_\theta>2$ et $L_\theta\to2$ quand $\theta\downarrow1$. Pour la dernière limite, fixer d'abord $h$, faire tendre $\theta$ vers $1$, puis $h$ vers l'infini.

**Optimalité dans la famille des filtres linéaires.** Parmi les polynômes unitaires réels de degré quelconque ayant $\theta$ comme racine au moins double, le minimum de la somme des modules des coefficients est exactement $L_\theta$. À degré $d$ fixé, avec $q_j$ le coefficient de $X^{d-j}$, les deux équations sont $`\sum_{j\ge1}q_j\theta^{-j}=-1`$ et $`\sum_{j\ge1}j q_j\theta^{-j}=0`$. Écrivons $`q_j=q_j^+-q_j^-`$ avec $q_j^\pm\ge0$ et minimisons $`\sum(q_j^++q_j^-)`$. Un optimum existe par compacité des ensembles de coût borné. Parmi les optima, choisissons-en un de support minimal. Si plus de deux variables sont positives, leurs colonnes dans les deux équations sont linéairement dépendantes. Une petite perturbation dans les deux sens le long d'une dépendance conserve la positivité. Son coût doit être constant par optimalité. On la prolonge dans un sens jusqu'à annuler une variable, en contradiction avec le support minimal. Une seule variable ne satisfait pas les équations. Les deux retards restants sont donc $`1\le i<j`$ et le coût total avec le terme dominant vaut $1+(j\theta^i+i\theta^j)/(j-i)$. À $j$ fixé il est minimal pour $i=1$, donnant la formule annoncée. L'optimalité démontrée concerne la norme des filtres.

## Classification sur un corps prescrit

$\mathcal C_3$ est un sous-corps réel clos de $\mathbb R$. Pour les opérations de corps, il suffit d'approcher chaque opérande à $m+O(1)$ bits et d'effectuer l'opération rationnelle, avec une marge fixe pour le dernier arrondi. Pour l'inversion d'un réel non nul, on fixe une borne inférieure positive de son module. Pour la clôture algébrique relative, soit $\alpha$ une racine réelle d'un polynôme irréductible $P\in\mathcal C_3[X]$. Elle est simple en caractéristique nulle. Fixons un segment rationnel contenant $\alpha$ dans son intérieur, sur lequel $|P'|$ est minoré par une constante positive, et où les valeurs aux deux bouts sont de signes opposés. Approchons une seule fois les coefficients de $P$ à $m+C$ bits, avec $C$ fixe assez grand. La perturbation polynomiale possède une unique racine dans le segment pour $m$ assez grand, par les bornes uniformes sur le polynôme et sa dérivée. La racine perturbée est à distance $<2^{-m-3}$ de $\alpha$ par le théorème des accroissements finis. Isolons-la par $m+O(1)$ bissections rationnelles en utilisant les signes exacts, en arrêtant si un milieu est une racine. À degré fixé chaque test sur des entiers de $O(m)$ bits coûte $O(m^2)$. On obtient l'approximation dyadique dans le budget annoncé. Toutes les racines réelles de polynômes à coefficients dans $\mathcal C_3$ appartiennent donc à ce corps, ce qui donne la clôture réelle. En particulier, les nombres algébriques réels appartiennent à $\mathcal C_3$.

Prenons **n'importe quel** $T\notin\mathcal C_3$ et désignons par $K_T$ la clôture algébrique de $\mathbb Q(T)$ dans $\mathbb R$. Tout $\beta\in K_T$ transcendant sur $\mathbb Q$ est aussi extérieur à $\mathcal C_3$. En effet une relation polynomiale non triviale en $T,\beta$, considérée comme polynôme en $T$, reste non nulle après spécialisation en $\beta$ par transcendance. Elle rend $T$ algébrique sur $\mathbb Q(\beta)$. Si $\beta$ appartenait à $\mathcal C_3$, sa clôture réelle forcerait $T\in\mathcal C_3$. La borne (1) s'applique par conséquent à toutes les bases transcendantes $\beta>1$ dans $K_T$ et à tous les multiplicateurs. Pour les bases algébriques, la classification de Pisot donne le domaine ordinaire et absolu. On en conclut $`D\cap(K_T\times\mathbb R)=D_{\rm abs}\cap(K_T\times\mathbb R)`$. [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

## Taille de l'ensemble des points limites

Soit $K\subset\mathbb R/\mathbb Z$ l'ensemble des points limites de $\lambda\theta^n$ modulo $1$. Supposons toujours que $\theta$ ou $\lambda$ soit extérieur à $\mathcal C_3$. Désignons par $N(K,\varepsilon)$ le nombre minimal d'arcs fermés de rayon $\varepsilon$ qui recouvrent $K$. Pour $c=1/(2L_\theta)$ et tout entier $Q>1/c$,

$$
N(K,\varepsilon)\ \ge\ 1+\frac{\log((c-1/Q)/\varepsilon)}{\log Q}.
$$

En effet, à partir de $k$ centres $`t_1,\ldots,t_k`$, le principe des tiroirs pour les multiples des $k-1$ différences $`t_i-t_1`$ fournit $1\le q\le Q^{k-1}$ avec $`\|q(t_i-t_1)\|_{\mathbb Z}\le1/Q`$ pour tout $i$. Le cas $k=1$ permet $q=1$. Par conséquent, $qK$ est dans l'arc de centre $qt_1$ et de rayon $1/Q+Q^{k-1}\varepsilon$. Le cercle étant compact, $qK$ est exactement l'ensemble des points limites de $q\lambda\theta^n$. La formule (1) avec $q\lambda$ impose $c\le1/Q+Q^{k-1}\varepsilon$. En particulier $K$ est infini. La même conclusion quantitative vaut sur chaque progression $n=hm+j$, $h\ge1$, avec la constante de la base $\theta^h$. Si $\theta$ est hors de $\mathcal C_3$, il en est de même de $\theta^h$ par clôture réelle. Lorsque $\theta$ appartient au corps et que $\lambda$ lui est extérieur, $\lambda\theta^j$ lui est encore extérieur.

## Deux générateurs explicites calculables en temps polynomial

Fixons une énumération effective des machines déterministes multibandes par leurs descriptions binaires, où la description de $M_i$ a longueur $O(\log(i+2))$. Une description invalide représente une machine renvoyant zéro. Définissons un bit $b_n$ pour $n\ge1$. Si $n$ n'est pas de la forme $j!$ avec $j\ge3$, posons $b_n=0$. Sinon posons $i=1+\nu_2(j)$ et simulons $M_i$ sur l'entrée unaire $1^n$ pendant $n^4$ pas de la machine simulée. Si elle s'arrête à temps avec un bit, posons $b_n$ égal au bit opposé, et $b_n=0$ dans les autres cas.

La suite $b_n$ est calculable en temps polynomial en $n$. Une simulation élémentaire suffit, en stockant explicitement les rubans utilisés et en les balayant au besoin. Le nombre de rubans et la longueur du programme sont $O(\log(n+2))$, chacun utilise au plus $O(n^4+n)$ cellules, et l'on effectue au plus $n^4$ pas. En revanche aucune machine en temps $O(n^3)$ ne calcule tous les $b_n$. Si une telle machine est $M_i$, il existe une infinité de $j$ tels que $1+\nu_2(j)=i$. Pour $n=j!$ assez grand sa borne de temps est $`<n^4`$, et la définition donne le bit opposé.

* **Quotients partiels bornés.** Prenons $`T=[2;1+b_1,1+b_2,\ldots]`$. Les dénominateurs des réduites sont compris entre ceux de la suite de Fibonacci et $3^n$ au rang $n$. Ainsi $O(m)$ quotients partiels suffisent à calculer $T$ à $m$ bits en temps polynomial. Réciproquement, $b_n$ se récupère en temps $O(n^3)$ à partir d'une approximation de $T$ à $8n+10$ bits. En effet, pour les deux réduites consécutives $p/q,p'/q'$ à l'issue des $n$ premiers quotients après $2$, la queue complète $t$ appartient à $[4/3,3]$ et $T=(pt+p')/(qt+q')$. Les deux bords du cylindre sont $p/q$ et $(p+p')/(q+q')$. Leurs distances à $T$ sont au moins $1/(24q^2)$ par $|pq'-p'q|=1$ et $q'\le q$. L'approximation est dans l'intérieur du bon cylindre. L'algorithme d'Euclide lit ses $n$ premiers quotients en au plus $O(n^3)$ opérations scolaires. Une approximation cubique de $T$ rendrait donc la suite $b$ cubique. Ce $T$ est ainsi transcendant, mal approximable par les rationnels et soumis à (1).
* **Nombre de Liouville.** Prenons $`U=2+\sum_{j\ge3}(1+b_{j!})4^{-j!}`$. La troncature au rang $j!$ a pour dénominateur au plus $4^{j!}$ et son erreur strictement positive est $O(4^{-(j+1)!})$. La valeur est irrationnelle, car les lacunes non nulles de son développement en base $4$ sont arbitrairement longues et il a une infinité de chiffres non nuls. Ces troncatures en font un nombre de Liouville. Le calcul à $m$ bits ne requiert que des $b_n$ avec $n=O(m)$ et prend un temps polynomial. Si $n=j!$, l'entier le plus proche de $4^n U$ a pour résidu modulo $4$ le chiffre $1+b_n$, la queue après multiplication étant $<1/4$. Une approximation de $U$ à $2n+5$ bits suffit donc à retrouver $b_n$ de façon robuste. Hors des factorielles, on le connaît déjà. Ici encore $U\notin\mathcal C_3$ et (1) s'applique.

Ce sont des constructions et des bornes démontrées sur papier. Elles ne nécessitent ni d'exécuter les simulations pour former les bases ni de décider si un germe donné possède un rapport transcendant. L'hypothèse de complexité dans (1) laisse ouverte l'existence d'une orbite transcendante avec base calculable en temps cubique.
