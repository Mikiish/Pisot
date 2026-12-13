# Orbites proches des entiers et décalages des suites d'arrondi

Soit \(u\) une suite d'entiers strictement positifs qui satisfait sur une queue
\[
u_{n+2}=\left\lfloor u_{n+1}^2/u_n+\tfrac12\right\rfloor .
\]
On suppose que son rapport limite \(\theta\) est strictement supérieur à \(1\). On note \(\lambda=\lim u_n/\theta^n>0\) son multiplicateur canonique et \(S\) le décalage en avant. Dans cette note le reste a le signe \(r_n=u_n-\lambda\theta^n\). Les innovations et leur diamètre asymptotique sont
\[
I_n=u_{n+2}-u_{n+1}^2/u_n,\qquad
a=\liminf I_n,\quad c=\limsup I_n,\quad \Delta=c-a\le1 .
\]
On écrit \(\|t\|_{\mathbb Z}=\operatorname{dist}(t,\mathbb Z)\). L'orbite du multiplicateur \(\mu\) est dite homocline si \(\|\mu\theta^n\|_{\mathbb Z}\to0\).

**Résultats publiés.** Le reste \(r\) est borné. Boyd donne l'identité (1) ci-dessous ainsi que les bornes \(\limsup |(S-\theta)r_n|\le 1/[2(\theta-1)]\) et \(\limsup |r_n|\le 1/[2(\theta-1)^2]\). Les arguments de maximum, les conséquences pour les multiples et la famille explicite de cette note sont des déductions sur papier. [Boyd, 1986, introduction et lemme 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=4)

## Deux identités de différences

En développant les carrés, on trouve
\[
 ((S-\theta)^2r)_n=I_n+\frac{(u_{n+1}-\theta u_n)^2}{u_n}=I_n+o(1). \tag{1}
\]
Le numérateur du quotient est borné puisque \(u_{n+1}-\theta u_n=r_{n+1}-\theta r_n\), et \(u_n\to\infty\).

Posons \(T=\theta-S\), \(h=(\theta-1)^2\). Pour toute suite bornée \(F\), les deux inverses sur les suites bornées se calculent par
\[
 (T^{-1}F)_n=\sum_{j\ge0}\theta^{-j-1}F_{n+j},
 \qquad
 (T^{-2}F)_n=\sum_{j\ge0}(j+1)\theta^{-j-2}F_{n+j}. \tag{2}
\]
La première formule télescope après application de \(T\). Son noyau est positif et sommable, ce qui autorise à appliquer deux fois la formule. Une solution bornée de \(Tz=0\) est nulle. Les masses des noyaux valent \(1/(\theta-1)\) et \(1/h\). Ces opérateurs envoient toute suite tendant vers zéro sur une suite tendant vers zéro. Ainsi \(I_n\to d\) équivaut à \(r_n\to d/h\). Plus généralement,
\[
 a/h\ \le\ \liminf r_n\ \le\ \limsup r_n\ \le\ c/h. \tag{3}
\]

## Oscillation imposée par un changement de niveau entier

**Lemme.** Pour toute suite bornée d'entiers \(k_n\) qui change de valeur infiniment souvent, \(F=T^2k\) satisfait
\[
 \limsup F_n-\liminf F_n > C_\theta,\qquad C_\theta=\theta^2+\theta-1. \tag{4}
\]

**Preuve.** Posons \(A=\liminf F_n\), \(B=\limsup F_n\) et \(M=\limsup k_n\). Comme \(k\) prend ses valeurs dans un ensemble fini d'entiers, \(M\) est atteint infiniment souvent et il existe un rang au-delà duquel \(k_n\le M\). La suite sort de \(M\) et y entre à nouveau infiniment souvent. Pour chaque entrée assez tardive \(k_{j-1}\le M-1,\ k_j=M,\ k_{j+1}\le M\). En évaluant \(T^2k\) à \(j-1\), on obtient
\[
 A\le hM-\theta^2. \tag{5}
\]
Pour chaque sortie assez tardive \(k_i=M,\ k_{i+1}\le M-1\), donc \((Tk)_i\ge(\theta-1)M+1\). Comme \(Tk=T^{-1}F\), la positivité de (2) donne \((\theta-1)M+1\le B/(\theta-1)\).

Cette dernière inégalité est stricte. Sinon, aux indices de sortie, \((T^{-1}F)_i\to B/(\theta-1)\). Posons \(B_i=\sup_{n\ge i}F_n\). La somme positive
\[
 \sum_{j\ge0}\theta^{-j-1}(B_i-F_{i+j})
 =B_i/(\theta-1)-(T^{-1}F)_i
\]
tendrait vers zéro le long des sorties. Pour chaque \(j\) fixé, on aurait donc \(F_{i+j}\to B\). La convergence dominée dans la seconde formule (2) donnerait \(k_i\to B/h\) et \(k_{i+1}\to B/h\), alors que \(k_i-k_{i+1}\ge1\) sur cette sous-suite. Ainsi \(B>hM+\theta-1\). Avec (5), cela prouve (4).

## Critère pour le multiplicateur canonique et ses multiples

