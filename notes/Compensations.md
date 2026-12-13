# Compensations dans la série signée

On suppose $\theta=|x|>1$ et $y\ne0$. Par imparité on peut prendre $\lambda=y/\pi>0$. Posons $\chi=\mathrm{sgn}x$, $s_n=\sin(yx^n)$ et $`\lambda\theta^n=a_n+r_n`$, où $a_n$ est un entier le plus proche. Dès que $s_n\to0$, on a $r_n\to0$.

## Une seule répétition exacte à base transcendante

Pour $x$ transcendant, il existe au plus une paire d'indices $`i<j`$ telle que $`|s_i|=|s_j|`$, même si l'on autorise tous les écarts $j-i$. En effet, $\sin^2 u=\sin^2 v$ donne $u-v\in\pi\mathbb Z$ ou $u+v\in\pi\mathbb Z$. Une répétition fournit donc un binôme $P=X^j\pm X^i$ tel que $\lambda P(x)$ soit un entier non nul. Pour deux paires distinctes, ces binômes ont des supports distincts. Si $\lambda P(x)=k$ et $\lambda Q(x)=l$, le polynôme $lP-kQ$ annule $x$ et est non nul, ce qui est impossible. De même, un indice avec $s_n=0$ fournit un monôme et exclut alors toute telle paire.

L'unicité de la paire, y compris la traduction trigonométrique et le passage aux supports des polynômes, est vérifiée par `Pisot.unique_abs_sin_collision`. La remarque sur un indice de sinus nul est sur papier. [Fichier Lean](../src/Pisot.lean#L451)

## Compensation par paires et parité

Soient $d,h\ge1$, $i\ge0$ fixés, $m=dk+i$ et $I_j=[2^j,2^{j+1})\cap\mathbb N$. Posons

$$
p_k=s_m+s_{m+h},\quad
c_k=\chi^h(-1)^{a_m+a_{m+h}},\quad
u_k=r_m,\quad v_k=r_{m+h}.
$$

**Proposition.** Si $\theta$ est transcendant, $s_n\to0$ et $`\sum_{k\in I_j}p_k^2\to0`$, alors, pour chacun des deux signes $\sigma$,

$$
\limsup_j \sum_{\substack{k\in I_j\\
c_k=\sigma}}
\min(|u_k|,|v_k|)^2\ \ge\ \frac{1}{12\theta^{4d}}.
$$

**Preuve.** La formule pour la somme de deux sinus donne

$$
|p_k|=2|\sin(\pi(u_k+c_kv_k)/2)\cos(\pi(u_k-c_kv_k)/2)|
=(\pi+o(1))|u_k+c_kv_k|.
$$

L'estimation multiplicative reste valable lorsque la somme s'annule, en prolongeant le sinus cardinal par continuité. Pour $\delta=\pm1$, la suite $`d_k^\delta=u_k+\delta v_k`$ est le reste de la progression de base $\theta^d$ et de multiplicateur $\lambda\theta^i(1+\delta\theta^h)\ne0$ après soustraction de l'entier $`a_m+\delta a_{m+h}`$. Elle tend vers zéro et $\theta^d$ est transcendant. La borne de Hankel donne donc $`\limsup_j\sum_{I_j}|d_k^\delta|^2\ge1/(3\theta^{4d})`$. Or

$$
|d_k^\delta|\le |d_k^{c_k}|+
2\thinspace\boldsymbol 1_{\lbrace c_k\ne\delta\rbrace}\min(|u_k|,|v_k|).
$$

Pour $c_k\ne\delta$, on obtient cette inégalité en comparant $d_k^\delta$ à $`d_k^{c_k}`$ puis à $`-d_k^{c_k}`$. L'inégalité triangulaire dans $\ell^2(I_j)$ et la disparition de l'énergie de $`d_k^{c_k}`$ donnent le résultat avec $\sigma=-\delta$. [Preuve de la borne de Hankel](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)

**Cas de Leibniz.** Supposons les $s_n$ de signes alternés à partir d'un certain rang et $|s_n|$ décroissant vers zéro. Alors $`\sum_n|s_n+s_{n+1}|<\infty`$ par télescopage des modules. La proposition s'applique pour $h=1$ sur chaque progression $n=dk+i$. Si sur l'une d'elles la parité de $`a_n+a_{n+1}`$ est finalement constante, ou change de cette valeur sur un nombre borné d'indices par bloc $I_j$ de la variable $k$, la minoration est impossible. Ainsi $\theta$ est algébrique et la série converge absolument par le théorème de Pisot. Ceci inclut le cas où $a_n\bmod 2$ est finalement périodique. [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

La convergence ordinaire laisse ouverte l'énergie des sommes par paires. Par exemple la suite abstraite $s_{2k}=0$, $s_{2k+1}=(-1)^k/\sqrt{k+1}$ définit une série convergente, tandis que l'énergie dyadique de $`s_{2k}+s_{2k+1}`$ tend vers $\log 2$. La contrainte à exploiter pour aller plus loin est la relation commune $`a_n+r_n=\lambda\theta^n`$.

### Oscillations qu'imposerait la convergence ordinaire

Soit $s_n=\sin(yx^n)$ à une abscisse de module $\theta>1$ transcendant et pour $y\ne0$. Si la série converge, alors

$$
\frac{1}{\log\log N}\sum_{n<N}|s_{n+1}-s_n|\ \longrightarrow+\infty.
$$

En effet, posons $`U_n=\sum_{j\ge n}s_j`$ et $`\delta_A=\sup_{j\ge A}|U_j|\to0`$. Pour $`N>A`$, la sommation par parties donne

$$
\sum_{A\le n<N}s_n^2=U_A s_A-U_N s_N+
\sum_{A\le n<N}U_{n+1}(s_{n+1}-s_n).
$$

