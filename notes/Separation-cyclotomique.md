# Séparation cyclotomique et lacunes des déterminants de Hankel

**Déduction sur papier.** Soient $\theta>1$ transcendant et $\lambda\ne0$ réel algébrique sur $\mathbb Q(\theta)$. Supposons qu'il existe des entiers $a_n$ tels que $`r_n=\lambda\theta^n-a_n\to0`$. Écrivons $`D_j=\det(a_{u+v})_{0\le u,v<j}`$. Pour deux indices consécutifs $`m<M`$ de déterminants $D_j$ non nuls, on a, lorsque $m\to\infty$,

$$
\boxed{\quad\log M \ll (m\log(2m))^{2/3}.\quad}
$$

Les constantes peuvent aussi dépendre du choix des termes initiaux $a_n$. L'énoncé vaut en particulier pour $\lambda=1$. Il donne une condition nécessaire sur les approximations entières de l'orbite. La question de l'existence d'une telle orbite transcendante reste ouverte. Cette déduction est rédigée sur papier et sa vérification par Lean reste à faire.

## Données fournies par les lacunes

Il suffit de travailler sur les suites de lacunes vérifiant $\log M/\log(2m)\to\infty$. En effet, une suite le long de laquelle le quotient de $\log M$ par la borne annoncée tendrait vers l'infini vérifie cette condition.

Sur une telle suite, la construction de Padé du projet fournit un polynôme unitaire $Q_m\in\mathbb Z[X]$ de degré $m$, et le facteur minimal $P$ de sa racine dominante $\beta_m>1$. Posons $d=\deg P$ et notons $\mathcal M(P)=\prod_{P(\alpha)=0}\max(1,|\alpha|)$ sa mesure de Mahler. Il existe des constantes $H,c,C>0$ fixes telles que, pour $m$ assez grand, $\log\mathcal M(P)\le H$ et au moins $k\ge cd$ racines distinctes $\gamma$ de $P$ vérifient

$$
|\gamma|=1,\qquad |\gamma-\zeta_\gamma|\le\delta,\qquad
\delta=\frac{Cm\log(2m)}M,
$$

où chaque $\zeta_\gamma$ est une racine de l'unité et un zéro de $Q_m/P$. C'est ici qu'intervient l'hypothèse algébrique sur $\lambda$. Puisque $P$ est irréductible et $\beta_m>1$, aucune de ses racines n'est de torsion. [Données des approximants et preuve sur papier dans le projet](Spectre-des-restes.md#degré-du-facteur-dominant-et-longueur-dun-préfixe-exact)

## Un résultant pour tous les ordres

Soit $I$ l'ensemble des ordres distincts des $\zeta_\gamma$. Le produit $`F=\prod_{q\in I}\Phi_q`$ des polynômes cyclotomiques associés divise $Q_m/P$. Posons $s=\deg F=\sum_{q\in I}\varphi(q)\le m$ et $B=\max_{|z|=1}|F(z)|$.

Pour tout $\varepsilon>0$,

$$
\log B\ll_\varepsilon m^{1/2+\varepsilon}. \tag{1}
$$

En effet, $\varphi(q)^2/q=\prod_{p^a\parallel q}p^{a-2}(p-1)^2\ge1/2$, donc $q\le 2m^2$. Si $\tau(q)$ est le nombre de diviseurs de $q$, on a $\varphi(q)\ge q/\tau(q)$ et $\tau(q)\ll_\eta q^\eta$ pour tout $\eta>0$. La seconde borne résulte de $a+1\le 2^a\le p^{\eta a}$ pour $p\ge2^{1/\eta}$ et de $\sup_{a\ge0}(a+1)/p^{\eta a}<\infty$ aux autres premiers. Si $t=|I|$ et $0<\eta<1$, alors $`m\gg_\eta\sum_{j=1}^t j^{1-\eta}\gg_\eta t^{2-\eta}`$. Sur le cercle $|z|=1+1/q$, pour tout $j\mid q$ on a $1/q\le |z^j-1|\le e+1$. La formule $`\Phi_q(z)=\prod_{j\mid q}(z^j-1)^{\mu(q/j)}`$ et le principe du maximum donnent

$$
\log\max_{|z|=1}|\Phi_q(z)|\le \tau(q)\log((e+1)q).
$$

