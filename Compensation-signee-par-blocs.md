# Une condition d'ordre sur les blocs de sinus à l'ordonnée initiale

Soient \(x=\chi\theta\), \(\chi=\pm1\), \(\theta>1\), \(\lambda=y/\pi\ne0\), \(s_n=\sin(yx^n)\). On suppose que \(\sum s_n\) converge dans son ordre naturel. Pour les entiers les plus proches \(a_n\) de \(\lambda\theta^n\), on a \(r_n=\lambda\theta^n-a_n\to0\) et \(|s_n|=\sin(\pi|r_n|)\). Les déductions ci-dessous sont sur papier.

## Trois termes dont on peut déplacer le signe minoritaire

Supposons que, dans tout triplet assez tardif d'indices \(3k,3k+1,3k+2\),

1. les trois restes ont le même signe au sens large, ce signe pouvant changer d'un triplet à l'autre ;
2. en notant \(u=|r_{3k}|,\ v=|r_{3k+1}|,\ w=|r_{3k+2}|\), on a \(\max(u,v)\le w\le u+v\) ;
3. au plus un des trois sinus est négatif.

**Alors \(\theta\) est de Pisot et la série converge absolument à l'ordonnée initiale.** On peut aussi inverser tous les sinus dans la condition 3. La parité des arrondis et la position du signe minoritaire peuvent varier à chaque triplet.

