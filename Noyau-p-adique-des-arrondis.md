# Nombre de générateurs du noyau des arrondis modulo une puissance de premier

Soient \(p\) premier, \(j\geq1\), \(R_j=\mathbb Z/p^j\mathbb Z\) et \(a=(a_n)_{n\geq0}\) une suite entière. On désigne par \(g_{p,j}(a)\) le nombre minimal de générateurs sur \(R_j\) du sous-module de \(R_j^{\mathbb N}\) engendré par **toutes** les suites

$$
 (a_{p^e n+i}\bmod p^j)_{n\geq0},
 \qquad e\geq0,\quad 0\leq i<p^e.
$$

On pose \(g_{p,j}(a)=+\infty\) si ce module n'est pas de type fini. Les résultats ci-dessous sont démontrés sur papier.

## Ordre exact sur les orbites de Pisot

**Théorème.** Soient \(\theta>1\) un nombre de Pisot, \(P\in\mathbb Z[X]\) son polynôme minimal unitaire de degré \(d\), \(\lambda\in\mathbb R\setminus\{0\}\) et \(a_n\in\mathbb Z\) tels que \(\lambda\theta^n-a_n\to0\). Pour chaque premier \(p\), quand \(j\to\infty\),

$$
 g_{p,j}(a)\asymp
 \begin{cases}
 \sqrt j,& P\not\equiv X^d\pmod p,\\
 \log j,& P\equiv X^d\pmod p .
 \end{cases}
$$

Les constantes peuvent dépendre de l'orbite et de \(p\). La condition du second cas signifie que tous les conjugués de \(\theta\) dans un corps de décomposition sur \(\mathbb Q_p\) sont de valuation strictement positive. En effet, ces conjugués sont entiers et la réduction de leur factorisation donne celle de \(P\) sur le corps résiduel. Ce cas ne concerne qu'un nombre fini de premiers car \(P(0)\ne0\).

### Majoration par une récurrence entière

Si une suite entière \(a\) satisfait à partir du rang \(N\geq0\) une récurrence linéaire entière unitaire d'ordre \(d\geq1\), alors \(g_{p,j}(a)=O_{a,p}(\sqrt j)\) pour chaque premier \(p\). Pour l'orbite du théorème, \(P(S)a\) est une suite d'entiers tendant vers zéro, où \(S\) désigne le décalage. Elle s'annule à partir d'un rang \(N\).

Soient \(A\in M_d(\mathbb Z)\) la matrice compagnon, \(v=(a_N,\ldots,a_{N+d-1})^{\mathsf T}\), et \(L\) la projection sur la première coordonnée, avec \(a_{N+k}=LA^kv\) pour tout \(k\geq0\). Posons \(U_e=A^{p^e}\). La suite \(U_e\bmod p\) est une orbite de l'application \(X\mapsto X^p\) sur un ensemble fini. Il existe donc \(e_0\geq0\) et \(f\geq1\) tels que \(U_{e_0+f}\equiv U_{e_0}\pmod p\). Pour deux matrices entières commutantes \(B,D\) avec \(D\equiv0\pmod{p^k}\), \(k\geq1\), le binôme donne \((B+D)^p\equiv B^p\pmod{p^{k+1}}\). Toutes les puissances de \(A\) commutent. Par récurrence,

$$
 U_{e+f}\equiv U_e\pmod{p^{1+e-e_0}}\qquad(e\geq e_0).
$$

Fixons \(j\) et un entier \(t\geq1\). Posons \(E=e_0+t-1\), \(H=\lceil j/t\rceil\). Pour \(s=0,\ldots,f-1\), prenons \(B_s=U_{E+s}\). Pour tout \(e\geq E\), si \(s\) est le reste de \(e-E\) modulo \(f\), alors \(D_e=U_e-B_s\) a toutes ses entrées divisibles par \(p^t\), par itération de la congruence précédente. Ainsi, pour tout \(k\geq0\),