En sommant sur $I$, on obtient $\log B\ll_\eta m^{1/(2-\eta)+2\eta}\log(2m)$. Prendre $\eta$ assez petit donne (1).

Les coefficients de $F$ sont de module au plus $B$ par la formule de Cauchy. Ainsi $|F'|\le s(s+1)B/2\le m^2B$ dans le disque unité. Pour chacune des $k$ racines proches, l'intégration sur le segment de $\zeta_\gamma$ à $\gamma$ donne $|F(\gamma)|\le m^2 B\delta$. Sur tout le plan, $|F(z)|\le B\max(1,|z|)^s$, par le principe du maximum appliqué à $F$ et à $z^sF(1/z)$. Le résultant de $P$ et $F$ est un entier non nul. En prenant le produit sur tous les conjugués de $\beta_m$, il vient

$$
1\le|\mathrm{Res}(P,F)|
\le (m^2\delta)^k B^d\mathcal M(P)^s.
$$

Comme $k\ge cd$, on en déduit

$$
\log M\ll_{\varepsilon,\theta,\lambda} m^{1/2+\varepsilon}+\frac{m}{d}. \tag{2}
$$

## Un multiple cyclotomique de degré au plus double

**Déduction sur papier.** Pour tout ensemble fini non vide $I$ d'ordres et $s=\sum_{q\in I}\varphi(q)$, il existe un produit de polynômes cyclotomiques $G\in\mathbb Z[X]$ tel que

$$
\prod_{q\in I}\Phi_q\mid G,\qquad \deg G\le 2s,\qquad
\log\max_{|z|=1}|G(z)|\le C\sqrt{s}
$$

avec $C$ absolue. Le changement de polynôme permet de supprimer la perte $s^\varepsilon$ dans le résultant. Aucune hypothèse sur la répartition des ordres choisis dans $I$ n'est nécessaire.

Pour $q\ge1$, soit $j(q)$ le plus petit entier $j\ge1$ tel que

$$
T_j(q)=\prod_{\substack{p\mid q\\
p>j}}(1-1/p)^{-1}\le2,
\qquad b(q)=\prod_{\substack{p\mid q\\
p\le j(q)}}p.
$$

Le polynôme $`G_q(X)=\Phi_{b(q)}(X^{q/b(q)})`$ s'annule en toute racine primitive d'ordre $q$, puisque sa puissance $q/b(q)$ est d'ordre $b(q)$. Tous ses zéros sont des racines de l'unité. Son degré vaut $\varphi(q)T_{j(q)}(q)\le2\varphi(q)$, y compris pour $b(q)=1$. Pour $j=j(q)$, la majoration sur le cercle utilisée dans (1) donne

$$
\log\Vert G_q\Vert_\infty\le\tau(b(q))\log((e+1)b(q))\le C 2^j (1+j\log(2j)).
$$

Pour chiffrer le coût de ces facteurs, pour tout $l\ge1$ et $X\ge1$ on a

$$
\sum_{q\le X}T_l(q)^{8l}\le C_0 X.
$$

En effet, en développant le produit de $1+((1-1/p)^{-8l}-1)$ sur les premiers $`p>l`$ qui divisent $q$, puis en comptant les multiples de chaque diviseur sans facteur carré, on majore le quotient par $X$ par

$$
\prod_{p>l}\left(1+\frac{(1-1/p)^{-8l}-1}{p}\right).
$$

Pour $`p>l`$, l'inégalité $-\log(1-1/p)\le 2/p$ donne $(1-1/p)^{-8l}-1\le C_1 l/p$, car $16l/p\le16$. Ainsi le logarithme du produit est au plus $`C_1 l\sum_{k>l}k^{-2}\le C_1`$. Il s'ensuit que $`\#\{q\le X:j(q)>l\}\le C_0 X 2^{-8l}`$.

