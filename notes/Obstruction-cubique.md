# Changements d'ordonnée au seuil cubique

**Déduction sur papier.** Écrivons $`(Su)_n=u_{n+1}`$. Pour chaque entier $L\ge1$, il existe une même suite réelle explicite $r_n=O((n+1)^{-1/3})$ telle que, pour tout masque $`p_n\in\{-1,1\}`$ de période divisant $L$, tout polynôme non nul $Q$ à coefficients réels algébriques et tout $`t\in\mathbb R\setminus\{0\}`$,

$$
\sum_{n<N}p_n\sin\bigl(t(Q(S)r)_n\bigr)
=c_{p,Q,t}\log N+C_{p,Q,t}+o(1),\qquad c_{p,Q,t}\ne0. \tag{1}
$$

Pour chaque $`V\in\mathbb C[X]\setminus\{0\}`$, $h\ge1$ et $j\ge0$, la même suite vérifie

$$
\sum_{N\le n<2N}|(V(S)r)_{hn+j}|^2\longrightarrow+\infty. \tag{2}
$$

Le lien avec une orbite précise la portée de (1). Si $`\lambda\theta^n=a_n+r_n`$ avec $a_n\in\mathbb Z$, alors, pour tout $Q\in\mathbb Z[X]$ et $\chi=\pm1$,

$$
\sin\bigl(2\pi\lambda Q(\theta)(\chi\theta)^n\bigr)
=\chi^n\sin\bigl(2\pi(Q(S)r)_n\bigr).
$$

Ainsi $L=2$ teste simultanément les deux signes de l'abscisse et **toutes** ces ordonnées. À l'ordonnée $\pi\lambda Q(\theta)$, le masque vaut $`\chi^n(-1)^{(Q(S)a)_n}`$. L'énoncé sur les masques s'applique si sa période finale divise le $L$ choisi. L'identité arithmétique pour les ordonnées utilise les coefficients entiers de $Q$. Le passage aux coefficients algébriques dans (1) concerne la suite abstraite. Sa réalisation comme suite d'erreurs d'une orbite géométrique demeure une condition arithmétique supplémentaire.

