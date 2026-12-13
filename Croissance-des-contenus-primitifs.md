# Combien de germes primitifs de PGCD 2 ou 3 à hauteur donnée ?

Le crible sur un décalage donne désormais ces minorations pour **chaque PGCD prescrit**, dans chaque intervalle de hauteurs de largeur relative fixée. La présente note contient les estimations de polynômes à signes et le calcul des fibres d'entropie utilisés dans cette extension. [Localisation et PGCD exact](Crible-pour-un-contenu-prescrit.md)

Soient \(\beta>2\) transcendante, \(\lambda>0\), et \(u_n=\lambda\beta^n-r_n\in\mathbb Z\), avec \(r_n\to0\). On note \(F_m(H)\) le nombre de germes primitifs de Boyd de rapport \(\beta\), de premier terme au plus \(H\), et dont le PGCD de la suite entière vaut **exactement** \(m\). La primitivité signifie l'absence de prédécesseur entier positif pour la paire initiale. À ce rapport tous les germes sont non récurrents. Ces comptes sont finis car le premier terme détermine son successeur. Pour une base transcendante initiale \(\theta>1\), on peut toujours prendre \(\beta=\theta^s>2\) et les restes de rangs \(sn\). Le passage à cette puissance conserve chaque majoration polynomiale considérée ci-dessous. Posons \(F(H)=F_2(H)+F_3(H)\).

**Résultats sur papier.** Les constantes peuvent dépendre de l'orbite et de la base. Pour tout \(k\) fixé, \(F(H)/(\log H)^k\to\infty\). Sous l'hypothèse supplémentaire \(|r_n|\le A(n+1)^{-\alpha}\), avec \(0<\alpha\le1/2\), pour tout \(H\) assez grand on a
\[
 F(H)\ \ge\ \exp\!\big(c(\log H)^{2\alpha}\big). \tag{1}
\]
En particulier \(F(H)\ge H^c\) au taux \(n^{-1/2}\). La borne concerne la réunion des deux contenus à chaque hauteur. Pour au moins l'un des deux contenus elle vaut, avec une constante éventuellement réduite, sur une suite de hauteurs tendant vers l'infini.

Il y a également une conclusion de rang multiplicatif. Dans \(G=\mathbb R_{>0}/(\mathbb Q_{>0}\beta^{\mathbb Z})\), le sous-groupe engendré par les rapports de multiplicateurs canoniques de deux germes de **même** contenu \(m\) et de hauteur au plus \(H\) a, pour \(m=2\) ou \(3\), un rang au moins égal aux minorants annoncés, à constantes près. Le choix de \(m\) peut dépendre de \(H\). Pour exclure une orbite, il suffirait, à chaque rapport transcendant \(\beta>2\), de majorer ce rang par une puissance fixe de \(\log H\) simultanément pour \(m=2,3\) le long d'une seule suite \(H_j\to\infty\). Une telle majoration pour \(F(H_j)\) suffirait aussi.

## Passer des polynômes aux contenus