Après division par $\log\log N$, le membre de gauche a une limite inférieure au moins $\pi^2/(\theta^4\log25)$ pour chaque $A$ fixé. Le membre de droite est majoré en module par $`\delta_A(2+\sum_{n<N}|s_{n+1}-s_n|)`$ avant division. Faire ensuite tendre $A$ vers l'infini donne le résultat. L'identité finie, avec rang initial zéro, est vérifiée dans Lean par `Pisot.sum_sq_eq_tail_boundary`. Le passage à l'infini et l'application arithmétique sont sur papier. [Minoration de l'énergie](Energie-double-logarithme.md#spectre-lorsque-lénergie-est-de-lordre-du-double-logarithme)

Ainsi, une série de cette famille dont les sommes partielles convergent et dont la variation vérifie $`\liminf_N(\log\log N)^{-1}\sum_{n<N}|s_{n+1}-s_n|<\infty`$ converge absolument. Pour $|x|>1$ algébrique cela utilise le théorème publié de Pisot. [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

## Ce qu'impliquerait une orbite transcendante à erreurs dans $\ell^3$

Le changement d'ordonnée $2\pi\lambda(x-1)$ sous l'hypothèse plus faible $`\sum|r_{n+1}-r_n|^3<\infty`$ pour l'orbite signée est vérifié par `Pisot.converges_at_shifted_ordinate_of_summable_cube`. La classification ci-dessous pour tous les polynômes $P$ est sur papier. [Fichier Lean](../src/Pisot.lean#L733)

Supposons $`\sum_n|r_n|^3<\infty`$. Pour $P\in\mathbb Z[X]$, prenons l'ordonnée $y_P=2\pi\lambda P(\theta)$. Si $S$ est le décalage, $`d_n=(P(S)r)_n`$ appartient à $\ell^3$ et $\lambda P(\theta)\theta^n-d_n$ est entier. Ainsi $`\sin(y_P x^n)=\chi^n\sin(2\pi d_n)`$ et le remplacement du sinus par $2\pi d_n$ laisse un reste absolument sommable. Pour chaque $j$ fixé, une translation d'indices donne

$$
\sum_{n<N}\chi^n r_{n+j}=\chi^j\sum_{n<N}\chi^n r_n+C_j+o(1).
$$

Il en résulte que $(x,y_P)\in D$ exactement lorsque $P(\chi)=0$ ou que $`\sum_n\chi^n r_n`$ converge. Pour décider de cette seconde condition, on peut utiliser l'identité

$$
\sum_{n<N}\chi^n r_n\ \equiv\thinspace
\lambda\frac{(\chi\theta)^N-1}{\chi\theta-1}\pmod{1}.
$$

En effet, une suite réelle dont les accroissements tendent vers zéro converge dès que sa projection sur le cercle converge : dans un arc de longueur inférieure à $1/4$ autour de la limite, les relèvements finissent par rester dans la même composante, puisque les accroissements sont finalement inférieurs à $1/2$.

Si $\theta$ était transcendant, l'ensemble des ordonnées de la forme $2\pi\lambda P(\theta)$ donnant convergence serait donc soit tout $2\pi\lambda\mathbb Z[\theta]$, soit exactement $2\pi\lambda(\theta-\chi)\mathbb Z[\theta]$. Dans les deux cas ses points non nuls seraient tous conditionnels et denses dans $\mathbb R$, car $\mathbb Z+\theta\mathbb Z$ est dense. **Prouver $D=D_{\rm abs}$ entraînerait donc aussi que toute base réelle $\theta>1$ admettant un multiplicateur non nul à erreurs dans $\ell^3$ est de Pisot.** Le critère imprimé chez Pisot et rappelé par Boyd a pour exposant $2$. Les références vérifiées ne tranchent pas l'implication avec le seul exposant $3$ pour une base arbitraire. [Boyd, 1979, p. 35](https://www.numdam.org/item/AST_1979__61__35_0.pdf#page=2)

## Limite de la construction par changements d'ordonnée

**Proposition sur papier.** Il existe une même suite réelle $r_n=O((n+1)^{-1/3})$ vérifiant les deux propriétés suivantes pour tout $q\ge1$, tout entier $a\ge0$, tout $`\chi\in\{-1,1\}`$ et tout polynôme réel non nul $P$. Si $`d_n=(P(S)r)_{qn+a}`$, alors

$$
\sum_n\chi^n d_n\ \text{converge},\qquad
\sum_n\chi^n\sin(2\pi d_n)\ \text{diverge}.
$$

En particulier $r\in\ell^p$ pour tout $p>3$. Même si l'on choisit le polynôme, le signe et la progression **après** avoir observé la suite, la seule sommabilité pour ces exposants ne remplace pas l'hypothèse cubique de la section précédente.

**1. Choix des blocs.** Énumérons, avec répétitions infinies, tous les profils périodiques rationnels $u_j$ de période paire $m_j$ et de module au plus $1$. Au stade $j\ge1$, prenons $`H_j=2m_j\,j!\,j`$ et une longueur $L_j$ multiple de $3H_j$, supérieure à la longueur totale des stades précédents et telle que $`H_j L_j^{-1/3}\le 1/j`$. Sur chacun des $L_j$ indices successifs $l$ du stade, posons $`r_l=L_j^{-1/3}u_j(l)w_l`$. Le poids $w_l$ répète le cycle formé de $H_j$ valeurs $1$, puis $H_j$ valeurs $1$, puis $H_j$ valeurs $-2$. Le profil $u_j$ est lu à l'indice global $l$. Comme $l+1\le2L_j$ sur ce stade, on a la décroissance annoncée.

**2. Sommes linéaires.** Fixons $q,a,\chi$. Dès que $j\ge q$, le décalage de $H_j$ indices conserve la classe modulo $q$, le signe $\chi^n$ sur cette classe et la valeur du profil. L'identité $1+1-2=0$ donne donc une somme linéaire nulle sur tout cycle complet. Les morceaux de cycles aux extrémités d'une somme ont une contribution $`O(H_jL_j^{-1/3})=o(1)`$ aux stades tardifs. Le critère de Cauchy vaut pour $\sum\chi^n r_{qn+a}$, et une combinaison finie de ces séries le donne pour $P(S)r$.

**3. Un profil qui détecte chaque polynôme.** Fixons également $P\ne0$. On peut choisir trois racines de l'unité $`z_1,z_2,z_3`$, hors des zéros de $P$, avec $`(z_1z_2z_3)^q=\chi`$. En effet on fixe une racine $q$-ième de $\chi$, puis on choisit successivement $`z_1,z_2`$ en évitant un ensemble fini de valeurs interdites ; le produit fixe $z_3$. Sur les profils d'une période paire commune à ces caractères, considérons la forme cubique réelle

$$
C(u)=\mathrm{moy}_n\thinspace\chi^n\big((P(S)u)_{qn+a}\big)^3,
$$

où la moyenne porte sur une période entière en $n$. Sa forme trilinéaire symétrique, étendue aux profils complexes et évaluée sur les trois caractères $l\mapsto z_i^l$, vaut $`(z_1z_2z_3)^a\prod_i P(z_i)\ne0`$. Par polarisation, le polynôme réel $C$ est non nul. Par densité et homogénéité, un profil rationnel $u$ de module au plus $1$ satisfait $C(u)\ne0$. Il revient donc à une infinité de stades. Cet argument s'applique à tout $P$ réel, bien que l'énumération porte uniquement sur les profils rationnels.

**4. Sommes cubiques et sinus.** Sur chacun de ces stades, sommons $\chi^n d_n^3$ pour $qn+a$ dans le bloc, en omettant ses $\deg P$ derniers indices afin que tous les arguments appartiennent au stade. Sauf à distance $\deg P$ d'un changement de poids, le cube est $`L_j^{-1}w_{qn+a}^3((P(S)u)_{qn+a})^3`$. Chaque plage de longueur $H_j$ contient un nombre entier de périodes échantillonnées pour $j\ge q$. Puisque $(1^3+1^3+(-2)^3)/3=-2$, la somme sur le bloc vaut $`-2C(u)/q+O_{P,q}(1/H_j)`$. Le nombre d'indices affectés par les extrémités et les changements de poids est $`O_P(L_j/H_j+1)`$ et chaque cube est $`O_P(L_j^{-1})`$. Les sommes cubiques sur ces blocs tardifs ne tendent donc pas vers zéro. Enfin $d\in\ell^5$ donne un reste absolument sommable dans $\sin(2\pi d)=2\pi d-(2\pi d)^3/6+O(|d|^5)$. La partie linéaire converge, ce qui prouve la divergence annoncée.

On peut perturber chaque $r_n$ de moins de $2^{-n-2}$ pour rendre les $r_n$ algébriquement indépendants sur $\mathbb Q$ : à chaque étape, le corps engendré par les valeurs précédentes et sa clôture algébrique dans $\mathbb R$ sont dénombrables. Cette perturbation en $\ell^1$ conserve toutes les conclusions, le sinus étant lipschitzien. Elle élimine les répétitions exactes de $|\sin(2\pi r_n)|$. Elle interdit aussi explicitement que ces $r_n$ soient les restes d'une progression géométrique, car $`(a_0+r_0)(a_2+r_2)=(a_1+r_1)^2`$ donnerait une relation polynomiale non triviale. L'obstruction établie ici porte donc sur la méthode analytique ; la contrainte d'intégralité des approximants reste à exploiter.

## Séparation des décalages d'une orbite homocline

**Borne pour les orbites géométriques (sur papier).** Pour $\theta>1$, $\lambda\ne0$, prenons des restes centrés $u_n\equiv\lambda\theta^n\bmod1$ sur tous les indices $n\in\mathbb Z$. Si $u_n\to0$ à droite, ils tendent vers zéro dans les deux directions, puisque $\lambda\theta^n\to0$ à gauche. Pour un polynôme de Laurent $`P(X)=\sum_j p_jX^j`$ à coefficients entiers, écrivons $`(P*u)_n=\sum_jp_j u_{n-j}`$. Alors

$$
P(\theta^{-1})\ne0\quad\Longrightarrow\quad
\sup_{n\in\mathbb Z}\Vert(P\ast u)_n\Vert_{\mathbb Z}\ \ge\ \frac1{1+\theta}.
$$

En effet, $`(P*u)_n\equiv\lambda P(\theta^{-1})\theta^n\bmod1`$. Pour $c=1/(1+\theta)$, choisissons le premier entier $n$ tel que $|\lambda P(\theta^{-1})|\theta^n\ge c$. Cette quantité est dans $[c,\theta c)=[c,1-c)$, donc à distance au moins $c$ de tout entier. Lorsque $\theta$ est transcendant, les combinaisons entières des décalages de $u$ forment ainsi une copie du groupe additif $\mathbb Z[X,X^{-1}]$ dans $c_0(\mathbb Z,\mathbb R/\mathbb Z)$, avec une séparation uniforme pour la distance du supremum.

**Contre-modèle (sur papier).** Il existe une suite réelle $r\in c_0(\mathbb Z)$, nulle aux indices négatifs, qui vérifie les deux propriétés suivantes.

1. Pour tout polynôme de Laurent entier $P\ne0$, il existe $n$ tel que $`\|(P*r)_n\|_{\mathbb Z}=1/2`$.
2. Pour tout réel $t\ne0$ et chacun des deux signes $\chi=\pm1$, la série $`\sum_{n\ge0}\chi^n\sin(t r_n)`$ converge conditionnellement et $`\sum_{n\ge0}\sin^2(t r_n)=\infty`$.

**Construction des témoins.** Construisons d'abord une suite $s$ nulle à gauche qui possède la première propriété. Une translation de $P$ par un monôme décale le témoin. Il suffit donc de traiter les polynômes ordinaires ayant un coefficient constant non nul. Procédons par longueur $`L=\sum_j|p_j|\ge1`$, et construisons $`s_0,s_1,\ldots`$ par prolongements successifs. Un témoin pour $Q$ est un indice déjà atteint $w(Q)\ge0$ auquel $`\|(Q*s)_{w(Q)}\|_{\mathbb Z}=1/2`$. Pour les polynômes ordinaires, ce témoin ne dépend que des termes de $s$ déjà définis jusqu'à cet indice.

Supposons tous les polynômes de longueur moindre que $L$ munis de témoins. Lisons les coefficients non nuls d'un polynôme de longueur $L$ par exposants croissants, et appelons $Q$ la partie déjà lue. Si le prochain exposant est supérieur à $w(Q)$, le polynôme entier a le même témoin que $Q$, quelle que soit la suite de ses coefficients. Cela vient de $s_n=0$ pour $n<0$. Il ne reste qu'un nombre fini de polynômes à traiter à la longueur $L$. En effet, le coefficient constant a au plus $2L$ choix. Après chaque partie propre $Q$, seuls les exposants suivants compris entre $\deg Q+1$ et $w(Q)$ demandent d'être examinés, et les coefficients ont au plus $2L$ choix. Chaque branche se termine en au plus $L$ coefficients non nuls. Ce raisonnement autorise des lacunes arbitrairement longues entre les exposants. Pour $L=1$, les deux polynômes normalisés sont simplement $1$ et $-1$.

Pour chacun des polynômes restants, de degré $d$, ajoutons un bloc neuf $[B,B+d]$ défini par $`s_{B+d-j}=\mathrm{sgn}(p_j)/(2L)`$ pour $0\le j\le d$, avec $\mathrm{sgn}(0)=0$. Alors $`(P*s)_{B+d}=\sum_j|p_j|/(2L)=1/2`$. Cette opération préserve tous les témoins déjà choisis. À chaque stade ajoutons également $L^2$ termes égaux à $1/(2L)$, qui apportent $1/4$ à la somme des carrés. Chaque stade est fini et son amplitude maximale est $1/(2L)$, donc $s_n\to0$ et $\sum s_n^2=\infty$.

**Compensation pour les deux signes.** Pour chaque $k\ge0$, prenons $`(r_{4k},r_{4k+1},r_{4k+2},r_{4k+3})=(s_k,s_k,-s_k,-s_k)`$, et posons $r_n=0$ pour $n<0$. Pour $\chi=1$ et $\chi=-1$, la somme de $\chi^n\sin(t r_n)$ sur tout bloc de quatre termes est nulle et les sommes partielles à l'intérieur d'un bloc sont $O(|t s_k|)$. Comme $`\sin^2(t s_k)\sim t^2s_k^2`$ sur les termes non nuls, la série des carrés diverge, et il en va de même de la série des valeurs absolues.

Vérifions la séparation après cette modification. La série formelle de $r$ est $`V(X)\sum_{k\ge0}s_kX^{4k}`$ avec $V(X)=1+X-X^2-X^3$. Écrivons $`PV=\sum_{j=0}^3 X^j A_j(X^4)`$. Comme $PV\ne0$, au moins un $A_j$ est non nul. Les coefficients de $`P*r`$ aux rangs $4k+j$ sont exactement ceux de $`A_j*s`$ aux rangs $k$ et fournissent donc un témoin à distance $1/2$.

Ce modèle satisfait simultanément la convergence signée, la divergence des carrés et une séparation maximale des combinaisons de décalages. Pour une orbite véritable, tous les restes doivent en outre provenir d'une même progression $\lambda\theta^n$ modulo les entiers. Le modèle viole déjà cette identité sur les indices négatifs, où il est identiquement nul.

## Variation des cubes des modules et changement d'ordonnée

**Proposition sur papier.** Soient $v_n\in\mathbb R$ tels que $v_n\to0$ et

$$
\sum_{n\ge0}\bigl||v_{n+1}|^3-|v_n|^3\bigr|<\infty. \tag{1}
$$

Alors, pour tout $h\ge1$ et tout $t\in\mathbb R$, la série $`\sum_n\sin(t(v_{n+h}-v_n))`$ converge dans son ordre naturel. L'hypothèse (1) est satisfaite si $|v_n|$ décroît vers zéro, quelle que soit la vitesse de décroissance. Elle est aussi satisfaite si $v\in\ell^3$, puisque $|v_n|^3$ est alors sommable.

**Preuve.** L'identité de différence de deux sinus donne

$$
\sin(t(b-a))-\frac{\sin(2tb)-\sin(2ta)}{2}
=\sin(t(b-a))\bigl(1-\cos(t(a+b))\bigr).
$$

Avec $u=|a|$ et $w=|b|$, les deux nombres $|a+b|,|b-a|$ sont $u+w$ et $|u-w|$, à l'ordre près. Le module du membre de droite est donc au plus

$$
\frac{|t|^3}{2}|b-a|(a+b)^2
\le\frac{|t|^3}{2}|u-w|(u+w)^2
\le\frac{2|t|^3}{3}|u^3-w^3|.
$$

La dernière inégalité utilise $3(u+w)^2\le4(u^2+uw+w^2)$. Pour $b=v_{n+h}$ et $a=v_n$, la somme des majorants est finie puisque la variation au pas $h$ est au plus $h$ fois celle du pas $1$. La somme des différences de sinus télescope sur les $h$ classes modulo $h$. Leurs termes aux extrémités droites tendent vers zéro, d'où la convergence.

**Application aux orbites.** Soient $\theta>1$, $\lambda\ne0$ et $`\lambda\theta^n=a_n+r_n`$ avec $a_n$ entiers et $r_n\to0$. Supposons (1) pour $`v_n=r_n`$. Pour chaque signe $\chi=\pm1$, posons $x=\chi\theta$. Les restes $`v_n=\chi^n r_n`$ représentent $\lambda x^n$ modulo les entiers et satisfont la même hypothèse. En prenant $t=2\pi k$, $k\in\mathbb Z$, on obtient la convergence à chacune des ordonnées

$$
y=2\pi k\lambda x^i(x^h-1),\qquad i\in\mathbb Z,\quad h\ge1.
$$

En effet, $`\sin(yx^n)=\sin(2\pi k(v_{n+i+h}-v_{n+i}))`$ dès que $n+i\ge0$. Si $\theta$ est transcendant, tous ces points avec $k\ne0$ donnent une convergence conditionnelle par la classification de la convergence absolue. Pour $h=1$ fixé, ces ordonnées sont denses dans $\mathbb R$ car, lorsque $i\to-\infty$, le pas des multiples entiers tend vers zéro. La même conclusion s'applique aux abscisses $\pm\theta^d$, $d\ge1$, en prenant sur une progression les restes $r_{dn+j}$ et le multiplicateur $\lambda\theta^j$. La variation du cube des modules sur cette progression est majorée par la variation totale de la suite initiale.

En particulier, la découverte d'une orbite transcendante dont les distances aux entiers décroîtraient vers zéro suffirait pour réfuter $D=D_{\rm abs}$. L'ordonnée de convergence fournie ici peut différer de l'ordonnée $\pi\lambda$ à laquelle les restes ont été observés. L'hypothèse sur la variation des cubes ne requiert aucune information sur les parités des arrondis. [Classification des multiplicateurs pour la convergence absolue](../Recherche.md#théorèmes-publiés)

Plus généralement, si $D=D_{\rm abs}$ et s'il existait une orbite transcendante avec $r_n\to0$, alors, pour tout polynôme entier $Q\ne0$, tout $d\ge1$ et tout $j\ge0$, la suite

$$
k\longmapsto\big|(Q(S)r)_{dk+j}\big|^3
$$

aurait nécessairement une variation totale infinie. En effet $`(Q(S)r)_{dk+j}`$ tend vers zéro et représente modulo les entiers une orbite de base transcendante $\theta^d$ et de multiplicateur non nul $\lambda\theta^jQ(\theta)$. Une seule exception à la variation infinie fournirait donc une série conditionnellement convergente par la proposition.

### Déplacer le centre des deux valeurs

**Critère analytique.** Écrivons $`r_n=c_n+w_n`$ avec $`c_n,w_n\to0`$, et $`\Delta f_n=f_{n+1}-f_n`$. Pour tout $t$ réel, la série $`\sum_n\sin(t\Delta r_n)`$ converge dans son ordre naturel si

$$
\sum_n|\Delta(|w|^3)_n|<\infty,\qquad
\sum_n|\Delta c_n| \big(|\Delta w_n|+|\Delta c_n|\big)^2<\infty.
$$

En effet, pour $a,b$ réels,

$$
|\sin(a+b)-\sin a-b|\le\tfrac12 |b|(|a|+|b|)^2
$$

en intégrant $\cos(a+s)-1$ de $0$ à $b$. Pour $a=t\Delta w_n$, $b=t\Delta c_n$, la somme des erreurs est donc absolument convergente. La somme des $t\Delta c_n$ télescope, et le critère de variation précédent traite les $t\Delta w_n$. La preuve est homogène en $t$.

**Tous les pas fixes et les deux signes.** Posons $`u_n=|w_n|`$ et $`a_n=|\Delta c_n|`$. La condition un peu plus forte

$$
\sum_n|\Delta(u^3)_n|<\infty,\qquad
\sum_n a_n(u_n+u_{n+1}+a_n)^2<\infty \tag{MC}
$$

autorise tous les pas $h\ge1$ simultanément et tous les changements de signe dans $`w_n=\pm u_n`$. Elle est automatique si $u^3$ est de variation finie et $c$ de variation finie. Plus généralement, elle permet aussi des centres de variation infinie. Pour vérifier le passage à un pas $h$ fixé, notons $I=[n,n+h)$ et $`V_I=\sum_{j\in I}|\Delta(u^3)_j|`$. Pour $i\in I$ et $e=n,n+h$, on a $`u_e^2\le u_i^2+V_I^{2/3}`$ par sous-additivité de la puissance $2/3$. De plus

$$
a_i V_I^{2/3}\le (a_i^3+2V_I)/3,\qquad
\left(\sum_{i\in I}a_i\right)^3\le h^2\sum_{i\in I} a_i^3 .
$$

Comme $`|\Delta_h c_n|\le\sum_{i\in I}a_i`$ et $`|\Delta_h w_n|\le u_n+u_{n+h}`$, la somme des coûts pondérés au pas $h$ est finie par (MC) et par le recouvrement de multiplicité $h$ des intervalles $I$. La variation de $u^3$ sur chaque progression modulo $h$ est elle aussi finie. La preuve analytique s'applique donc séparément à chaque progression.

Pour $`\lambda\theta^n=k_n+r_n`$ avec $k_n$ entiers, on obtient aux deux bases $x=\pm\theta$ toutes les ordonnées

$$
y=2\pi k\lambda\theta^i(\theta^h-1),\qquad
k,i\in\mathbb Z,\quad h\ge2\text{ pair}.
$$

À la base positive tous les $h\ge1$ conviennent. À la base négative le facteur $(-1)^n$ est constant sur chaque progression modulo $h$ lorsque $h$ est pair. L'indice $i$ décale la suite en supprimant ou en ajoutant un préfixe fini. Pour $h=2$ fixé, ces ordonnées sont denses. Dès que $\theta$ est transcendant, chacune des ordonnées non nulles obtenues donne une convergence conditionnelle, par la classification absolue.

Comme exemple analytique, $u_n=(n+1)^{-1/4}$ et $`r_n=(2+(-1)^n)u_n`$ vérifient (MC) avec $`c_n=2u_n`$, alors que $`\sum|\Delta(|r|^3)_n|`$ et $\sum|\Delta r_n|^3$ divergent toutes deux par comparaison à $\sum n^{-3/4}$. Cela distingue les critères sur les suites réelles. L'existence d'une orbite arithmétique ayant ce profil reste une autre question.

### Changements de niveau sur un alphabet fini

**Critère exact sur papier.** Soient $(b_n)$ une suite à valeurs dans un ensemble fini de réels, $h\ge1$ un entier et $t\ne0$. Posons $`d_n=b_{n+h}-b_n`$. Pour chaque distance non nulle $\delta$ prise par $|d_n|$, définissons

$$
B_N(\delta)=\\#\lbrace0\le n<N:d_n=\delta\rbrace-\\#\lbrace0\le n<N:d_n=-\delta\rbrace.
$$

Les trois conditions suivantes sont équivalentes.

1. Pour chaque $\delta$, la suite $`(B_N(\delta))_N`$ est bornée.
2. Pour toute suite $u_n\ge0$ tendant vers zéro avec $`\sum_n|u_{n+1}^3-u_n^3|<\infty`$, la série

$$
\sum_{n\ge0}\sin\negthinspace\big(t(b_{n+h}u_{n+h}-b_nu_n)\big)
$$

converge.

3. Cette série converge pour toute suite $u_n\ge0$ décroissant vers zéro.

**Preuve.** Posons $F(v)=\sin(tv)-tv$. La partie linéaire des accroissements télescope sur les $h$ classes modulo $h$. Comme $|F'(v)|\le |t|^3v^2/2$, si $`A=\sup_n|b_n|`$, alors

$$
\big|F(b_{n+h}u_{n+h}-b_nu_n)-F(d_nu_n)\big|
\le \tfrac12 |t|^3 A^3 |u_{n+h}-u_n|(u_{n+h}+2u_n)^2
\le 2|t|^3A^3|u_{n+h}^3-u_n^3|.
$$

La dernière inégalité utilise $(v+2u)^2\le4(v^2+uv+u^2)$ pour $u,v\ge0$. La variation de $u^3$ au pas $h$ est majorée par $h$ fois sa variation au pas $1$. De plus, chaque $F(\delta u_n)$ tend vers zéro et sa variation est au plus $|t\delta|^3/6$ fois celle de $u^3$, par intégration de la borne sur la dérivée. Dès lors (1) entraîne (2) par sommation d'Abel pour chaque $\delta$, en utilisant l'imparité de $F$. L'implication de (2) vers (3) est immédiate.

Pour la réciproque, supposons le vecteur $`B_N=(B_N(\delta))_\delta`$ non borné. Si $q$ est le nombre de distances, pour tout $\varepsilon>0$ les vecteurs

$$
v(u)=\big(\sin(t\delta u)\big)_\delta,\qquad 0<u<\varepsilon,
$$

engendrent $\mathbb R^q$. En effet, une relation identiquement nulle sur cet intervalle a ses dérivées impaires d'ordres $1,3,\ldots,2q-1$ nulles en zéro. Le système est inversible par le déterminant de Vandermonde des $\delta^2$, les $\delta$ étant strictement positifs et distincts. Une base extraite de ces vecteurs contient donc un $v(u)$ pour lequel $v(u)\cdot B_N$ est non borné. Choisissons successivement des hauteurs $u^{(j)}\downarrow0$, avec $`u^{(j+1)}<u^{(j)}/2`$, et des bornes $`0=N_0<N_1<\cdots`$ telles que

$$
\big|v(u^{(j)})\cdot(B_{N_{j+1}}-B_{N_j})\big|\ge1.
$$

Avec $u_n=u^{(j)}$ sur $`[N_j,N_{j+1})`$, ce produit est la somme de $`\sin(t d_nu_n)`$ sur le bloc. Le remplacement de $`d_nu_n`$ par $`b_{n+h}u_{n+h}-b_nu_n`$ change la série d'une série absolument convergente, de coût total au plus $|t|Ah u_0$ par décroissance de $u$. Le critère de Cauchy donne la contradiction à (3). Si l'ensemble des distances est vide, la même majoration par la variation de $u^3$ dans le sens direct couvre ce cas.

**Application aux deux signes.** Supposons $`\lambda\theta^n=a_n+r_n`$ avec $\lambda\ne0$, $\theta>1$, $a_n$ entiers et $`r_n=c_nu_n`$ à partir d'un certain rang, où $c_n$ appartient à un alphabet réel fini et $u$ vérifie l'hypothèse de (2). Pour $x=\chi\theta$, $\chi=\pm1$, appliquons le critère aux niveaux $`b_n=\chi^n c_n`$. Si les $B_N(\delta)$ sont bornés pour le pas $h$, la série converge aux ordonnées

$$
y=2\pi k\lambda x^i(x^h-1),\qquad k,i\in\mathbb Z.
$$

En effet, aux rangs $n+i\ge0$ de la représentation, $\sin(yx^n)$ vaut le sinus de $`2\pi k(b_{n+i+h}u_{n+i+h}-b_{n+i}u_{n+i})`$. Pour un pas admissible fixé, ces ordonnées sont denses en faisant tendre $i$ vers $-\infty$. À base transcendante, chacune des ordonnées non nulles donne une convergence conditionnelle par la classification absolue publiée. [Classification pour la convergence absolue](../Recherche.md#théorèmes-publiés)

En particulier, si les $c_n$ prennent deux valeurs $a,b$ dans un ordre arbitraire, tous les pas sont admissibles pour $\chi=1$, et tous les pas pairs pour $\chi=-1$. Dans ces cas, $d_n$ vaut $0$ ou $\pm|a-b|$, et $`\sum_{n<N}d_n`$ est bornée par télescopage au pas $h$. Cela contrôle l'unique $B_N$ si $a\ne b$. Le pas $2$ fournit ainsi l'ordonnée commune $2\pi\lambda(\theta^2-1)$ aux deux bases. Pour un alphabet plus large, la même preuve s'applique dès que les sauts non nuls des $b_n$ au pas choisi ont tous la même longueur.

Le pas $1$ à la base négative peut échouer sur les suites abstraites. Prenons $c_n$ de période $(1,1,2,2)$ et $u_n=(n+1)^{-1/3}$. Les sauts $d_n$ de $`b_n=(-1)^n c_n`$ parcourent $(-2,3,-4,3)$. Figer $u$ à sa valeur initiale $u_{4j}$ sur chaque bloc de quatre coûte au total une quantité finie par monotonie. La contribution ainsi obtenue vaut $`2\sin(3tu_{4j})(1-\cos(tu_{4j}))\sim 3t^3/(4j+1)`$, d'où la divergence pour $t\ne0$. La réalisation de tels restes par une orbite géométrique est une hypothèse supplémentaire.

**Profils mobiles.** Fixons aussi un mot $(j_n)$ sur un ensemble fini d'états, un pas $h\ge1$ et $t\ne0$. La série $`\sum_n\sin(t(p_{j_{n+h}}(n+h)-p_{j_n}(n)))`$ converge pour *toute* famille de profils réels $p_j(n)\to0$ de variation finie exactement lorsque, pour chaque paire d'états distincts $i,j$, l'écart entre les nombres de passages $i\to j$ et $j\to i$ au pas $h$ sur $`0\le n<N`$ reste borné en $N$. En effet, on peut remplacer chaque $`p_{j_{n+h}}(n+h)`$ par $`p_{j_{n+h}}(n)`$ avec un coût total au plus $`|t|h\sum_j\sum_n|p_j(n+1)-p_j(n)|`$. La suite $`\sin(t(p_j(n)-p_i(n)))`$ est de variation finie et tend vers zéro. La convergence découle alors de la sommation d'Abel sur chaque paire. Réciproquement, numérotons les états de $0$ à $m-1$ et prenons $`p_j(n)=2^j u_n`$. Les distances $2^j-2^i$ pour $`i<j`$ sont toutes distinctes, car la valuation en $2$ détermine $i$, puis la distance détermine $j$. Une paire avec un écart non borné donne donc, par la construction des plateaux, une famille de profils décroissants pour laquelle la série diverge.

### Quels polynômes garantissent cette compensation

**Déduction sur papier.** Fixons $\chi=\pm1$ et $t\ne0$. Pour $P\in\mathbb R[X]$, la série $`\sum_{n\ge0}\chi^n\sin(t(P(S)r)_n)`$ converge pour *toute* suite réelle $r_n\to0$ satisfaisant (1) exactement lorsque $P=0$ ou

$$
P(X)=pX^i(X^h-\chi^h),\qquad p\in\mathbb R,\quad i\ge0,\quad h\ge1.
$$

La suffisance résulte de la proposition avec $`v_n=\chi^n r_{n+i}`$ et avec le facteur constant approprié dans $t$. Pour la nécessité, si $P(\chi)\ne0$, prenons $r_n=\chi^n(n+1)^{-1/3}$. Le terme signé est équivalent à $tP(\chi)(n+1)^{-1/3}$ et la série diverge. Si $P(\chi)=0$, les polynômes ayant au plus deux coefficients non nuls sont déjà ceux de l'énoncé.

Supposons donc que $`P=\sum_{j\in J} p_j X^j`$ ait au moins trois indices dans son support $J$ et $P(\chi)=0$. Prenons une période paire $M>2\max J+2$, des signes $`e_0,\ldots,e_{M-1}`$ prolongés périodiquement, et posons $`c_n=\sum_{j\in J}p_je_{n+j}`$. On peut choisir ces signes de façon que la moyenne $`C=M^{-1}\sum_{n<M}\chi^n c_n^3`$ soit non nulle. Pour le voir, développons cette moyenne comme polynôme multilinéaire sur les signes en réduisant par $e_i^2=1$. Pour $j_0=\min J$, $j_2=\max J$ et un $j_1$ intérieur au support, le coefficient de $`e_{j_0}e_{j_1}e_{j_2}`$ est $`6p_{j_0}p_{j_1}p_{j_2}/M`$. En effet, si trois indices de $J$, translatés modulo $M$, donnent ces trois indices, la différence orientée $`j_2-j_0`$ exige que deux indices sources soient $`j_0,j_2`$ eux-mêmes dans cet ordre, car $`M>2(j_2-j_0)`$. La translation vaut donc zéro. Les monômes multilinéaires sont orthogonaux pour les signes indépendants équiprobables, ce qui prouve l'existence du choix annoncé.

Posons alors $`r_n=e_n(n+1)^{-1/3}`$. La suite des modules décroît et $`(P(S)r)_n=c_n(n+1)^{-1/3}+O_P((n+1)^{-4/3})`$. La partie linéaire du développement du sinus a une série convergente. En effet, $\chi^nc_n$ est périodique de moyenne nulle puisque $P(\chi)=0$. Le terme cubique cumulé vaut $-t^3 C\log N/6+O(1)$, tandis que la somme des restes d'ordre cinq converge absolument. On obtient donc une série divergente pour chaque $t\ne0$. Ce test d'optimalité porte sur les suites abstraites. Une contrainte supplémentaire propre aux orbites géométriques pourrait assurer la convergence pour d'autres polynômes.

## Spectre des signes lorsque les modules décroissent

**Déduction sur papier.** Reprenons une orbite $`r_n=\lambda\theta^n-a_n`$ de module $`u_n=|r_n|`$ décroissant vers zéro, avec $\lambda\ne0$. Supposons que $`C_*=\limsup_n(n+1)u_n^2`$ soit fini. Écrivons $`r_n=\epsilon_nu_n`$ avec $`\epsilon_n\in\{-1,1\}`$. Supposons que les moyennes $`N^{-1}\sum_{n<N}\epsilon_n\epsilon_{n+h}`$ convergent pour chaque $h\ge0$, et notons $\mu$ leur mesure spectrale sur le cercle. C'est la mesure de probabilité dont les coefficients de Fourier sont ces limites, prolongées aux indices négatifs par symétrie. Elle existe en passant à la limite faible des mesures de densité $`N^{-1}|\sum_{n<N}\epsilon_n z^n|^2`$ pour la mesure de Haar normalisée $\sigma$. Si $\theta$ est transcendant, on a pour tout polynôme complexe $P$ tel que $P(0)=1$

$$
2(\log 2)\thinspace C_\ast\int_{\mathbb T}|P|^2\thinspace d\mu\ \ge\ \theta^{-4}. \tag{2}
$$

De plus, dans ces hypothèses, $\mu$ ne peut être singulière pour $\sigma$. Ainsi, un candidat transcendant à module décroissant dont les signes ont un spectre singulier doit vérifier $`\limsup_n\sqrt n\,u_n=\infty`$. Les signes des erreurs peuvent, par exemple, provenir du codage d'une rotation irrationnelle par une partition finie en intervalles. Dans cet exemple $\mu$ est purement atomique, car l'équidistribution calcule les corrélations par intégration sur le cercle et le développement de Fourier dans $L^2$ les exprime en somme des caractères pondérés par les carrés des coefficients.

**Preuve.** Utilisons les mesures $`\nu_m=W_m\,d\sigma`$ et les poids triangulaires $w_m(n)=\max(0,\min(n+1,2m-1-n))$ de la [borne spectrale de Hankel](Spectre-des-restes.md#une-minoration-sans-hypothèse-de-sommabilité). Leur masse vaut $`T_m=\sum_n b_{m,n}`$ avec $`b_{m,n}=w_m(n)u_n^2/m`$. On a $`\limsup T_m\le2(\log 2) C_*`$, car

$$
\sum_{n\ge0}\frac{w_m(n)}{m(n+1)}
=1+\sum_{n=m}^{2m-2}\left(\frac2{n+1}-\frac1m\right)\longrightarrow2\log2,
$$

et tout préfixe fixé contribue $o(1)$. Pour $h$ fixé, le coefficient $\widehat\nu_m(h)$ s'écrit

$$
\sum_n b_{m,n}\epsilon_n\epsilon_{n+h}+o(1).
$$

En effet la troncature du bord dans la corrélation enlève au plus $h$ occurrences par rang, pour un coût $`O_h(m^{-1}\sum_{n<2m}u_n^2)=o(1)`$. Le remplacement de $`u_nu_{n+h}`$ par $u_n^2$ a un coût tendant vers zéro par convergence dominée, car $`\sum_n u_n(u_n-u_{n+h})<\infty`$ et $w_m(n)/m\to0$ à $n$ fixé.

Pour passer de la moyenne de Cesàro à ces poids, on a $`\sum_n(n+1)|b_{m,n+1}-b_{m,n}|=O(1)`$ uniformément en $m$. En effet, $|\Delta w_m|\le1$, $w_m(n)\le n+1$, $u_n^2=O(1/(n+1))$ et

$$
\frac1m\sum_{n<2m}(n+1)(n+2)(u_n^2-u_{n+1}^2)=O(1)
$$

par sommation par parties. La somme partielle de $`\epsilon_n\epsilon_{n+h}-\widehat\mu(h)`$ est $o(n+1)$ et chaque différence de poids à indice fixé tend vers zéro. Une seconde sommation par parties donne $`\widehat\nu_m(h)-T_m\widehat\mu(h)\to0`$. Sur toute sous-suite où $T_m\to T$, on a donc $\nu_m\Rightarrow T\mu$.

Sur les tailles de Hankel non singulières, la note citée donne $`\liminf\exp\int\log W_m\,d\sigma\ge\theta^{-4}`$. Pour $P(0)=1$, Jensen donne $`\int\log|P|\,d\sigma\ge0`$, puis $`\int |P|^2\,d\nu_m\ge\exp\int\log W_m\,d\sigma`$. Une sous-suite de tailles non singulières où $T_m$ converge et la majoration de $T$ donnent (2).

Si $\mu$ était singulière, pour tout $\eta>0$ on trouverait un fermé $F$ de mesure de Haar $p\ge1/2$ avec $\mu(F)<\eta$. Il suffit de recouvrir un compact de mesure $\mu$ supérieure à $1-\eta$ et de mesure de Haar nulle par un ouvert de mesure de Haar $<1/2$. Sur la sous-suite choisie, $\limsup \nu_m(F)\le T\eta$. En appliquant la concavité du logarithme sur $F$ et sur son complément, la moyenne géométrique de $W_m$ est majorée par $`(\nu_m(F)/p)^p(T_m/(1-p))^{1-p}`$. Sa limite supérieure est donc $O(\sqrt\eta)$ pour $0<\eta<1$, en contradiction avec la minoration de Hankel.

### Signes donnés par une rotation et exposant $1/4$

**Proposition sur papier.** Soient $\theta>1$, $\lambda\ne0$ et $`\lambda\theta^n=a_n+r_n`$ avec $a_n\in\mathbb Z$. Supposons que $`u_n=|r_n|`$ décroît vers zéro et que, sur une queue, $`r_n=u_n f(s+n\omega)`$ où $\omega$ est irrationnel et $`f:\mathbb R/\mathbb Z\to\{-1,1\}`$ est constante sur les intervalles d'une partition finie. Alors

$$
u_n=o(n^{-1/4})\quad\Longrightarrow\quad\theta\ \text{est de Pisot}.
$$

Le critère général de Hata s'applique notamment à $u_n=o(n^{-1/2})$ pour des signes quelconques. Ici la monotonie et le codage des signes permettent une décroissance plus lente, par exemple $u_n=O(n^{-1/3})$. [Hata, *Note on the fractional parts of λθⁿ*](https://doi.org/10.4064/aa120-2-3)

**Presque-période des signes à la taille $m$.** Supprimons un préfixe fini en remplaçant $\lambda$ et $s$ par leurs translatés appropriés. Pour $m$ grand, prenons $`q=q_j\le\sqrt m<q_{j+1}=Q`$ parmi les dénominateurs des réduites de $\omega$. L'application d'un décalage de $q$ revient, sur le cercle, à une translation de longueur $`\delta=\|q\omega\|_{\mathbb Z}`$. Les $Q$ points de toute plage d'indices consécutifs de longueur $Q$ sont mutuellement distants d'au moins $\delta$, par la propriété de meilleure approximation des réduites. Pour que $f(s+n\omega)\ne f(s+(n-q)\omega)$ il faut que $s+n\omega$ soit dans l'un des arcs de longueur $\delta$ adjacents à une extrémité de la partition, dans le sens de la translation. Chaque arc fermé contient au plus deux des $Q$ points. Ainsi, parmi $2q\le n<2m$, le nombre de désaccords est $`O_f(1+m/Q)=O_f(\sqrt m)`$. Le comptage autorise les points de l'orbite sur une extrémité.

**Opérations sur les lignes.** Dans $`H_m=(a_{i+k})_{0\le i,k<m}`$, descendons de $i=m-1$ à $i=2q$ en soustrayant la ligne $i-q$ de la ligne $i$. Le déterminant ne change pas. La partie géométrique demeure de rang un, chaque ligne étant un multiple de $`(\theta^k)_{k<m}`$. Sa norme par ligne est au plus $C_{\theta,\lambda}\theta^{2m}$. Les $2q$ lignes d'erreur initiales ont une norme $O(\sqrt m)$.

Pour les autres lignes, le carré de la norme de Frobenius divisé par $m$ est majoré par

$$
\frac{1}{m}\sum_{2q\le n<2m}(n+1)|r_n-r_{n-q}|^2.
$$

En effet chaque $n=i+k$ intervient au plus $n+1$ fois. Si $E$ est l'ensemble des désaccords, on a $`|r_n-r_{n-q}|^2\le (u_{n-q}-u_n)^2+4\,{\boldsymbol 1}_E(n)u_{n-q}^2`$. Pour $n\ge2q$, $(n+1)u_{n-q}^2=o(\sqrt{n+1})$ uniformément sur la queue, par $u_l=o(l^{-1/4})$ et $n-q\ge n/2$. Comme $q\to\infty$ et $`\#E=O(\sqrt m)`$, les désaccords contribuent $o(1)$ au majorant affiché.

Pour les modules, posons $`v_n=u_n^2`$. La monotonie donne $`(u_{n-q}-u_n)^2\le v_{n-q}-v_n`$. Par changement d'indice et suppression du terme terminal négatif,

$$
\sum_{n=2q}^{2m-1}(n+1)(v_{n-q}-v_n)
\le 3q^2v_q + q\sum_{n=2q}^{2m-1}v_n.
$$

Ici $v_q=o(q^{-1/2})$, $`\sum_{n<2m}v_n=o(\sqrt m)`$ et $q\le\sqrt m$, donc cette expression est $o(m)$. La moyenne quadratique des normes des lignes d'erreur à partir de $2q$ tend donc vers zéro.

**Annulation des déterminants.** Développons le déterminant par multilinéarité en les lignes de la somme de la partie géométrique et de l'erreur. Seuls subsistent le terme d'erreur pur et les $m$ termes comportant une seule ligne géométrique. Par Hadamard, les $2q$ premières lignes d'erreur contribuent au plus $\max(1,C\sqrt m)^{2q}=\exp(o(m))$. Pour les $m-2q-1$ ou $m-2q$ lignes d'erreur restantes, la majoration de leur produit par la moyenne quadratique donne $\eta_m^{m-2q-1}$ pour un $\eta_m\to0$, quitte à prendre $m$ grand. Même après multiplication par $(m+1)\max(1,C_{\theta,\lambda}\theta^{2m})$, le majorant tend vers zéro. Le déterminant entier de $H_m$ est donc nul à toute taille assez grande. Le critère de Kronecker donne une série génératrice rationnelle sur $\mathbb Q$ pour les $a_n$. Son pôle en $1/\theta$, obtenu par soustraction de la série des restes bornés, rend $\theta$ algébrique, puis le théorème de Pisot donne la conclusion. [Critère de Kronecker et pôle de la série génératrice](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)

### Un critère logarithmique par les mineurs de rectangles

**Déduction sur papier.** Supposons plus généralement que, sur une queue, les erreurs s'écrivent $`r_n=u_n f(s+n\omega)`$, où $u_n$ est réel et

$$
v_k=|u_k|+\sum_{n\ge k}|u_{n+1}-u_n|<\infty.
$$

Sur le cercle, prenons $f$ réelle à variation bornée. Alors $v_k\log(k+2)\to0$ suffit pour que $\theta$ soit de Pisot. Sur le tore de dimension $d\ge1$, la même conclusion vaut avec $v_k(\log(k+2))^d\to0$ si $f$ est une somme finie d'indicatrices de boîtes à côtés parallèles aux axes, avec coefficients réels. Le vecteur de translation $\omega$ est arbitraire. Pour $u_n\ge0$ décroissant vers zéro, $`v_k=2u_k`$.

**Les colonnes sont des combinaisons de rectangles.** Après suppression éventuelle du préfixe, considérons $`R_m=(r_{i+k})_{i,k<m}`$. Ordonnons les lignes une fois par indice naturel puis, pour chaque coordonnée du tore, par coordonnées croissantes de $s+i\omega\bmod1$, les égalités départagées dans l'ordre des indices. Dans la colonne $k$, la suite $u_{i+k}$ est combinaison d'indicatrices de préfixes naturels avec somme des modules des coefficients au plus $2v_k$. En effet, on prend pour coefficients les différences successives et, pour la dernière valeur, $u_{m-1+k}$. Les valeurs d'une fonction à variation bornée échantillonnée dans l'ordre circulaire d'une rotation admettent sur cet ordre la même décomposition en préfixes, avec coût au plus $`\|f\|_\infty+\mathrm{Var}_{\mathbb T}(f)`$. Cela reste vrai pour toute translation de son argument. Pour une boîte du tore, chaque intervalle translaté se découpe en au plus deux intervalles dans l'ordre de sa coordonnée, et chacun est une différence de préfixes. Ainsi chaque colonne est combinaison de produits de $d+1$ indicatrices de préfixes, avec coût total au plus $`C_fv_k`$. On prend $d=1$ dans le cas de la fonction à variation bornée sur le cercle.

**Première borne élémentaire.** Posons $L=1+\lceil\log_2 m\rceil$ et complétons les ordres à une longueur puissance de deux. Une ligne appartient à au plus $L$ intervalles dyadiques par ordre. Un préfixe est réunion d'au plus $L$ intervalles dyadiques disjoints. Prenons pour vecteur de ligne les indicatrices de son appartenance aux cellules dyadiques, produits d'un intervalle par ordre. Sa norme euclidienne est au plus $L^{(d+1)/2}$. Pour une colonne indicatrice d'un produit de préfixes, les cellules de sa décomposition donnent un vecteur de même borne de norme, dont le produit scalaire avec chaque vecteur de ligne est l'entrée voulue. Après combinaison, la norme du vecteur de colonne $k$ est donc au plus $`C_f v_k L^{(d+1)/2}`$. L'inégalité de Cauchy–Schwarz sur les produits extérieurs et Hadamard majorent tout mineur de taille $b$ sur les colonnes $J$ par $`(C_fL^{d+1})^b\prod_{k\in J}v_k`$. Cet argument seul suffit avec l'exposant $d+1$ au logarithme.

**Gain d'un logarithme.** Utilisons l'inégalité publiée de Kreĭn–Matsaev sur la troncature triangulaire. Si $S$ est une matrice et $T(S)$ sa partie triangulaire stricte, ses valeurs singulières numérotées à partir de $1$ vérifient

$$
s_\ell(T(S))\le C\Vert S\Vert_1/\ell,\qquad \Vert S\Vert_1=\sum_\ell s_\ell(S),
$$

avec $C$ indépendant de la taille. Le même majorant s'applique au masque qui, dans une colonne $k$, garde les lignes dont le rang dans un ordre **fixé entre les colonnes** est au plus un seuil $c_k$ propre à cette colonne. Pour le voir, plaçons dans une même liste ordonnée les lignes et les seuils, en plaçant un seuil juste après sa dernière ligne incluse. La matrice initiale s'insère sur ces rangs de lignes et de colonnes dans une matrice carrée de taille au plus $2m$ en mettant les autres entrées à zéro. La troncature triangulaire supérieure suivie de la compression aux indices initiaux donne le masque. Les permutations, le plongement par zéros et la compression respectent le majorant de valeurs singulières. [Aleksandrov, Janson, Peller et Rochberg, théorème 2.5 et lemme 2.6](https://arxiv.org/pdf/math/0103028#page=9)

Dans un mineur carré de taille $b$, fixons par multilinéarité un produit de préfixes dans chaque colonne. La matrice obtenue résulte de $d+1$ masques successifs appliqués à la matrice de tous les $1$, de norme trace $b$. Pour chacun des $d$ premiers masques, la somme du majorant sur $\ell\le b$ donne un coût $C(1+\log b)$ en norme trace. Après le dernier, la valeur singulière $\ell$ est au plus $C^{d+1}b(1+\log b)^d/\ell$. En multipliant ces $b$ bornes et en utilisant $b^b/b!\le e^b$, on trouve pour le mineur de $R_m$, après restauration des coefficients de colonnes,

$$
|\det (R_m)_{I,J}|\le \bigl(C_{d,f}(1+\log m)^d\bigr)^b\prod_{k\in J}v_k.
$$

Le passage par les mineurs évite de sommer des majorants en norme de Schatten faible pour les différentes combinaisons. Pour $b=m$ ou $m-1$ et $v_k(\log(k+2))^d\to0$, le majorant est $\exp(o(m))\eta_m^{m-O(\sqrt m)}$ avec $\eta_m\to0$. En effet les facteurs des colonnes $k<\sqrt m$ sont $O((1+\log m)^d)$ et les autres sont tous $o(1)$. Le développement de $\det H_m$ pour la somme d'une matrice de rang un et de $-R_m$ comporte le déterminant de $-R_m$ et au plus $m^2$ de ses cofacteurs multipliés par des entrées géométriques de module $O(\theta^{2m})$. Il tend donc vers zéro. L'intégralité, le critère de Kronecker et le théorème de Pisot concluent comme ci-dessus.

**Condition portant directement sur la matrice du profil.** Sur le cercle, si la matrice de Hankel $`U_m=(u_{i+k})_{i,k<m}`$ a norme trace $o(m)$ et si $u_n\to0$, la conclusion reste valable sans vitesse imposée. En effet, dans un mineur d'ordre $b=m$ ou $m-1$, la décomposition de la colonne de $f(s+(i+k)\omega)$ en préfixes laisse une seule troncature sur la sous-matrice de $U_m$. Chaque terme a pour déterminant un majorant $`(C\|U_m\|_1)^b/b!`$ et le coût par colonne reste borné indépendamment de $m$. Cela donne une borne de la forme $\eta_m^b$ avec $\eta_m\to0$. En particulier, si $`u_n=\int_{[0,1]}t^n\,d\eta(t)`$ avec $\eta$ positive finie sans atome en $1$, alors $U_m$ est positive semi-définie et $`\|U_m\|_1=\sum_{i<m}u_{2i}=o(m)`$. Des ensembles de signes provenant de seuils de rotation sont donc exclus pour de tels profils à décroissance arbitrairement lente.

**Multiplication d'une suite de Fourier–Stieltjes par un profil de variation finie.** Considérons aussi $`r_n=u_n c_n`$, où $u_n\to0$, $`\sum_n|u_{n+1}-u_n|<\infty`$ et $`\sup_m m^{-1}\|(c_{i+k})_{i,k<m}\|_1<\infty`$. La décomposition des colonnes du profil $u_{i+k}$ en préfixes naturels a coût au plus $2v_k\to0$. Après cette décomposition, chaque mineur est celui d'une seule troncature de la matrice des $c_{i+k}$. Pour $b=m$ ou $m-1$, son majorant avant restauration des coefficients est $(Cm)^b/b!\le(C')^b$. La restauration donne un facteur $`\prod_{k\in J}2v_k`$ dont la racine $b$-ième tend vers zéro, uniformément pour tous ces mineurs. Si les $r_n$ sont les restes d'une orbite, le calcul du déterminant entier impose encore que $\theta$ soit de Pisot.

Cela s'applique à $`c_n=\int_{\mathbb T}z^n\,d\mu(z)`$ pour toute mesure complexe finie $\mu$, car la matrice de Hankel des $c_n$ est l'intégrale des matrices de rang un $`(z^{i+k})_{i,k<m}`$, toutes de norme trace $m$. En particulier, une fonction continue du tore à série de Fourier absolument convergente, évaluée sur une rotation, fournit une telle suite $c_n$. Pour le cas où les $r_n$ eux-mêmes sont les coefficients d'une mesure finie, la rationalité découle aussi du théorème publié de Cantor sur les fonctions méromorphes à caractéristique bornée. [Cantor, *Power series with integral coefficients*, 1963](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf)

### Contrôler les chutes du module sur les blocs dyadiques

**Déduction sur papier.** Soient $u_n\downarrow0$ et $`r_n=u_n f(s+n\omega)`$ avec $f$ à variation bornée sur le cercle. Si ces $r_n$ sont les restes d'une orbite et si

$$
j\thinspace(u_{2^j}-u_{2^{j+1}})\longrightarrow0,
$$

alors $\theta$ est de Pisot. L'hypothèse porte sur la chute du module à l'intérieur de chaque bloc. Par exemple, le profil constant sur $[2^j,2^{j+1})$ de valeur $1/\log(j+2)$ vérifie la condition et décroît comme $1/\log\log n$.

**Preuve.** Écrivons $`\delta_t=u_t-u_{t+1}`$ et $`A_{m,t}=(\mathbf1_{i+k\le t})_{0\le i,k<m}`$. La matrice $U_m$ est la somme de $`u_{2m-2}J_m`$ et des $`\delta_t A_{m,t}`$ pour $0\le t<2m-2$, où $J_m$ a toutes ses entrées égales à $1$. À des lignes et colonnes nulles et à une compression près, $A_{m,t}$ est la matrice triangulaire $`L_{t+1}=(\mathbf1_{i\ge k})`$ de taille $t+1$, dont on a renversé les lignes. En effet, on peut prendre tous les indices $0,\ldots,t$ avant la compression. Les valeurs singulières de $L_h$ sont

$$
s_l(L_h)=\biggl(2\sin\frac{(2l-1)\pi}{4h+2}\biggr)^{-1},\qquad 1\le l\le h.
$$

Cela résulte de la diagonalisation du produit de la matrice bidiagonale $L_h^{-1}$ par sa transposée. Ainsi $`s_l(L_h)\asymp h/l`$ et $`\|A_{m,t}\|_1\le C(t+1)\log(t+2)`$. Sur $2^j\le t<2^{j+1}$, la contribution à $`\|U_m\|_1`$ est au plus $`C2^j(j+1)(u_{2^j}-u_{2^{j+1}})=o(2^j)`$. La somme de ces contributions jusqu'à $2m$ est $o(m)$, tout comme $m u_{2m-2}$. Le critère en norme trace donne la conclusion.

### Lacunes imposées aux déterminants entiers par un module décroissant

**Déduction sur papier.** Reprenons $`r_n=u_n f(s+n\omega)`$, avec $u_n\downarrow0$ et $f$ à variation bornée sur le cercle. Supposons $\theta$ transcendant et écartons le préfixe précédant ces hypothèses. Notons $\mathcal H$ les tailles $m$ où le déterminant entier $`\det(a_{i+k})_{i,k<m}`$ est non nul et $`\mathcal J=\{J\ge1:[2^J,2^{J+1})\cap\mathcal H\ne\varnothing\}`$. Alors

$$
\sum_{J\in\mathcal J}\frac1J<\infty.
$$

En particulier, pour chaque $A>0$, il existe une infinité de tailles consécutives $`m<M`$ dans $\mathcal H$ telles que $`M>m(\log m)^A`$. À ces tailles, les arrondis satisfont une même récurrence rationnelle d'ordre $m$ sur tout l'intervalle des indices de départ $0\le k\le M-2$. La récurrence peut changer d'une paire de tailles à l'autre.

**Preuve.** La borne des mineurs par troncature triangulaire montre qu'il existe $c=c(f,\theta)>0$ tel que $`\|U_m\|_1/m\ge c`$ pour tout $m\in\mathcal H$ assez grand. En effet tout mineur des restes de taille $b=m$ ou $m-1$ est au plus $`(C_f\|U_m\|_1)^b/b!`$. Si $`\|U_m\|_1/m<c`$ avec $c$ assez petit, le développement par la partie géométrique de rang un donne un déterminant de module strictement inférieur à $1$.

Pour $`D_j=u_{2^j}-u_{2^{j+1}}`$, le découpage des matrices triangulaires de la section précédente donne, uniformément pour $2^J\le m<2^{J+1}$,

$$
\frac{\Vert U_m\Vert_1}{m}\le u_{2m-2}+O(2^{-J})+
C\sum_{j=0}^{J+1}2^{j-J}(j+1)D_j.
$$

Les deux premiers termes tendent vers zéro. La somme pondérée des derniers, sur $J\ge1$ avec poids $1/J$, est finie. En effet $\sum_{J\ge\max(1,j-1)}2^{j-J}/J=O(1/(j+1))$ et $`\sum_jD_j<\infty`$. Cela démontre la sommabilité annoncée.

Le pôle en $1/\theta$ et le critère de Kronecker impliquent que $\mathcal J$ est infini. Pour ses éléments consécutifs $`J<J'`$, le rapport $(J'-J)/\log J$ est non borné sur chaque queue. S'il était borné, les intégrales de $1/(t\log t)$ sur $[J,J']$ seraient $O(1/J)$, dont la somme est finie, alors que l'intégrale sur une demi-droite diverge. Prenons $m$ dernière taille non singulière du premier bloc et $M$ première du suivant. Comme $M/m\ge2^{J'-J-1}$ et $\log m\asymp J$, on obtient les écarts annoncés. La durée de la récurrence découle du calcul exact de l'indice suivant de Padé. [Récurrence entre deux tailles non singulières](Spectre-des-restes.md#lacunes-des-approximants-de-padé-et-énergie-cumulée)

### Énergie d'un module décroissant à signes de rotation

**Déduction sur papier.** Si $`r_n=\lambda\theta^n-a_n\to0`$, si $`u_n=|r_n|`$ décroît finalement et si le signe est donné sur une queue par un codage de rotation du cercle en un nombre fini d'intervalles, alors toute base transcendante $\theta>1$ impose, pour tout $N$ assez grand,

$$
\sum_{n<N}r_n^2\ \gg\ \frac{N^{1/25}}{(\log N)^2}.
$$

Ceci exclut par exemple une orbite de ce type dont l'énergie serait $O((\log N)^B)$ le long d'une seule sous-suite pour un $B$ fixé. L'exposant $1/25$ vient du choix d'échelles de la preuve générale.

Supprimons le préfixe précédant les hypothèses, ce qui multiplie $\lambda$ par une puissance de $\theta$ et ne change l'énergie cumulée qu'à un décalage et une constante près. Pour $m\in\mathcal H$, la borne des mineurs de rectangles donnée plus haut s'applique avec $d=1$ et $`v_k=2u_k`$. Pour $b=m$ ou $m-1$, la moyenne quadratique majore $`\prod_{k\in J}u_k`$ par $(E(m)/b)^{b/2}$. En développant le déterminant de Hankel selon sa partie géométrique de rang un, on obtient, avec $D=C(1+\log m)\sqrt{E(m)/(m-1)}$,

$$
1\le|\det H_m|\le D^m+C'm^2\theta^{2m}D^{m-1}.
$$

Par conséquent $D$ est minoré par une constante positive à toutes les grandes tailles de $\mathcal H$ (par exemple $D<1/(2\theta^2)$ rendrait le majorant inférieur à $1$). Cela donne $E(m)\gg m/(\log m)^2$.

Prenons $R=\lfloor (N/2)^{1/25}\rfloor$. S'il existe une taille $m\in\mathcal H\cap[R,R^{25}]$, alors $E(N)\ge E(m)\gg R/(\log R)^2$. Sinon la minoration locale entre deux échelles donne directement $E(N)\gg R^2$. Dans les deux cas on obtient la borne annoncée. [Énergie en l'absence de taille](Energie-double-logarithme.md#énergie-entre-deux-échelles)

### Limite du contrôle de tous les sous-mineurs

**Obstruction sur un modèle abstrait.** Fixons $\omega$ irrationnel et le codage à deux signes $`\varepsilon_n=2\mathbf1_{[0,1/2)}(\{n\omega\})-1`$. Il existe un module $u_n\downarrow0$ et des sous-matrices carrées $M_j$ de la matrice $`(u_{i+k}\varepsilon_{i+k})_{i,k\ge0}`$ telles que $`|\det M_j|^{1/\dim M_j}\to\infty`$. Les indices des lignes et colonnes sont sélectionnés. Le critère de Kronecker utilise les blocs consécutifs et leurs cofacteurs et la question pour ces tailles reste ouverte. Aucune réalisation de ce modèle abstrait par une orbite arithmétique n'intervient.

**Réalisation de la grille.** Fixons $q\ge 4$ et des phases distinctes $`0<\phi_1<\cdots<\phi_q<1/8`$. Choisissons, pour $`b'<q`$, un point $t_{b'}$ entre $\phi_{b'}$ et $\phi_{b'+1}$, et choisissons $`\phi_q<t_q<1/8`$. Si la phase de $i$ est assez proche de $\phi_b$ et celle de $k$ assez proche de $1/2-t_{b'}$, le signe $\varepsilon_{i+k}$ vaut $2\mathbf1_{b\le b'}-1$. Le choix des voisinages est uniforme sur cette grille finie.

Choisissons $q$ groupes d'indices de ligne. Le groupe $a$ contient un indice $i_{ab}$ dans chaque voisinage de $\phi_b$. Entre le dernier indice du groupe $a$ et le premier du groupe suivant, réservons un intervalle entier $G_a$, ainsi qu'un dernier intervalle $G_q$ à la fin. On peut imposer à ces intervalles toute longueur fixée à l'avance. Tout intervalle d'entiers suffisamment long visite chacun des voisinages de phases prescrits, par compacité et minimalité de la rotation. Pour un entier $T$ assez grand, choisissons donc dans $T-G_{a'}$ un indice de colonne $k_{a'b'}$ dont la phase est proche de $1/2-t_{b'}$, ceci pour chaque $a',b'$. Les voisinages peuvent être pris disjoints dans chacune des deux familles. On obtient exactement

$$
\mathbf1_{i_{ab}+k_{a'b'}\le T}=\mathbf1_{a\le a'},\qquad
\varepsilon_{i_{ab}+k_{a'b'}}=2\mathbf1_{b\le b'}-1.
$$

Les sommes d'indices appartiennent à $[T-W,T+W]$, où $W$ dépend uniquement des groupes et des intervalles réservés. On peut choisir $T$ après ces groupes et aussi grand que nécessaire.

**Taille d'un mineur.** Prenons $u$ égal localement à $B+\delta\mathbf1_{n\le T}$ sur cette fenêtre, avec $B\ge0$ et $\delta>0$. À des transpositions près dans les deux facteurs, le tableau carré sur la grille est $`(BJ_q+\delta L_q)\otimes(2L_q-J_q)`$. Une perturbation de rang un donne $`s_i(BJ_q+\delta L_q)\ge\delta s_{i+1}(L_q)`$ et $`s_i(2L_q-J_q)\ge2s_{i+1}(L_q)`$ pour $`1\le i<q`$. Les valeurs singulières du produit tensoriel sont les produits deux à deux. En prenant $1\le i,j\le q/2$ et $ij\le q/2$, on trouve $b\asymp q\log q$ valeurs singulières supérieures à $c\delta q$. En dimension $N=q^2$, le carré de la norme de Hilbert–Schmidt de la puissance extérieure d'ordre $b$ est la somme des carrés de tous les mineurs d'ordre $b$. Cette norme domine le produit des $b$ plus grandes valeurs singulières. Un mineur $M$ vérifie donc

$$
|\det M|^{1/b}\ge \frac{c\delta q}{\binom{N}{b}^{1/b}}\ge \frac{c\delta q b}{eN}\ge c'\delta\log q.
$$

Pour obtenir une seule suite, prenons $\delta_j=j^{-2}$ et choisissons $q_j$ tels que $`\delta_j\log q_j\to\infty`$. Réalisons les grilles sur des fenêtres $`[T_j-W_j,T_j+W_j]`$ disjointes, successives et positives. Le profil $`u_n=\sum_{j:T_j\ge n}\delta_j`$ vaut bien $`B_j+\delta_j\mathbf1_{n\le T_j}`$ sur chaque fenêtre, avec $`B_j=\sum_{h>j}\delta_h`$. Le minorant précédent est indépendant de $B_j$ et conclut.

## Énergie au premier défaut d'une récurrence de Padé

**Déduction sur papier.** Soient $\theta>1$ transcendant, $\lambda\ne0$ et $a_n\in\mathbb Z$ tels que les $`r_n=\lambda\theta^n-a_n`$ soient bornés. Soient $`m<M`$ deux tailles consécutives pour lesquelles $`D_m=\det(a_{i+j})_{0\le i,j<m}`$ et $D_M$ sont non nuls. Posons $g=M-m$ et $T=M+m-1$. Il existe des constantes $c,C>0$ dépendant seulement de l'orbite telles que, pour $m+1\le L\le M-1$,

$$
\sum_{n=T-L}^{T}|r_n|^2\ \ge\ c\exp\negthinspace\left[-C\left(\frac{(m+1)^2}{L}+\frac{m\log(2m)}g\right)\right]. \tag{A}
$$

En particulier, dès que $M\ge3(m+1)^2$, une fenêtre de $(m+1)^2+1$ indices finissant en $T$ porte une quantité d'énergie minorée par une constante positive indépendante de $m,M$. Un de ces indices vérifie $|r_n|\ge c'/(m+1)$.

### Un polynôme de prédiction de longueur finie

Pour tout entier $K\ge1$, il existe $`G_K(z)=(1-z)d_K(z)`$ de degré au plus $K$ avec $G_K(0)=1$ et $`\max_{|z|\le1}|G_K(z)|\le\exp(C_0/K)`$, où $C_0$ est absolue. Écrivons $h=K+1$ et

$$
W(e^{it})=1-\left|\frac1h\sum_{j=0}^{h-1}e^{ijt}\right|^2.
$$

Sur $|t|\le2\pi/h$, exprimons $W$ comme $`h^{-2}\sum_{p,q<h}(1-\cos((p-q)t))`$, les indices étant positifs ou nuls. La contribution des couples $|p-q|\le h/2$ est au moins $c h^2t^2$, car $1-\cos v\ge2v^2/\pi^2$ pour $|v|\le\pi$ et $h^{-2}\sum_{|p-q|\le h/2}(p-q)^2\ge c' h^2$. Sur $2\pi/h\le |t|\le\pi$, la somme géométrique normalisée a module au plus $\pi/(h|t|)\le1/2$. Ainsi $-\log W$ s'intègre en $O(1/h)$ sur le premier arc par la substitution $v=ht$, et sur le second par la majoration $C/(h^2t^2)$. Le polynôme trigonométrique $0\le W\le1$ a degré $K$. Sa factorisation scalaire de Fejér–Riesz fournit un facteur polynomial extérieur $G$ de degré au plus $K$ avec $|G|^2=W$ sur le cercle et $G(0)>0$. La formule de Jensen donne $`\log G(0)=\frac12\int\log W\,d\sigma\ge-C/h`$, où $\sigma$ est la mesure de Haar normalisée. Comme $W(1)=0$, le polynôme $G_K=G/G(0)$ a les propriétés voulues. [Dritschel, factorisation de Fejér–Riesz](https://eprints.ncl.ac.uk/69700)

Considérons un polynôme unitaire $P(X)=\prod_{\alpha}(X-\alpha)$ de degré $d$, avec les racines comptées suivant leur multiplicité. À chaque $|\alpha|\le1$, associons $G_K(\alpha z)$. À chaque $|\alpha|>1$, associons $(1-\alpha z)d_K(z/\overline\alpha)$. Sur le cercle le module de ce second facteur vaut $`|\alpha|\,|G_K(z/\overline\alpha)|`$. Leur produit $F$ vérifie

$$
F(0)=1,\quad z^dP(1/z)\mid F(z),\quad \deg F\le dK,\quad
\Vert F\Vert_{L^\infty(\mathbb T)}\le\mathcal M(P)\exp(C_0d/K),
$$

où $\mathcal M(P)=\prod_\alpha\max(1,|\alpha|)$. Pour $\alpha=0$, le facteur réciproque vaut $1$ et le facteur choisi aussi. Parseval donne le même majorant pour la norme $\ell^2$ des coefficients de $F$.

### Application du prédicteur au premier défaut

Pour la forme linéaire $\Lambda(X^n)=a_n$, le polynôme unitaire rationnel $Q_m$ de degré $m$ est caractérisé par $\Lambda(X^jQ_m)=0$ pour $`0\le j<m`$. Le calcul de la prochaine taille de Hankel donne $\Lambda(X^jQ_m)=0$ jusqu'à $j=M-2$ et $`e_m=\Lambda(X^{M-1}Q_m)\ne0`$. Le bloc final, triangulaire après renversement de l'ordre des colonnes, donne $`|D_M|=|D_m|\,|e_m|^g`$. Le dénominateur de $e_m$ en écriture réduite a donc sa puissance $g$ qui divise $D_m$, d'où $`|e_m|\ge |D_m|^{-1/g}`$. Les estimations par les mineurs de la matrice de Hankel et des puissances extérieures de la matrice compagnon donnent

$$
\log |D_m|\le C m\log(2m),\qquad
\mathcal M(Q_m)\le \theta\exp(Cm\log(2m)/g).
$$

La seconde estimation s'obtient sur le corps des rationnels en appliquant les puissances extérieures à $`H_m(g)H_m(0)^{-1}`$, qui est la puissance $g$ de la matrice compagnon. Elle s'applique même pour les petites lacunes. [Identité du premier défaut et bornes de Mahler](Spectre-des-restes.md#lacunes-des-approximants-de-padé-et-énergie-cumulée)

Appliquons le prédicteur à $P=(X-\theta)Q_m$, $d=m+1$, $K=\lfloor L/d\rfloor\ge1$. Notons $B$ le décalage en arrière et $`Q_m^*(z)=z^mQ_m(1/z)`$. On a $`Q_m^*(B)a_T=e_m`$, tandis que $`Q_m^*(B)a_{T-j}=0`$ pour $1\le j\le M-1$, puisque le rang de départ est alors $M-1-j$. Dans la factorisation $`F=Q_m^* H`$, le polynôme $H$ a terme constant $1$ et degré au plus $L\le M-1$. Il vient $`F(B)a_T=e_m`$. La divisibilité par $1-\theta z$ donne $F(B)(\lambda\theta^T)=0$, où $B$ agit sur toute la suite géométrique. Ainsi $`e_m=-\sum_{j=0}^L [z^j]F\,r_{T-j}`$. Cauchy–Schwarz et $\mathcal M(P)=\theta\mathcal M(Q_m)$ donnent (A), car $K\ge L/(2d)$. Le choix $L=(m+1)^2$ donne les deux bornes sur la fenêtre finale.

### Minoration en logarithme itéré pour un module décroissant

**Corollaire sur papier.** Supposons de plus que $|r_n|$ décroisse vers zéro à partir d'un certain rang. Pour tout $N$ assez grand,

$$
E(N)=\sum_{n<N}r_n^2\ge c\log\log N.
$$

La conclusion vaut pour tout codage des signes et toute base transcendante de l'orbite. Elle donne aussi $`\sum_{n<N}\sin^2(\pi\lambda(\pm\theta)^n)\ge c'\log\log N`$ grâce à $`\sin^2(\pi r_n)\sim\pi^2 r_n^2`$ aux rangs où $r_n\ne0$.

**Preuve.** Pour deux tailles non singulières consécutives $`p<M`$ avec $M\ge3(p+1)^2$, la fenêtre finale du premier défaut commence en $M+p-1-(p+1)^2\ge M/2$. Un reste de cette fenêtre a module au moins $c/(p+1)$. Par monotonie, les restes jusqu'à $\lfloor M/2\rfloor$, après le seuil initial de décroissance, ont également ce module minimal. En sommant leurs carrés jusqu'à $\lfloor h/2\rfloor$ pour un entier $1\le h\le M$, il vient $h\le C (p+1)^2(1+E(h))$. Cette dernière inégalité vaut aussi lorsque $M<3(p+1)^2$, alors directement par $h\le M$.

Le critère de Kronecker donne une infinité de tailles non singulières. Prenons $m_1$ parmi elles assez grand puis $m_{j+1}$ la première qui soit $\ge2m_j$. Pour $J$ le dernier indice avec $2m_J\le N$, on a $J\le C E(N)$. En effet, chaque taille $m_j$ assez grande porte une masse $`\sum_n w_{m_j}(n)r_n^2/m_j`$ minorée par une constante sur $[0,2m_j)$, où $w_m(n)=\max(0,\min(n+1,2m-1-n))$. La somme en $j$ des poids $`w_{m_j}(n)/m_j`$ est au plus $4$ pour tout $n$. [Énergie portée par les tailles espacées](Spectre-des-restes.md#lacunes-des-approximants-de-padé-et-énergie-cumulée)

Le prédécesseur $p$ de $M=m_{j+1}$ appartient à $`[m_j,2m_j)`$. Pour $`j<J`$, l'inégalité sur $h=M$ donne $`m_{j+1}\le C m_j^2(1+E(N))`$. Pour $j=J$, prenons $h=\min(N,m_{J+1})$. Comme $N<2m_{J+1}$, cela donne $N\le C' m_J^2(1+E(N))$. En itérant ces inégalités après passage au logarithme, on obtient

$$
\log N\le 2^J\bigl(\log m_1+\log(C'(1+E(N)))\bigr).
$$

Par $J\le C E(N)$, le logarithme du membre de droite est $O(1+E(N))$. Cela prouve le corollaire.

## Discrépance des signes du sinus et modules décroissants

À l'ordonnée initiale, écrivons $s_n=\sin(\pi\lambda x^n)$, $`u_n=|s_n|`$ et $`s_n=\sigma_nu_n`$ avec $`\sigma_n\in\{-1,1\}`$. Sur la queue où $r_n\to0$, on a $`\sigma_n=\chi^n(-1)^{a_n}\mathrm{sgn}(r_n)`$ aux rangs où $u_n>0$. Posons

$$
\omega_N=\sup_{b\ge a\ge N}\left|\sum_{n=a}^b s_n\right|,\qquad
D(N)=\max_{[a,b]\subset[N,2N)}\left|\sum_{n=a}^b\sigma_n\right|.
$$

**Critère sur papier.** Supposons que $`\sum_n s_n`$ converge et que $u_n$ décroît vers zéro à partir d'un certain rang. Si $D(N)\ge c\sqrt N$ pour une constante $c>0$ et tout $N$ dyadique assez grand, alors $\theta=|x|$ est de Pisot et la série converge absolument. Inversement, sous les mêmes hypothèses de convergence et de décroissance, une base transcendante impose $D(N)=o(\sqrt N)$ le long d'une infinité de tailles dyadiques qui précèdent un bloc d'énergie minorée.

Si $u_n$ s'annule à un rang assez grand, la décroissance le rend nul sur la queue et le critère quadratique de Pisot s'applique directement. Sinon, sur chaque intervalle $[a,b]$ de la queue, la sommation d'Abel sur les suffixes donne

$$
\sum_{n=a}^b\sigma_n
=\frac1{u_a}\sum_{n=a}^b s_n
+\sum_{j=a+1}^b\left(\frac1{u_j}-\frac1{u_{j-1}}\right)\sum_{n=j}^b s_n.
$$

Si $u$ décroît, les coefficients de droite sont positifs ou nuls et leur somme vaut $1/u_b$. Il en résulte $`D(N)u_{2N}\le\omega_N`$. En particulier,

$$
D(N)^2\sum_{2N\le n<4N}s_n^2\le 2N\omega_N^2.
$$

Le critère de Cauchy donne $\omega_N\to0$. Si $D(N)\ge c\sqrt N$, l'énergie du bloc suivant tend donc vers zéro. Or, pour une base transcendante, une infinité de blocs dyadiques ont une énergie supérieure à une constante positive. Cela donne à la fois la conclusion et l'assertion inverse. Une fois la base algébrique, les restes tendant vers zéro assurent le caractère de Pisot et la convergence absolue. [Minoration de Hankel sur les blocs dyadiques](../Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe) · [Classification algébrique](../Recherche.md#théorèmes-publiés)

**Variante à variation logarithmique bornée.** Sur un bloc où tous les $u_n$ sont strictement positifs, notons

$$
A_N=\max_{N\le n<2N}u_n,\qquad
V_N=\sum_{N\le n<2N-1}|\log u_{n+1}-\log u_n|.
$$

La formule d'Abel donne encore

$$
D(N)\le \frac{\omega_N}{A_N}e^{V_N}(1+V_N).
$$

En effet, $`1/u_n\le e^{V_N}/A_N`$ sur le bloc. L'inégalité des accroissements finis, appliquée à $t\mapsto e^{-t}$, majore la variation totale de $1/u_n$ par $`V_Ne^{V_N}/A_N`$. Si les $V_N$ sont bornés et $D(N)\ge c\sqrt N$ pour les tailles dyadiques assez grandes, alors $A_N=o(N^{-1/2})$. L'énergie tend cette fois vers zéro sur le bloc même. Cette variante permet des oscillations du module à l'intérieur du bloc.

### Signes de Rudin–Shapiro

Soit $\varepsilon_n=(-1)^{R(n)}$, où $R(n)$ compte les occurrences du motif $11$ dans l'écriture binaire de $n$, y compris celles qui se chevauchent. Pour $d\ge1$, sur un bloc aligné $[b2^d,(b+1)2^d)$, l'empilement des bits de $b$ et des $d$ bits du rang local $j$ donne

$$
\varepsilon_{b2^d+j}=\varepsilon_b\varepsilon_j(-1)^{(b\bmod 2)\delta_d(j)},\qquad 0\le j<2^d,
$$

où $\delta_d(j)$ est le bit de poids $2^{d-1}$ de $j$. Appelons $A_d$ la somme des $\varepsilon_j$ sur $0\le j<2^d$, et $B_d$ la somme des $`(-1)^{\delta_d(j)}\varepsilon_j`$ sur le même intervalle. En séparant les mots de longueur $d+1$ suivant leur premier bit, on trouve

$$
A_{d+1}=A_d+B_d,\qquad B_{d+1}=A_d-B_d,
$$

avec la convention $`A_0=B_0=1`$, qui donne $A_1=2$ et $B_1=0$. En itérant par deux, on obtient $`A_{2m}=B_{2m}=2^m`$. Ainsi tout bloc aligné de longueur $4^m$ a une somme de module $2^m$. Pour tout $N$ assez grand, choisissons la plus grande puissance $4^m\le N/2$. L'intervalle $[N,2N)$ contient un bloc aligné de cette longueur et $`4^m>N/8`$.

**Corollaire sur papier.** Si les signes $\sigma_n$ du sinus coïncident avec ceux de Rudin–Shapiro, à $o(\sqrt N)$ désaccords près sur chaque bloc dyadique $[N,2N)$, alors $D(N)\ge\sqrt{N/8}-o(\sqrt N)$. En effet, chaque désaccord change une somme de signes d'au plus $2$. La convergence ordinaire entraîne donc la convergence absolue lorsque les modules décroissent ou lorsque leur variation logarithmique par bloc est bornée. Le codage porte sur le signe du sinus, qui contient le masque de parité des arrondis.

### Un modèle au-dessous du seuil $\sqrt N$

Pour tout $0\le\beta<1/2$, choisissons une suite de signes constante sur des blocs successifs numérotés par $j\ge1$, de longueur $L_j=\lceil j^{\beta/(1-\beta)}\rceil$ et de signe $(-1)^j$. Le début du $j$-ième bloc est d'ordre $j^{1/(1-\beta)}$ et sa longueur est donc d'ordre $N^\beta$ lorsqu'il rencontre $[N,2N)$ et que $N$ est grand. La somme sur une suite de blocs complets est une somme alternée de longueurs croissantes, de module au plus la plus grande de ces longueurs. En ajoutant les deux éventuels fragments aux extrémités, on obtient $D(N)=O(N^\beta)$. Comme les blocs qui rencontrent l'intervalle ont une longueur $o(N)$, l'intervalle contient un bloc complet qui donne la borne inférieure du même ordre. Les sommes de signes depuis l'origine sont elles aussi $O(N^\beta)$.

Avec $`s_n=\sigma_n/\sqrt{n+1}`$, ces bornes donnent la convergence de $`\sum_n s_n`$ par sommation d'Abel, car $\beta<1/2$. Pourtant $`\sum_{N\le n<2N}s_n^2\to\log 2`$. Ces suites abstraites montrent qu'une minoration de discrépance d'ordre $N^\beta$ pour $\beta<1/2$ ne suffit pas pour l'argument analytique.

En prenant un masque constant, elles correspondent aux phases libres $`r_n=\arcsin(s_n)/\pi`$. Pour $\beta>0$, les différences $`r_{n+1}-r_n`$ sont de carré sommable. Hors des changements de signe, le module décroissant a variation totale finie. Aux changements situés aux rangs d'ordre $j^{1/(1-\beta)}$, le carré du saut est $O(j^{-1/(1-\beta)})$. Pour $\beta=0$, ce sont les sommes $`r_{n+1}+r_n`$ qui sont de carré sommable par décroissance des modules. Si ces phases étaient les restes d'une orbite commune, la différence ou la somme serait le reste du multiplicateur non nul $\lambda(\theta-1)$ ou $\lambda(\theta+1)$. Le critère de Pisot imposerait alors l'énergie finie des restes initiaux, en contradiction avec la limite dyadique. [Critères de Pisot](../Recherche.md#théorèmes-publiés)