$$
 U_e^k\equiv\sum_{\substack{0\leq h\leq k\\h<H}}
 \binom{k}{h} B_s^{k-h} D_e^h\pmod{p^j}.
$$

Considérons les coordonnées \(n=N+k\) d'une branche de profondeur \(e\) et d'indice \(i\). En posant \(w_{e,i}=A^{(p^e-1)N+i}v\), le terme correspondant vaut \(LU_e^k w_{e,i}\). Pour chaque \(e<E\), ces queues appartiennent au module engendré par les \(d\) suites \(k\mapsto LU_e^k b\), où \(b\) parcourt la base canonique. Pour \(e\geq E\), les suites nécessaires sont, pour chaque \(s<f\), \(h<H\) et vecteur de base \(b\),

$$
 k\longmapsto
 \begin{cases}
 \binom{k}{h}LB_s^{k-h}b,&k\geq h,\\
 0,&k<h.
 \end{cases}
$$

Les coefficients proviennent des coordonnées de \(D_e^hw_{e,i}\). Prolongeons chaque générateur de queue par \(N\) zéros et ajoutons les \(N\) indicatrices des premiers indices. Le module des branches entières est contenu dans un module à \(G=N+d(E+fH)\) générateurs.

Tout sous-module d'un \(R_j\)-module à \(G\) générateurs admet au plus \(G\) générateurs. En effet, pour une surjection \(\mathbb Z^G\to M\), l'image réciproque du sous-module est un sous-groupe libre de rang au plus \(G\), et ses générateurs s'envoient sur des générateurs du sous-module. Donc \(g_{p,j}(a)\leq N+d(E+fH)\). Le choix \(t=\lceil\sqrt j\rceil\) donne la majoration voulue.

Si \(P\equiv X^d\bmod p\), le théorème de Cayley–Hamilton donne \(A^d\equiv0\bmod p\), d'où \(A^{dj}\equiv0\bmod p^j\). Pour \(p^e\geq N+dj\), toute branche a toutes ses coordonnées nulles modulo \(p^j\) dès \(n=1\). Une seule indicatrice suffit pour ces profondeurs. Aux \(O(\log(j+1))\) profondeurs restantes, les \(d\) suites de queue par profondeur et les \(N\) indicatrices initiales donnent la majoration \(O(\log(j+1))\).

### Minoration par extraction d'un conjugué

Soient \(K\) un corps de décomposition de \(P\) sur \(\mathbb Q_p\), \(\mathcal O\) son anneau de valuation et \(v_p(p)=1\). Si \(\alpha_1,\ldots,\alpha_d\) désignent les racines distinctes de \(P\), il existe des \(c_l\in K^\times\) tels que

$$
 a_k=\sum_{l=1}^d c_l\alpha_l^k\qquad (k\geq N).
$$

En effet, le système de Vandermonde aux rangs \(N,\ldots,N+d-1\) est inversible, toutes les racines étant non nulles. La récurrence propage l'égalité. Sur le corps de décomposition global, les automorphismes permutent les \(c_l\) de la même façon que les \(\alpha_l\), par unicité. Comme \(P\) est irréductible et la suite \(a_k\sim\lambda\theta^k\) est finalement non nulle, aucun coefficient n'est nul. Un plongement dans \(\overline{\mathbb Q}_p\) donne l'assertion locale.

Fixons une racine \(\alpha\). La matrice \((c_l\alpha_l^i)_{0\le i<d,\,1\le l\le d}\) est inversible. En chassant les dénominateurs d'une ligne de son inverse, on trouve \(b\geq0\) et \(z_0,\ldots,z_{d-1}\in\mathcal O\) tels que, pour tout \(e\) avec \(p^e\geq\max(d,N)\) et tout \(n\geq1\),

$$
 \sum_{i=0}^{d-1}z_i a_{p^e n+i}=p^b(\alpha^{p^e})^n.
