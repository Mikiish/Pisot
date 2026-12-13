# Un critère de Pisot calculable sur les arrondis

Soient \(\theta>1,\ \lambda\ne0,\ a_n\in\mathbb Z\) avec \(r_n=\lambda\theta^n-a_n\to0\). On peut tester l'alternative algébrique ou transcendante sur une suite **croissante de rationnels** dépendant des seuls \(a_n\). Une seule taille donne un minorant certifié. La conclusion arithmétique porte sur la suite des tailles pour une même orbite.

## Un minimum sur chaque préfixe

Partons d'une suite entière \(a=(a_n)_{n\ge0}\) quelconque. Pour \(N\ge1\), soit \(L_N=(a_{i-j}\mathbf 1_{i\ge j})_{0\le i,j<N}\), triangulaire inférieure, avec zéros au-dessus de la diagonale. Posons \(G_N=I+L_N^\top L_N,\ D_N=\det G_N,\ D_0=1\). Définissons
\[
m_N=\min_{b_0=1,\ b\in\mathbb R^N}
 \sum_{i<N}\left(b_i^2+\left(\sum_{j=0}^i a_{i-j}b_j\right)^2\right).
\tag{1}
\]
Ce minimum mesure le coût d'un filtre causal \(b\), en comptant à la fois ses coefficients et sa sortie. La matrice \(G_N\) est définie positive, donc le minimiseur \(b^{(N)}\) est unique. Son système linéaire a des coefficients entiers, donc il est rationnel. Supprimer la première ligne et la première colonne de \(G_N\) laisse \(G_{N-1}\), car les \(N-1\) dernières colonnes de \(L_N\) sont celles de \(L_{N-1}\) précédées d'une ligne nulle. Le complément de Schur donne
\[
m_N=D_N/D_{N-1}.
\]
En tronquant un candidat de longueur \(N+1\), on obtient \(m_N\le m_{N+1}\).

**Critère sur papier.** La série formelle \(A(z)=\sum_{n\ge0}a_nz^n\) appartient à \(\mathbb Q(z)\) si et seulement si \(\sup_N m_N<\infty\). Aucun rayon de convergence préalable n'est nécessaire.

