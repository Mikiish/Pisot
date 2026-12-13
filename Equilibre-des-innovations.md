# Équilibre des innovations à l'ordonnée initiale

Soient $\theta=|x|>1$, $\chi=\operatorname{sgn}(x)$ et $\lambda=|y|/\pi>0$. Par imparité on étudie $y=\pi\lambda$. Écrivons $\lambda\theta^n=a_n+r_n$, où $a_n$ est un entier le plus proche, et posons $p_n=\chi^n(-1)^{a_n}$. Le terme de la série est $s_n=p_n\sin(\pi r_n)$. Si la série converge, alors $r_n\to0$ et les $a_n$ sont strictement positifs à partir d'un certain rang.

## Un test sur tout intervalle d'indices

**Proposition sur papier.** Fixons un pas entier $h\ge1$, posons $t=\theta^h$ et

$$e_n=a_{n+2h}-\frac{a_{n+h}^2}{a_n},\qquad
\delta_h=(1-t^{-1})^{-2}-1=\frac{2t-1}{(t-1)^2}.$$

Si $\sum_n s_n$ converge, il existe $\varepsilon_N\to0$ et $\gamma_N\to0$, positives et dépendant de $h$, telles que pour tout $M\ge N$ sur la queue

$$\left|\sum_{n=N}^M p_n e_n\right|
\le(\delta_h+\varepsilon_N)\sum_{n=N}^M|e_n|+\gamma_N. \tag{1}$$

Si $p_{n+h}=\eta p_n$ à partir d'un certain rang pour un $\eta\in\{-1,1\}$, la même estimation vaut avec $\delta_h$ remplacé par zéro.

En cas de convergence conditionnelle, $\sum_n|e_n|=\infty$ pour chaque $h$. En particulier, si $t>2+\sqrt2$, les parties positive et négative de $p_ne_n$ ont toutes deux une somme infinie. Plus précisément, sur toute suite d'intervalles dont le début tend vers l'infini et dont la masse $\sum|e_n|$ reste minorée par une constante strictement positive, chacune des deux parties porte en limite inférieure au moins la fraction $(1-\delta_h)/2$ de cette masse. Ainsi, sur les intervalles où $p_ne_n$ garde un seul signe, la masse tend uniformément vers zéro. Les grandes valeurs de $h$ imposent une fraction proche de $1/2$ aux deux signes. Les tests utilisent les trois entiers $a_n,a_{n+h},a_{n+2h}$ et conservent la parité de l'ordonnée $y=\pi\lambda$.

### Preuve

Notons $S$ le décalage $(Sr)_n=r_{n+1}$ et posons

$$d_n=\frac{(a_{n+h}-t a_n)^2}{a_n},\qquad f_n=e_n+d_n.$$

En développant le carré, on obtient $f_n=((S^h-t)^2a)_n=-((S^h-t)^2r)_n$. Le numérateur de $d_n$ est borné puisque $a_{n+h}-t a_n=t r_n-r_{n+h}$. Comme $a_n\sim\lambda\theta^n$, on a $d_n=O_h(\theta^{-n})$. De plus $f_n\to0$. Sur les suites bornées, les deux séries géométriques qui inversent $t-S^h$ donnent, avec $\alpha_j=(j+1)t^{-j}$,

$$-t^2 r_n=\sum_{j\ge0}\alpha_j f_{n+jh},\qquad
\alpha_0=1,\qquad \sum_{j\ge1}\alpha_j=\delta_h. \tag{2}$$

Posons $w_n=p_n\,\sin(\pi r_n)/(\pi r_n)$ en prolongeant le quotient par $1$ en zéro. Ainsi $|w_n|\le1$, $w_n-p_n\to0$ et $\pi w_n r_n=s_n$. On prolonge $w$ par zéro aux indices négatifs. Pour $k\ge0$, posons $b_k=\sum_{j\ge0}\alpha_jw_{k-jh}$. Pour $I=[N,M]\cap\mathbb N$, la formule (2) donne

$$\left|\sum_{k\in I} b_k f_k+t^2\sum_{n\in I} w_n r_n\right|
\le 2h\,\sup_{k\ge N}|f_k|\sum_{j\ge1}j\alpha_j. \tag{3}$$

En effet, pour chaque $j$, après le changement d'indice $k=n+jh$, les sommes portent sur $I+jh$ et sur $I$. Leur différence symétrique contient au plus $2jh$ indices, tous supérieurs ou égaux à $N$. Le premier moment du noyau est fini. On peut échanger la somme finie sur $I$ et la série en $j$ par convergence absolue pour cet intervalle fixé.

Le membre de droite de (3) tend vers zéro uniformément en $M\ge N$. Le critère de Cauchy appliqué à la série initiale donne la même limite pour $\sum_{I}w_nr_n$. Enfin $|b_k|\le1+\delta_h$ et $\sum d_k<\infty$. On obtient donc

$$\sup_{M\ge N}\left|\sum_{k=N}^M b_ke_k\right|\longrightarrow0. \tag{4}$$

Or $|b_k-p_k|\le\delta_h+|w_k-p_k|$, ce qui prouve (1). Si $p_{k+h}=\eta p_k$ finalement, la convergence absolue du noyau et le passage à la limite pour chaque $j$ donnent