Dans la classe $j(q)=j$, la $i$-ième valeur de $q$ choisie dans $I$ est donc au moins $`c i\,2^{8(j-1)}`$ pour $j\ge2$. La même borne avec une constante absolue vaut pour $j=1$ par $q_i\ge i$. D'autre part $q/\varphi(q)\le 2\prod_{2\le k\le j}(1-1/k)^{-1}=2j$. Si $N_j$ est le nombre d'ordres choisis dans cette classe, leur coût en degrés est au moins $c 2^{8(j-1)}N_j^2/j$. En particulier $`N_j\le C\sqrt{sj}\,2^{-4(j-1)}`$. La somme sur $j$ du coût $`N_j\log\|G_q\|_\infty`$ majoré ci-dessus est $O(\sqrt s)$. Le produit des $G_q$ donne le polynôme annoncé, puisque les $\Phi_q$ demandés sont premiers entre eux.

**Application aux lacunes.** Reprenons les $k\ge cd$ paires du début et appliquons le résultant à $G$. Il est non nul car $P$ n'a aucune racine de l'unité. La majoration de la dérivée coûte désormais $`(2m)^2\|G\|_\infty`$ et le terme de Mahler est au plus $\mathcal M(P)^{2m}$. La même multiplication donne donc

$$
\boxed{\ \log M\ll_{\theta,\lambda} \sqrt{m}+m/d\ }
$$

sur les suites superpolynomiales considérées. La constante peut dépendre des arrondis initiaux. Plus précisément on peut remplacer $\sqrt m+m/d$ par $\log(2m)+\sqrt s+s/d$ avec $s$ le coût des seuls ordres rencontrés. Ce contrôle est particulièrement utile lorsqu'une seconde estimation augmente avec le degré $d$.

## Une seule paire et deux logarithmes

Fixons une racine $\gamma$ parmi les $k$ et posons $q=\mathrm{ord}(\zeta_\gamma)$. Alors $|\gamma^q-1|\le q\delta$. Prenons $\log\gamma=i t$ avec $`-\pi<t\le\pi`$, puis $b$ l'entier le plus proche de $qt/(2\pi)$. La forme $\Lambda=q\log\gamma-2b\log(-1)$, avec $\log(-1)=i\pi$, est imaginaire pure, non nulle, de module au plus $\pi$. Ainsi

$$
q\delta\ \ge\ |\gamma^q-1|
=|e^\Lambda-1|\ \ge\ \frac2\pi|\Lambda|.
$$

**Théorème publié utilisé.** Dans la borne explicite de Baker et Wüstholz à deux logarithmes, la constante est $O(d^4\log(2d))$ pour le corps $\mathbb Q(\gamma)$ de degré $d$. Si $h$ désigne la hauteur logarithmique absolue, chaque nombre $\alpha$ apporte le facteur $\max(h(\alpha),|\log\alpha|/d,1/d)$. Le facteur de la forme linéaire entière en les deux logarithmes est au plus $O(\log(2q))$, puisque ses coefficients $q$ et $-2b$ sont de module au plus $2q$. Plus précisément, la normalisation projective des auteurs donne $\max(d^{-1},\log(\max(q,|2b|)/\gcd(q,|2b|)))$. [Baker et Wüstholz, *Logarithmic forms and group varieties*, J. reine angew. Math. 442 (1993), 19–62](https://doi.org/10.1515/crll.1993.442.19) · [Baker et Wüstholz, *Logarithmic Forms and Diophantine Geometry*, §7.2, théorème 7.1, p. 152](https://doi.org/10.1017/CBO9780511542862.008)

Les deux facteurs associés aux nombres sont $O_H(1/d)$, car $d h(\gamma)=\log\mathcal M(P)\le H$ et $h(-1)=0$. Par conséquent

$$
-\log|\Lambda|\ll_H d^2\log(2d)\log(2q).
$$

En utilisant $q\le2m^2$ et la définition de $\delta$, on obtient

$$
\log M\ll_{\theta,\lambda}d^2\log(2d)\log(2m). \tag{3}
$$

Prenons $\varepsilon=1/10$ dans (2) et posons $D=(m/\log^2(2m))^{1/3}$. Pour $d\ge D$, (2) donne $\log M\ll (m\log(2m))^{2/3}$. Pour $`d<D`$, (3) donne la même borne puisque $d\le m$. L'exposant $2/3$ sur $\log(2m)$ provient de deux facteurs logarithmiques dans (3), l'un en $d$ et l'autre en $q$. La normalisation projective du théorème 7.1 permet de garder ce dernier facteur au premier degré.