**Preuve.** Si \(A=P/Q\) avec \(Q(0)=1\), les \(N\) premiers coefficients de \(Q\) sont admissibles et leur sortie est la troncature de \(P\). D'où \(m_N\le\|Q\|_2^2+\|P\|_2^2\), avec la norme euclidienne des coefficients. Réciproquement, si \(m_N\le M\), une extraction diagonale des minimiseurs donne une suite \(b\) de premier terme \(1\). À tout rang fixé, la convolution est une somme finie. Le passage à la limite sur chaque préfixe donne \(\sum_n(|b_n|^2+|(a*b)_n|^2)\le M\). Les deux séries \(B=\sum b_nz^n\) et \(C=\sum(a*b)_nz^n\) sont donc dans \(H^2\). Le germe \(C/B\) en zéro a pour série de Taylor \(A\). Il se prolonge en fonction méromorphe de caractéristique bornée dans le disque, car cette classe est un corps contenant \(H^2\). Le théorème publié de D. G. Cantor force la rationalité de ce germe à coefficients entiers. La rationalité est sur \(\mathbb Q\) par le critère de rang de Hankel ou la résolution d'un système linéaire rationnel. [D. G. Cantor, *Power series with integral coefficients*, 1963, théorème 1, p. 365](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf#page=4)

**Application à l'orbite.** Pour \(\lambda\theta^n=a_n+r_n,\ r_n\to0\), la série de Taylor des arrondis se prolonge au disque sous la forme
\[
A(z)=\frac{\lambda}{1-\theta z}-\sum_{n\ge0}r_nz^n .
\]
Son pôle en \(1/\theta\) donne l'algébricité de \(\theta\) dès que \(A\in\mathbb Q(z)\). Le théorème de Pisot–Vijayaraghavan donne alors le caractère de Pisot. Dans l'autre sens, si \(\theta\) est de Pisot et \(P\) son polynôme minimal, \(P(S)a=-P(S)r\) est une suite entière tendant vers zéro, donc finalement nulle. La série \(A\) est rationnelle. Ainsi \(\theta\) est de Pisot exactement lorsque \(m_N\) est bornée. Si \(\theta\) est transcendante, \(m_N\to+\infty\) et \(D_N^{1/N}\to+\infty\) car \(\log D_N=\sum_{j=1}^N\log m_j\). [Kwapisz, théorème 1](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf#page=1)

## Prédiction du terme suivant

Au rang \(N\ge1\), calculons le rationnel
\[
\pi_N=-\sum_{j=1}^{N-1}b^{(N)}_j a_{N-j},\qquad e_N=a_N-\pi_N .
\]
Le prédicteur \(\pi_N\) utilise le préfixe \(a_0,\ldots,a_{N-1}\). Son erreur satisfait
\[
m_1=1+a_0^2,\qquad m_{N+1}=m_N+\frac{e_N^2}{m_N}. \tag{2}
\]
En effet, prenons comme coordonnées libres \(b_1,\ldots,b_N\) et centrons-les en \((b^{(N)}_1,\ldots,b^{(N)}_{N-1},0)\). Le coût avant le dernier coefficient de sortie vaut \(m_N+h^\top T h\) pour l'écart \(h\) à ce centre et \(T=\operatorname{diag}(G_{N-1},1)\). Le dernier coefficient de sortie vaut \(e_N+v^\top h\) avec \(v=(a_{N-1},\ldots,a_0)^\top\). Le minimum ajouté est \(e_N^2/(1+v^\top T^{-1}v)\) par complétion du carré. Or \(G_N=T+vv^\top\), en isolant la dernière ligne de \(L_N\). Le lemme du déterminant donne \(1+v^\top T^{-1}v=D_N/D_{N-1}=m_N\).

En particulier \(\sum_{N\ge1}e_N^2<\infty\) équivaut à \(A\in\mathbb Q(z)\) pour **toute** suite entière. En effet, si la somme converge, (2) et \(m_N\ge1\) bornent \(m_N\). Si \(m_N\le M\), l'identité \(e_N^2=m_N(m_{N+1}-m_N)\) donne \(\sum e_N^2\le M(M-m_1)\). Pour les arrondis d'une orbite dont les distances tendent vers zéro, c'est donc un critère quadratique entièrement rationnel.

**Contrainte même sans vitesse de décroissance.** Dans (1), prenons \(b=(1,-\theta,0,\ldots,0)\). Pour \(N\ge2\),
\[
 m_N\le 1+\theta^2+a_0^2+
 \sum_{j=1}^{N-1}|\theta r_{j-1}-r_j|^2=o(N).
\tag{3}
\]
Ainsi une orbite transcendante devrait donner \(m_N\to\infty\) et \(m_N/N\to0\) simultanément. De plus, pour tout \(\eta>0\),
\[
\#\{1\le n<N:\ |e_n|\ge\eta m_n\}
\le \frac{\log(m_N/m_1)}{\log(1+\eta^2)}
=O_\eta(\log N).
\]
Cela découle du produit des rapports \(m_{n+1}/m_n=1+(e_n/m_n)^2\). Le filtre de deux coefficients fournit la borne (3). La question ouverte est de déduire une borne **uniforme en \(N\)** sur le minimum, ou de construire une orbite où il diverge malgré \(r_n\to0\). Le contrôle de la convergence de la série signée à une ordonnée donnée demanderait en outre les signes et les compensations de ses termes.

## Calcul en entiers

Par la règle de Cramer pour les coordonnées libres du minimiseur, \(E_N=D_{N-1}e_N\in\mathbb Z\). L'identité (2) donne une vérification par produits entiers,
\[
 D_{N+1}D_{N-1}=D_N^2+E_N^2,\qquad D_1=1+a_0^2. \tag{4}
\]
En particulier, aucun premier \(p\equiv3\pmod4\) ne divise un \(D_N\). Pour un tel premier, un carré non nul ne peut valoir \(-1\) modulo \(p\). Si \(p\mid D_{N+1}\), (4) impose \(p\mid D_N\) et \(p\mid E_N\). La descente contredirait \(D_1=1+a_0^2\) ou \(D_0=1\). Cette conséquence vaut pour toutes les suites entières.

On peut calculer (2) sans inverser une nouvelle matrice à chaque rang. Soient \(B_N(z)\) et \(C_N(z)\) les polynômes dont les coefficients sont \(b^{(N)}\) et \(q=L_N b^{(N)}\). Avec \(\kappa_N=e_N/m_N\), on a
\[
\begin{aligned}
 B_{N+1}(z)&=B_N(z)-\kappa_N z^N C_N(1/z),\\
 C_{N+1}(z)&=C_N(z)+\kappa_N z^N B_N(1/z).
\end{aligned}\tag{5}
\]
Voici une vérification directe. Les équations normales du minimum sont \(b_j=-\sum_{i=j}^{N-1}a_{i-j}q_i\) pour \(1\le j<N\). En notant \(J\) le renversement de \(N-1\) coordonnées et \(L=L_{N-1}\), elles donnent \(b_{1:N-1}=-L^\top q_{1:N-1}\), tandis que \(q_{1:N-1}=(a_1,\ldots,a_{N-1})^\top+L b_{1:N-1}\). Comme \(JLJ=L^\top\), on en déduit \(T^{-1}v=(q_{N-1},\ldots,q_0)^\top\), y compris la dernière coordonnée \(q_0=a_0\). L'écart optimal est \(-\kappa_N T^{-1}v\), d'où la première formule. Aux rangs \(1\le i<N\), la variation du coefficient de sortie est \(-\kappa_N\sum_{j=1}^i a_{i-j}q_{N-j}=\kappa_N b_{N-i}\) par les équations normales. Au dernier rang la sortie vaut \(e_N/(1+v^\top T^{-1}v)=\kappa_N\). Cela prouve la seconde formule, l'initialisation étant \(B_1=1,\ C_1=a_0\). En particulier \(|B_N(z)|^2+|C_N(z)|^2=m_N\) sur \(|z|=1\), par annulation des termes croisés dans (5).

**Calcul fini.** Le programme utilise (4) et (5) en stockant les numérateurs des coefficients des deux polynômes au dénominateur commun \(D_{N-1}\). Chaque division est vérifiée en entiers. Voici les encadrements de \(m_N\), arrondis vers l'extérieur, pour deux germes de la règle \(a_{n+2}=\lfloor a_{n+1}^2/a_n+1/2\rfloor\).

| \(N\) | \(E(5,17)\) | \(E(14,23)\) |
|---:|---|---|
| 16 | \([37.277561165191,37.277561165192]\) | \([199.693995613414,199.693995613415]\) |
| 64 | \([37.277561166963,37.277561166964]\) | \([199.720089154263,199.720089154264]\) |
| 256 | \([37.277561166963,37.277561166964]\) | \([199.812013897157,199.812013897158]\) |

La commande suivante contrôle indépendamment chaque \(D_N\) pour \(1\le N\le64\) par élimination de Bareiss sur \(I+L_N L_N^\top\). La monotonie propage la borne inférieure à toute taille ultérieure. Les encadrements supérieurs portent uniquement sur les tailles affichées. [Crible exact](crible_predictif.py)

~~~powershell
py -3 -X utf8 -B crible_predictif.py --rangs 16 64 256 --verifier-jusqua 64
~~~

**Vérifié en Lean.** À partir de (4) et des deux valeurs initiales, \(\texttt{Pisot.three_not_dvd_of_sum_sq_recurrence}\) démontre \(3\nmid D_N\) pour tout \(N\). Le lien entre (4) et le problème de minimisation, ainsi que le critère asymptotique, sont établis sur papier. [Déclaration Lean](Pisot.lean)

**Contrôle de la limite pour \(E(5,17)\).** On peut calculer la limite exacte lorsque \(A=P/Q\) est connue sous forme réduite, \(Q(0)=1\). L'extraction utilisée dans la preuve de (1) montre que \(\sup m_N\) est le minimum de \(\|B\|_{H^2}^2+\|C\|_{H^2}^2\) sur les couples de \(H^2\) vérifiant \(C=AB,\ B(0)=1\). Tout couple s'écrit \(B=Qh,\ C=Ph\), avec \(h\in H^2\) par une identité de Bézout pour \(P,Q\). Par Fejér–Riesz, \(|P|^2+|Q|^2=|J|^2\) sur le cercle, avec \(J\) polynomial sans zéro dans le disque fermé, car \(P,Q\) sont premiers entre eux. La norme à minimiser est alors \(\|Jh\|_2^2\) avec \(h(0)=1\). Le minimum est \(|J(0)|^2\), atteint par \(h=J(0)/J\). Par la formule de la moyenne,
\[
m_\infty=\exp\int_0^{2\pi}\log\bigl(|P(e^{it})|^2+|Q(e^{it})|^2\bigr)\,\frac{dt}{2\pi}.
\]
Pour \(E(5,17)\), la récurrence \(a_{n+2}=4a_{n+1}-2a_n\) donne \(P=5-3z,\ Q=1-4z+2z^2\). Le polynôme trigonométrique sous le logarithme vaut \(55-54\cos t+4\cos(2t)\). En multipliant par \(z^2\), on obtient \(2z^4-27z^3+55z^2-27z+2\), dont les racines vérifient \(z+z^{-1}=u_\pm=(27\pm\sqrt{321})/4\). Les deux \(u_\pm\) sont supérieurs à \(2\). Ainsi, en posant \(v_\pm=(u_\pm+\sqrt{u_\pm^2-4})/2\), la formule de Jensen donne \(m_\infty=2v_+v_-=37.27756116696382558\ldots\). [Récurrence du germe et contrôle sur tous les rangs](Pas-diagonal.md) · [Factorisation de Fejér–Riesz](https://uva.theopenscholar.com/files/james-rovnyak/files/p71.pdf#page=2)

Pour \(E(14,23)\), on a \(m_N\to+\infty\). Boyd a démontré que ce germe ne vérifie aucune récurrence linéaire à coefficients constants. Une récurrence sur une queue donnerait aussi une récurrence globale en multipliant son polynôme par une puissance de \(X\). La série génératrice entière du germe est donc non rationnelle et le critère (1) s'applique. Le tableau fournit des valeurs finies certifiées, et l'argument asymptotique utilise ce résultat publié. La question \(a_n-\lambda\theta^n\to0\) reste distincte. [Boyd, §7, p. 1257](https://doi.org/10.2307/2006349) · [Autres contraintes sur le rapport de ce germe](Degre-des-rapports.md)

## Ce qui peut imiter une divergence très lente

Soient \(b\ge3\) entier et \(1\le M_1<M_2<\cdots\) avec \(M_{j+1}-M_j\to\infty\), les écarts étant tous au moins deux. Prenons
\[
\lambda=1+\sum_{j\ge1} b^{-M_j},\qquad
a_n=b^n+\sum_{M_j\le n}b^{n-M_j}.
\]
Ce sont les **vrais arrondis** de \(\lambda b^n\). En effet, le reste positif est au plus \(b^{-1}/(1-b^{-2})<1/2\). Les distances tendent vers zéro en densité naturelle. Pour tout \(\varepsilon>0\), les indices où elles dépassent \(\varepsilon\) précèdent d'au plus une distance bornée, dépendant de \(\varepsilon\), un des \(M_j\). Aux rangs \(M_j-1\), en revanche, le reste est au moins \(1/b\).

On a \(a_0=1,\ a_n-ba_{n-1}=\mathbf1_{\{M_j\}}(n)\) pour \(n\ge1\). La série de cette indicatrice est irrationnelle au sens des fractions rationnelles, car une suite récurrente linéairement dont une plage nulle dépasse l'ordre de la récurrence sur sa queue est alors nulle jusqu'à l'infini. L'indicatrice admet de telles plages suivies de \(1\). Ainsi \(A\notin\mathbb Q(z)\), donc \(m_N\to\infty\), tandis que le filtre \((1,-b)\) donne
\[
m_N\le 2+b^2+\#\{j:M_j<N\}.
\]
En espaçant les \(M_j\), ce dernier comptage peut croître plus lentement que toute fonction divergente croissante **prescrite à l'avance**. Un préfixe aussi long qu'on veut peut coïncider exactement avec celui de \(a_n=b^n\). Ce témoin sur une orbite géométrique explique le rôle de la convergence ordinaire des distances dans le critère de Pisot. Il viole aussi la règle d'arrondi de Boyd à chaque introduction isolée d'un nouveau chiffre, au rang \(M_j-2\).

## Où la croissance se voit dans les matrices entières

Soient \(s_1\ge\cdots\ge s_N\) les valeurs singulières de \(L_N\). Alors \(\log D_N=\sum_j\log(1+s_j^2)\). Pour une orbite transcendante à restes tendant vers zéro, cette somme divisée par \(N\) tend vers l'infini, même après retrait d'un nombre fixé de valeurs singulières. En effet, \(|a_n|=O(\theta^n)\) donne \(s_1\le\|L_N\|_F=O(\theta^N)\), donc chaque retrait coûte \(O(1)\) après division par \(N\).

Pour une orbite de Pisot à restes tendant vers zéro, toutes les valeurs singulières à partir de la deuxième sont au contraire uniformément bornées. La matrice géométrique triangulaire est la somme d'une matrice de rang un, d'entrées \(\lambda\theta^{i-j}\) pour tous \(i,j\), et de sa correction strictement triangulaire supérieure, de norme au plus \(|\lambda|/(\theta-1)\) par sommation des diagonales. La correction triangulaire par les restes a norme au plus \(\sum_n|r_n|<\infty\). Le principe du minimax donne la borne pour \(s_2\). Voilà une seconde manière de rechercher ce qui distinguerait une orbite transcendante d'une orbite de Pisot sur des préfixes croissants.

## Comparaison avec les innovations de Boyd

Pour une série formelle réelle \(F\), écrivons \(m_N(F)\) pour le minimum (1) calculé sur ses \(N\) premiers coefficients et \([F]_{<N}\) pour leur polynôme. Notons \(\|\cdot\|_1\) et \(\|\cdot\|_2\) les normes des coefficients. Soient \(\theta>1\), \(\lambda\ne0\) et \(a_n=\lambda\theta^n-r_n\) avec \((r_n)\) bornée. Quitte à réindexer une queue et à remplacer \(\lambda\) par le multiplicateur correspondant, supposons \(|a_n|\ge c\theta^n\) pour tout \(n\ge0\), avec \(c>0\). Toutes les tailles qui suivent sont relatives à ce même départ. Posons
\[
 d_n=a_{n+1}-\theta a_n,\qquad
 \eta_n=a_{n+2}-a_{n+1}^2/a_n,\qquad
 h_n=d_n^2/a_n.
\]
Les \(\eta_n\) sont les innovations de Boyd. Écrivons \(Y(z)=\sum_{n\ge0}\eta_nz^n\), \(H(z)=\sum_{n\ge0}h_nz^n\), \(A(z)=\sum_{n\ge0}a_nz^n\). Puisque \(d_n=\theta r_n-r_{n+1}\), on a
\[
 \|H\|_1\le\frac{(1+\theta)^2\|r\|_\infty^2}{c(1-\theta^{-1})}.
\]
L’égalité \(a_{n+2}-2\theta a_{n+1}+\theta^2a_n=\eta_n+h_n\) fournit l’identité formelle
\[
 QA=P+z^2(Y+H),\qquad Q=(1-\theta z)^2,\qquad P=a_0+(a_1-2\theta a_0)z.
\]
En particulier \(\eta_n\to0\) dès que \(r_n\to0\).

**Comparaison sur papier.** Avec \(U=\|Q\|_1\), \(T=\|P\|_1+\|H\|_1\) et \(K=2(1+U^2+T^2)\), on a, pour tout \(N\ge3\),
\[
 K^{-1}m_{N-2}(Y)\le m_N(A)\le K m_{N-2}(Y). \tag{6}
\]
En effet, posons \(V=z^2Y\) et \(J=P+z^2H\), de sorte que \(QA=V+J\). Si \(b\) minimise le coût de \(V\) à la taille \(N\), le filtre \([Qb]_{<N}\) est admissible pour \(A\) car \(Q(0)=1\). Sa norme est au plus \(U\|b\|_2\), celle de sa sortie au plus \(\|[Vb]_{<N}\|_2+T\|b\|_2\). Ces bornes utilisent l’inégalité de convolution \(\ell^1*\ell^2\to\ell^2\) et le fait que chaque troncature d’un produit dépend des seules troncatures des facteurs. En sens inverse, si \(b\) minimise pour \(A\), gardons le même filtre pour \(V\). La sortie a norme au plus \(U\|[Ab]_{<N}\|_2+T\|b\|_2\). L’inégalité \((x+y)^2\le2x^2+2y^2\) donne le facteur \(K\) dans les deux sens, même lorsque le minimiseur change avec \(N\). Enfin \(m_N(z^2Y)=m_{N-2}(Y)\) car seules les \(N-2\) premières coordonnées du filtre interviennent dans la sortie, et les deux dernières valent zéro au minimum. Cela prouve (6).

## Encadrement spectral sur un préfixe

Soient \(n\ge1\), \(f_0,\ldots,f_{n-1}\in\mathbb R\) et \(F_n(z)=\sum_{j<n} f_jz^j\). Pour \(0<s\le1\), définissons
\[
 \mathcal G_n(s)=\exp\!\int_0^{2\pi}\log\bigl(1+|F_n(se^{it})|^2\bigr)\,\frac{dt}{2\pi}.
\]
Alors, sans hypothèse sur le prolongement du préfixe,
\[
 \frac{\mathcal G_n(s)}{1+s^{2n}\sum_{j<n}f_j^2}
 \ \le\ m_n(F_n)\ \le\ \mathcal G_n(1)
 \ \le\ 1+\sum_{j<n}f_j^2. \tag{7}
\]

Pour la première inégalité, prenons les polynômes minimisants \(B_n,C_n\) pour ce préfixe et écrivons \(W=F_n B_n-C_n\). Le support de \(C_n\) est contenu dans \(\{0,\ldots,n-1\}\) et celui de \(W\) dans \(\{n,n+1,\ldots\}\). Ils restent orthogonaux sur tout cercle de rayon \(s\). D’après (5), dont la preuve vaut pour tout préfixe réel, \(\|B_n\|_\infty\le\sqrt{m_n(F_n)}\) sur le cercle unité. Par Parseval et les supports disjoints,
\[
 \begin{aligned}
 \int_0^{2\pi}\!|B_n(se^{it})|^2(1+|F_n(se^{it})|^2)\,\frac{dt}{2\pi}
 &\le m_n(F_n)+s^{2n}\|W\|_2^2\\
 &\le m_n(F_n)+s^{2n}\|F_n B_n\|_2^2\\
 &\le m_n(F_n)\bigl(1+s^{2n}\|F_n\|_2^2\bigr).
 \end{aligned}
\]
Comme \(B_n(0)=1\), la formule de Jensen donne \(\int\log |B_n(se^{it})|\,dt/(2\pi)\ge0\). La concavité du logarithme appliquée à l’intégrale précédente donne le minorant de (7).

Pour le majorant, prolongeons le préfixe par le polynôme \(F_n\) lui-même. La formule de Fejér–Riesz établie plus haut avec \(P=F_n\) et \(Q=1\) donne \(m_n(F_n)\le\sup_k m_k(F_n)=\mathcal G_n(1)\). La dernière inégalité de (7) résulte de la concavité du logarithme et de Parseval.

En particulier, pour les innovations \(f_j=\eta_j\) d’une orbite à restes tendant vers zéro, prenons \(n=N-2\ge2\) et \(s_n=n^{-1/(2n)}\). Le facteur du minorant est alors exactement \(1+n^{-1}\sum_{j<n}\eta_j^2=1+o(1)\). Les inégalités (6) et (7) encadrent \(m_N(A)\) entre \(K^{-1}\mathcal G_n(s_n)/(1+n^{-1}\sum_{j<n}\eta_j^2)\) et \(K\mathcal G_n(1)\). Les deux moyennes portent sur le même polynôme d’innovations.