**Théorème.** Pour toute suite d'arrondi de rapport \(\theta>1\), les trois conditions suivantes sont équivalentes.

1. \(\|\lambda\theta^n\|_{\mathbb Z}\to0\).
2. Il existe \(k\in\mathbb Z\) tel que \(r_n\to k\).
3. Il existe \(k\in\mathbb Z\) tel que \(I_n\to hk\).

Plus généralement, pour tout entier \(b\ge1\) tel que \(b\Delta\le C_\theta\), on a
\[
 \|b\lambda\theta^n\|_{\mathbb Z}\to0
 \quad\Longleftrightarrow\quad
 r_n\longrightarrow k/b\text{ pour un }k\in\mathbb Z
 \quad\Longleftrightarrow\quad
 I_n\longrightarrow hk/b\text{ pour un }k\in\mathbb Z. \tag{6}
\]

**Preuve.** Supposons l'orbite de \(b\lambda\) homocline et prenons \(v_n\) entier le plus proche de \(b\lambda\theta^n\). Le choix est unique dès que la distance est \(<1/2\). La suite entière \(k_n=bu_n-v_n\) vérifie \(k_n=br_n+o(1)\). Elle est bornée et \(T^2 k_n=bI_n+o(1)\) par (1). Son oscillation après application de \(T^2\) vaut donc \(b\Delta\). Par (4), \(k_n\) est finalement constante, de valeur \(k\), d'où \(r_n\to k/b\). Réciproquement, si \(br_n\to k\in\mathbb Z\), les entiers \(bu_n-k\) approchent \(b\lambda\theta^n\) avec une erreur qui tend vers zéro. L'équivalence avec la limite des innovations résulte de (1) et (2). Pour \(b=1\), la condition est automatique puisque \(\Delta\le1<C_\theta\).

En particulier, si \(\Delta>0\), tout entier \(b\ge1\) pour lequel \(b\lambda\) a une orbite homocline vérifie \(b\Delta>C_\theta\). Si \(\Delta=0\), la limite des innovations détermine tous les multiples admissibles par (6).

## Distances des multiples du multiplicateur de Boyd