$$b_k-p_k\sum_{j\ge0}\alpha_j\eta^j\longrightarrow0,\qquad
\sum_{j\ge0}\alpha_j\eta^j=(1-\eta/t)^{-2}>0.$$

La formule (4) donne alors l'estimation annoncée avec un coefficient tendant vers zéro.

Si $\sum|e_n|<\infty$, on a $f\in\ell^1$. Par (2), la somme de $|r_n|$ sur la queue est majorée par $t^{-2}(1+\delta_h)\sum|f_n|$. Cela entraîne la convergence absolue de $\sum s_n$. Pour les conséquences sur les signes, écrire leurs deux masses comme $(\sum_I|e_n|\pm\sum_I p_ne_n)/2$, puis appliquer (1). La condition $\delta_h<1$ équivaut à $t>2+\sqrt2$.

### La constante et le rôle des deux pas

Le coefficient $\delta_h$ vient exactement de la masse des termes $j\ge1$ dans (2). Pour un masque arbitraire $p\in\{-1,1\}^{\mathbb N}$ et $w=p$, la quantité $p_k b_k$ peut approcher chacune des bornes $1-\delta_h$ et $1+\delta_h$. Il suffit que les signes $p_{k-jh}$, pour $1\le j\le J$, soient tous opposés ou tous égaux à $p_k$, puis de faire tendre $J$ vers l'infini. Si $\delta_h<1$, le meilleur majorant de $|p_k-c b_k|$ obtenu par cette seule enveloppe, avec facteur scalaire fixe $c$, est $\delta_h$ et est atteint pour $c=1$. L'optimalité porte sur cette estimation du noyau. Une amélioration pour les parités effectivement produites par les arrondis reste possible.

Le même calcul s'applique aussi à deux pas distincts $h,l\ge1$. L'innovation et le coefficient de (1) deviennent

$$e_n^{h,l}=a_{n+h+l}-\frac{a_{n+h}a_{n+l}}{a_n},\qquad
\delta_{h,l}=\frac{1}{(1-\theta^{-h})(1-\theta^{-l})}-1.$$

En effet, en posant $u=\theta^l$, la correction sommable est $(a_{n+h}-t a_n)(a_{n+l}-u a_n)/a_n$ et l'opérateur agissant sur $-r$ est $(S^h-t)(S^l-u)$. Après multiplication par $tu$, le noyau inverse a pour poids $t^{-i}u^{-j}$ au décalage $ih+jl$ pour $i,j\ge0$. Son poids à l'origine est $1$ et son premier moment est fini, de sorte que (3) et (4) s'appliquent. Ainsi, pour chaque $h$ tel que $\theta^h>2$, on peut choisir $l$ fixé assez grand pour assurer l'oscillation des deux signes avec une masse divergente en cas de convergence conditionnelle.

