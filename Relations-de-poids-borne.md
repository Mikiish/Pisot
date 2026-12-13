# Relations locales de poids borné entre les arrondis

## Un critère d’algébricité indépendant du degré

**Théorème sur papier.** Soient \(\theta>1\), \(\lambda\ne0\) et des entiers \(a_n=\lambda\theta^n+O(1)\). Fixons un entier \(\ell\ge1\). Les trois conditions suivantes sont équivalentes.

1. \(\theta\) est algébrique et le coefficient dominant de son polynôme minimal primitif dans \(\mathbb Z[X]\), choisi positif, divise \(\ell\).
2. Pour une infinité d’indices terminaux \(m\), il existe des entiers \(c_{m,0},\ldots,c_{m,m}\) tels que
   \[
   c_{m,0}=\ell,\qquad \sum_{j=0}^m |c_{m,j}|\le H,\qquad
   \sum_{j=0}^m c_{m,j}a_{m-j}=o(|a_m|).
   \]
   La constante \(H\) est indépendante de \(m\), et le petit \(o\) est pris sur la sous-suite considérée.
3. Pour **chaque** \(m\) assez grand il existe des coefficients de même dominant et de poids uniformément borné qui donnent l’égalité exacte \(\sum_j c_{m,j}a_{m-j}=0\). Le plus petit indice \(m-j\) qui intervient peut simultanément tendre vers l’infini.

**De 2 à 1.** Écrivons \(z=1/\theta\) et \(Q_m(Y)=\sum_j c_{m,j}Y^j\), en complétant les coefficients par des zéros. Si \(|a_i-\lambda\theta^i|\le B\), alors
\[
\left|\sum_j c_{m,j}a_{m-j}-\lambda\theta^m Q_m(z)\right|\le BH.
\]
Ainsi \(Q_m(z)\to0\). On extrait une sous-suite sur laquelle chaque coefficient entier se stabilise. Les coefficients limites ont une somme des valeurs absolues au plus \(H\). Comme chacun des coefficients non nuls coûte au moins un, la limite est un **polynôme** \(Q\), avec \(Q(0)=\ell\). La contribution de tous les indices \(j>J\) est uniformément majorée par \(Hz^{J+1}\). En passant à la limite, \(Q(z)=0\). Le polynôme \(X^{\deg Q}Q(1/X)\) annule donc \(\theta\) et a pour coefficient dominant \(\ell\). Le lemme de Gauss donne la divisibilité annoncée.

**De 1 à 3.** Multiplions le polynôme primitif par un entier pour obtenir \(A(X)\) de coefficient dominant \(\ell\), et écrivons \(d=\deg A\). Pour le décalage \(S\), la suite \(h_n=(A(S)a)_n\) est entière et bornée, puisque \(A(\theta)=0\). Pour tout \(n\) assez grand, sa valeur \(h_n\) a déjà été atteinte. Prenons \(t_n<n\) le dernier indice où \(h_{t_n}=h_n\). Alors \(t_n\to\infty\), car les valeurs de \(h\) sont en nombre fini et chacune de celles qui subsistent réapparaît indéfiniment. La relation
\[
\big((S^{n-t_n}-1)A(S)a\big)_{t_n}=0
\]
a pour indice terminal \(m=n+d\), de coefficient \(\ell\), et pour poids au plus \(2\sum_i|[X^i]A|\). Ses indices sont tous au moins \(t_n\). L’implication de 3 à 2 est immédiate.

