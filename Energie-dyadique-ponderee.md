# Une borne d'énergie déduite des Hankel pondérés

Soient \(\theta>1\) transcendant, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\) avec \(a_n\in\mathbb Z\). Pour les blocs \(I_j=[2^j,2^{j+1})\cap\mathbb N\), posons
\[
B=\limsup_{j\to\infty}\sum_{2^j\le n<2^{j+1}}r_n^2.
\]
En pondérant séparément les lignes et les colonnes d'un déterminant entier, on améliore la constante \(1/3\) dans \(B\ge 1/(3\theta^4)\). L'argument qui suit est sur papier. Le critère de Kronecker donne une infinité de tailles \(m\) avec \(\det(a_{i+j})_{i,j<m}\ne0\), puisque la génératrice des \(a_n\) a un pôle en \(1/\theta\) et ne peut être rationnelle sur \(\mathbb Q\). [Critère de Kronecker, théorème 1](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf#page=2) · [Borne dyadique initiale](Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)

## Choix des poids

Considérons une fonction \(\varphi:[0,1)\to(0,\infty)\) constante sur chacune d'un nombre fini de cases, ou lipschitzienne et bornée inférieurement par un réel strictement positif. Prolongeons-la par zéro sur le reste de \(\mathbb R\). Posons
\[
 f=\varphi*\varphi,\qquad
 G(\varphi)=\exp\left(2\int_0^1\log\varphi(x)\,dx\right),\qquad
 S(q,\varphi)=\sum_{j\in\mathbb Z}\ \max_{2^j q\le x\le2^{j+1}q} f(x).
\]
On a \(f(x)=O(x)\) en zéro et \(f\) est nulle au-delà de 2. La somme converge uniformément pour \(1/2\le q\le1\).

**Proposition.** Soit \(\Phi\) une famille finie de tels poids. Si
\[
 K\ \ge\ \sup_{1/2\le q\le1}\ \min_{\varphi\in\Phi}\frac{S(q,\varphi)}{G(\varphi)},
 \qquad\text{alors}\qquad
 B\ \ge\ \frac{1}{K\theta^4}. \tag{1}
\]
Avec le poids constant, \(f(x)=\min(x,2-x)\) sur \([0,2]\) et \(S(q,\varphi)=3\) pour \(\varphi=1\). On retrouve la borne initiale.

**Preuve.** Supposons \(B<\infty\). À une taille non singulière \(m\), utilisons \(q_m=2^{\lfloor\log_2 m\rfloor}/m\) et choisissons un poids réalisant le minimum en \(q_m\). Posons \(D=\operatorname{diag}(\sqrt{\varphi(i/m)})_{i<m}\), \(v_i=\theta^i\), \(R=(r_{i+j})_{i,j<m}\) et \(H=\lambda vv^\top-R\). L'intégralité donne
\[
 |\det(DHD)|\ge\prod_{i<m}\varphi(i/m).
\]
La plus grande valeur singulière de \(DHD\) est au plus \(C\theta^{2m}\). La perturbation de rang un donne \(\sigma_{j+1}(DHD)\le\sigma_j(DRD)\), pour \(1\le j<m\) (ordre décroissant). Cette inégalité résulte du min-max en restreignant à \((Dv)^\perp\). La moyenne géométrique des \(m-1\) derniers facteurs est donc au plus leur moyenne quadratique, d'où
\[
 \prod_{i<m}\varphi(i/m)\ \le C\theta^{2m}
       \left(\frac{\|DRD\|_F^2}{m-1}\right)^{(m-1)/2}. \tag{2}
\]
L'énergie normalisée du membre de droite est une somme par anti-diagonales,
\[
 \frac{\|DRD\|_F^2}{m}=\sum_{0\le n<2m}r_n^2
 \left(\frac1m\sum_{i+j=n,\ 0\le i,j<m}\varphi(i/m)\varphi(j/m)\right).
\]
La parenthèse vaut \(f(n/m)+O_\Phi(1/m)\) uniformément en \(n\). Pour des poids en escalier, le produit des deux fonctions en l'indice de sommation change de valeur en un nombre borné de points. Pour des poids lipschitziens, son erreur de Riemann sur l'intervalle de recouvrement est du même ordre. Comme \(\sum_{n<2m}r_n^2=O(\log(2m))\), l'erreur cumulée tend vers zéro.

Fixons \(\delta>0\). Au-delà d'un nombre fixé de blocs, leur énergie est au plus \(B+\delta\). Les premiers blocs contribuent \(o(1)\) puisque \(f(n/m)\to0\) à \(n\) fixé. Le découpage dyadique de \(n\) devient celui de \(n/m\) en intervalles d'extrémités \(2^j q_m\). On obtient
\[
 \frac{\|DRD\|_F^2}{m}\ \le\ (B+\delta)\,S(q_m,\varphi)+o(1).
\]
En élevant (2) à la puissance \(2/(m-1)\), le membre de gauche vaut \(G(\varphi)(1+o(1))\). La famille finie rend les erreurs uniformes. La définition de \(K\), puis \(\delta\downarrow0\), donnent (1).

## Un exemple dont la constante se calcule à la main

Avec \(\varphi(x)=1+x\) sur \([0,1)\), on a \(G=16/e^2\). La convolution vaut \(w_-(x)=x+x^2+x^3/6\) pour \(0\le x\le1\), et \(w_+(2-x)=4(2-x)-2(2-x)^2+(2-x)^3/6\) pour \(1\le x\le2\). Elle croît jusqu'à \(1\), puis décroît. Le bloc \([q,2q]\) atteint \(f(1)\), celui qui le suit atteint \(f(2q)\), et les blocs à gauche atteignent successivement \(f(2^{-j}q)\), \(j\ge0\). Ces affirmations incluent les extrémités \(q=1/2,1\), où deux blocs peuvent atteindre la même valeur. En sommant les trois séries géométriques on trouve
\[
 S(q,\varphi)=\tfrac72+6q-\tfrac83 q^2-\tfrac87 q^3,\qquad
 q_*=(\sqrt{763}-14)/18 .
\]
La dérivée s'annule en \(q_*\), seul maximum sur l'intervalle. Cela prouve sur papier
\[
 B\ \ge\ \frac{16}{e^2 S(q_*,\varphi)}\,\theta^{-4}
    = (0{,}3598086\ldots)\,\theta^{-4}.
\]

## Certifier une famille de poids rationnels

Supposons que les \(L\) cases aient même longueur et portent les valeurs rationnelles positives \(w_0,\ldots,w_{L-1}\). La convolution est affine par morceaux, avec sommets aux \(\ell/L\) pour \(0\le\ell\le2L\). Aux points \(y=k/L\),
\[
 f(k/L)=L^{-1}\sum_{i+j=k-1}w_iw_j.
\]
Entre deux valeurs successives de \(q\) pour lesquelles un bord \(2^j q\) traverse un sommet strictement positif, les sommets intérieurs à chaque bloc sont fixes. Le maximum de \(f\) sur ce bloc est alors le maximum de constantes et de deux fonctions affines en \(q\), donc une fonction convexe. La queue vers zéro se somme exactement en une fonction linéaire dès que le bord droit est inférieur à \(1/L\). Ainsi, sur chacun des sous-intervalles considérés, il suffit de certifier la borne aux deux extrémités **pour le même poids**. Des poids différents peuvent être choisis sur deux sous-intervalles adjacents. La vérification se fait sur des rationnels, car pour \(L\) pair la comparaison \(S(q,\varphi)\le K G(\varphi)\) équivaut à
\[
 S(q,\varphi)^{L/2}\ \le\ K^{L/2}\prod_{i=0}^{L-1}w_i.
\]

**Calcul fini exact.** Avec quatre cases, le profil entier \((21,32,36,46)\) donne \(\max_q S(q,\varphi)=5821/2\) et \(K=69/25\) convient. Avec seize cases, cinq profils couvrent les intervalles dont les extrémités sont \(16,22,23,25,28,32\) en unités de \(1/32\). Les comparaisons rationnelles donnent
\[
 K=\frac{5387}{2000},\qquad B\ \ge\ \frac{2000}{5387\,\theta^4}. \tag{3}
\]
Pour \(L\) puissance de deux, tous les changements sur \([1/2,1]\) sont sur la grille de pas \(1/(2L)\). En effet, pour les bords \(2^j q\) avec \(j\le1\) la relation \(2^jq=k/L\) donne un multiple de ce pas. Pour \(j\ge2\) ces bords ont déjà atteint 2. Le programme calcule la convolution aux nœuds, interpole aux bords de chaque bloc, compare aux sommets intérieurs et somme exactement la queue géométrique. Les profils ont été trouvés numériquement. Leur vérification utilise uniquement des entiers et des fractions. [Poids et certificat reproductible](crible_poids_dyadiques.py)

~~~powershell
py -3 -X utf8 -B crible_poids_dyadiques.py
~~~

## Tous les filtres polynomiaux et les innovations rationnelles

Soit \(S\) le décalage en avant des suites et \(P\in\mathbb C[X]\) un polynôme non nul. Écrivons \(\mathcal M(P)=\exp\int_{\mathbb T}\log|P(z)|\,d\sigma(z)\) pour sa mesure de Mahler, avec \(\sigma\) la mesure de Haar de masse 1. Pour toute constante \(K\) certifiée dans (1),
\[
 \limsup_{j\to\infty}\sum_{n\in[2^j,2^{j+1})}|P(S)r_n|^2
 \ \ge\ \frac{\mathcal M(P)^2}{K\theta^4}. \tag{4}
\]
Choisissons \(Q\) avec \(|Q|=|P|\) sur le cercle et \(Q(0)=\mathcal M(P)>0\). On l'obtient en remplaçant chaque facteur \(z-\alpha\) avec \(|\alpha|<1\) par \(1-\bar\alpha z\), puis en ajustant la phase constante. La formule de Jensen donne la valeur en zéro, y compris si \(P\) a des racines sur le cercle. Les énergies de \(P(S)r\) et \(Q(S)r\) sur un bloc tardif diffèrent de \(o(1)\). En effet, dans le développement des carrés, les sommes \(\sum_n r_{n+k}\bar r_{n+l}\) à différence \(k-l\) fixée ne diffèrent que par un nombre borné de termes de bord, tous \(o(1)\). Les sommes des coefficients devant chaque différence sont les mêmes par l'identité des deux modules au carré sur le cercle.

Soit \(S_m\) la matrice du décalage en avant tronqué avec des zéros à la dernière ligne. Dans (2), utilisons \(DQ(S_m)HD\). Le module du déterminant est multiplié par \(Q(0)^m\). La contribution de la suite \(\lambda\theta^n\) reste de rang au plus un et de norme \(O_{P,\Phi}(\theta^{2m})\). Le reste est \(DQ(S_m)RD\). Sauf dans les \(\deg Q\) dernières lignes, il est le Hankel pondéré de \(Q(S)r\). Sur ces dernières lignes, les entrées des deux matrices sont uniformément \(o(1)\), car tous les indices de \(r\) y tendent vers l'infini. Ces lignes contribuent \(o(1)\) aux énergies divisées par \(m\). On peut donc répéter la preuve de (1) avec l'énergie de \(Q(S)r\) si elle est bornée sur les blocs. Si sa limite supérieure est infinie, (4) est immédiate. La puissance \(2/(m-1)\) du nouveau facteur au déterminant apporte \(\mathcal M(P)^2\).

En particulier, les innovations rationnelles de Boyd
\[
 \eta_n=a_{n+2}-a_{n+1}^2/a_n
\]
satisfont, pour toute hypothétique orbite transcendante,
\[
 \boxed{\quad \limsup_{j\to\infty}\sum_{2^j\le n<2^{j+1}}\eta_n^2
 \ \ge\ \frac{2000}{5387}.\quad} \tag{5}
\]
Le quotient est défini sur la queue puisque \(a_n\sim\lambda\theta^n\). L'identité exacte donne
\[
 \eta_n=-(S-\theta)^2 r_n-\frac{(a_{n+1}-\theta a_n)^2}{a_n}.
\]
Le dernier terme est \(O(\theta^{-n})\). Sa contribution à la différence des énergies des deux suites sur les blocs tend vers zéro. Or \(\mathcal M((X-\theta)^2)=\theta^2\), d'où l'annulation du facteur \(\theta^4\) dans (4). Plus généralement, appliquer (4) au produit \(P(X)(X-\theta)^2\) donne la borne \(\mathcal M(P)^2/K\) pour l'énergie dyadique de \(P(S)\eta\). Le test (5) utilise seulement des quotients d'entiers et une constante indépendante de la base et du multiplicateur. [Identité avec les innovations](Predicteur-des-arrondis.md#comparaison-avec-les-innovations-de-boyd)

En particulier (5) impose
\[
 \limsup_n \sqrt n\,|\eta_n|\ \ge\ \sqrt{\frac{2000}{5387\log2}}
 =0{,}731861\ldots ,
\]
car la somme de \(1/n\) sur un bloc tend vers \(\log 2\). Écrivons \(\psi(u)=u|u|\). Le filtre \(P=X-1\), de mesure de Mahler 1, donne en outre
\[
 \limsup_j\sum_{n\in[2^j,2^{j+1})}
 \big|\psi(\eta_{n+1})-\psi(\eta_n)\big|
 \ \ge\ \frac{1000}{5387}.
\]
On a utilisé l'inégalité \((u-v)^2\le2\,|\psi(u)-\psi(v)|\), formalisée séparément dans Lean. [Énoncé Lean](Pisot.lean#L1300)

## Comparaison ponctuelle avec le seuil publié par Hata

Hata démontre que \(\theta\) est de Pisot et \(\lambda\in\mathbb Q(\theta)\) si \(\lambda>0,\theta>1\) et \(\limsup_n\sqrt n\,\|\lambda\theta^n\|_{\mathbb Z}<c_H/\theta^2\), avec \(c_H=0{,}90258454\ldots\). Le signe de \(\lambda\ne0\) se traite par symétrie. [Hata, *Note on the fractional parts of \(\lambda\theta^n\)*, théorème, p. 154](https://www.impan.pl/shop/en/publication/transaction/download/product/83242#page=2)

**Déduction sur papier.** Dans ce critère on peut prendre
\[
 c_*=\frac{4^{4/3}}{e\sqrt{9-4\log 2}}=0{,}93604860\ldots .
\]
En particulier toute orbite transcendante à restes tendant vers zéro satisferait les deux bornes
\[
 \theta^2\limsup_n\sqrt n\,|r_n|\ \ge\ c_*,
 \qquad
 \limsup_n\sqrt n\,|\eta_n|\ \ge\ c_* . \tag{6}
\]
Cette seconde estimation est plus forte que la conséquence ponctuelle immédiate de (5). L'énoncé dyadique (5) impose en plus une contrainte sur l'énergie totale de blocs.

Pour la preuve, prenons un poids lipschitzien strictement positif sur \([0,1]\). Si une suite \(u_n\) vérifie \(\limsup\sqrt n\,|u_n|=L<\infty\), son Hankel \(H_m(u)\) satisfait
\[
 \limsup_m\frac{\|D H_m(u)D\|_F^2}{m}
 \le L^2 I_\varphi,\qquad
 I_\varphi=\int_0^1\!\!\int_0^1\frac{\varphi(x)\varphi(y)}{x+y}\,dx\,dy .
\]
En effet, les anti-diagonales d'indice fixé contribuent \(o(1)\). Sur la queue, majorons \(u_n^2\) par \((L+\delta)^2/n\). Dans le triangle \(1\le i+j<\varepsilon m\), le majorant divisé par \(m\) a une somme \(O(\varepsilon)\), car l'anti-diagonale \(i+j=n\) contient \(n+1\) entrées. L'intégrale sur le triangle correspondant est aussi \(O(\varepsilon)\). Hors du triangle, la somme est une somme de Riemann usuelle. On conclut par \(\varepsilon,\delta\downarrow0\).

Pour \(u=r\), (2) donne alors \(\theta^2L\ge\sqrt{G(\varphi)/I_\varphi}\). Pour \(u=\eta\), utiliser exactement le filtre \(Q=(X-\theta)^2\), de terme constant \(\theta^2\), dans la preuve de (4). Sur le Hankel filtré, l'erreur par rapport à \(-\eta\) est exponentielle sur chaque anti-diagonale et a une norme de Frobenius bornée. Les deux lignes de bord ont une norme \(o(\sqrt m)\) puisque \(r_n\to0\). Après division de la norme par \(\sqrt m\), ces deux contributions disparaissent. Le facteur \(Q(0)\) compense \(\theta^2\), ce qui donne \(L\ge\sqrt{G(\varphi)/I_\varphi}\).

Prenons \(\varphi(x)=1+3x\). On a \(G=4^{8/3}e^{-2}\). Sur le carré unité, les trois intégrales de \(1/(x+y)\), de \((x+y)/(x+y)\) et de \(xy/(x+y)\) valent respectivement \(2\log2,\ 1,\ (2/3)(1-\log2)\). La dernière s'obtient par symétrie puis en posant \(y=xt\) sur \(y\le x\). D'où \(I_\varphi=9-4\log2\), et (6). Pour l'énoncé de classification, l'hypothèse ponctuelle stricte entraîne déjà \(r_n\to0\). La première inégalité exclut la transcendance. On applique ensuite le théorème publié de Pisot–Vijayaraghavan pour les bases algébriques. [Kwapisz, théorème 1](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf#page=1)

Le gain accessible à cette majoration de Frobenius a lui-même une borne. En appliquant Jensen à l'intégrande positif de \(I_\varphi\), on obtient
\[
 \sqrt{\frac{G(\varphi)}{I_\varphi}}
 \le \exp\left(\tfrac12\int_0^1\!\!\int_0^1\log(x+y)\,dx\,dy\right)
 =2e^{-3/4}=0{,}9447331\ldots .
\]
Cette borne concerne l'optimisation en \(\varphi\) dans cette preuve. La constante arithmétique optimale reste inconnue ici.

On peut aussi employer \(\varphi(x)=x^a(1+bx)\) avec \(a=1/7,\ b=7/5\), par passage à la limite depuis \((x+\varepsilon)^a(1+bx)\). La convergence de l'intégrale de \(\log\varphi\) suit de l'intégrabilité de \(\log x\), celle de \(I_\varphi\) de l'intégrabilité de \(1/(x+y)\). Avec \(J(a)=\int_0^1 t^a/(1+t)\,dt\), le même changement de variables donne
\[
 G=(12/5)^{24/7}e^{-16/7},\quad
 I_\varphi=\frac{2J(a)}{2a+1}+
 \frac{2b[J(a)+J(a+1)]}{2a+2}+
 \frac{2b^2J(a+1)}{2a+3}.
\]
Ainsi \(\sqrt{G/I_\varphi}=0{,}93702550\ldots\) est un autre seuil admissible dans (6). Pour reproduire le calcul, \(J(a+1)=1/(a+1)-J(a)\), et le développement de \(1/(1+t)\) en puissances de \((1-t)/2\) donne
\[
 J(a)=\sum_{k\ge0}\frac{k!}{2^{k+1}\prod_{h=1}^{k+1}(a+h)} .
\]
Le reste après \(k=0,\ldots,d-1\) est compris entre zéro et \(2^{-d}/(a+1)\). Un certificat du seuil rationnel \(937/1000\) s'obtient avec \(d=24\). La somme partielle plus ce majorant est inférieure à \(59165/100000\). La formule pour \(I_\varphi\) est croissante en \(J(1/7)\) et donne \(I_\varphi<233027/100000\). Enfin \(e<2718282/10^6\) par la série exponentielle et
\[
 (12/5)^{24}>
 (2718282/10^6)^{16}\left((937/1000)^2\,233027/100000\right)^7 .
\]
Ces comparaisons rationnelles donnent bien \(\sqrt{G/I_\varphi}>937/1000\). Le programme vérifie les majorations rationnelles de \(J,I_\varphi,e\) et la dernière comparaison. Lean 4.34.1 vérifie séparément cette dernière comparaison dans \(\mathbb Q\) et le passage aux réels positifs \(c,E,I\) sous les deux majorations indiquées et l'égalité \(E^{16}(c^2I)^7=(12/5)^{24}\). La majoration du Hankel et l'évaluation intégrale sont des preuves sur papier. [Vérification en fractions](crible_poids_dyadiques.py) · [Comparaison et implication compilées dans Lean](Pisot.lean#L1332)

**Énergie au-dessus du seuil.** Un nombre uniformément borné d'exceptions par grand bloc ne suffirait pas à franchir le seuil ponctuel. Pour \(c\ge0\), posons
\[
 D_c=\limsup_{j\to\infty}\sum_{n\in I_j}
       \left(|\eta_n|^2-\frac{c^2}{n}\right)_+ .
\]
Pour tout poids \(\varphi\) strictement positif et lipschitzien,
\[
 D_c\ \ge\
 \frac{(G(\varphi)-c^2 I_\varphi)_+}
      {\sup_{1/2\le q\le1}S(q,\varphi)} .
\]
En effet, dans l'énergie pondérée de \(H_m(\eta)\), le majorant \(c^2/n\) contribue au plus \(c^2 I_\varphi+o(1)\) par le calcul ponctuel. Les excès contribuent au plus \((D_c+\delta)S(q_m,\varphi)+o(1)\) par le découpage dyadique. Quand \(D_c<\infty\), l'énergie de \(\eta\) sur un bloc est bornée, donc les erreurs de bord du déterminant filtré disparaissent comme dans (5). Celui-ci minore l'énergie pondérée par \(G(\varphi)-o(1)\) aux tailles non singulières. On termine par \(\delta\downarrow0\).

En particulier \(D_c>0\) pour tout \(c\le937/1000\), en prenant une régularisation suffisamment petite du poids \(x^{1/7}(1+7x/5)\). Puisque \(\eta_n\to0\), une infinité de blocs contiennent alors un nombre tendant vers l'infini d'indices où \(\sqrt n|\eta_n|>c\). Si en outre \(\sup_{n\gg1}\sqrt n|\eta_n|\le M<\infty\), la proportion de tels indices dans \(I_j\) a une limite supérieure au moins \(D_c/M^2>0\). Pour les restes \(r\), la même preuve remplace \(G(\varphi)\) par \(G(\varphi)/\theta^4\) dans le numérateur.

## Un critère de récurrence sans supposer les restes convergents

Soient maintenant \(a_n\in\mathbb Z\), \(\theta>1\), \(\lambda\ne0\) avec seulement \(r_n=\lambda\theta^n-a_n\) **borné**. Si
\[
 \limsup_j\sum_{n\in I_j}\eta_n^2 < 2000/5387 ,
\]
alors les \(a_n\) satisfont une récurrence linéaire rationnelle sur la queue, \(\theta\) est de Pisot et \(r_n\) décroît géométriquement en module. Cela s'applique en particulier au multiplicateur canonique d'un germe d'arrondi de rapport limite strictement supérieur à 1. [Boyd, estimation des restes d'un germe, lemme 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=4)

Pour le voir, posons \(h_n=(a_{n+1}-\theta a_n)^2/a_n=O(\theta^{-n})\) sur la queue. Sur les suites bornées, l'inversion de \((S-\theta)^2\) donne
\[
 r_n=-\sum_{k\ge0}(k+1)\theta^{-k-2}(\eta_{n+k}+h_{n+k}).
\]
Toute translation vers la droite d'un bloc \(I_j\) rencontre au plus deux blocs dyadiques, car le rapport de ses extrémités est au plus 2. Par l'inégalité triangulaire dans \(\ell^2(I_j)\) et la sommabilité du noyau, \(B<\infty\). Aux deux dernières lignes du Hankel filtré par \((S_m-\theta I)^2\), les segments de \(r\) de longueur \(m\) commencent en \(m-O(1)\) et ont donc une énergie bornée. Cela suffit pour que les corrections de bord divisées par \(\sqrt m\) tendent vers zéro. La preuve de (5) donne alors la même minoration dès qu'il existe une infinité de déterminants entiers non nuls. La stricte inégalité de l'hypothèse les annule donc finalement et le critère de Kronecker rend la génératrice \(A\) rationnelle sur \(\mathbb Q\).

La série \(R(z)=\lambda/(1-\theta z)-A(z)\) est dès lors rationnelle, holomorphe dans le disque et sans pôle au cercle unité. Pour ce dernier point, \(B<\infty\) entraîne \(\sum_{n<N}r_n^2=O(\log(2N))\) et \(\sum_{n<N}|r_n|=o(N)\) par Cauchy–Schwarz. Une sommation d'Abel donne \((1-\rho)\sum_n|r_n|\rho^n\to0\), ce qui exclut même un pôle simple au cercle. Le rayon de convergence de \(R\) est donc strictement supérieur à 1. Enfin \(1/\theta\) est un pôle de \(A\), d'où l'algébricité de \(\theta\) et la classification par le théorème de Pisot–Vijayaraghavan. De même, la seule hypothèse \(\limsup\sqrt n\,|\eta_n|<937/1000\) impose cette classification. Elle entraîne d'abord \(\eta_n\to0\), donc \(r_n\to0\) par le noyau sommable, et l'on applique (6) avec le poids précédent.

## Une limite de spectres dyadiques possède une partie absolument continue

Supposons \(B<\infty\), posons \(I_b=[2^b,2^{b+1})\cap\mathbb N\) et introduisons les mesures positives
\[
 d\nu_b(z)=\left|\sum_{n\in I_b} r_n z^{-n}\right|^2\,d\sigma(z).
\]
Une sous-suite des \(\nu_b\) converge faiblement vers une mesure dont la partie absolument continue a masse au moins \(1/(K\theta^4)\). L'assertion porte sur une limite de blocs individuels, même si les fréquences où se concentre l'énergie changent d'un bloc au suivant.

**Preuve.** Parmi les tailles \(m\) de déterminant entier non nul, choisissons une sous-suite sur laquelle le poids retenu est fixe, \(q_m\to q\), et \(\nu_{\lfloor\log_2 m\rfloor+l}\to\nu^{(l)}\) pour chaque entier fixé \(l\le1\). Une extraction diagonale existe par la borne de masse. Écrivons \(\alpha_l(u)=\max_{[2^l u,2^{l+1}u]}f\). Ces poids sont continus en \(u\), nuls pour \(l\ge2\) et \(O(2^l)\) vers \(-\infty\), uniformément en \(u\). Posons
\[
 \mu=\frac{1}{S(q,\varphi)}\sum_{l\le1}\alpha_l(q)\nu^{(l)} .
\]
Pour un polynôme complexe fixé \(P\), l'énergie de \(P(S)r\) sur \(I_b\) diffère de \(\int |P|^2\,d\nu_b\) de \(o(1)\). En effet, sur le cercle, la multiplication du polynôme du bloc par \(P(z)\) décale ses coefficients. Les termes de bord ont une norme euclidienne qui tend vers zéro et la norme du bloc est bornée. Avec \(Q\) comme dans (4), gardons la somme avec les poids \(\alpha_l(q_m)\) dans (2), au lieu de majorer chaque énergie par la limite supérieure. La contribution des décalages \(l<-h\) est \(O_P(2^{-h})\) par \(B<\infty\). Le terme de rang \(n=0\) a un poids tendant vers zéro. On peut donc passer à la limite terme à terme et obtenir
\[
 S(q,\varphi)\int |P|^2\,d\mu\ \ge\
 \frac{G(\varphi)\mathcal M(P)^2}{\theta^4}.
\]
L'extraction portait uniquement sur les spectres des blocs et vaut pour tout \(P\). La formule de prédiction de Szegő, appliquée à \(P(0)=1\) et à \(d\mu=w\,d\sigma+d\mu_s\), donne \(\exp\int\log w\,d\sigma\ge1/(K\theta^4)\). En particulier \(\int w\,d\sigma\ge1/(K\theta^4)\). Comme \(\mu\) est une combinaison convexe **dénombrable**, sa partie absolument continue est la même combinaison des parties absolument continues des \(\nu^{(l)}\). Au moins une d'entre elles a donc la masse requise. La minoration de la moyenne géométrique porte sur \(\mu\), et la minoration de masse sur l'un des blocs limites. [Formule de Szegő pour les mesures du cercle, Bekker et Cima, §5](https://mfat.imath.kiev.ua/article/2021/02/mfat_2021_02_1560.pdf#page=6)

Le même mélange appliqué aux innovations donne une moyenne géométrique de la densité au moins \(1/K\). En effet, à une erreur de bord de norme tendant vers zéro, leur polynôme sur un bloc est celui des restes multiplié par \(-(z-\theta)^2\), avec la convention \(z^{-n}\) ci-dessus. La correction exponentiellement décroissante de (5) n'affecte aucune de ces limites. La densité du mélange est donc multipliée par \(|z-\theta|^4\), de moyenne géométrique \(\theta^4\).

## Portée pour la série initiale

Le seuil ponctuel donne une région de convergence absolue décrite directement par les termes. Pour \(x=\pm\theta\), \(\theta>1\), et \(y=\pi\lambda\ne0\),
\[
 \theta^2\limsup_{n\to\infty}\sqrt n\,|\sin(yx^n)|
 \ \le\ \frac{937\pi}{1000}
 \quad\Longrightarrow\quad (x,y)\in D_{\rm abs}.
\]
En effet, l'hypothèse entraîne que le sinus tend vers zéro, donc \(r_n\to0\) pour les arrondis au plus proche. Les deux limites supérieures relatives au sinus et à \(r_n\) diffèrent d'un facteur \(\pi\). La stricte inégalité du certificat pour \(937/1000\) permet l'inégalité large dans l'hypothèse. Une fois la base de Pisot reconnue, le multiplicateur de cette orbite appartient à \(M_\theta\) et les termes décroissent géométriquement. [Classification publiée, Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Pour une série conditionnellement convergente, notons \(T_n=\sum_{k\ge n}\sin(yx^k)\) sa queue signée. Comme \(\sin(yx^n)=T_n-T_{n+1}\), elle vérifierait
\[
 \limsup_n \sqrt n\,|T_n|>\frac{937\pi}{2000\theta^2}.
\]
En effet, si la limite supérieure à gauche est finie, l'inégalité triangulaire donne \(\limsup\sqrt n\,|\sin(yx^n)|\le2\limsup\sqrt n\,|T_n|\). Une convergence ordinaire dont la queue signée décroît plus vite que ce seuil est ainsi absolue à l'ordonnée considérée.

Pour \(x=\pm\theta\), \(y=\pi\lambda\) et \(s_n=\sin(yx^n)\), on a \(s_n^2=(\pi^2+o(1))r_n^2\). La borne sur \(B\) donne donc la même borne multipliée par \(\pi^2\) pour la limite supérieure des énergies dyadiques des sinus, y compris si celle-ci est infinie. Une convergence conditionnelle à l'ordonnée initiale exigerait que les sommes sur tous les sous-intervalles tardifs tendent uniformément vers zéro malgré cette énergie. L'argument fait intervenir les carrés des termes et laisse cette possibilité ouverte.

Sur des suites réelles abstraites, une partie absolument continue peut coexister avec l'annulation exacte des sommes par paires. Fixons \(\alpha\) irrationnel et posons \(v_{2k}=-v_{2k+1}=\sqrt{2/k}\cos(2\pi\alpha k^2)\) pour \(k\ge1\). Pour tout \(c\) réel, la série \(\sum_n\sin(cv_n)\) converge par paires, et le terme isolé en fin de somme tend vers zéro. Les spectres des blocs de \(v\) tendent pourtant vers \((\log 2)|1-z|^2\,d\sigma\). En effet les blocs sont des unions de paires, et leur polynôme est \((1-z^{-1})\sum_k v_{2k}z^{-2k}\) sur les demi-blocs correspondants. La moyenne de \(2\cos^2(2\pi\alpha k^2)\) tend vers 1 et les corrélations à tout décalage entier fixé non nul tendent vers zéro. La formule du produit des cosinus ramène ces affirmations à des exponentielles de phase linéaire ou quadratique de coefficient dominant irrationnel. La sommation par parties avec le poids \(1/k\) donne les limites de Fourier annoncées, le remplacement de \(1/\sqrt{k(k+h)}\) par \(1/k\) coûtant \(o(1)\) sur le bloc. La convergence des coefficients et la bornitude des masses donnent la convergence faible. Si des entiers réalisaient ces \(v_n\) comme restes d'une base transcendante, les sommes par paires donneraient \(\lambda(1+\theta)\theta^{2k}\in\mathbb Z\) sur la queue, donc \(\theta^2\in\mathbb Q\). [Théorème d'équidistribution polynomiale de Weyl, théorème 10.23](https://www.math.uni-leipzig.de/~eisner/book-EFHN.pdf#page=211)

## Distance des restes filtrés et des innovations aux profils analytiques

**Proposition sur papier.** Soient \(\theta>1\) transcendant, \(\lambda\ne0\), \(a_n\in\mathbb Z\) et \(r_n=\lambda\theta^n-a_n\to0\). Pour tout \(P\in\mathbb C[X]\setminus\{0\}\) et tout profil fixé \(g(z)=\sum_{n\ge0}g_nz^n\) de la classe de Smirnov \(N^+\) du disque, posons \(e_n=(P(S)r)_n-g_n\). Cela vaut en particulier pour tout \(g\in H^p\), \(p>0\). On a simultanément
\[
 \limsup_{j\to\infty}\sum_{n\in I_j}|e_n|^2
 \ \ge\ \frac{2000\,\mathcal M(P)^2}{5387\,\theta^4},
 \qquad
 \limsup_{n\to\infty}\sqrt n\,|e_n|
 \ >\ \frac{937\,\mathcal M(P)}{1000\,\theta^2}.
\]
Le cas \(P=1\) et les estimations de Toeplitz utilisées ci-dessous sont établis dans la [preuve de la distance aux profils analytiques](Distance-aux-profils-analytiques.md).

**Réalisation du filtre sur les matrices entières.** Soit \(H_m(b)=(b_{i+j})_{0\le i,j<m}\), et soit \(S_m\) le décalage sur les lignes donné par \((S_m v)_i=v_{i+1}\), nul à la dernière ligne. Écrivons \(P=c\prod_\alpha(X-\alpha)\), avec répétition des racines, \(d=\deg P\), et \(k=\#\{\alpha:|\alpha|<1\}\). Prenons
\[
 U_m=c\prod_{|\alpha|<1}(I-\alpha S_m^*)
          \prod_{|\alpha|\ge1}(S_m-\alpha I).
\]
Chaque facteur est triangulaire et \(|\det U_m|=\mathcal M(P)^m\). Leurs normes d’opérateur sont bornées indépendamment de \(m\). À distance au moins \(d\) des deux bords, le produit agit comme \(S^{-k}P(S)\), puisque \(I-\alpha S^{-1}=S^{-1}(S-\alpha)\). Pour une suite \(b\), notons \(b'_n=b_{n-k}\) si \(n\ge k\) et \(b'_n=0\) sinon. On a
\[
 U_m H_m(r)=H_m((P(S)r)')+V_m,\qquad \|V_m\|_F=o(\sqrt m).
\]
En effet, le défaut est porté par au plus \(2d\) lignes. Sur chacune des lignes du haut, sa somme de carrés est un \(o(m)\) par moyenne de Cesàro de décalés de \(|r_n|^2\), avec un coût \(O_{P,r}(1)\) pour le coin initial. Sur les lignes du bas, tous les restes en jeu ont des indices au moins \(m-2d\) et tendent uniformément vers zéro. Si \(d=0\), l’identité ne présente aucun défaut.

**Séparation de la première valeur singulière.** Il suffit de traiter le cas où l’énergie de \(e\) sur les blocs dyadiques est bornée. Cette condition vaut également lorsque \(\limsup\sqrt n\,|e_n|<\infty\). Le décalage fixe donne \(\|H_m(e')\|_F=O(\sqrt m)\) par sommation sur les anti-diagonales. Le profil de coefficients \(g'_n\) est \(z^kg(z)\in N^+\). Pour tout \(0<\varepsilon<1\), choisissons \(t\in H^\infty\) avec \(\|t\|_\infty\le1\), \(|t(0)|>1-\varepsilon\) et \(tz^kg\in H^\infty\), par le choix du dénominateur extérieur dans la preuve sans filtre. Posons \(T=T_m(t)\) et \(D=\operatorname{diag}(\sqrt{\varphi(i/m)})\) pour un poids admissible de la note.

À toute taille où \(\det H_m(a)\ne0\), considérons \(Z_m=DTU_mH_m(a)T^\top D\). L’intégralité de \(H_m(a)\) donne
\[
 |\det Z_m|\ge |t(0)|^{2m}\mathcal M(P)^m\prod_{i<m}\varphi(i/m).
\]
Écrivons \(H_m(a)=\lambda vv^\top-H_m(r)\), \(v_i=\theta^i\). Après transformation, le premier terme est de rang au plus un. La somme des valeurs singulières du reste est au plus
\[
 \sqrt m\,\|D H_m(e')D\|_F+o(m).
\]
En effet, le double produit \(T H_m(g')T^\top\) a norme de Frobenius \(o(\sqrt m)\) par l’identité de Cantor. Le défaut \(V_m\) reste lui aussi de norme \(o(\sqrt m)\) après les multiplications bornées. Chacun a donc une norme trace \(o(m)\). Enfin \(\|DT-TD\|_F=o(\sqrt m)\) et \(\|H_m(e')\|_F=O(\sqrt m)\) permettent de déplacer les deux poids à l’intérieur du terme en \(e'\) pour un coût \(o(m)\) en norme trace. Le transposé est le transposé ordinaire même pour les coefficients complexes. Les estimations sont uniformes pour une famille finie de poids.

On a \(\sigma_1(Z_m)=O(\theta^{2m})\) directement par la décomposition de \(H_m(a)\) et les normes bornées des facteurs matriciels. Pour les \(m-1\) valeurs singulières suivantes, le min-max pour une perturbation de rang au plus un borne leur somme par la norme trace du reste. L’inégalité arithmético-géométrique sur ces seuls \(m-1\) facteurs et le minorant du déterminant impliquent, aux tailles non singulières,
\[
 \frac{\|D H_m(e')D\|_F^2}{m}
 \ \ge\ \frac{|t(0)|^4\mathcal M(P)^2}{\theta^4}G(\varphi)-o(1).
\]
La limite est prise à \(t\) fixé, avant de faire tendre \(\varepsilon\) vers zéro.

Pour revenir à \(e\), la convolution \(f=\varphi*\varphi\) est lipschitzienne pour chacun des poids utilisés, car leur prolongement par zéro est à variation bornée. Dans la somme pondérée par anti-diagonales, remplacer \(f((n+k)/m)\) par \(f(n/m)\) coûte \(O_{\varphi,k}(\log(2m)/m)\), puisque \(\sum_{n\le2m}|e_n|^2=O(\log(2m))\). La même majoration vaut pour l’erreur des sommes de Riemann. On peut sommer sur tous les \(n\ge0\), avec \(f\) prolongée par zéro hors de \([0,2]\), ce qui traite aussi le dernier bord. Le découpage dyadique qui a donné (3) fournit donc la première borne de la proposition. Pour \(L=\limsup\sqrt n\,|e_n|<\infty\), le calcul ponctuel de (6) donne au contraire le majorant \(L^2 I_\varphi\) en limite supérieure. On obtient \(L\ge\mathcal M(P)\theta^{-2}\sqrt{G(\varphi)/I_\varphi}\). Le poids régularisé du certificat ponctuel donne la stricte inégalité annoncée.

**Innovations de Boyd.** Posons \(\eta_n=a_{n+2}-a_{n+1}^2/a_n\) sur la queue où le dénominateur est non nul. Comme en (5),
\[
 -(S-\theta)^2r_n=\eta_n+\frac{(a_{n+1}-\theta a_n)^2}{a_n},\qquad
 \frac{(a_{n+1}-\theta a_n)^2}{a_n}=O(\theta^{-n}).
\]
Pour tout filtre \(P\) et tout \(g\in N^+\) comme ci-dessus, appliquons la proposition au filtre \(-P(X)(X-\theta)^2\) avec le même \(g\). L’erreur exponentielle après application de \(P(S)\) a norme \(\ell^2(I_j)\) tendant vers zéro et est \(o(n^{-1/2})\) au rang \(n\). Comme \(\mathcal M((X-\theta)^2)=\theta^2\), il vient
\[
 \limsup_j\sum_{n\in I_j}|(P(S)\eta)_n-g_n|^2
 \ \ge\ \frac{2000}{5387}\mathcal M(P)^2,\qquad
 \limsup_n\sqrt n\,|(P(S)\eta)_n-g_n|
 \ >\ \frac{937}{1000}\mathcal M(P).
\]
En particulier ces deux constantes sont indépendantes de \(\theta\) pour \(P=1\), même après soustraction d’un profil analytique fixé.