$$

Le choix \(n\geq1\) autorise tous les décalages \(i<d\), même en présence du préfixe exceptionnel. Fixons \(m\geq1\), prenons \(m\) profondeurs \(e_0',\ldots,e_{m-1}'\) satisfaisant cette borne, et écrivons \(x_k=\alpha^{p^{e_k'}}\). Dans les deux choix ci-dessous les \(x_k\) sont deux à deux distincts. Restreignons toutes les branches aux coordonnées \(1,\ldots,m\) et prenons leur enveloppe linéaire sur \(\mathcal O/p^j\mathcal O\). Ce module est engendré par au plus \(g_{p,j}(a)\) vecteurs, puisque les images des générateurs initiaux le génèrent encore. Il contient les colonnes de \(W=p^b V\operatorname{diag}(x_0,\ldots,x_{m-1})\), où \(V=(x_k^n)_{0\leq n,k<m}\).

La ligne \(k\) de \(V^{-1}\) contient les coefficients du polynôme de Lagrange \(\prod_{l\ne k}(X-x_l)/(x_k-x_l)\). Tous les numérateurs sont dans \(\mathcal O\). Par conséquent \(p^sW^{-1}\) est entière dès que l'entier \(s\) vérifie

$$
 s\ \geq\ b+\max_{k<m}\left(v_p(x_k)+\sum_{\substack{l<m\\l\ne k}}v_p(x_k-x_l)\right).
 \tag{1}
$$

Si \(s<j\), les colonnes engendrent donc un module contenant \(p^s(\mathcal O/p^j\mathcal O)^m\). Ce dernier exige \(m\) générateurs, comme on le voit en le quotientant par une uniformisante. Tout sous-module d'un module à \(G\) générateurs sur \(\mathcal O/p^j\mathcal O\) se génère par au plus \(G\) éléments, en prenant son image réciproque dans \(\mathcal O^G\) et en utilisant que \(\mathcal O\) est principal. On conclut \(g_{p,j}(a)\geq m\).

**Avec une unité.** Si \(P\not\equiv X^d\bmod p\), choisissons une racine \(\alpha\) de valuation nulle et posons \(f=[\mathcal O/\mathfrak m:\mathbb F_p]\). L'élément \(\beta=\alpha^{p^f-1}\) est congru à \(1\) modulo \(\mathfrak m\) et n'est pas une racine de l'unité, car \(\theta>1\) est un conjugué global. Pour \(u_e=v_p(\beta^{p^e}-1)>0\), le binôme donne \(u_{e+1}\geq\min(1+u_e,pu_e)\), avec égalité \(u_{e+1}=1+u_e\) dès que \(u_e>1/(p-1)\). Cette borne assure que ce seuil est finalement franchi. Il existe donc \(B\) et \(\gamma\) tels que \(u_e=e+\gamma\) pour \(e\geq B\), et l'on peut imposer \(p^B\geq\max(d,N)\). Prenons \(e_k'=B+fk\). Pour \(k<l\), le quotient \((p^{e_l'-e_k'}-1)/(p^f-1)\) est un entier premier à \(p\). Élever un élément congru à \(1\bmod\mathfrak m\) à cette puissance conserve la valuation de sa différence à \(1\). Il en résulte

$$
 v_p(x_l-x_k)=u_{e_k'}=B+fk+\gamma .
$$

Le membre droit de (1) est \(O(m^2)\), uniformément en \(m\). En prenant \(m=\lfloor\varepsilon\sqrt j\rfloor\) pour \(\varepsilon>0\) assez petit, puis \(j\) assez grand, on obtient \(g_{p,j}(a)\gg\sqrt j\).

**Avec une racine non unité.** Si \(P\equiv X^d\bmod p\), choisissons une racine \(\alpha\) et posons \(v_p(\alpha)=\eta>0\). Prenons \(e_k'=B+k\) avec \(p^B\geq\max(d,N)\). Les valuations \(v_p(x_k)=\eta p^{B+k}\) sont strictement croissantes. Pour \(k<l\), \(v_p(x_l-x_k)=\eta p^{B+k}\). Ainsi la quantité de (1) est au plus

$$
 b+\eta p^{B+m-1}+\eta\sum_{l=0}^{m-2}p^{B+l}=O(p^m).
$$

On a utilisé \(\sum_{l\ne k}p^{\min(k,l)}\leq\sum_{l=0}^{m-2}p^l\), en majorant les termes d'indices \(l>k\) par \(p^{l-1}\). Pour une constante \(C\) assez grande, \(m=\lfloor\log_p j-C\rfloor\) donne \(g_{p,j}(a)\geq m\) pour tout \(j\) assez grand. Cela termine la preuve.

## Deux tests exacts sur les entiers

Fixons \(p\), prenons \(c=1\) si \(p\) est impair et \(c=2\) si \(p=2\). Les deux exemples suivants ont \(\lambda=1\), \(a_n=\theta^n\) et des restes identiquement nuls. Dans les deux cas, pour tous \(m,j\geq1\),

$$
 g_{p,j}(a)=m\quad\Longleftrightarrow\quad s_m<j\leq s_{m+1}.
$$

| Base \(\theta\) | Seuil \(s_m\) | Premiers \(j\) où le rang augmente, pour \(p=2\) |
|---|---|---|
| \(1+p^c\) | \(c(m-1)+(m-1)(m-2)/2\) | \(1,3,6,10,15,\ldots\) |
| \(p\) | \((p^{m-1}-1)/(p-1)\) | \(1,2,4,8,16,\ldots\) |

Contrôle fini indépendant de la formule : pour \(p=2\), une élimination modulo \(2^j\) sur les matrices \((\theta^{2^e n})_{0\le n,e<8}\), en choisissant à chaque étape un pivot non nul de valuation minimale, retrouve exactement les deux listes pour \(1\le j\le16\). Le passage à toutes les profondeurs et précisions résulte de la preuve suivante.

En effet, écrivons \(x_e=\theta^{p^e}\). Pour \(l<e\), \(v_p(x_e-x_l)=w_l\), avec \(w_l=c+l\) dans le premier cas et \(w_l=p^l\) dans le second. La première identité s'obtient par le binôme puisque \(c>1/(p-1)\) et que \(p^{e-l}-1\) est premier à \(p\). Alors \(s_m=\sum_{l=0}^{m-2}w_l\). Le polynôme \(Q_m(X)=\prod_{l=0}^{m-1}(X-x_l)\) s'annule aux \(x_e\) pour \(e<m\) et \(v_p(Q_m(x_e))=s_{m+1}\) pour \(e\geq m\). Lorsque \(j\leq s_{m+1}\), toutes les branches \(n\mapsto\theta^i x_e^n\) sont donc annulées par \(Q_m(S)\) modulo \(p^j\). L'ensemble des solutions de cette récurrence unitaire est isomorphe à \(R_j^m\) par leurs \(m\) valeurs initiales. Le lemme sur les sous-modules donne \(g_{p,j}(a)\leq m\).

Pour la borne inverse, restreignons aux coordonnées \(n=0,\ldots,m-1\) les \(m\) branches \(i=0\), \(e=0,\ldots,m-1\). Leur matrice est \(V=(x_e^n)\). Les dénominateurs de la ligne \(e\) de son inverse ont valuation au plus \(\sum_{l\ne e,\,l<m}w_{\min(e,l)}\leq s_m\), puisque les \(w_l\) sont croissants. Ainsi \(p^{s_m}V^{-1}\) est entière sur \(\mathbb Z_p\). Si \(s_m<j\), l'image des branches contient \(p^{s_m}R_j^m\), qui exige \(m\) générateurs. D'où l'égalité annoncée.