**Application à la série signée.** Prenons \(|x|=\theta>1,\ y=\pi\lambda\ne0\) et les entiers les plus proches de \(\lambda\theta^n\). Supposons \(\sin(yx^n)\to0\). Alors la convergence absolue équivaut à la condition 2 avec \(\ell=1\). Elle équivaut aussi à l’existence de relations de la forme 2 avec un coefficient terminal entier non nul quelconque et un poids uniformément borné. En effet, en orientant les relations et en extrayant une sous-suite, on peut fixer ce coefficient. L’algébricité ainsi obtenue et la convergence des distances vers zéro donnent une base de Pisot et des restes à décroissance géométrique. Inversement, la convergence absolue entraîne la sommabilité quadratique des distances, donc le caractère de Pisot. Son polynôme minimal est unitaire. [Pisot, 1938, chap. IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Le passage encore ouvert serait de déduire la condition 2 de la convergence des sommes partielles. Les supports des relations peuvent varier et leur diamètre peut croître sans borne. La convergence du terme intervient dans l’application. Par exemple, \(\theta=\sqrt2,\lambda=1\) satisfait la condition 3. Aux rangs impairs, les distances \(\|2^j\sqrt2\|_{\mathbb Z}\) ne tendent pas vers zéro. Sinon leurs restes signés vérifieraient finalement \(r_{j+1}=2r_j\), par intégralité de la différence et convergence vers zéro. Ils seraient donc finalement nuls, ce qui ferait de \(\sqrt2\) un rationnel dyadique.

## La plus petite combinaison à indice terminal fixé

Pour \(H\ge1\), posons
\[
L_H(m)=\min\left\{\left|\sum_{j=0}^m c_j a_{m-j}\right|:
c_j\in\mathbb Z,\ c_0\ne0,\ \sum|c_j|\le H\right\},
\qquad
\delta_H=\inf_{\substack{Q\in\mathbb Z[Y],\ Q(0)\ne0\\ \sum|[Y^i]Q|\le H}} |Q(1/\theta)|.
\]
**Déduction sur papier.** Il existe une dichotomie quantitative à chaque poids fixé. Plus précisément, si \(|a_n-\lambda\theta^n|\le B\), alors pour tous \(m\ge0\), \(H\ge1\),
\[
-HB \ \le\ L_H(m)-|\lambda|\theta^m\delta_H
\ \le\ H(B+|\lambda|/\theta).
\]
L’inégalité à gauche s’obtient en remplaçant chaque entier par son terme géométrique. Pour celle à droite, la compacité utilisée dans la preuve précédente montre que l’infimum est atteint. Tronquons un polynôme minimisant au degré \(m\). Il garde son terme constant, son poids reste au plus \(H\), et le module de la partie supprimée en \(1/\theta\) est au plus \(H\theta^{-m-1}\). La multiplication par \(|\lambda|\theta^m\) donne l’erreur annoncée.

Ainsi \(L_H(m)\) est bornée en \(m\) si un annulateur de \(\theta\) a poids au plus \(H\). Dans les autres cas, \(L_H(m)/\theta^m\) tend vers une constante strictement positive. Lorsque les erreurs \(a_n-\lambda\theta^n\) tendent vers zéro, la première branche donne même \(L_H(m)=0\) à tout rang assez grand avec le **même** poids \(H\). En effet, pour l’annulateur fixe obtenu par renversement, \(A(S)a\) est alors une suite entière tendant vers zéro. Ce résultat précise le passage recherché depuis la convergence ordinaire. Une borne \(L_H(m)=o(|a_m|)\) sur une sous-suite, à un seul poids \(H\), y suffirait.

## Certificat pour le rapport de Boyd

**Calcul par intervalles.** Pour \(\theta\) le rapport de la suite d’arrondi \(E(14,23)\), le calcul certifie
\[
\frac{|P(\theta)|}{\theta^{\deg P}}\ \ge\ 2^{-62}
\qquad\left(0\ne P\in\mathbb Z[X],\quad \sum_i |[X^i]P|\le14\right).
\]
Le degré est quelconque. On renverse \(P\) et on l’oriente pour que le terme constant soit positif. Sur chaque branche, le préfixe de ce polynôme en \(z=1/\theta\) est évalué dans un intervalle \(V\). Si le prochain terme est de degré au moins \(j\) et s’il reste un poids \(w\), tout le reste est de module au plus \(wz^j\). Avec un majorant certifié \(z_+\ge z\), dès que \(\operatorname{dist}(0,V)-wz_+^j\ge2^{-62}\), la branche entière est certifiée, y compris toutes les positions ultérieures. Avant cette coupure, chaque choix de signe, de coefficient et de position est traité, ainsi que l’arrêt au préfixe courant. Un intervalle indécis provoque un échec du certificat. L’encadrement de Boyd au rang 288 et les arrondis vers l’extérieur sur la grille \(2^{-192}\) suffisent. Le calcul à ce poids visite 42 645 516 préfixes. [Programme](cribler_poids_boyd.py) · [Encadrement du rapport](Crible-energie-Pisot.md) · [Boyd, lemme 1 corrigé](https://doi.org/10.4064/aa-48-2-191-195)

On obtient une conséquence à **tous** les rangs ultérieurs des entiers \(a_n\). Ici \(|a_n-\lambda\theta^n|\le2\). Une relation exacte de poids au plus \(H\), d’indice terminal \(m\), imposerait \(\lambda\theta^m\gamma\le 2H\), dès que \(\gamma\) minore le module des polynômes renversés de ce poids. Comme \(\lambda\theta^m\ge a_m-2\), il suffit de tester \(a_m-2>2H/\gamma\). Pour \(H=14,\gamma=2^{-62}\), l’inégalité vaut dès \(m=87\) et persiste par croissance. Sur le préfixe initial, \(P=(X^2-X-1)^2\) a poids 7 et donne \((P(S)a)_n=0\) pour \(n=0,1,2,3\), puis \((P(S)a)_4=1\). Le problème d’un annulateur de poids arbitraire reste ouvert. [Borne uniforme sur les restes du germe](Germes-et-decalages.md#distances-des-multiples-du-multiplicateur-de-boyd)

Au poids 16, un autre calcul certifie \(\delta_{16}\ge2^{-78}\). On a \(a_{109}<2+32\cdot2^{78}<a_{110}\). Toute relation exacte entre les \(a_j\) d’indice terminal \(m\ge110\) a donc un poids au moins égal à 17. Ce seuil est une conséquence uniforme du certificat.

Les deux vérifications se reproduisent par

~~~powershell
python -B -X utf8 cribler_poids_boyd.py --poids 14 --exposant 62
python -B -X utf8 cribler_poids_boyd.py --poids 16 --exposant 78
~~~

## Extension par un certificat de réseau

**Résultat certifié.** Notons \(P^*(X)=X^{\deg P}P(1/X)\). Pour le même rapport \(\theta\),
\[
\frac{|P(\theta)|}{\theta^{\deg P}}>2^{-1600}
\]
pour tout \(0\ne P\in\mathbb Z[X]\) de poids au plus 17, et pour tout \(0\ne P=\pm P^*\) de poids au plus 33. Les deux affirmations portent sur tous les degrés. En particulier, \(L_{17}(m)>0\) pour tout \(m\ge2210\), par le test \(a_m-2>34\cdot2^{1600}\). [Programme du réseau](cribler_reciproques_boyd.py) · [Programme du crible au poids 16](cribler_poids_boyd.py)

**Petits degrés.** Posons \(z=1/\theta\), \(K=1600\), \(D=116\). Pour les polynômes ordinaires de degré \(\le D\), les valeurs de base sont \(v_i=z^i\), \(0\le i\le D\). Pour les polynômes de degré \(2d+e\) avec \(0\le d\le D,\ e\in\{0,1\}\) et symétrie de signe \(\sigma\), on multiplie le polynôme renversé par \(Y^{D-d}\). Ses monômes se groupent alors par paires autour de \(D+e/2\), avec comme valeurs
\[
z^{D-j}+\sigma z^{D+j+e},\qquad 0\le j\le D.
\]
Pour \(e=0,\ j=0\), on compte le centre une seule fois si \(\sigma=1\), et on l’omet si \(\sigma=-1\). La somme des modules des coefficients ainsi groupés est au plus le poids initial \(H\). La multiplication par \(z^{D-d}\le1\) préserve l’hypothèse qu’on cherche à exclure, à savoir que le module de la valeur est au plus \(2^{-K}\).

L’encadrement de Boyd au rang 4200 donne des entiers \(b_i\) tels que \(|b_i-2^K v_i|\le2\). À une combinaison non nulle de coefficients \(c_i\) correspond le vecteur entier \((c_1,\ldots,c_s,\sum_i c_i b_i)\) du réseau engendré par les lignes \((e_i,b_i)\). Si \(\sum |c_i|\le H\) et \(\left|\sum_i c_i v_i\right|\le 2^{-K}\), sa norme au carré est au plus
\[
H^2+(2H+1)^2 .
\]
Après réduction LLL, le programme vérifie sur les entiers que le changement de base a déterminant \(\pm1\) et redonne chaque ligne. Les carrés des longueurs de Gram–Schmidt sont les rapports de deux mineurs principaux consécutifs de la matrice de Gram, calculés exactement par élimination de Bareiss. Tout vecteur non nul a une norme au moins égale à la plus petite de ces longueurs. En effet, pour le dernier coefficient non nul de sa décomposition dans la base, la projection orthogonale sur le complément des lignes précédentes conserve un multiple entier non nul du vecteur orthogonalisé.

| Famille | Degrés traités | Borne inférieure entière certifiée pour les carrés des longueurs | Seuil à exclure |
|---|---:|---:|---:|
| Coefficients symétriques | Pairs jusqu’à 232 | 1 453 467 | 5 578 |
| Coefficients antisymétriques | Pairs jusqu’à 232 | 1 958 249 | 5 578 |
| Coefficients symétriques | Impairs jusqu’à 233 | 1 570 925 | 5 578 |
| Coefficients antisymétriques | Impairs jusqu’à 233 | 1 389 622 | 5 578 |
| Ordinaires | Jusqu’à 116 | 1 383 423 | 1 514 |

En particulier, dans la dernière ligne, \(525^2+1051^2=1\,380\,226<1\,383\,423\). Aux degrés jusqu’à 116, le même réseau exclut donc aussi tout annulateur ordinaire de poids au plus 525.

**Grands degrés.** Dans un polynôme renversé ordinaire de poids au plus 17 ayant un terme au-delà du degré 116, le préfixe jusqu’au degré 116 a un terme constant non nul et un poids au plus 16. Son module en \(z\) vaut au moins \(2^{-78}\). La partie supprimée a un module au plus \(17(20/33)^{117}\). Pour un polynôme de poids au plus 33 de degré \(2d+e>233\) satisfaisant \(P=\pm P^*\), les termes strictement avant le milieu ont un poids au plus 16, par symétrie. La queue, centre éventuel compris, est au plus \(33(20/33)^{116}\), puisque \(d\ge117\). Ces deux majorations sont strictement inférieures à \(2^{-78}-2^{-1600}\). Cela donne le raccord à tous les degrés.

**Cas d’un rapport de Salem.** Si \(\theta\) était de Salem, le certificat antérieur impose que son polynôme minimal réciproque soit de degré \(2d\ge150\,142\). Son poids serait **au moins 36**. En effet, avec un poids total au plus 35, le préfixe strictement avant le centre aurait un poids au plus 17. Son module en \(z\) serait supérieur à \(2^{-1600}\) par le résultat ordinaire. Le reste aurait un module au plus \(35(20/33)^d<2^{-1600}\), puisque \(d\ge75\,071\). La possibilité d’un nombre de Salem de poids et de degré plus grands demeure. [Certificat antérieur sur le degré](Degre-des-rapports.md)

Le calcul des cinq réseaux se reproduit sur ce poste avec Python 3.13 et la copie de python-flint 0.9.0 utilisée pour la vérification.

~~~powershell
$env:PYTHONPATH = Join-Path $env:TEMP 'codex-boyd-llldeps'
python -B -X utf8 cribler_reciproques_boyd.py
~~~

Sur une installation neuve, la commande suivante fournit la dépendance dans ce même dossier.

~~~powershell
python -m pip install --target (Join-Path $env:TEMP 'codex-boyd-llldeps') python-flint==0.9.0
~~~