Considérons le germe \(a_0=14,a_1=23\) et son multiplicateur canonique \(\lambda=\lim a_n/\theta^n\). Boyd démontre que son rapport \(\theta\) est hors de la classe de Pisot et que ses entiers ne satisfont aucune récurrence linéaire sur une queue. La condition (6) laisse trois limites possibles pour \(a_n-\lambda\theta^n\) si \(\|\lambda\theta^n\|_{\mathbb Z}\to0\). En effet, la borne asymptotique de Boyd \(1/[2(\theta-1)^2]<2\) donne \(k\in\{-1,0,1\}\). Le test qui suit porte directement sur les distances à \(\mathbb Z\). [Boyd, 1977, §3](https://www.impan.pl/shop/en/publication/transaction/download/product/101512#page=5) · [Boyd, 1987, lemme 1 corrigé](https://doi.org/10.4064/aa-48-2-191-195)

**Estimation sur papier.** Écrivons \(v_n=a_{n+1}/a_n\) et \(R=3/2\). L’arrondi donne \(|v_{n+1}-v_n|\le 1/(2a_{n+1})\). Comme \(v_0-1/[2a_0(R-1)]=11/7>R\), la sommation géométrique donne par récurrence \(v_n\ge R\), puis \(|v_n-\theta|\le 1/a_n\). En sommant les différences de \(a_n/\theta^n\) sur la queue, on obtient \(|a_n-\lambda\theta^n|\le1/(\theta-1)\le2\) à tout rang. Pour \(A=a_{n+h}, C=a_{n+2h}, X=\lambda\theta^{n+2h}, q=\theta^{-h}\) et \(p=A/C\), on a
\[
\frac{A^2}{C}-q^2 X=(p+q)(A-qX)-pq(C-X).
\]
Puisque \(0<p,q\le s=R^{-h}\), le rationnel \(z_{n,h}=A^2/C\) approche \(\lambda\theta^n\) à \(\varepsilon_h=2(2s+s^2)\) près. Le module de la différence entre les distances de \(b z_{n,h}\) et de \(b\lambda\theta^n\) à \(\mathbb Z\) est donc au plus \(|b|\varepsilon_h\). Au-delà du rang 512, l’inégalité entière \(20(a_{513}-1)\ge33a_{512}\) permet aussi de prendre \(s=(20/33)^h\). En effet chaque \(v_j,\ j\ge512\), et sa limite sont au moins \(v_{512}-1/a_{512}\), par sommation de la même série géométrique. [Estimation pour des pas variables et séries signées](Equilibre-des-innovations.md#un-critère-de-cauchy-en-arithmétique-rationnelle)

**Calcul fini.** Pour \(512\le n<32768\), \(1\le b\le32\) et \(h=48\), les deux bornes précédentes décident les 1 032 192 comparaisons strictes \(\|b\lambda\theta^n\|_{\mathbb Z}>1/4\). Le calcul utilise les restes de \(bA^2\) modulo \(C\) et des produits croisés entiers.

- Pour \(b=1\), on compte 9 745 témoins. C’est le minimum parmi les 32 multiplicateurs.
- Pour chaque \(b\), la plus longue plage consécutive sans témoin a au plus 47 termes. Cette longueur est atteinte pour \(b=1\), sur \([5810,5857)\). Toute fenêtre de 48 termes contenue dans le domaine offre donc un témoin pour chacun des \(b\), éventuellement à des rangs distincts.
- Sur 32 225 fenêtres de 32 termes, 32 082 ont aussi cette propriété.

Pour tous \(1\le |p|\le32,\ d\ge1\) entiers, les mêmes témoins pour \(|p|\) donnent \(\|(p/d)\lambda\theta^n\|_{\mathbb Z}>1/(4d)\), car \(\|dt\|_{\mathbb Z}\le d\|t\|_{\mathbb Z}\). Ainsi la portée en dénominateur est illimitée sur ces fenêtres. Pour exclure une orbite à ce multiplicateur, il suffirait de prouver que de tels témoins existent à une infinité de rangs pour le numérateur considéré. Les fréquences du préfixe et les résultats de Boyd ne donnent pas cette infinité. [Programme du certificat](cribler_multiples_boyd.py)

~~~powershell
python -B -X utf8 cribler_multiples_boyd.py --debut 512 --fin 32768 --pas 48 --multiple-max 32 --fenetre 32
~~~

**Vérification Lean.** Les théorèmes \(\texttt{Pisot.backward_prediction_error_eq}\) et \(\texttt{Pisot.abs_backward_prediction_le_of_ratio_le}\) vérifient l’identité réelle et la majoration \(B(2s+s^2)\) sous \(c>0,\ b\ge0,\ 0\le q\le s,\ b/c\le s,\ |b-qX|,|c-X|\le B\). Les décomptes viennent de l’exécution du programme Python. [Déclarations Lean](Pisot.lean)

## Nombre exact de germes pour une orbite homocline

Fixons \(\theta>1,\lambda>0\) avec \(\|\lambda\theta^n\|_{\mathbb Z}\to0\). Gardons l'indice \(n\) fixé lorsque nous comparons les suites. Identifions deux suites d'entiers si elles coïncident à partir d'un certain rang. Notons \(v_n\) l'entier le plus proche de \(\lambda\theta^n\). Toutes les suites d'arrondi de rapport \(\theta\) et de multiplicateur \(\lambda\), à cette identification près, sont
\[
 u_n=v_n+k,\qquad k\in\mathbb Z,\qquad |k|<1/(2h). \tag{7}
\]

En effet le théorème donne \(u_n-v_n\to k\), donc l'égalité exacte sur une queue. La borne de Boyd impose \(|k|h\le1/2\). Réciproquement le candidat \(u=v+k\) est positif à partir d'un certain rang, son reste tend vers \(k\) et l'identité algébrique (1) donne \(I_n\to hk\). Si \(|k|h<1/2\), il satisfait dès lors l'arrondi avec inégalité stricte. Un changement d'origine \(n\mapsto N+n\) multiplie le multiplicateur par \(\theta^N\).

Le cas \(|k|h=1/2\) est impossible pour le couple homocline fixé. Il donnerait \(k\ne0\) et \(h=1/(2|k|)\), donc \(\theta\) serait algébrique. Le théorème de Pisot et Vijayaraghavan imposerait alors que \(\theta\) soit un entier algébrique. Mais \(h=(\theta-1)^2\) serait aussi un entier algébrique rationnel, tandis que \(0<h<1\). Ainsi \(1/(2h)\) n'est jamais un entier pour une telle orbite. Le nombre exact de classes dans (7) est \(2\lfloor 1/(2h)\rfloor+1\). Parmi elles, \(v\) est l'unique classe dont le reste tend vers zéro. [Kwapisz, théorème 1](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Même sans hypothèse homocline, deux suites d'arrondi ayant mêmes \((\theta,\lambda)\) sont finalement translatées l'une de l'autre si \(\theta\ge(\sqrt{13}-1)/2\). Leur différence est une suite entière bornée. Son image par \(T^2\) est, à \(o(1)\) près, la différence des innovations, de diamètre au plus \(2\). Or \(C_\theta\ge2\) dans la plage indiquée. Le lemme s'applique, y compris à l'égalité. Pour \(\theta>2\), la différence constante a module au plus \(1/h<1\), donc vaut zéro.

## Récurrence du germe et multiplicateur dans le corps du rapport

**Théorème sur papier.** Soit \(u\) un germe d'arrondi de rapport \(\theta\) de Pisot et de multiplicateur canonique \(\lambda=\lim_n u_n/\theta^n\). Alors
\[
 u\text{ satisfait sur une queue une récurrence linéaire à coefficients entiers}
 \quad\Longleftrightarrow\quad \lambda\in\mathbb Q(\theta).
\]
Plus précisément, dans ce cas, choisissons un entier \(m>0\) tel que \(m\lambda\in\mathbb Z[\theta]\), posons \(v_n=\operatorname{Tr}_{\mathbb Q(\theta)/\mathbb Q}(m\lambda\theta^n)\in\mathbb Z\), et notons \(t\) la plus petite période finale de \(v\bmod m\). Alors \(mu_n-v_n\) a exactement la même période finale minimale \(t\). En particulier \(P(S)(S^t-1)u_n=0\) sur une queue, où \(P\) est le polynôme minimal de \(\theta\).

**Preuve.** Le reste de trace \(\epsilon_n=v_n-m\lambda\theta^n\) tend géométriquement vers zéro, puisque les autres conjugués de \(\theta\) sont de module strictement inférieur à un. La récurrence unitaire \(P(S)v=0\) entraîne la périodicité finale de \(v\bmod m\). Posons \(\delta_n=mu_n-v_n\). C'est une suite entière bornée, d'après la borne publiée de Boyd sur \(r_n=u_n-\lambda\theta^n\). Sur la queue, la suite
\[
 k_n=\frac{\delta_{n+t}-\delta_n}{m}
     =u_{n+t}-u_n-\frac{v_{n+t}-v_n}{m}
\]
est **entière**, même pour \(m\) pair. Comme \(k_n=r_{n+t}-r_n+o(1)\), l'identité (1) donne
\[
 ((\theta-S)^2k)_n= I_{n+t}-I_n+o(1).
\]
Les innovations \(I_n=u_{n+2}-u_{n+1}^2/u_n\) sont dans \((-1/2,1/2]\). Ainsi le diamètre asymptotique du membre de gauche est au plus \(2\). D'après le lemme (4), une suite bornée d'entiers qui change infiniment souvent imposerait un diamètre strictement supérieur à \(\theta^2+\theta-1\).

Tout nombre de Pisot dépasse \(\tau=(\sqrt{13}-1)/2\), pour lequel \(\tau^2+\tau-1=2\). En effet, d'après le théorème de Siegel, le plus petit est le nombre plastique, racine réelle de \(X^3-X-1\), et \(\tau^3-\tau-1=3\tau-4<0\). Donc \(k_n\) est finalement constant. La bornitude de \(\delta\) force cette constante à être nulle, par sommation le long d'une progression de pas \(t\). Cela prouve \(\delta_{n+t}=\delta_n\) sur la queue. Toute période finale de \(\delta\) est aussi une période de \(v\bmod m\) par \(\delta\equiv-v\bmod m\), ce qui donne l'assertion de minimalité. Enfin \(mu=v+\delta\) est annulée sur la queue par \(P(S)(S^t-1)\). [Plus petit nombre de Pisot, théorème de Siegel et classification de Dufresnoy–Pisot](https://www.numdam.org/article/ASENS_1955_3_72_1_69_0.pdf#page=25)

Le sens de la récurrence vers l'appartenance au corps figure chez Boyd. En effet, si \(U(z)=\sum u_nz^n\) est rationnelle sur \(\mathbb Q\), la bornitude de \(r_n\) donne \(U(z)=\lambda/(1-\theta z)+\sum r_nz^n\) avec reste holomorphe dans le disque unité. La partie principale au pôle simple \(1/\theta\) donne \(\lambda\in\mathbb Q(\theta)\). L'autre sens ci-dessus utilise le lemme d'oscillation du projet. Pour un rapport de Pisot fixé, la question (C) de Boyd demande la récurrence pour **tous** ses germes. Elle se ramène donc exactement à établir que tous leurs multiplicateurs canoniques appartiennent au corps du rapport. [Boyd, question (C) p. 14 et formule (2.6) p. 16](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf)

**Extension à certains rapports de Salem.** Supposons \(\theta\) de Salem, \(\lambda\in\mathbb Q(\theta)\) et \(2\Delta<\theta^2+\theta-1\). C'est le cas pour tout rapport de Salem supérieur à \((\sqrt{13}-1)/2\) si le multiplicateur appartient à son corps. Alors le germe est encore linéairement récurrent sur une queue. Prenons \(m,v,\delta\) comme dans la preuve. Les autres conjugués de \(\theta\) ont module un, sauf \(\theta^{-1}\), donc \(\delta\) est bornée. Pour \(\varepsilon>0\), choisissons un multiple \(t\) d'une période de \(v\bmod m\) tel que \(|\gamma^t-1|<\varepsilon\) pour tous les conjugués unitaires \(\gamma\). L'existence d'un tel \(t>0\) suit du principe des tiroirs appliqué dans un tore compact aux multiples de la période. La différence de pas \(t\) du reste de trace consiste en un terme qui tend vers zéro et une somme de modes \(b_\gamma(\gamma^t-1)\gamma^n\) avec \(b_\gamma\) fixes. Appliquer \((\theta-S)^2\) multiplie chaque mode par \((\theta-\gamma)^2\). L'image de la suite entière \(k_n=(\delta_{n+t}-\delta_n)/m\) a donc un diamètre asymptotique au plus \(2\Delta+C\varepsilon\), où \(C\) est indépendant de \(t\). Avec \(\varepsilon\) assez petit, (4) rend \(k_n\) finalement constant, donc nul. La preuve donne une période de \(\delta\) qui est un multiple de celle de \(v\bmod m\).

### Un test sur les innovations pour une orbite de multiplicateur déplacé

Pour contrôler tous les pas de ce test à partir du germe initial, on dispose désormais de [critères sur les réductions modulaires](Innovations-et-periodes-modulaires.md). Le seuil en \(p^{2k}\) concerne la limite des différences d'innovations. Celui en \(p^{6k}\) concerne la condition de sommabilité cubique utilisée ci-dessous.

Pour un germe quelconque, sans hypothèse d'algébricité du rapport, fixons \(t\ge1\) et écrivons \(\nu=\lambda(\theta^t-1)\). Si \(2\Delta\le\theta^2+\theta-1\), en particulier si \(\theta\ge\tau\), on a
\[
 \|\nu\theta^n\|_{\mathbb Z}\to0
 \quad\Longleftrightarrow\quad r_{n+t}-r_n\to0
 \quad\Longleftrightarrow\quad I_{n+t}-I_n\to0.
\]
En effet, sous la première condition, notons \(b_n\) l'entier le plus proche de \(\nu\theta^n\). La suite entière bornée \(k_n=u_{n+t}-u_n-b_n\) vaut \(r_{n+t}-r_n+o(1)\). Son image par \((\theta-S)^2\) a diamètre asymptotique \(\le2\Delta\), donc \(k_n\) est finalement constante par (4). Si cette constante était non nulle, la différence \(r_{n+t}-r_n\) tendrait vers elle, en contradiction avec la bornitude de \(r\). En particulier \(b_n=u_{n+t}-u_n\) sur la queue. L'implication inverse utilise ces mêmes entiers, et la dernière équivalence vient de (1) et de l'inverse sommable (2). La limite d'une suite entièrement rationnelle \(I_{n+t}-I_n\) suffit ainsi pour tester ce multiplicateur. La famille alternée de la fin de la note illustre qu'une orbite au multiplicateur déplacé peut exister quand les distances au multiplicateur initial restent loin de zéro. La convergence des sinus à l'une ou l'autre ordonnée requiert encore une preuve.

Pour \(\theta\) de Pisot, il en résulte une quatrième condition équivalente à la récurrence du germe :
\[
 \exists t\ge1:\ I_{n+t}-I_n\longrightarrow0 .
\]
En effet, si \(\lambda\in\mathbb Q(\theta)\), la période modulo \(m\) de la trace donne \(r_{n+t}-r_n\to0\). Réciproquement, le multiplicateur non nul \(\lambda(\theta^t-1)\) d'une orbite homocline à cette base appartient à \(\mathbb Q(\theta)\) par le théorème publié de Pisot, donc \(\lambda\) aussi. [Kwapisz, théorème 1](https://doi.org/10.4153/CMB-2006-010-9)

**Équivalence pour le problème de Pisot–Vijayaraghavan.** Il existe une orbite non nulle à restes tendant vers zéro en base transcendante si et seulement s'il existe un germe d'arrondi de rapport \(>1\), sans récurrence linéaire entière sur une queue, dont les innovations rationnelles vérifient
\[
 \exists t\ge1\qquad \lim_{n\to\infty}(I_{n+t}-I_n)=0 .
\]
En partant d'une orbite exceptionnelle, changeons le signe du multiplicateur si nécessaire et prenons pour germe ses vrais arrondis \(u_n\) sur une queue. Ils satisfont la règle de Boyd, puisque \(u_{n+2}-u_{n+1}^2/u_n\to0\). On peut donc prendre \(t=1\). Une récurrence linéaire, divisée par \(\theta^n\), donnerait un polynôme entier non nul annulant \(\theta\).

Inversement, pour le germe de l'énoncé, la condition sur les innovations donne \(r_{n+t}-r_n\to0\) par (1) et (2), à **tout** rapport \(\theta>1\). Donc \(\nu=\lambda(\theta^t-1)\ne0\) a des restes tendant vers zéro. Si \(\theta\) était algébrique, le théorème de Pisot donnerait \(\theta\) de Pisot et \(\nu\in\mathbb Q(\theta)\). Il s'ensuivrait que \(\lambda\in\mathbb Q(\theta)\), donc que le germe est récurrent d'après le théorème ci-dessus. La contradiction prouve la transcendance. On peut ainsi chercher la non-existence directement sous la forme « tout germe de rapport \(>1\) dont les innovations ont un tel pas est récurrent ». Cette reformulation utilise seulement une limite de différences ; elle autorise des innovations qui n'ont pas de limite.

**Un germe concret qui distingue deux problèmes.** Soit \(\theta\) le rapport de \(E(7,15)\), de multiplicateur canonique \(\lambda\). Boyd a exclu que ce rapport soit de Pisot, et \(\theta>17/8\). S'il existe un \(t\ge1\) avec \(I_{n+t}-I_n\to0\), alors \(\nu=\lambda(\theta^t-1)\) a une orbite homocline. Le théorème de Pisot pour les bases algébriques forcerait alors une base algébrique à être de Pisot. Ainsi cette seule limite prouverait que \(\theta\) est transcendante et donnerait une orbite exceptionnelle. [Boyd, §7](https://doi.org/10.2307/2006349) · [Localisation du rapport et multiplicateur canonique](Sommes-signees-sur-un-chemin-d-arrondis.md#un-test-à-valeurs-algébriques-pour-le-germe-de-boyd)

À ce même germe, si la condition plus forte \(\sum_n|I_{n+t}-I_n|^3<\infty\) se vérifie, elle donnerait en outre une convergence **conditionnelle** aux deux bases \(\pm\theta\), à la même ordonnée
\[
 Y=2\pi\lambda(\theta^t-1)(\theta^2-1).
\]
En effet, le terme correctif dans (1) est \(O(\theta^{-n})\), puisque \(u_n=\lambda\theta^n+O(1)\). Par (2), l'inverse de \((\theta-S)^2\) est borné sur \(\ell^3\) (somme de décalages de normes au plus un avec coefficients sommables). Ainsi \(d_n=r_{n+t}-r_n\) appartient à \(\ell^3\), et \(\nu\theta^n=u_{n+t}-u_n-d_n\). Pour \(z_n=d_{n+2}-d_n\), les deux séries de termes linéaires \(\chi^nz_n\), \(\chi=\pm1\), télescopent au pas deux. Les restes \(\chi^n(\sin(-2\pi z_n)+2\pi z_n)\) sont absolument sommables. L'intégralité identifie les termes trigonométriques à \(\sin(Y(\chi\theta)^n)\). L'ordonnée est non nulle et la classification de la convergence absolue exclut ce type de convergence à une base transcendante. La condition cubique reste à établir ou à exclure.

**Calcul fini sur \(E(7,15)\).** Pour les différences ci-dessus, le programme a comparé exactement \(I_{n+t}-I_n\) aux deux seuils en module, pour \(512\le n<16384\) et chacun des \(32\) pas \(1\le t\le32\). Il y a \(15872\) départs par pas, soit \(507904\) couples. Les nombres de témoins et de rangs sans témoin comprennent les bords de la plage.

| Seuil strict | Minimum du nombre de témoins à pas fixé | Plus longue plage consécutive sans témoin |
|---|---:|---|
| \(1/4\) | \(8831\), aux pas \(20\) et \(29\) | \(15\) rangs, \([1388,1403)\), au pas \(20\) |
| \(1/2\) | \(3852\), au pas \(20\) | \(44\) rangs, \([5612,5656)\), au pas \(6\) |

Il n'y a aucune égalité sur ces comparaisons. En particulier, pour chacun des pas testés, **toute fenêtre de \(16\) départs** contenue dans le domaine comporte un écart strictement supérieur à \(1/4\). La preuve d'une telle assertion à des rangs arbitrairement grands pour chaque pas fixé serait de nature différente. [Programme en arithmétique entière](verifier_decalages_innovations_boyd.py)

~~~powershell
python verifier_decalages_innovations_boyd.py --debut 512 --fin-exclue 16384 --pas-max 32
~~~

## Un multiple homocline en base de Pisot et les demi-entiers

Soient \(u_n,\theta,\lambda\) comme au début de la note. Supposons que \(\theta\) soit un nombre de Pisot et que, pour un entier \(m\ge1\), \(\|m\lambda\theta^n\|_{\mathbb Z}\to0\). Notons \(v_n\) l'entier le plus proche de \(m\lambda\theta^n\) et \(\delta_n=mu_n-v_n\). Si \(m\) est impair, **il existe \(N\ge0\) et \(t\ge1\) tels que \(\delta_{n+t}=\delta_n\) pour tout \(n\ge N\)**. En particulier \(P(S)(S^t-1)u_n=0\) sur une queue, où \(P\) est le polynôme minimal de \(\theta\). Le degré de \(\theta\) et le diamètre des innovations sont quelconques. Pour \(m=1\), le critère (6) donne déjà la conclusion plus précise que \(\delta_n\) est finalement constant.

La preuve par décalage ci-dessus donne la périodicité à tout dénominateur, car \(m\lambda\) homocline impose \(\lambda\in\mathbb Q(\theta)\) par le théorème de Pisot. Le calcul local qui suit explique comment l'arrondi décide au demi-entier. Boyd établit la récurrence en degrés un et deux sans condition sur le multiplicateur. Son théorème 4 corrigé la donne aussi pour \(\theta>5d\log d\), où \(d=\deg P\). [Boyd, question (C), théorème 2 et corollaire 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf) · [Boyd, théorème 4 corrigé, p. 255](https://doi.org/10.4064/aa-54-3-255-256)

**Preuve.** Écrivons \(\epsilon_n=v_n-m\lambda\theta^n\to0\). Comme \(P(S)v=P(S)\epsilon\) est une suite entière tendant vers zéro, \(P(S)v_n=0\) sur une queue. Les racines de \(P\) sont simples. La décomposition de cette récurrence en puissances des racines, puis la limite de \(v_n/\theta^n\), donnent \(\epsilon_n=O(\rho^n)\) pour un \(0<\rho<1\). La suite \(v_n\bmod m\) est finalement périodique, car la récurrence unitaire fait évoluer un état fini. Enfin \(\delta_n=m(u_n-\lambda\theta^n)-\epsilon_n\) est un entier borné par la borne de Boyd sur l'erreur canonique. [Boyd, lemme 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=4)

L'argument de l'arrondi s'obtient par l'identité exacte
\[
 \frac{u_{n+1}^2}{u_n}
 =2\theta u_{n+1}-\theta^2u_n+
   \frac{(u_{n+1}-\theta u_n)^2}{u_n}.
\]
En y substituant \(mu_i=v_i+\delta_i\), il vient
\[
 \frac{u_{n+1}^2}{u_n}
 =\frac{v_{n+2}+2\theta\delta_{n+1}-\theta^2\delta_n}{m}+o(1).
\]
En effet \(2\theta v_{n+1}-\theta^2v_n-v_{n+2}=O(\rho^n)\) et le dernier quotient de l'identité exacte tend vers zéro. Modulo les entiers, le terme principal prend un nombre fini de valeurs, puisque \(v_{n+2}\bmod m\) et les deux écarts \(\delta\) prennent un nombre fini de valeurs.

Si ce terme principal valait \(k+1/2\), avec \(k\in\mathbb Z\), on aurait \(2\theta\delta_{n+1}-\theta^2\delta_n=m(k+1/2)-v_{n+2}\). Le membre de gauche est un entier algébrique. Pour \(m\) impair, le membre de droite est un rationnel non entier. La distance des valeurs possibles aux demi-entiers est donc uniformément positive, et le terme \(o(1)\) ne change plus l'arrondi. Avec \(R(x)=\lfloor x+1/2\rfloor\) et \(b_n\in\{0,\ldots,m-1\}\) représentant \(v_{n+2}\bmod m\), on obtient finalement
\[
 \delta_{n+2}
 =mR\!\left(\frac{b_n+2\theta\delta_{n+1}-\theta^2\delta_n}{m}\right)-b_n .
\]
Le couple \((\delta_n,\delta_{n+1})\) et la phase de la suite périodique \(b_n\) forment un état fini à successeur déterminé. La périodicité annoncée en découle, puis la récurrence pour \(u\) en appliquant \(P(S)(S^t-1)\) à \(mu=v+\delta\).

**Si \(m\) est pair et \(\deg P\ge3\)**, l'égalité au demi-entier impose \(2\theta\delta_{n+1}-\theta^2\delta_n\in\mathbb Z\). L'indépendance rationnelle de \(1,\theta,\theta^2\) donne \(\delta_n=\delta_{n+1}=0\). Le terme principal est donc un demi-entier exactement aux états qui vérifient
\[
 \delta_n=\delta_{n+1}=0,\qquad
 (v_n,v_{n+1},v_{n+2})\equiv(0,0,m/2)\pmod m .
\]
En particulier, si ce triplet ne figure pas sur la queue périodique modulo \(m\), le même argument d'état fini prouve la périodicité de \(\delta\). Lorsque les conditions d'égalité sont réunies, la décision exacte, pour \(n\) assez tardif, se lit sur un déterminant entier. En effet, \(u_n=v_n/m,\ u_{n+1}=v_{n+1}/m\), donc
\[
 \frac{u_{n+1}^2}{u_n}-\frac{v_{n+2}}m
 =\frac{v_{n+1}^2-v_nv_{n+2}}{m v_n}=o(1).
\]
Le dénominateur est positif sur la queue. Ainsi \(\delta_{n+2}=m/2\) si \(v_{n+1}^2-v_nv_{n+2}\ge0\), et \(\delta_{n+2}=-m/2\) sinon. Le cas nul utilise la convention d'arrondi vers le haut.

Si \(\theta>2\), on obtient directement la périodicité de \(\delta\) pour **tout** \(m\) et tout degré. La borne de Boyd donne \(\limsup|\delta_n/m|=\limsup|u_n-\lambda\theta^n|\le1/[2(\theta-1)^2]<1/2\). Ainsi \(u_n=R(v_n/m)\) sur une queue, et \(\delta_n\) y est une fonction de \(v_n\bmod m\).

La suite rationnelle qui devient exactement périodique dans les cas prouvés est \(u_n-v_n/m=\delta_n/m\). Le reste canonique \(u_n-\lambda\theta^n\) en diffère de \(\epsilon_n/m=O(\rho^n)\). Quant à l'ordonnée initiale, \(\|\lambda\theta^n\|_{\mathbb Z}=\|v_n/m\|_{\mathbb Z}+O(\rho^n)\). Le terme de la série des sinus y tend donc vers zéro exactement si \(m\mid v_n\) sur une queue. Dans ce cas les deux séries aux bases \(\pm\theta\) convergent absolument.

## Minoration quantitative pour le multiplicateur canonique

Posons \(\eta=\limsup\|\lambda\theta^n\|_{\mathbb Z}\). Alors
\[
 \eta\ \ge\
 \min\left\{\frac{C_\theta-\Delta}{2\theta(\theta+1)},
             \frac{\Delta}{2(\theta+1)^2}\right\}. \tag{8}
\]
Choisissons \(k_n\) entier le plus proche de \(r_n\). Si \(k_n\) est finalement constant, (1) donne \(\Delta\le2(\theta+1)^2\eta\). Sinon, pour \(M=\limsup k_n\), les entrées en \(M\) donnent \(a-(\theta+1)^2\eta\le hM-\theta^2\), car \(\limsup|T^2(k-r)|\le(\theta+1)^2\eta\). Les sorties donnent \((\theta-1)M+1\le c/(\theta-1)+(\theta+1)\eta\), par (1), (2) et \(\limsup|T(k-r)|\le(\theta+1)\eta\). En éliminant \(M\) on trouve la première minoration du minimum. En particulier, une oscillation asymptotique strictement positive des innovations impose une distance aux entiers de limite supérieure strictement positive.

## Un facteur alterné près du rapport 3

Pour chaque entier \(m\ge14\), posons
\[
 F_m(X)=X^m(X-3)-(-1)^{m+1}(1-X)^2,\qquad P_m(X)=F_m(X)/(X+1).
\]
Le polynôme \(P_m\) est le polynôme minimal d'un nombre de Pisot \(\beta_m\in(2,4)\), de degré \(m\), avec \(\beta_m\to3\) et \(q_m=|P_m(-1)|=4m-3\).

En effet, sur \(|z|=1\), en posant \(s=\operatorname{Re} z\),
\[
 |z-3|^2-|1-z|^4=(1+s)(6-4s)\ge0,
\]
avec égalité uniquement pour \(z=-1\). Dans \(F_m\), multiplions le second terme par \(t\in[0,1)\). Le théorème de Rouché donne \(m\) zéros dans le disque unité ouvert. Par continuité des racines comptées avec multiplicité lorsque \(t\uparrow1\), \(F_m\) a au moins \(m\) zéros dans le disque fermé. Il a un zéro réel \(\beta_m\in(2,4)\) par les signes aux bornes. Le seul zéro sur le cercle est \(-1\) et \(F'_m(-1)=(-1)^m(4m-3)\). Le quotient \(P_m\) est unitaire entier de terme constant \(\pm1\), avec ses \(m-1\) autres zéros dans le disque ouvert. Si \(P_m\) était réductible, un facteur entier unitaire de degré positif ne contenant pas \(\beta_m\) aurait un terme constant entier non nul de module \(<1\), contradiction. L'équation de \(\beta_m\) donne \(|\beta_m-3|\le9/2^m\).

Définissons un entier \(u_n\) pour tout \(n\ge0\) en prenant le coefficient de \(X^m\) dans le reste de \(X^n\) modulo \(F_m\). Tous les zéros de \(F_m\) sont simples, par l'irréductibilité de \(P_m\) en caractéristique zéro et le calcul en \(-1\). L'interpolation de Lagrange fournit
\[
 u_n=\sum_{F_m(\gamma)=0}\frac{\gamma^n}{F'_m(\gamma)}
     =\lambda_m\beta_m^n+\frac{(-1)^n}{F'_m(-1)}+O(\rho_m^n),
 \qquad \lambda_m=1/F'_m(\beta_m)>0,\quad 0<\rho_m<1. \tag{9}
\]
Pour le signe de \(F'_m(\beta_m)\), les autres racines réelles sont \(<\beta_m\) et les facteurs issus des paires non réelles sont positifs. On peut choisir \(\rho_m\) au moins égal au plus grand module des racines de \(P_m\) autres que \(\beta_m\). Par (1), les innovations de la suite entière (9), positive pour \(n\) assez grand, diffèrent de \((1+\beta_m)^2(-1)^n/F'_m(-1)\) d'une quantité qui tend vers zéro. Leur module asymptotique vaut \((1+\beta_m)^2/q_m<25/q_m<1/2\). Toute queue assez tardive de (9) est donc une suite d'arrondi de rapport \(\beta_m\).

Pour tout \(b\in\mathbb Z\), l'équation (9) donne
\[
 \lim_{n\to\infty}\|b\lambda_m\beta_m^n\|_{\mathbb Z}
 =\|b/q_m\|_{\mathbb Z}.
\]
Le plus petit entier positif qui rend l'orbite homocline est exactement \(q_m\), et le reste décroît alors géométriquement. Pour \(b=1\), le terme de la série de sinus a un module de limite \(\sin(\pi/q_m)>0\). Le facteur \(X+1\) est présent dans la récurrence minimale puisque son coefficient \(1/F'_m(-1)\) est non nul dans (9). On obtient donc près de \(3\) des suites d'arrondi avec une distance limite aux entiers strictement positive et arbitrairement petite.

La réalisation des facteurs \(X\pm1\) pour une base donnée relève du critère publié de Flor, que Boyd rappelle dans son introduction. Boyd construit déjà des familles avec facteur \(X+1\) près du nombre d'or. La construction ci-dessus donne directement le polynôme, le multiplicateur et l'indice exact \(4m-3\) pour la famille tendant vers \(3\). La vérification de cette famille est algébrique. [Boyd, 1986, formule (1.5) et exemple 6.1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf)