En effet, le plus petit total autorisé par 3 s'obtient en attribuant le signe négatif au terme de module maximal. La fonction \(f(t)=\sin(\pi t)/t\), prolongée en zéro, décroît de \(\pi\) à \(2\) sur \([0,1/2]\). Ainsi
\[
 s_{3k}+s_{3k+1}+s_{3k+2}
 \ \ge\ \sin(\pi u)+\sin(\pi v)-\sin(\pi w)
 \ \ge\ f(w)(u+v-w)
 \ \ge\ 2|r_{3k}+r_{3k+1}-r_{3k+2}|.
\]
La convergence dans l'ordre naturel donne la sommabilité absolue du membre de droite. Il est, au facteur \(2\) près, la distance à un entier de
\[
 \lambda(1+\theta-\theta^2)(\theta^3)^k
\]
sur la queue, puisque \(r_{3k}+r_{3k+1}-r_{3k+2}\to0\). Si le multiplicateur s'annule, \(\theta\) est algébrique. Sinon le critère quadratique de Pisot appliqué à \(\theta^3\) donne son algébricité. Dans les deux cas, on applique le théorème publié pour une base algébrique à l'orbite initiale. Ses restes décroissent géométriquement. [Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

**Vérification Lean.** Pour trois angles positifs \(U,V,W\) avec \(W\le U+V\le\pi/3\), Lean donne \((U+V-W)/2\le\sin U+\sin V-\sin W\). Avec \(U=\pi u,\ V=\pi v,\ W=\pi w\), cette constante suffit sur toute queue où les restes tendent vers zéro. L'application du critère de Pisot et la constante \(2\) ci-dessus sont démontrées sur papier. [Pisot.half_sub_le_sin_add_sub_sin](Pisot.lean#L1608)

**Fréquence nécessaire des exceptions.** Pour \(N=2^j\), notons \(V_j\) le nombre de triplets d'indices \(3k,3k+1,3k+2\), \(N\le k<2N\), qui violent au moins une des trois conditions, et \(R_j^*=\max_{3N\le n<6N}|r_n|\). Pour une convergence conditionnelle à l'ordonnée initiale,
\[
 \limsup_{j\to\infty}(R_j^*)^2 V_j
 \ \ge\ \frac{2000}{18\cdot5387\,\theta^{12}}.
 \tag{T}
\]
En particulier, sous \(|r_n|\le A/\sqrt n\) sur la queue, on a
\[
 \limsup_{j\to\infty}\frac{V_j}{2^j}
 \ \ge\ \frac{2000}{6\cdot5387\,A^2\theta^{12}}.
\]
Si les deux conditions sur les restes sont déjà acquises, cette proportion concerne précisément les triplets ayant au moins deux sinus négatifs. Inverser l'orientation globale donne la conclusion correspondante pour au moins deux sinus positifs.

Pour la preuve, posons \(B_k=|r_{3k}+r_{3k+1}-r_{3k+2}|\), \(b_k=\sum_{i<3}s_{3k+i}\), et \(c_j=f(R_j^*)\). Sur un bon triplet, \(c_jB_k\le b_k\). Sur un mauvais triplet, \(c_j B_k-b_k\le6\pi R_j^*\). En sommant sur \([N,2N)\), puis en multipliant par \(\max B_k\le3R_j^*\), il vient
\[
 c_j\sum_{N\le k<2N}B_k^2\le
 3R_j^*\left|\sum_{3N\le n<6N}s_n\right|+18\pi(R_j^*)^2V_j .
\]
La première somme à droite tend vers zéro par convergence de la série, et \(c_j\to\pi\). À base transcendante, \(B_k\) est finalement une vraie distance pour le multiplicateur non nul de base \(\theta^3\) ci-dessus. La borne dyadique des restes fournit donc (T). [Borne utilisée, formule (3)](Energie-dyadique-ponderee.md#certifier-une-famille-de-poids-rationnels)

## Plusieurs signes minoritaires

Fixons \(q\ge2\), un ensemble \(H\subset\{0,\ldots,q-1\}\) de cardinal \(h\ge1\), et des signes \(\epsilon_i\in\{-1,1\}\). Sur chaque bloc assez tardif \([qk,qk+q)\), supposons que

- les \(\epsilon_i r_{qk+i}\) sont tous de même signe au sens large ;
- les \(h\) plus grands modules des restes occupent les positions de \(H\), les égalités étant admises, et leur somme est au plus celle des autres modules ;
- au plus \(h\) sinus sont négatifs, après application éventuelle d'un même signe global à toute la série.

La conclusion précédente subsiste. Posons
\[
 P(X)=\sum_{i\notin H}\epsilon_i X^i-\sum_{i\in H}\epsilon_i X^i,\qquad
 B_k=|(P(S)r)_{qk}|.
\]
La seconde hypothèse et les signes relatifs identifient \(B_k\) avec l'excès de la somme des modules hors de \(H\) sur celle dans \(H\). Pour minorer le bloc signé, plaçons tous les signes négatifs sur \(H\). Fixons un seuil entre le plus grand module hors de \(H\) et le plus petit dans \(H\). La décroissance de \(f\) minore le bloc par \(f(\text{seuil})B_k\ge2B_k\). On conclut comme pour le triplet avec le multiplicateur \(\lambda P(\theta)\) et la base \(\theta^q\). Le polynôme \(P\) est non nul.

## Quantifier les écarts au critère

Soient \(J_k\) des intervalles finis non vides formant, consécutivement, une partition d'une queue des indices du sinus. Leurs longueurs peuvent varier. Orientons la série par un signe fixe \(\sigma=\pm1\) et posons
\[
 R_k=\max_{n\in J_k}|r_n|,\quad
 D_k(t)=\sum_{n\in J_k}\operatorname{sgn}(\sigma s_n)\min(t,|r_n|),
 \qquad U_k=D_k(R_k).
\]
Fixons, indépendamment du choix des intervalles, un entier \(q\ge1\), un décalage \(a\ge0\), un polynôme entier \(P\ne0\), et \(B_k=|(P(S)r)_{qk+a}|\). Avec \(z_+=\max(z,0)\), \(z_-=\max(-z,0)\), définissons
\[
 e_k=\pi(B_k-U_k)_++\pi^3\int_0^{R_k} t\,D_k(t)_-\,dt .
\]
Le calcul sur chaque bloc utilise seulement ses modules, leurs signes et le terme filtré \(B_k\) ; \(D_k\) est affine par morceaux, avec points de rupture parmi les modules du bloc.

Pour \(0\le u\le R_k\le1/2\), une intégration donne l'identité
\[
 \sin(\pi u)=\pi\cos(\pi R_k)\,u+
   \pi^2\int_0^{R_k}\sin(\pi t)\min(t,u)\,dt .
\]
Par sommation signée et \(\sin(\pi t)\le\pi t\), on en déduit
\[
 \pi\cos(\pi R_k) B_k\ \le\ \sigma\sum_{n\in J_k}s_n+e_k. \tag{1}
\]
En particulier \(\sum e_k<\infty\) entraîne \(\sum B_k<\infty\), donc la conclusion arithmétique. Il suffit même d'un contrôle plus faible. Pour \(I_j=[2^j,2^{j+1})\cap\mathbb N\), toute convergence **conditionnelle** impose
\[
 \limsup_{j\to\infty}\left(\max_{k\in I_j} B_k\right)\sum_{k\in I_j}e_k
 \ \ge\ \frac{2000\pi}{5387\,\theta^{4q}}. \tag{2}
\]
En effet, \(R_k,B_k\to0\). La somme sur \(I_j\) des premiers termes à droite de (1) tend vers zéro par le critère de Cauchy, car les \(J_k\) se suivent. Multiplier la somme de (1) par \(\max_{I_j} B_k\) majore alors \((\pi-o(1))\sum_{I_j}B_k^2\) par le membre testé, à \(o(1)\) près. Pour un point conditionnel, \(\theta\) est transcendant. Ainsi \(\lambda\theta^a P(\theta)\ne0\), et \(B_k\) est finalement la distance à l'entier de l'orbite de ce multiplicateur en base \(\theta^q\). On applique la minoration dyadique établie sur papier dans le projet à cette véritable orbite. [Borne dyadique, formule (3)](Energie-dyadique-ponderee.md#certifier-une-famille-de-poids-rationnels) · [Portée de l'équivalence avec la convergence absolue](Recherche.md#question-ouverte-du-projet)

Dans le cas des blocs à \(h\) signes minoritaires ci-dessus, \(U_k\ge B_k\) et \(D_k(t)\ge0\) pour tout \(t\). Pour vérifier la seconde assertion on replace les signes négatifs sur \(H\) et on utilise la décroissance de \(u\mapsto\min(t,u)/u\), exactement comme pour \(f\). Ainsi \(e_k=0\). Plus généralement, même si les conditions d'ordre échouent sur une infinité de blocs, un produit au membre gauche de (2) tendant vers zéro suffit pour exclure la convergence conditionnelle. La seule condition de Cauchy ne donne pas cette petite taille des écarts.

## Deux longueurs consécutives à l'ordonnée initiale

Soient \(x=\pm\theta\), \(\theta>1\), \(y\ne0\) et \(s_n=\sin(yx^n)\). Supposons que \(\sum_n s_n\) converge dans son ordre naturel. Les résultats qui suivent sont démontrés sur papier et valent pour des parités d'arrondis quelconques. Pour \(h\ge1\) et un intervalle entier fini \(I\), posons
\[
 T_{n,h}=\sum_{i=0}^{h-1}s_{n+i},\qquad
 K_h(I)=\text{nombre de groupes consécutifs de signes des }T_{n,h}\ (n\in I)
\]
après suppression des zéros. Un profil entièrement nul a zéro groupe. Notons \(R_M=\sup_{n\ge M}|s_n|\) et \(\omega_M=\sup_{M\le a\le b}|\sum_{a\le n<b}s_n|\). Ces deux quantités tendent vers zéro.

Pour \(I=[M,N)\), \(I+1=[M+1,N+1)\), on a
\[
 \sum_{n\in I}s_n^2
 \le R_M\omega_M\bigl[hK_h(I+1)+(h+1)K_{h+1}(I)\bigr].                  \tag{3}
\]
En effet \(s_n=T_{n,h+1}-T_{n+1,h}\). Sur chaque intervalle \(I'\) de départs dans la queue, \(\sum_{n\in I'}T_{n,h}\) est la somme de \(h\) sommes de termes consécutifs de la série, donc a module \(\le h\omega_M\). Sur un groupe de signes, ce module est la somme des modules. Les zéros entre deux termes de même signe peuvent être inclus dans l'intervalle. La somme sur les groupes et \(|s_n|^2\le R_M|s_n|\) donnent (3).

**Test sur un préfixe, sans hypothèse de vitesse.** Notons \(K_h[N]=K_h([0,N-h+1))\) pour \(1\le h\le N\), de sorte que tous les blocs sont lisibles sur \(s_0,\ldots,s_{N-1}\). Si la convergence est conditionnelle, alors
\[
 \lim_{N\to\infty}
 \inf_{1\le h\le N/2}
 \frac{hK_h[N]+(h+1)K_{h+1}[N]}{\log\log N}=+\infty .                   \tag{4}
\]
En effet une telle base est transcendante et, pour tout \(L\) assez grand, \(\sum_{n<L}s_n^2\ge c\log\log L\), avec \(c>0\). Fixons \(M\) et appliquons (3) à \([M,N-h)\). Comme \(N-h\ge N/2\), son énergie est au moins \(c\log\log(N/2)-\sum_{n<M}s_n^2\), uniformément en \(h\). Les nombres de groupes sont majorés par les deux comptages du préfixe. On divise par \(\log\log N\), puis on fait tendre d'abord \(N\), ensuite \(M\), vers l'infini. Un quotient borné sur une seule suite de préfixes suffit ainsi pour obtenir une base de Pisot et la convergence absolue à \(y\). La longueur peut être choisie après lecture du préfixe. [Minoration de l'énergie sur tout préfixe](Energie-double-logarithme.md) · [Classification algébrique](Recherche.md#théorèmes-publiés)

**Localisation au taux critique.** Si \(|s_n|\le A/\sqrt n\) sur la queue et si la convergence est conditionnelle, il existe \(B>1\) et \(c_0>0\) tels que \(\sum_{n\in I_M}s_n^2\ge c_0\) pour tout \(M\) assez grand, où \(I_M=[M,\lfloor BM\rfloor)\). Cette estimation sur les vrais arrondis s'applique puisque \(2\|(y/\pi)\theta^n\|_{\mathbb Z}\le |s_n|\). Pour toute constante \(C>0\), (3) impose
\[
 \inf_{1\le h\le C\sqrt M}
 \bigl(K_h(I_M+1)+K_{h+1}(I_M)\bigr)\longrightarrow+\infty .             \tag{5}
\]
On peut aussi mesurer la masse des deux signes. Posons \(m_h(I)=\min(\sum_{n\in I}(T_{n,h})^+,\sum_{n\in I}(T_{n,h})^-)\), avec \(u^-=\max(-u,0)\). Comme \(\sum|T|=|\sum T|+2\min(\sum T^+,\sum T^-)\), la même identité donne
\[
 2m_h(I_M+1)+2m_{h+1}(I_M)
 \ \ge\ c_0/R_M-(2h+1)\omega_M .
\]
Pour \(h\le C\sqrt M\), une des deux longueurs porte donc au moins \(c_1\sqrt M\) de masse de **chaque** signe, avec \(c_1>0\) et \(M\) assez grand. On dispose ainsi d'un test local même si la longueur tend vers l'infini. [Énergie sur chaque intervalle de rapport fixé au taux critique](Energie-sur-chaque-queue.md#localisation-au-taux-critique-et-série-signée)

## Une longueur et les sommes sur ses classes de résidus

Sur le même préfixe, notons
\[
 C_h[N]=\max_{\substack{0\le a\le b\le N\\0\le r<h}}
 \left|\sum_{\substack{a\le n<b\\ n\equiv r\bmod h}}s_n\right|.
\]
Une convergence conditionnelle impose aussi
\[
 \lim_{N\to\infty}\inf_{1\le h\le N}
 \frac{h(1+K_h[N])\,C_h[N]}{\log\log N}=+\infty .                       \tag{6}
\]
Pour le voir, fixons \(M<N\). Sur une classe modulo \(h\) de \([M,N)\), écrivons \(u_0,\ldots,u_t\) pour les termes du sinus et \(U_i=\sum_{j=0}^i u_j\). L'identité d'Abel donne \(\sum_{i=0}^t u_i^2=U_tu_t+\sum_{i<t}U_i(u_i-u_{i+1})\). Les sommes \(U_i\) sont de module au plus \(C_h[N]\). En sommant sur les classes non vides, on obtient
\[
 \sum_{M\le n<N}s_n^2
 \ \le C_h[N]\left(hR_M+\sum_{M\le n<N-h}|s_{n+h}-s_n|\right)
 \ \le h C_h[N]\bigl(R_M+2K_h[N]\omega_M\bigr).
\]
La seconde borne vient de \(s_{n+h}-s_n=T_{n+1,h}-T_{n,h}\). La somme des modules de ces différences est au plus deux fois la somme des \(|T_{n,h}|\) pour les départs \(M\le n\le N-h\), elle-même majorée par \(hK_h[N]\omega_M\). Si \(N-h<M\), les sommes de différences sont vides. Le passage à (6) suit de la même minoration d'énergie que dans (4).

En particulier, si \(h\) est fixé et \(T_{n,h}\) a finalement un signe, une convergence conditionnelle imposerait \(C_h[N]/\log\log N\to+\infty\). Une seule sous-suite où ce quotient reste borné force donc la base à être de Pisot. Cette hypothèse autorise des sommes sur les classes de résidus non bornées. Dans le cas particulier où elles sont bornées, la preuve d'Abel donne directement \(\sum_n s_n^2<\infty\) et le critère quadratique publié de Pisot s'applique.

**Conséquence aux deux abscisses, à la même ordonnée.** Prenons \(h=2\) et supposons que \(s_n+s_{n+1}\) ait finalement un signe au sens large. Si la série à \(x\) converge conditionnellement, alors
\[
 \frac{1}{\log\log N}\max_{0\le k\le N}
 \left|\sum_{n<k}\sin\big(y(-x)^n\big)\right|\longrightarrow+\infty .
\]
En effet, notons \(A_k=\sum_{n<k}s_n\) et \(B_k=\sum_{n<k}(-1)^ns_n\). Une sous-somme sur une parité de \([a,b)\) s'écrit \(((A_b-A_a)\pm(B_b-B_a))/2\). Comme \(A_k\) converge et \((-1)^ns_n=\sin(y(-x)^n)\), on a \(C_2[N]\le\sup_k|A_k|+\max_{k\le N}|B_k|\). La conclusion suit de (6). En particulier, si les deux séries convergent à la même ordonnée et que les sommes de deux termes successifs ont finalement un signe à l'une des abscisses, la base est de Pisot et les deux convergences sont absolues.

Dans le cas où les deux sommes partielles sont bornées et la série en \(x\) converge, ce dernier énoncé a une preuve directe. Le signe final et la convergence de \(\sum_n(s_n+s_{n+1})\) donnent \(\sum_n|s_n+s_{n+1}|<\infty\), donc aussi \(\sum_n|s_{n+2}-s_n|<\infty\) par différence de deux blocs voisins. Chacune des deux sous-suites de parité a des sommes partielles bornées et une variation totale finie. Le [lemme d'Abel vérifié dans Lean](Pisot.lean#L2584) la donne de carré sommable. En appliquant aux vrais restes le critère quadratique de Pisot, on obtient la classification annoncée. Cette application orbitale est une déduction sur papier.

La distinction entre une et deux longueurs se voit déjà sur des suites libres. Pour \(a_j=(j+2)^{-1/2}\), prenons \(s_{2j}=a_j\) et \(s_{2j+1}=-a_j\). La série converge et son énergie diverge, mais toutes les sommes de longueur paire sont nulles aux départs pairs et négatives aux départs impairs. Retrancher à chaque terme une quantité strictement positive \(\le 2^{-n-2}\) rend toutes ces sommes strictement négatives et conserve les deux conclusions sur la série. Ce modèle peut être utilisé pour éprouver le test à une longueur. Sa réalisation par une orbite géométrique serait une hypothèse supplémentaire.