Les estimations sur les sommes signées sont des déductions sur papier. L'identité d'innovation à pas égal et la limite $e_n\to0$ ont des vérifications séparées dans le projet. La condition de Cauchy utilisée en (4) est l'hypothèse supplémentaire qui distingue ce test de la question générale de Pisot–Vijayaraghavan. [Identité et test d'arrondi à pas variable](Pas-diagonal.md) · [Énoncés Lean vérifiés](Recherche.md#résultats-vérifiés-par-lean)

## Un critère de Cauchy en arithmétique rationnelle

**Déduction sur papier.** Soit $(a_n)$ une suite d'entiers telle que $r_n=\lambda\theta^n-a_n$ soit bornée, avec $\lambda>0$ et $\theta>1$. Cela inclut les germes de suites de Pisot de rapport limite $\theta>1$. L'énoncé s'applique aussi quand les restes ont plusieurs valeurs d'adhérence. [Propriété des germes et référence à Boyd](Pas-diagonal.md)

Pour $n$ assez grand, calculons

$$z_n=\frac{a_{2n}^2}{a_{3n}},\qquad b_n=\left\lfloor z_n+\frac12\right\rfloor,\qquad v_n=z_n-b_n,$$

$$c_n=\chi^n(-1)^{b_n}v_n\prod_{j=1}^{n^2}\left(1-\frac{v_n^2}{j^2}\right)\in\mathbb Q.$$

Alors $\sum_n|s_n/\pi-c_n|<\infty$, où $s_n=\chi^n\sin(\pi\lambda\theta^n)$. Les séries $\sum c_n$ et $\sum s_n$ ont donc le même caractère pour la convergence ordinaire comme pour la convergence absolue. Pour chaque signe de $x$, la convergence ordinaire équivaut à la condition purement rationnelle

$$\forall m\ge1\ \exists N\ \forall M\ge L\ge N,\qquad
\left|\sum_{n=L}^M c_n\right|\le 1/m.$$

Pour la preuve, écrivons $A_n=\lambda\theta^n$ et, pour un entier $k\ge1$, $z_{n,k}=a_{n+k}^2/a_{n+2k}$. On a exactement

$$z_{n,k}-A_n
=\frac{A_n r_{n+2k}-2A_n\theta^k r_{n+k}+r_{n+k}^2}{a_{n+2k}}.$$

Sur la queue, le dénominateur est minoré par $A_n\theta^{2k}/2$ uniformément en $k$. Il en résulte $|z_{n,k}-A_n|\le C\theta^{-k}$. Le choix $k=n$ donne $z_n$, et $u\mapsto\sin(\pi u)/\pi$ est $1$-lipschitzienne. Il reste à estimer l'erreur du produit fini. Pour $|v|\le1/2$, le produit d'Euler donne $\sin(\pi v)/\pi=v\prod_{j\ge1}(1-v^2/j^2)$. Les facteurs appartiennent à $[0,1]$ et $1-\prod_j(1-u_j)\le\sum_j u_j$ pour $0\le u_j\le1$. Par conséquent l'erreur absolue après $n^2$ facteurs est majorée par

$$|v|^3\sum_{j>n^2}j^{-2}\le\frac{1}{8n^2}.$$

La translation par $b_n$ donne le facteur $(-1)^{b_n}$. Les deux erreurs $C\theta^{-n}$ et $1/(8n^2)$ sont sommables. [Produit d'Euler, NIST DLMF, formule 4.22.1](https://dlmf.nist.gov/4.22.E1)

**Variante avec une fenêtre logarithmique.** On peut remplacer $z_n$ par $z_{n,k_n}$ avec

$$k_n=\min\{k\ge1: a_{n+k}\ge n^2a_n\}.$$

Pour $n$ assez grand, $a_{n+k}/a_n=\theta^k(1+O(\theta^{-n}))$ uniformément en $k\ge0$. Le minimum existe, et la comparaison au rang $k_n$ et au rang précédent donne $k_n=2\log n/\log\theta+O(1)$. Ainsi l'erreur d'extrapolation est $O(n^{-2})$. Cette version du terme rationnel se calcule avec les entiers jusqu'au rang $n+2k_n$. Dans les deux versions, chaque intervalle fini se teste exactement et la condition de Cauchy quantifie sur tous les intervalles d'une queue.

## Inversion d'Abel sur un intervalle

Pour un intervalle entier fini $I=[a,b]$, notons $S(I)=\sum_{n\in I}s_n$ et

$$\omega(I)=\max_{[u,v]\subset I}\left|\sum_{n=u}^v s_n\right|.$$

Le quotient $f(r)=r/\sin(\pi r)$, prolongé par $1/\pi$ en zéro, est une fonction lisse de $r^2$ pour $|r|\le1/4$. Sur un intervalle de la queue où cette borne vaut, $p_n r_n=f(r_n)s_n$. Une sommation d'Abel donne

$$\left|\sum_{n\in I}p_nr_n-f(r_b)S(I)\right|
\le C\,\omega(I)\sum_{n=a}^{b-1}|r_{n+1}^2-r_n^2|. \tag{5}$$

En effet, le membre de gauche avant passage au module est la somme des produits $(f(r_n)-f(r_{n+1}))\sum_{k=a}^n s_k$ pour $a\le n<b$. La borne de Lipschitz de $f$ en fonction de $r^2$ donne (5). Cette estimation compare deux sommes sur le même intervalle, quelle que soit sa longueur. Elle peut être plus précise que le majorant par $\sum_{n\in I}|r_n|^3$ lorsque les modules fluctuent peu dans le bloc.

En particulier, si $r_n^2$ a variation totale finie, les séries $\sum s_n$ et $\sum p_nr_n$ ont le même caractère de convergence, sans hypothèse $\ell^3$ ni périodicité de $p$. Pour la réciproque, on applique le même argument à $1/f$ et aux sommes des $p_nr_n$. Lorsque les modules décroissent, la variation sur un intervalle est au plus le carré du module à son début. Pour un masque périodique, le passage aux blocs linéarisés fournit donc aussi la congruence modulo $1$ de la note dédiée. [Sommes par blocs et parité périodique](Parite-et-blocs-periodiques.md)

**Limite sur des phases libres.** Prenons $p_n=1$, $v_m=\tfrac1{16}(m+1)^{-1/3}$ et des blocs de trois restes

$$r_{3m}=r_{3m+1}=v_m,\qquad r_{3m+2}=-\frac1\pi\arcsin(2\sin(\pi v_m)).$$

Chaque somme des trois sinus est exactement nulle et les excursions à l'intérieur des blocs tendent vers zéro. Pourtant la somme des trois restes vaut $-\pi^2v_m^3+O(v_m^5)$, par développement de l'arcsinus, et la série des restes diverge. Dans chaque bloc, $\omega(I)$ est de l'ordre de $v_m$ et la variation des carrés de l'ordre de $v_m^2$. Le produit de (5) a donc le bon ordre de grandeur. Les égalités $r_{3m}=r_{3m+1}$ aux rangs de deux blocs différents forceraient $\theta^3\in\mathbb Q$ dans une réalisation par une orbite géométrique commune, en prenant le quotient des entiers $\lambda(\theta-1)\theta^{3m}$. La classification algébrique imposerait alors la décroissance géométrique des restes, incompatible avec ce modèle.

## Équilibre uniforme à pas variable

Posons $R_N=\sup_{n\ge N}|r_n|$ et $\omega_N=\sup_{I\subset[N,\infty)}|S(I)|$, avec le supremum sur les intervalles entiers finis. Lorsque la série initiale converge, ces deux quantités tendent vers zéro. Pour chaque entier $h\ge1$, notons

$$t=\theta^h,\qquad
e_{n,h}=a_{n+2h}-\frac{a_{n+h}^2}{a_n},\qquad
g_{n,h}=t^{-2} e_{n,h},\qquad
\alpha_{j,h}=(j+1)t^{-j},\qquad
\kappa_h=(1+t^{-1})^2.$$

Le coefficient $\delta_h=(1-t^{-1})^{-2}-1$ est celui de (1). Sur tout intervalle fini $I\subset[N,\infty)$ dans la queue où les $a_n$ sont positifs, on a

$$\begin{aligned}
\left|\sum_{n\in I}p_ng_{n,h}\right|\le{}&
\frac{|S(I)|}{\pi}
+\left(\delta_h+\frac{\pi^2R_N^2}{6}\right)\sum_{n\in I}|g_{n,h}|\\
&+2\kappa_h R_N\sum_{j\ge1}\alpha_{j,h}\min(jh,|I|)
+(1+\delta_h)\kappa_h R_N^2\sum_{n\in I}\frac1{a_n}.
\end{aligned} \tag{6}$$

**Preuve.** Écrivons $d_{n,h}=(a_{n+h}-t a_n)^2/a_n$, $D_{n,h}=d_{n,h}/t^2$ et $F_{n,h}=g_{n,h}+D_{n,h}$. L'identité (2) donne $-r_n=\sum_{j\ge0}\alpha_{j,h}F_{n+jh,h}$. Les deux estimations utiles, uniformes en $h$ sur la queue, sont

$$|F_{n,h}|\le\kappa_h R_N,\qquad 0\le D_{n,h}\le\kappa_h\frac{R_N^2}{a_n}\qquad(n\ge N).$$

La première vient de $F_{n,h}=-r_n+2t^{-1}r_{n+h}-t^{-2}r_{n+2h}$. Pour la seconde, on utilise $a_{n+h}-t a_n=t r_n-r_{n+h}$. Posons comme plus haut $w_n=p_n\sin(\pi r_n)/(\pi r_n)$, prolongé par $p_n$ quand $r_n=0$ et par zéro aux rangs négatifs, puis $b_k=\sum_{j\ge0}\alpha_{j,h}w_{k-jh}$. On a $|b_k|\le1+\delta_h$ et, pour $k\ge N$, $|b_k-p_k|\le\delta_h+\pi^2R_N^2/6$.

On multiplie la relation inverse par $w_n$ et on somme sur $I$. Au $j$-ième décalage, le passage de $I+jh$ à $I$ coûte au plus $2\min(jh,|I|)$ termes dans leur différence symétrique. Tous les rangs de $F$ concernés sont au moins $N$, y compris ceux du bord droit, et l'extension de $w$ couvre le bord gauche. On obtient le troisième terme de (6) par la borne de $F$. Retirer $\sum_I b_nD_{n,h}$ donne le dernier terme, et remplacer $b_n$ par $p_n$ donne le deuxième.

Le premier moment du noyau vaut $\sum_{j\ge1}j\alpha_{j,h}=2t^{-1}(1-t^{-1})^{-3}$. Avec $\sum_{n\ge N}a_n^{-1}=O_{\theta,\lambda}(\theta^{-N})$, l'erreur additive de (6) est donc au plus

$$\frac{\omega_N}{\pi}+O_{\theta,\lambda}\bigl(h\theta^{-h}R_N+R_N^2\theta^{-N}\bigr).$$

Ainsi, pour des intervalles tardifs et des $h$ qui tendent vers l'infini, les masses des deux signes de $p_ng_{n,h}$ ont un rapport à leur masse totale tendant vers $1/2$ dès que cette masse totale reste minorée. La même conclusion vaut pour les innovations non normalisées $e_{n,h}$ si $\theta^{2h}\omega_N\to0$. En effet, multiplier (6) par $t^2$ multiplie son erreur additive par $t^2$, et $R_N\le\omega_N/2$ sur la queue par $|\sin(\pi r_n)|\ge2|r_n|$. Les trois termes additifs tendent encore vers zéro sous cette condition. L'estimation ne fournit pas de borne supérieure pour l'énergie de la suite des innovations.

### Termes rationnels et reconstruction à pas un

La normalisation peut se calculer aux entiers près desquels passe l'orbite. Posons

$$\widehat g_{n,h}=\frac{a_n}{a_{n+2h}}e_{n,h}
=a_n-\frac{a_{n+h}^2}{a_{n+2h}}\in\mathbb Q.$$

Sur la queue, $\theta^{2h}a_n/a_{n+2h}-1=O_\theta(R_N/a_n)$ pour $n\ge N$, uniformément en $h$. En effet, le numérateur de cet écart est $r_{n+2h}-\theta^{2h}r_n$ et $a_{n+2h}/a_n\asymp_\theta\theta^{2h}$ uniformément. Comme $g_{n,h}=O_\theta(R_N)$, il vient

$$|\widehat g_{n,h}-g_{n,h}|\le C_\theta R_N^2/a_n.$$

Dans (6), on peut donc utiliser les termes rationnels $\widehat g_{n,h}$ en augmentant d'au plus $C_\theta R_N^2\sum_{n\in I} a_n^{-1}$ le terme d'erreur additive. Le changement de la masse absolue et celui de la somme signée sont tous deux absorbés par cette correction. Ce test n'exige aucune approximation rationnelle de $\theta$ dans le calcul des innovations normalisées.

On peut aussi reconstruire chaque $r_n$ à partir d'une courte fenêtre, en gardant toujours le pas d'innovation $h=1$. Soient $T_n=a_{n+1}/a_n$ et, pour $n$ sur la queue où $T_n>1$,

$$J_n=\min\{J\ge0:T_n^J\ge(n+2)(J+1)^3\},\qquad
v_n=-\sum_{j=0}^{J_n}(j+1)T_n^{-j}\widehat g_{n+j,1}.$$

Le calcul est rationnel et utilise les arrondis jusqu'à $n+J_n+2$. Le minimum existe. Sur cette queue, $T_n=\theta+O_{\theta,\lambda}(\theta^{-n})$ et $T_n$ reste minoré par une constante strictement supérieure à $1$. L'inversion à pas un donne $-r_n=\sum_{j\ge0}(j+1)\theta^{-j}F_{n+j,1}$. On a $F_{n+j,1}-\widehat g_{n+j,1}=O_{\theta,\lambda}(\theta^{-n-j})$ par les deux estimations précédentes. Remplacer $\theta$ par $T_n$ dans le noyau coûte $O_{\theta,\lambda}(\theta^{-n})$, par l'inégalité des accroissements finis et la sommabilité uniforme de ses dérivées pour les rapports minorés par une constante supérieure à $1$. Enfin, la queue du noyau après $J_n$ est $O_\theta((J_n+1)T_n^{-J_n})$, donc

$$|v_n-r_n|
\le C_{\theta,\lambda}\left(\theta^{-n}+\frac1{(n+2)(J_n+1)^2}\right),
\qquad J_n=\frac{\log(n+2)}{\log\theta}+O_\theta(\log\log(n+3)).$$

Pour cette dernière estimation, le seuil implique d'abord $J_n\gg_\theta\log(n+2)$. Le choix provisoire $J=\lceil 2\log(n+2)/\log T_n\rceil$ satisfait le seuil pour $n$ assez grand. La minimalité de $J_n$, comparée à $J_n-1$, donne l'erreur $O(\log\log n)$ dans la relation $J_n\log T_n=\log(n+2)+O(\log\log n)$. En particulier, la suite $(v_n-r_n)$ est absolument sommable.

Sur la queue où $|v_n|\le1/2$, le terme rationnel $p_nv_n\prod_{j=1}^{n^2}(1-v_n^2/j^2)$ diffère donc de $s_n/\pi$ par une suite absolument sommable, par l'estimation du produit d'Euler ci-dessus. Il donne le test exact de Cauchy à l'ordonnée initiale à partir d'une fenêtre de longueur asymptotique $\log n/\log\theta$ et d'innovations toutes prises au pas un. L'estimation reste valable lorsque la convergence du sinus est précisément la propriété à décider, puisqu'elle n'utilise que $r_n\to0$.

## Un test non linéaire à trois arrondis et à pas fixe

**Proposition sur papier.** Fixons un entier \(d\ge1\) et posons \(\beta=\theta^d\). On suppose seulement \(r_n=\lambda\theta^n-a_n\to0\), avec \(\lambda>0\). Pour chaque \(n\) assez grand, posons
\[
 k=\lfloor n/d\rfloor,\quad u=a_n,\quad v=a_{n+d},\quad
 z=\frac{v^2}{a_{n+2d}},\quad \Delta_n=z-u=-\widehat g_{n,d}.
\]
Les trois arrondis sont alors positifs. Formons la correction
\[
 C_n=\sum_{j=0}^{k}\chi^{n-jd}
 \left[\sin\!\left(\pi\frac{z^{j+1}}{v^j}\right)
       -\sin\!\left(\pi\frac{u^{j+1}}{v^j}\right)\right]. \tag{7}
\]
Dans l'ordre naturel, \(\sum_n s_n\) converge si et seulement si \(\sum_n C_n\) converge. Pour tout \(\beta>1\), la convergence absolue de la série initiale équivaut à \(\sum_n|\Delta_n|<\infty\). Si \(\beta>2+\sqrt2\), il existe \(c,C>0\) tels que, sur une queue,
\[
 c|\Delta_n|\le |C_n|\le C|\Delta_n|,\qquad
 \operatorname{sgn} C_n=\operatorname{sgn}(p_n\Delta_n). \tag{8}
\]
Dans cette plage, (7) préserve donc aussi la convergence absolue. Le pas est fixe, la parité est celle de l'ordonnée initiale, et seules les trois valeurs \(a_n,a_{n+d},a_{n+2d}\) entrent dans le calcul de \(C_n\).

**Preuve de la comparaison des sommes.** Avec les ancrages \(u,v\), la phase reconstruite au rang \(n-jd\) vaut \(f_j(u,v)=u^{j+1}/v^j\). Pour les ancrages exacts \(U=\lambda\theta^n,\ V=\beta U\), elle vaut \(f_j(U,V)=\lambda\theta^{n-jd}\). Fixons \(\beta^{-1}<\gamma<1\). Sur le segment joignant ces deux paires, le rapport de la première coordonnée à la seconde est au plus \(\gamma\) dès que \(n\) est assez grand. Les dérivées de \(f_j\) sont donc majorées en module par \((j+1)\gamma^j\) et \(j\gamma^{j+1}\). En sommant ces deux majorants et en utilisant le caractère \(\pi\)-lipschitzien de \(t\mapsto\sin(\pi t)\), on obtient
\[
 F_n:=\sum_{j=0}^{k}\chi^{n-jd}\sin\bigl(\pi f_j(u,v)\bigr)
 =\sum_{j=0}^{k}s_{n-jd}+O_\beta(|r_n|+|r_{n+d}|).
\]
Les nouveaux ancrages \(v,a_{n+2d}\) donnent la phase \(z^{j+1}/v^j\) à l'ancien rang \(n-jd\) et la phase entière \(v\) au rang \(n+d\). Ainsi \(C_n=F_{n+d}-F_n\). Pour tout départ \(N\) assez grand, la somme de \(C_n\) de \(N\) à \(M\) est \(\sum_{i=1}^d(F_{M+i}-F_{N-1+i})\). Les \(d\) sommes réelles approchées au bord droit partitionnent \(\sum_{m=0}^{M+d}s_m\), avec une erreur totale qui tend vers zéro. Cela établit l'équivalence dans l'ordre naturel, y compris lorsque les sous-séries par classes divergent.

**Preuve du signe.** On a \(\Delta_n\to0\), puisque \(\Delta_n=-a_ne_{n,d}/a_{n+2d}\) et \(e_{n,d}\to0\). La formule des accroissements finis sous forme intégrale factorise chaque terme de (7). Avec \(w_t=u+t\Delta_n\), elle donne
\[
 C_n=\pi\Delta_n\sum_{j=0}^k\chi^{n-jd}(j+1)
  \int_0^1(w_t/v)^j\cos\!\left(\pi w_t^{j+1}/v^j\right)\,dt. \tag{9}
\]
Le terme \(j=0\) du coefficient de \(\pi\Delta_n\) vaut \(p_n\sin(\pi\Delta_n)/(\pi\Delta_n)\), prolongé par \(p_n\) en zéro. Avec \(\gamma_n=\max(u,z)/v\to\beta^{-1}\), les autres termes coûtent ensemble au plus \((1-\gamma_n)^{-2}-1\). Leur limite supérieure est strictement inférieure à \(1\) si \(\beta>2+\sqrt2\), d'où (8). Pour la comparaison absolue à tout pas, \(|s_n|\asymp|r_n|\) sur la queue et \(|\Delta_n|\asymp|e_{n,d}|\). L'identité (2) et la correction sommable \(f_n-e_{n,d}\) montrent que \(e_{\cdot,d}\in\ell^1\) implique \(r\in\ell^1\). Le sens réciproque découle de \(f=-(S^d-\beta)^2r\).

En particulier, si \(\theta\) est transcendante et \(\beta>2+\sqrt2\), un signe finalement constant de \(p_n\Delta_n\) force les sommes partielles initiales à tendre vers l'infini de ce signe. En effet, la sommabilité absolue des \(\Delta_n\) impliquerait \(r\in\ell^1\subset\ell^2\), exclu par le théorème quadratique de Pisot. Il reste à déterminer les signes effectivement produits par une orbite candidate. L'estimation (1) imposait une condition nécessaire sur les masses des signes. La correction (7) fournit une équivalence, avec un poids qui dépend non linéairement des trois arrondis.

**Troncature sommable.** On peut arrêter (7) à \(\min(k,H_n)\), avec \(H_n=\lceil\log_2(n+2)\rceil^2\). Par (9), l'erreur est \(O_\gamma(|\Delta_n|(H_n+1)\gamma^{H_n})\), absolument sommable. Pour un test entièrement rationnel, diviser (7) par \(\pi\) et remplacer chaque sinus divisé par \(\pi\) par le produit d'Euler à \(n^2\) facteurs décrit plus haut, après réduction de son argument rationnel modulo un entier. Le coût supplémentaire \(O((H_n+1)/n^2)\) est sommable. Ces deux erreurs portent sur les termes de la série des corrections. L'erreur \(O_\beta(|r_n|+|r_{n+d}|)\) de \(F_n\) intervient seulement aux bords des sommes partielles.

**Seuil universel du signe.** Pour chaque \(c<2+\sqrt2\), il existe au pas \(d=1\) une vraie orbite de Pisot de base \(\beta\in(c,2+\sqrt2)\), avec \(\chi=1\), où \(C_n\) et \(p_n\Delta_n\) ont des signes opposés à une infinité de rangs. Le témoin concerne le signe de (7) et sa série converge absolument.

Pour le construire, posons \(\beta_*=2+\sqrt2,\ P=X^2-4X+2,\ Q_N=X^NP+(X-1)^2\). Sur le cercle unité, avec \(v_0=1-\Re z\), on a
\[
 |P(z)|^2=1+8v_0+8v_0^2\ge(1+2v_0)^2=(1+|z-1|^2)^2,
\]
avec égalité seulement en \(z=1\). Par Rouché, \(Q_N\) a exactement une racine extérieure \(\alpha_N\). Pour \(N\) grand elle est entre \(2\) et \(\beta_*\) et tend vers \(\beta_*\), par le signe de \(Q_N\) en \(\beta_*\) et en tout \(x\in(2,\beta_*)\) fixé. De plus \(|Q_N(z)|>1\) sur le cercle sauf en \(1\), où \(Q_N(1)=-1\). Fixons \(N\) tel que \(\alpha_N>c\) et prenons \(F=X^LQ_N-1\). L'homotopie \(X^LQ_N-t\), \(0\le t\le1\), n'a aucun zéro sur le cercle. L'unique racine extérieure \(\beta\) de \(F\) est réelle, entre \(\alpha_N\) et \(\beta_*\) pour \(L\) assez grand, et tend vers \(\alpha_N\) quand \(L\to\infty\). Le polynôme \(F\) est irréductible car il est unitaire de terme constant \(-1\) et tout facteur unitaire sans \(\beta\) aurait un terme constant entier de module strictement compris entre zéro et un.

Écrivons \(D=\deg F\). Initialisons la récurrence de polynôme \(F\) par \(D-1\) entiers impairs puis un entier pair. Par irréductibilité, les coefficients de toutes les racines dans la solution sont non nuls pour ce vecteur initial non nul : ils sont conjugués par Galois. En changeant le signe de la suite si nécessaire, on obtient des entiers \(a_n=\lambda\beta^n+O(\rho^n)\) avec \(\lambda>0,\ \rho<1\), donc les vrais arrondis sur la queue. Le compagnon est inversible modulo \(2\), et le mot initial revient sur une progression entière. Aux fins de ces mots, \(p_n=1\) et \(p_{n-j}=-1\) pour \(1\le j<D\). Pour chaque \(j\) fixé, dans (9), \(w_t^{j+1}/v^j-a_{n-j}\to0\) uniformément en \(t\), par l'estimation des ancrages et \(\Delta_n\to0\). Le coefficient de \(\pi\Delta_n\) a donc sur ces retours une limite supérieure majorée par
\[
 2-(1-\beta^{-1})^{-2}+2\sum_{j\ge D}(j+1)\beta^{-j}.
\]
Pour \(N\) fixé, cette borne tend avec \(L\) vers \(2-(1-\alpha_N^{-1})^{-2}<0\).

Enfin \(\Delta_n\) est non nul infiniment souvent sur cette progression. Dans \(a_na_{n+2}-a_{n+1}^2\), les modes de module maximal sont les \(\beta\gamma\) pour les conjugués intérieurs \(\gamma\) de module maximal. Leurs coefficients sont non nuls, par le facteur \((\beta-\gamma)^2\), et leurs modules dominent tous les produits de deux conjugués intérieurs. Deux conjugués distincts ne peuvent avoir pour quotient une racine de l'unité : un automorphisme envoyant l'un sur \(\beta\) enverrait l'autre sur une autre racine de même module. Les modes maximaux restent donc distincts après restriction à la progression. L'indépendance des exponentielles distinctes, par Vandermonde, exclut une annulation finale.

À \(\beta=\beta_*\) même, toute base admissible \(\theta\) est algébrique, donc de Pisot, et \(p_n\) est finalement périodique. Si \(q\) est une période, le terme \(j=q\) du coefficient limite dans (9) porte le même signe que \(p_n\). Comme \(\sum_{j\ge1}(j+1)\beta_*^{-j}=1\), cela laisse une marge d'au moins \(2(q+1)\beta_*^{-q}+o(1)\) après multiplication par \(p_n\). Le signe est donc encore préservé sur une queue au point d'égalité.

## Récurrences locales sur les plages à faible masse minoritaire

Supposons \(\theta\) transcendante et la série \(\sum_n s_n\) convergente à l'ordonnée initiale. Gardons le module de Cauchy \(\omega_M\). Sur une plage \(I_M=[M,M+L_M)\cap\mathbb N\), notons

\[
 \mu_M=\min\left(\sum_{n\in I_M}(s_n)_+,\ \sum_{n\in I_M}(-s_n)_+\right),
 \qquad E_M=\sum_{n\in I_M}|r_n|.
\]

Sur la queue, \(|s_n|\ge 2|r_n|\). Comme \(\sum |s_n|=|\sum s_n|+2\mu_M\) sur la plage, on a \(E_M\le\omega_M/2+\mu_M\).

**Déduction sur papier.** Supposons que, le long d'une suite de départs \(M\to\infty\), on ait \(c_-M\le L_M\le c_+M\) pour des constantes \(0<c_-\le c_+<\infty\) et \(\mu_M\to0\). Cela couvre les plages où les sinus gardent un seul signe et celles où les termes du signe minoritaire sont de module au plus \(e^{-\eta M}\), avec \(\eta>0\) fixé. Sur une sous-plage perdant au plus \(O(k_M)\) rangs aux bords, les arrondis vérifient alors une récurrence rationnelle exacte de polynôme primitif \(P_M\in\mathbb Z[X]\) de degré \(j_M<k_M\), où

\[
 k_M=2+\left\lceil
         \frac{2(M+L_M)\log\theta}{\log(1/E_M)}
       \right\rceil=o(M).
\]

Les \(P_M\) ont une mesure de Mahler uniformément bornée. Chacun a une racine \(\alpha_M\), éventuellement non réelle, telle que \(|\theta-\alpha_M|\le e^{-cM}\) pour une constante \(c>0\). Aucune vitesse de convergence de \(r_n\) ou de \(\omega_M\) n'est imposée. L'hypothèse concerne la masse minoritaire de la série à l'ordonnée considérée.

**Annulation des mineurs et perte aux bords.** Pour \(M\) grand, \(0<E_M<1/2\). En effet, deux restes consécutifs nuls sur la queue rendraient \(\theta=a_{n+1}/a_n\) rationnelle. Tout Hankel contigu d'ordre \(k=k_M\) dont les indices appartiennent à \(I_M\) est la somme d'un signal géométrique de rang un et d'une matrice d'erreurs. Chaque ligne d'erreur a une norme euclidienne au plus \(E_M\), et chaque ligne du signal a une norme au plus \(C_{\theta,\lambda}\theta^{M+L_M}\) par somme géométrique, avec une constante indépendante de \(k\). La multilinéarité par lignes et Hadamard donnent

\[
 |\det H_k|\le E_M^k+C_{\theta,\lambda}k\theta^{M+L_M}E_M^{k-1}.
\]

Le choix de \(k\) rend ce majorant inférieur à \(1\) sur la queue, donc tous ces déterminants entiers sont nuls. Si les mineurs d'ordre \(v+1\) s'annulent pour les départs \(t\in[A,B]\), l'identité de Desnanot–Jacobi donne \(H_v(t)H_v(t+2)=H_v(t+1)^2\), où \(H_v(t)\) désigne ici le déterminant contigu. Un seul terme non nul dans \([A+1,B+1]\) se propage à tout \([A,B+2]\). Sinon, les mineurs d'ordre \(v\) s'annulent sur \([A+1,B-1]\) et on descend d'un ordre. Il y a moins de \(k\) descentes, chacune retirant au plus un rang à chaque bord. L'ordre \(1\) est non nul sur la queue. On trouve donc un \(j<k\) tel que les mineurs d'ordre \(j+1\) sont nuls sur une plage de départs de longueur \(L_M-O(k)\) et que les mineurs d'ordre \(j\) y sont inversibles, ainsi qu'au rang suivant. Le recouvrement des \(j\) lignes communes fixe les mêmes coefficients de récurrence entre deux départs voisins. [Descente et recouvrement des Hankel contigus](Denominateurs-des-doubles.md#des-plages-de-hankel-nulles-à-une-base-algébrique)

**Mesure de Mahler.** Écrivons \(P=P_M=\sum_{i=0}^j p_iX^i\), \(p_j>0\). Si la récurrence est vérifiée pour les départs \(t,\ldots,t+\ell-1\), on a \(t=M+O(k)\) et \(\ell=L_M-O(k)\). Prenons \(h=\ell-j+1\), la matrice compagnon \(C\) agissant sur les fenêtres colonnes et \(H=(a_{t+i+l})_{0\le i,l<j}\), de déterminant non nul. Pour \(0\le b\le h\), la matrice \(C^bH\) vaut \((a_{t+b+i+l})_{i,l}\) et tous ses indices sont dans \(I_M\). La matrice \((C+YI)^hH\) est donc à coefficients dans \(\mathbb Z[Y]\). Son déterminant vaut \(\det H\,((-1)^jP(-Y)/p_j)^h\), d'où \(p_j^h\mid\det H\) par primitivité de \(P(-Y)^h\).

Pour \(|z|=1\), on applique le même Hadamard à \((C^h-zI)H\). La norme de chaque ligne d'erreur est maintenant au plus \(2E_M\), et la norme du signal géométrique reste au plus \(C_{\theta,\lambda}\theta^{M+L_M}\), indépendamment de \(j\) et \(z\). Ainsi

\[
 |\det((C^h-zI)H)|
 \le(2E_M)^j+C_{\theta,\lambda}j\theta^{M+L_M}(2E_M)^{j-1}
 \le C'_{\theta,\lambda}(j+1)\theta^{M+L_M}.
\]

La moyenne logarithmique en \(z\) du déterminant factorisé \(\det H\prod_{\alpha:P(\alpha)=0}(\alpha^h-z)\), avec les multiplicités, puis la divisibilité précédente donnent

\[
 \mathcal M(P)^h\le C'_{\theta,\lambda}(j+1)\theta^{M+L_M},
 \qquad
 \mathcal M(P)=p_j\prod_{\alpha:P(\alpha)=0}\max(1,|\alpha|).
\]

Comme \(h=L_M-O(k)\) et \(k=o(M)\), la mesure reste bornée. Plus précisément, sa limite supérieure est au plus \(\theta^{1+1/c_-}\).

**Racine proche et degré.** La récurrence au rang \(t\), jointe à \(\sum_i|p_i|\le2^j\mathcal M(P)\), donne

\[
 |P(\theta)|\le \frac{2^j\mathcal M(P)E_M}{|\lambda|\theta^t}
               \le \exp\bigl(-M\log\theta+o(M)\bigr).
\]

La borne de Mahler limite à un nombre fixe \(D\ge1\) les racines de module supérieur à \((1+\theta)/2\). Les autres sont à distance de \(\theta\) au moins \((\theta-1)/2\), et leur produit de distances est minoré par \(\min(1,(\theta-1)/2)^j=\exp(-o(M))\). La factorisation de \(P(\theta)\) force donc une des \(D\) racines extérieures à être à distance au plus \(\exp(-cM)\) de \(\theta\). Son polynôme minimal a aussi une mesure de Mahler bornée, par multiplicativité sur les facteurs entiers. Le degré est seulement sous-linéaire en \(M\). Il doit même tendre vers l'infini pour \(\theta\) transcendante, puisque des polynômes entiers primitifs de degré et mesure de Mahler bornés sont en nombre fini. En particulier, une borne supplémentaire \(E_M\le e^{-\eta M}\) sur ces plages rendrait \(k_M\) borné et les exclurait.