Le modèle appartient à $\ell^s$ pour chaque $s>3$. À toute vitesse $O(n^{-1/3-\varepsilon})$, la sommabilité cubique donne au contraire la convergence des sinus des différences premières en télescopant le terme linéaire. L'exemple décrit donc exactement ce qui peut arriver au seuil $O(n^{-1/3})$ si l'on retient la vitesse des erreurs, la condition (2) et les changements d'ordonnée à coefficients entiers. [Critère de changement d'ordonnée et sa preuve Lean](../Recherche.md#résultats-vérifiés-par-lean)

## Construction et dérive des sommes

Prenons $z=(1+i\pi)/(1-i\pi)$ et écrivons $z=e^{i\alpha}$. Alors $|z|=1$ et $z$ est transcendant puisque $\pi$ s'exprime par une fraction rationnelle en $z$ sur $\mathbb Q(i)$. En particulier $\alpha/\pi$ est irrationnel. Posons

$$
w_n=(n+1)^{-1/3},\quad b_n=\log(n+2)/\sqrt{n+1},\quad
d_n=b_n\cos(\alpha n^2),\qquad H_n=L\thinspace\mathbf1_{L\mid n}.
$$

La suite cherchée est

$$
r_n=w_n\mathrm{Re}\bigl(z^n+(1+i)H_nz^{2n}\bigr)+d_{n+L}-d_n.
$$

La borne de l'énoncé suit de $`b_n=o(w_n)`$. On peut remplacer un préfixe fini par zéro pour obtenir $|r_n|<1/2$ à tous les rangs.

Pour $`Q(X)=\sum_k q_kX^k`$ réel, posons

$$
A=Q(z),\quad B_n=(1+i)\sum_k q_k H_{n+k}z^{2k},\qquad
g_n=\mathrm{Re}\bigl(Az^n+B_nz^{2n}\bigr).
$$

Le coefficient $B_n$ est $L$-périodique. En remplaçant $w_{n+k}$ par $w_n$ à un coût $O_Q((n+1)^{-4/3})$, on obtient

$$
(Q(S)r)_n=w_ng_n+\big((S^L-1)Q(S)d\big)_n+O_Q((n+1)^{-4/3}).
$$

La série de ses termes linéaires pondérés par $p_n$ converge. En effet, la partie en $d$ télescope après sommation sur les $L$ classes et $Q(S)d$ tend vers zéro. Sur chacune de ces classes les deux fréquences de $g_n$ ont des sommes partielles bornées, puisque $z^L$ et $z^{2L}$ diffèrent de $1$. La décroissance de $w_n$ permet de conclure par sommation d'Abel.

Dans le cube, remplacer $`(Q(S)r)_n`$ par $`w_ng_n`$ coûte au plus $`O_Q(w_n^2 b_n+w_n^2(n+1)^{-4/3})`$ à partir d'un certain rang, par $`b_n=o(w_n)`$. Cette majoration est sommable puisque $`w_n^2 b_n=O((n+1)^{-7/6}\log(n+2))`$. Le reste d'ordre cinq du développement du sinus est également sommable, par $`\sum_n w_n^5<\infty`$. Il suffit donc de calculer la moyenne $m$ de $`p_n g_n^3`$. Sur une classe de $n$ modulo $L$, les seuls triplets de fréquences de somme nulle sont $(1,1,-2)$ et $(-1,-1,2)$ et leurs permutations. Les autres fréquences ont des sommes partielles bornées sur cette classe. La contribution constante du cube y est $(3/4)\mathrm{Re}(A^2\overline{B_n})$. Puisque $`L^{-1}\sum_{n\bmod L}p_n H_{n+k}=p_{-k\bmod L}`$, la moyenne totale vaut

$$
m=\frac34\mathrm{Re}\left[(1-i)Q(z)^2\sum_k q_k p_{-k\bmod L} z^{-2k}\right]. \tag{3}
$$

L'écart $`p_ng_n^3-m`$ a des sommes partielles bornées, les parties constantes sur chaque classe ayant une moyenne totale nulle après soustraction de $m$. La série de ces écarts pondérés par $w_n^3=1/(n+1)$ converge. Comme $`\sum_{n<N}1/(n+1)-\log N`$ a une limite, (1) suit avec $c_{p,Q,t}=-t^3m/6$.

Pour vérifier que $m\ne0$, posons $`R(X)=Q(X)^2\sum_k q_k p_{-k\bmod L}X^{-2k}`$. C'est un polynôme de Laurent non nul à coefficients réels algébriques, car les signes sont tous non nuls et les exposants de la dernière somme sont distincts. Le polynôme de Laurent

$$
U(X)=(1-i)R(X)+(1+i)R(X^{-1})
$$

est non nul. Sinon, en séparant les parties réelles et imaginaires de ses coefficients, on obtiendrait simultanément $R(X^{-1})=-R(X)$ et $R(X^{-1})=R(X)$. Comme $U$ a des coefficients algébriques et que $z$ est transcendant, $U(z)\ne0$. Sur le cercle unité, $U(z)=2\mathrm{Re}((1-i)R(z))$, d'où la non-annulation annoncée.

## Énergie des décalages sur chaque progression

Fixons $`V\in\mathbb C[X]\setminus\{0\}`$ et $h,j$ comme en (2). Écrivons $`V(X)(X^L-1)=\sum_k v_kX^k`$. Par le théorème des accroissements finis, $`b_{m+k}=b_m+O_k(\log(m+2)/(m+1)^{3/2})`$. La contribution de $d$ au rang $m=hn+j$ est donc

$$
b_{hn+j}\sum_k v_k\cos\bigl(\alpha(hn+j+k)^2\bigr)
+O_{V,h,j,L}\bigl(\log(n+2)/(n+1)^{3/2}\bigr).
$$

Pour deux indices $k,l$, le produit des cosinus contient les phases somme et différence. La phase somme a un coefficient quadratique $2\alpha h^2$ de rapport irrationnel à $2\pi$. Pour $k\ne l$, la phase différence a un coefficient linéaire $2\alpha h(k-l)$ de rapport également irrationnel à $2\pi$. Le théorème de Weyl donne une moyenne nulle pour ces caractères. Sur la diagonale $k=l$, la phase différence est nulle. Le carré du module de la somme des cosinus pondérés par $v_k$ a donc pour moyenne $`\frac12\sum_k|v_k|^2>0`$. [Weyl, *Über die Gleichverteilung von Zahlen mod. Eins*, 1916](https://doi.org/10.1007/BF01475864)

Par sommation d'Abel sur $[N,2N)$ et $b_{hn+j}^2\sim(\log n)^2/(hn)$, l'énergie de la contribution de $d$ est équivalente à

$$
\frac{\log 2}{2h}\left(\sum_k |v_k|^2\right)(\log N)^2. \tag{4}
$$

En effet, la somme des fluctuations de moyenne nulle jusqu'à $T$ vaut $o(T)$. Sur le bloc dyadique, la contribution pondérée de ces fluctuations est donc $o(\log^2 N)$. L'erreur de remplacement de $b_{m+k}$ a une norme quadratique $O(\log N/N)$ sur ce bloc.

Pour la première composante de $r$, remplaçons encore $w_{hn+j+k}$ par $w_{hn+j}$. L'erreur a une norme quadratique $O(N^{-5/6})$ sur le bloc. Sur chaque classe de $n$ modulo $L$, le signal restant, divisé par $w_{hn+j}$, est une combinaison de $z^{hn},z^{-hn},z^{2hn},z^{-2hn}$. En restriction à cette classe, ces quatre caractères ont des fréquences distinctes car $z$ est transcendant. Si au moins une de ces combinaisons a un coefficient non nul, l'orthogonalité en moyenne des caractères montre que l'énergie de la première composante sur le bloc est de l'ordre de $N^{1/3}$. Sa norme domine celle de (4), ce qui donne (2) par l'inégalité triangulaire inverse. Si toutes les combinaisons sont nulles, seule reste l'erreur de remplacement de $w_{hn+j+k}$, dont la norme est négligeable devant celle de (4). Cela établit aussi (2) dans ce cas, y compris pour les filtres complexes qui annulent toutes les fréquences du premier signal sur la progression considérée.

## Un même modèle pour tous les masques périodiques

Il existe une seule suite $r_n=O((n+1)^{-1/3})$ pour laquelle les sommes partielles de (1) sont **non bornées** pour tout masque finalement périodique, tout $Q$ réel algébrique non nul et tout $t\ne0$. Cette assertion porte sur les sommes signées. L'estimation d'énergie (2) a été démontrée pour le modèle à $L$ fixé.

Énumérons les couples formés d'un masque périodique et d'un polynôme non nul à coefficients réels algébriques en donnant à chacun une infinité d'occurrences. Au stade $m\ge1$, prenons pour $L$ la période du masque courant et utilisons, à ses indices d'origine, le modèle de la première partie divisé par $1+L$. Sa majoration $O((n+1)^{-1/3})$ est maintenant indépendante de $L$, car $|H_n|\le L$ et $b_{n+k}\ll(n+1)^{-1/3}$ uniformément en $k\ge0$.

Si la nouvelle portion commence au rang $U$, les sommes de ses termes entre $U$ et $M$ ont, pour chaque $t$, la dérive de (1) avec $t$ remplacé par $t/(1+L)$. La différence entre ces sommes et $-m_0(t/(1+L))^3\log M/6$, où $m_0$ est la moyenne non nulle de (3), reste bornée **uniformément** pour $1/m\le|t|\le m$ à ce stade fixé. En effet, le terme linéaire a des sommes partielles bornées, les écarts cubiques pondérés aussi, et le reste de Taylor d'ordre cinq est absolument sommable uniformément sur tout compact en $t$. Choisissons donc $`M>U`$ assez grand pour que l'excursion ait un module au moins $m$ sur tout cet ensemble de $t$. Recopions les valeurs du modèle jusqu'à $M+\deg Q$ inclus. Tous les termes testés entre $U$ et $M$ sont alors définitivement fixés. Le stade suivant peut commencer à $M+\deg Q+1$.

Pour chaque couple et chaque $t\ne0$, les excursions sur les segments ainsi conservés prennent des modules arbitrairement grands, ce qui impose des sommes partielles non bornées. Une modification finie du masque change ces sommes d'une constante à partir d'un certain rang et donne la version finalement périodique.

Les assertions de cette note sont établies sur papier. Elles isolent le rôle qu'une future preuve de la réciproque devra faire jouer à l'approximation géométrique par des entiers. L'existence d'une base transcendante homocline et celle d'un point de convergence conditionnelle restent ouvertes dans le projet.