Fixons une tolérance \(\delta>0\) telle que \(3(1+\beta)^2\delta(1+\delta)<1/2\). Si une suite entière positive \(w_n=t\beta^n-e_n\) vérifie \(\sup_n|e_n|\le\delta\), le triple \(3w\) est un germe. En effet, en écrivant \(b=w_{n+1}\), \(a=w_n\) et \(c=w_{n+2}\), on a
\[
 \left|c-\frac{b^2}{a}\right|
 \le (1+\beta)^2\delta+\frac{(b-\beta a)^2}{a}
 \le (1+\beta)^2\delta(1+\delta).
\]
La première majoration vient de \((S-\beta)^2w=-(S-\beta)^2e\), avec \(S\) le décalage. Le contenu de \(3w\) est au moins trois. Le principe fini appliqué à \(M=3\) donne un germe primitif de contenu exact deux ou trois, de hauteur \(\le3w_0\). Son multiplicateur canonique est dans la classe \([t]\) de \(G\), car la construction n'utilise que des changements d'échelle rationnels et des translations du rang. [Principe fini sur les contenus](Contenus-exacts-des-germes-de-Boyd.md#un-principe-fini-sur-les-contenus-exacts)

Fixons un entier \(b\ge2\) tel que \(\beta^b>4\beta/(\beta-1)+2\). Pour \(d\) grand prenons le départ \(N=\lceil Kd\rceil\), \(K\ge1\) fixé dans chaque argument, et les polynômes
\[
 Q(X)=X^{d+b}+2+2\sum_{j=1}^d c_jX^j,\qquad c_j\in\{-1,0,1\}. \tag{2}
\]
Tous sont distincts et irréductibles par Eisenstein en \(2\). La somme géométrique des \(\beta^j\) et le choix de \(b\) donnent \(Q(\beta)>\beta^d\), même si tous les \(c_j\) valent \(-1\). Pour chacun, si \(\sup_{n\ge0}|Q(S)r_{N+n}|\le\delta\), prenons
\[
 t=\lambda\beta^N Q(\beta),\qquad w_n=Q(S)u_{N+n}.
\]
Alors \(w_n>0\) à tout rang pour \(d\) assez grand. La hauteur du germe obtenu est au plus \(C_{\lambda,\beta,b}\beta^{N+d}\).

Si une famille comporte \(L\) de ces polynômes, elle fournit au moins \(L\) germes de contenus dans \(\{2,3\}\). En effet, les classes \([\lambda Q(\beta)]\) sont distinctes, par la transcendance et la factorisation dans \(\mathbb Q[X]\). Choisissons un contenu réalisé au moins \(L/2\) fois et un polynôme de référence \(Q_0\) dans cette sous-famille. Les classes des \(Q(\beta)/Q_0(\beta)\), pour les autres \(Q\), sont multiplicativement indépendantes dans \(G\). Une relation donnerait dans \(\mathbb Q(X)\) un produit de ces fractions égal à \(qX^k\). L'ordre au facteur irréductible \(Q\ne Q_0\) annule son exposant. Le rang obtenu est donc au moins \(L/2-1\).

## Sans hypothèse de vitesse

Soit \(R_d=\sup_{j\ge d}|r_j|\). Fixons \(k\ge1\), prenons \(N=d\), et mettons \(c_j=1\) sur exactement \(k\) indices et \(0\) ailleurs. On a \(|Q(S)r_{N+n}|\le(3+2k)R_d\le\delta\) dès que \(d\) est assez grand. On obtient \(L=\binom dk\) polynômes distincts. Pour chaque \(H\) grand, choisir \(d\) maximal tel que \(C_{\lambda,\beta,b}\beta^{2d}\le H\) donne \(d\asymp\log H\). Le choix de \(k\) arbitrairement grand prouve la première conclusion. On peut également prendre un \(k\) variable tant que \(k\le d\) et \((3+2k)R_d\le\delta\).

## Rang linéaire des multiplicateurs canoniques

Soit \(r_m(H)\) la dimension sur \(\mathbb Q\) de l'espace engendré par les multiplicateurs canoniques des germes comptés dans \(F_m(H)\). Pour tout \(\varepsilon>0\), à toute hauteur \(H\) assez grande, on a
\[
 \max_{m=2,3} r_m(H)\gg_\varepsilon (\log H)^{1-\varepsilon}.
\]
Si \(R_d=O(1/\log(d+2))\), on obtient \(\max_{m=2,3}r_m(H)\gg\log H\). Le décalage entre le germe construit et son ancêtre primitif peut dépendre du germe.

Reprenons les supports positifs de taille \(k\) ci-dessus. Retenons au moins \(\binom dk/2\) polynômes ayant produit le même contenu \(m\). Après division de tous les multiplicateurs par \(\lambda\), puis de chacun par son facteur rationnel, les valeurs sont \(\beta^{s_i}Q_i(\beta)\) avec \(s_i\in\mathbb Z\). Ces divisions préservent la dimension. Par transcendance, leur rang \(r\) est celui des polynômes de Laurent \(X^{s_i}Q_i(X)\) sur \(\mathbb Q\). Il y a au plus \(r\) décalages distincts, car un représentant par décalage donne des polynômes de valuations distinctes.

Sur l'espace engendré, la restriction à \(r\) coordonnées de coefficients bien choisies est injective, par extraction d'un mineur de rang \(r\). Pour un décalage \(s\) donné, les deux coefficients aux exposants \(s\) et \(s+d+b\) sont fixés. Parmi les autres coordonnées retenues, il suffit donc de choisir au plus \(k\) positions portant un \(2\). Ainsi
\[
 \tfrac12\binom dk\le r\sum_{j=0}^{k}\binom rj .
\]
À \(k\) fixé, \(r\gg_k d^{k/(k+1)}\). On choisit \(k\) assez grand pour le premier énoncé. Si \(k=o(d)\) et \(r\le d\), on a \(r\ge3k\) pour \(d\) grand, car autrement \(r2^r\le3k\,2^{3k}<\tfrac12(d/k)^k\). Alors \(\sum_{j\le k}\binom rj\le2\binom rk\) par comparaison des termes consécutifs. Ainsi \((d/r)^k\le\binom dk/\binom rk\le4r\), d'où \(r\ge d(4d)^{-1/k}\). Sous l'hypothèse logarithmique, prenons \(k=\lfloor c_0\log d\rfloor\) avec \(c_0>0\) assez petit pour \((3+2k)R_d\le\delta\). On obtient \(r\gg d\), ce qui est immédiat aussi lorsque \(r>d\). Si \(R_d=o(1/\log d)\), on peut même choisir \(k=o(d)\) tel que \(k/\log d\to\infty\) et \((3+2k)R_d\le\delta\). Alors \(r\ge(1-o(1))d\). [Borne supérieure locale pour ce rang](Ecarts-entre-hauteurs-normalisees.md)

Le rôle des décalages se mesure exactement à \(k\) fixé. Pour l'ensemble abstrait de tous les \(\binom dk\) polynômes à supports positifs, il existe des décalages donnant un rang \(O_k(d^{k/(k+1)})\). Posons \(h=\lceil(d+1)^{1/(k+1)}\rceil\) et \(D=h^{k+1}\). Pour chaque support \(j_1<\cdots<j_k\), choisissons \(0\le s<D\) en base \(h\) avec chiffre des unités nul. Pour \(\ell=1,\ldots,k\), choisissons le chiffre de rang \(\ell\) de \(s\) pour annuler celui de \(s+j_\ell\), la retenue étant déterminée par les chiffres précédents. Il y a au plus \(D/h\) valeurs possibles de \(s\), et pour chaque \(\ell\) au plus \(2D/h\) valeurs possibles de \(s+j_\ell<2D\). Tous les polynômes décalés sont ainsi portés par au plus \((2+2k)D/h\) exposants, ancres comprises. Cette optimalité porte sur les décalages arbitraires. L'arithmétique des vrais prédécesseurs pourrait imposer un rang plus élevé.

## Au-dessous de l'exposant critique

Supposons \(0<\alpha<1/2\). Prenons \(N=d\) et \(k=\lfloor c_0d^{2\alpha}/\log d\rfloor\) avec \(c_0>0\) assez petit. Sur **chaque** support de cardinal \(k\), choisissons indépendamment les signes. Pour tout \(n\ge0\), l'inégalité exponentielle pour une somme de signes indépendants donne
\[
 \mathbb P\!\left(\left|\sum_j c_j r_{N+n+j}\right|>\delta/4\right)
 \le 2\exp\!\left(-c_1 (d+n)^{2\alpha}/k\right).
\]
On peut la déduire de \(\cosh z\le e^{z^2/2}\), puis optimiser la majoration de Markov. La somme de ces probabilités pour \(n\ge0\) tend vers zéro. Sur \(d+n\in[2^i d,2^{i+1}d)\), elle est au plus \(2^{i+1}d\exp(-c_1 2^{2\alpha i}d^{2\alpha}/k)\). Prendre \(c_0\) pour que le premier terme soit \(O(d^{-2})\) et utiliser \(2^{2\alpha i}\ge1+2\alpha(\log2)i\). Le terme dominant et le terme constant de \(Q\) contribuent au plus \(3R_d\). Ainsi chaque support fournit au moins un choix acceptable. Or
\[
 \log\binom dk\ \ge\ k\log(d/k)\ \gg_\alpha\ d^{2\alpha}.
\]
Le nombre de supports retire la perte logarithmique qu'aurait donnée un support unique. Cela prouve (1) dans cet intervalle.

## Au taux critique, compter une fibre entière

Supposons \(\alpha=1/2\). Pour \(d\) signes indépendants \(\varepsilon_j\), posons \(V_n=\sum_{j=1}^d\varepsilon_j r_{N+n+j}\). Arrondissons \(V_n\) dans des cases de largeur fixe \(\Delta>0\), par \(Y_n=R(V_n/\Delta)\), avec case centrale autour de zéro. La somme des carrés des coefficients de \(V_n\) est au plus \(A^2d/(N+n)\). Il existe des constantes \(c,C>0\) telles que, en logarithmes naturels,
\[
 H(Y_n)\le C\exp(-c\Delta^2 (N+n)/(A^2d)) \tag{3}
\]
dès que le paramètre de l'exponentielle est assez grand. Voici le détail. Avec \(t=\Delta^2(N+n)/(A^2d)\), l'événement \(|Y_n|\ge j\), \(j\ge1\), a probabilité au plus \(2e^{-tj/8}\) par la borne exponentielle précédente. Comparer la loi de \(Y_n\) à la probabilité sur \(\mathbb Z\) proportionnelle à \(e^{-t|j|/16}\) donne
\[
 H(Y_n)\le \log\sum_{j\in\mathbb Z} e^{-t|j|/16} + (t/16)\mathbb E|Y_n|.
\]
La positivité de l'entropie relative justifie la comparaison. Les deux séries géométriques donnent (3). C'est la méthode d'entropie des colorations partielles, appliquée ici aux décalages de l'orbite sur toute la demi-droite. [Rothvoß, notes sur la méthode d'entropie](https://math.mit.edu/classes/18.095/lect6/notes.pdf)

Fixons \(\Delta=\delta/2\). La somme en \(n\) du majorant (3) est au plus \(C_{A,\Delta}d\exp(-c\Delta^2 K/A^2)\). Choisissons \(K\) pour que cette somme soit inférieure à \(d\log(2)/2\). Pour \(d\) fixé le mot \(Y=(Y_n)_n\) est finalement nul uniformément sur tous les choix, puisque \(d\sup_{j\ge N+n}|r_j|\to0\). La sous-additivité de l'entropie donne \(H(Y)\le d\log(2)/2\). Comme \(-\log\max_y\mathbb P(Y=y)\le H(Y)\), un même mot provient d'au moins \(2^{d/2}\) suites de signes.

Fixons un représentant \(\varepsilon^0\) de cette fibre. Les \(c_j=(\varepsilon_j-\varepsilon_j^0)/2\) sont ternaires et distincts en tant que vecteurs quand \(\varepsilon\) varie. Pour tout rang \(n\), on a \(2|\sum_j c_jr_{N+n+j}|\le\Delta\), car les deux sommes sont dans la même case. Les termes supplémentaires de \(Q\) coûtent au plus \(3R_N\), finalement inférieur à \(\delta/2\). On obtient donc \(L\ge2^{d/2}\) polynômes à la tolérance requise. Avec \(N=\lceil Kd\rceil\) et \(d\) maximal compatible avec la hauteur \(H\), cela termine (1).

Il existe également une famille exponentielle d'ordonnées convergentes à laquelle on peut imposer un même module de Cauchy. Elle demande une primitive dont les restes sont contrôlés, puis un télescopage au pas deux. [Ordonnées et modules de Cauchy](Hauteurs-et-modules-de-Cauchy.md)
