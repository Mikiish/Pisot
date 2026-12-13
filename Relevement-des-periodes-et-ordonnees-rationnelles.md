# Relèvement des périodes des arrondis et ordonnées rationnelles

Soient \(\theta>1\), \(M_\theta=\{\mu\in\mathbb R:\|\mu\theta^n\|_{\mathbb Z}\to0\}\) et \(a_n(\mu)\) les entiers les plus proches de \(\mu\theta^n\). On note \(r_n(\mu)=\mu\theta^n-a_n(\mu)\). Les choix aux ex æquo portent sur un préfixe fini. Soit \(\Pi(\mu)\) l'ensemble des entiers \(q\ge1\) pour lesquels \(a_n(\mu)\bmod q\) est finalement périodique. Il contient \(1\), est stable par diviseurs et par ppcm, sans exigence d'uniformité sur les périodes ou les débuts de queue.

Dans son préprint, Schleischitz établit que \(M_\theta\) est stable par \(\mathbb Z[\theta,\theta^{-1}]\) et que, pour \(\theta\) transcendante et \(\mu\ne0\) admissible, les \(\mu\theta^i\) sont indépendants sur \(\mathbb Q\). Pour \(\theta\) de Pisot, de polynôme minimal \(P\), le théorème publié de Pisot et Vijayaraghavan identifie \(M_\theta\) au module \(P'(\theta)^{-1}\mathbb Z[\theta,\theta^{-1}]\). Dans ce cas \(\Pi(\mu)=\mathbb N_{\ge1}\) car \(P(S)a(\mu)\) est une suite entière tendant vers zéro, donc la queue satisfait une récurrence unitaire. Les déductions ci-dessous sont sur papier. Le lemme de relèvement d'une période des différences a aussi été vérifié en Lean. [Schleischitz, proposition 1.6 et théorème 1.7](https://arxiv.org/pdf/1501.03076#page=2) · [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

## Enlever simultanément les facteurs d'un module de périodicité

Soit \(q\in\Pi(\lambda)\) avec \(\lambda\ne0\), et soit \(t\ge1\) une période sur la queue à ce module. Pour
\[
 \nu=\lambda(\theta^t-1)/q
\]
on a \(\nu\in M_\theta\) et, pour tout \(m\ge1\),
\[
                       m\in\Pi(\nu)\quad\Longleftrightarrow\quad qm\in\Pi(\lambda). \tag{1}
\]
En effet \(b_n=a_n(\nu)=(a_{n+t}(\lambda)-a_n(\lambda))/q\) sur la queue, l'erreur étant \((r_{n+t}(\lambda)-r_n(\lambda))/q\to0\). Une période des \(a_n(\lambda)\) modulo \(qm\) donne la même période pour \(b_n\bmod m\). Réciproquement, une période \(s\) de \(b_n\bmod m\) annule \((S^s-1)(S^t-1)a(\lambda)\) modulo \(qm\) sur la queue, où \(S\) est le décalage. Ce polynôme unitaire détermine l'état suivant à partir d'un nombre fini d'états, d'où la périodicité. Plus précisément, pour \(l=\operatorname{ppcm}(s,t)\), \(a_{n+l}(\lambda)-a_n(\lambda)\) est \(q\) fois une somme de \(l/t\) termes de \(b\). Cette somme modulo \(m\) ne change pas si l'on translate \(n\) de \(l\). En répétant \(m\) fois, on obtient la période \(ml\) modulo \(qm\) dès que les deux hypothèses sur la queue sont satisfaites. [Lemme Lean pour les différences dans un groupe d'exposant fini](Pisot.lean#L1713)

Si \(\Pi(\lambda)\) est borné, le ppcm de ses éléments est son maximum \(Q\). Avec \(q=Q\), (1) donne \(\Pi(\nu)=\{1\}\) pour le **même** multiplicateur à tous les modules. Pour \(Q=1\), on peut prendre \(t=1\) dans la formule. Multiplier le multiplicateur par un entier \(d\ne0\) donne
\[
 m\in\Pi(d\lambda)\quad\Longleftrightarrow\quad
 m/\gcd(m,|d|)\in\Pi(\lambda),
\]
car \(a_n(d\lambda)=d a_n(\lambda)\) sur une queue.

## Effet d'un polynôme primitif

Pour toute suite entière \(a\), tout \(m\ge1\), tout \(P\in\mathbb Z[X]\) dont les coefficients ont PGCD \(1\), la suite \(P(S)a\) est finalement périodique modulo \(m\) si et seulement si \(a\) l'est. Le sens direct demande un argument lorsque le coefficient dominant de \(P\) est divisible par un premier de \(m\).

Il suffit de traiter \(m=p^j\). Montrons que si \(H(S)a=0\bmod p^j\) sur une queue et si \(H\bmod p\ne0\), alors \(a\) y est finalement périodique. Pour \(j=1\), on utilise le dernier coefficient non nul de \(H\bmod p\) pour déterminer le terme suivant sur le corps fini. Un polynôme constant non nul impose la suite nulle. Pour \(j>1\), soit \(u\) une période modulo \(p\); sur une queue \(c=(S^u-1)a/p\) est entière. Alors \(H(S)c=0\bmod p^{j-1}\), et l'hypothèse de récurrence donne une période \(v\) de \(c\bmod p^{j-1}\). Il en résulte \((S^v-1)(S^u-1)a=0\bmod p^j\) sur une queue, puis la périodicité par la récurrence unitaire. On applique ce lemme à \(H=(X^s-1)P\), où \(s\) est une période de \(P(S)a\). L'implication inverse résulte de l'application de \(P(S)\) à la congruence de périodicité. L'énoncé vaut pour les polynômes de Laurent primitifs par décalage.

En particulier \(\Pi(P(\theta)\lambda)=\Pi(\lambda)\) pour \(P\) primitif. Pour chaque premier \(p\), écrivons \(h_p(\lambda)=\sup\{j:p^j\in\Pi(\lambda)\}\). Si \(\theta\) est transcendante et que deux multiplicateurs non nuls admissibles sont liés par \(\mu/\lambda=(u/v)A(\theta)/B(\theta)\), avec \(A,B\in\mathbb Z[X]\) primitifs et \(u,v\) entiers non nuls, alors
\[
 h_p(\mu)+v_p(v)=h_p(\lambda)+v_p(u). \tag{2}
\]
Il suffit d'appliquer les deux règles précédentes à \(v B(\theta)\mu=u A(\theta)\lambda\). La formule reste valable pour une hauteur infinie. Ainsi aucune transformation rationnelle admissible sur la même droite \(\lambda\mathbb Q(\theta)\) ne rend borné un ensemble de modules initialement non borné.

## Le réseau entier de chaque queue

Si \(0\ne\nu\in M_\theta\) et \(\Pi(\nu)=\{1\}\), alors pour tous \(d\ge1,\ N\ge0\),
\[
 \sum_{n\ge N}\mathbb Z\,(a_n(\nu),\ldots,a_{n+d-1}(\nu))=\mathbb Z^d. \tag{3}
\]
En effet, un sous-groupe propre de \(\mathbb Z^d\) a une image propre modulo au moins un premier \(p\), par la forme de Smith. Un vecteur non nul orthogonal à cette image donnerait une relation de récurrence non nulle sur \(\mathbb F_p\) sur la queue. Cela entraînerait \(p\in\Pi(\nu)\). Le PGCD des déterminants d'ordre \(d\) vaut donc \(1\), et un nombre fini de fenêtres atteste cette égalité pour chaque \(N,d\) fixés.

Lorsque \(\theta\) est transcendante, on obtient aussi
\[
 M_\theta\cap \nu\mathbb Q[\theta,\theta^{-1}]
       =\nu\mathbb Z[\theta,\theta^{-1}]. \tag{4}
\]
En effet, écrivons un élément du membre de gauche \(\nu P(\theta)/b\), avec \(P\) de Laurent entier et le dénominateur commun \(b>0\) minimal. Si \(p\mid b\), la suite entière \(P(S)a(\nu)\) est finalement divisible par \(p\), par comparaison avec \(b\) fois les arrondis de cet élément. La minimalité de \(b\) assure \(P\bmod p\ne0\), ce qui est impossible par (3). L'inclusion inverse est la stabilité du module par les Laurent-entiers.

**Hypothèses suffisantes sur l'orbite initiale.** Pour \(\theta\) transcendante, les estimations du projet bornent \(\Pi(\lambda)\) si l'énergie dyadique des restes est bornée, ou si \(\liminf_{N\to\infty}\sum_{n<N}r_n(\lambda)^2/\log\log N<\infty\). On peut aussi supposer seulement \(L_*=\liminf_{M\to\infty}\sqrt M\,R_M<\infty\), où \(R_M=\sup_{n\ge M}|r_n(\lambda)|\). Dans ce cas chaque \(q\in\Pi(\lambda)\) vérifie
\[
                     q\le\theta^2\sqrt{2e\log\theta}\,L_* . \tag{5}
\]
Pour le voir, fixons sa période \(t\) et choisissons \(M\) au-delà du préfixe, \(d=\lceil2M\log\theta\rceil>t\). Tout mineur des fenêtres de largeur \(d\) et d'ordre \(d\) est divisible par \(q^{d-t}\), par soustraction des colonnes à distance \(t\) en ordre décroissant. Dans l'inégalité (2) de la note sur l'énergie de chaque queue, cela donne le membre gauche \(q^{(d-t)/(d-1)}\to q\). Le majorant est \((\theta^2\sqrt{2e\log\theta}+o(1))\sqrt M R_M\). Une seule de ces trois hypothèses suffit. La finitude de \(\Pi(\lambda)\) à partir de la seule condition \(r_n(\lambda)\to0\) reste ouverte pour une base transcendante. [Énergie dyadique](Recherche.md#contraintes-supplémentaires-pour-une-orbite-transcendante) · [Énergie cumulée, inégalité (4)](Energie-double-logarithme.md) · [Estimation sur chaque queue](Energie-sur-chaque-queue.md#une-transformation-des-colonnes)

**Réduction du problème au taux critique.** Les deux énoncés suivants sont équivalents.

1. Toute base \(\theta>1\) portant une orbite de multiplicateur non nul et de restes \(O(n^{-1/2})\) est de Pisot.
2. Pour chaque telle orbite, il existe au moins un premier \(p\), pouvant dépendre de l'orbite, pour lequel les arrondis sont finalement périodiques modulo \(p\).

Le sens \(1\Rightarrow2\) résulte de la récurrence unitaire des arrondis aux bases de Pisot. Si 1 échoue, la classification publiée aux bases algébriques rend la base transcendante. La borne (5) et la normalisation (1) donnent, **à la même base et encore au taux \(O(n^{-1/2})\)**, un multiplicateur qui contredit 2 simultanément à tous les premiers. L'assertion 2 reste à établir. Pour un seul multiplicateur donné, une parité constante peut cacher un mot de période arbitraire modulo quatre, comme le montre la construction de Pisot. [Témoin exact](Periodes-modulaires.md#parité-nulle-et-périodes-arbitraires-modulo-4)

## Les multiples rationnels de l'ordonnée initiale

Soient \(y=\pi\lambda,\ x=\chi\theta,\ \chi\in\{-1,1\}\) et \(0\ne\lambda\in M_\theta\). Posons
\[
 H_\lambda=\{c\in\mathbb Q:c\lambda\in M_\theta\}.
\]
C'est exactement l'ensemble des \(c\in\mathbb Q\) pour lesquels \(\sin(cyx^n)\to0\). Pour \(c=a/b\) irréductible, \(b>0\), cette condition équivaut à \(b\mid a_n(\lambda)\) sur une queue. En effet, \(c\,r_n(\lambda)\to0\) et les valeurs non nulles de \(\|c\,a_n(\lambda)\|_{\mathbb Z}\) sont au moins \(1/b\).

**Classification sur la droite rationnelle.** Si \(r(\lambda)\in\ell^3\), ou si \(\sum_n|r_{n+1}(\lambda)^2-r_n(\lambda)^2|<\infty\), l'ensemble des \(c\) pour lesquels la série converge est l'un des quatre ensembles
\[
 \{0\},\qquad 2H_\lambda,\qquad
 \{0\}\cup (H_\lambda\setminus 2H_\lambda),\qquad H_\lambda. \tag{6}
\]
En particulier, si la série converge à \(y\), alors elle converge à chaque \(cy\) pour \(c\in 1+2H_\lambda\). La convergence de la deuxième classe de multiplicateurs, lorsqu'elle existe, se décide en un seul point non nul de cette classe. Cette conclusion ne demande aucune périodicité des arrondis.

Pour la preuve, fixons \(c\in H_\lambda\setminus\{0\}\). Sur la queue, posons \(\epsilon_n(c)=(-1)^{c a_n(\lambda)}\), et écrivons \(r_n=r_n(\lambda)\). La série à \(cy\) converge si et seulement si \(\sum_n\chi^n\epsilon_n(c)r_n\) converge. Si \(r\in\ell^3\), cela résulte de \(\sin(\pi c r_n)=\pi c r_n+O_c(|r_n|^3)\). Pour l'hypothèse de variation, \(f_c(z)=\sin(\pi c\sqrt z)/\sqrt z\), prolongée en zéro par \(\pi c\), et \(1/f_c(z)\) ont une dérivée bornée près de zéro pour \(z\ge0\). Les suites \(f_c(r_n^2)\) et \(1/f_c(r_n^2)\) sont donc de variation finie sur la queue. La sommation d'Abel donne l'équivalence dans les deux sens.

Si \(c-d\in 2H_\lambda\), les signes \(\epsilon_n(c),\epsilon_n(d)\) coïncident à partir d'un rang. Il y a au plus deux classes : pour \(c,d\in H_\lambda\setminus2H_\lambda\), le sous-groupe engendré par \(c,d\) est \(g\mathbb Z\subset H_\lambda\) et les entiers \(c/g,d/g\) sont impairs, donc \(c-d\in2H_\lambda\). Cela donne (6), en traitant \(c=0\) séparément. Pour une base transcendante, toute convergence à \(c\ne0\) est conditionnelle. Dans le cas \(H_\lambda=2H_\lambda\), la conclusion se réduit à \(\{0\}\) ou \(H_\lambda\).

Plus généralement, si \(r\in\ell^{2k+1}\) avec \(k\ge1\), dans chaque classe de \(H_\lambda/2H_\lambda\), ou bien tous les multiples non nuls convergent, ou bien il y a au plus \(k-1\) **valeurs absolues** non nulles donnant la convergence. En effet, choisir \(k\) valeurs absolues distinctes donnant la convergence et prendre un signe \(\epsilon_n\) commun à leurs \(k\) masques sur la queue. À erreurs absolument sommables près, les \(k\) développements de Taylor de degré \(2k-1\), divisés par leurs facteurs \(c\), forment un système de Vandermonde en \(c^2\) pour les sommes partielles de \(\chi^n\epsilon_n r_n^{2h+1}\), \(0\le h<k\). Toutes ces sommes ont donc une limite, ce qui donne la convergence en tout autre \(c\) de la classe. [Comparaison avec les résultats antérieurs aux harmoniques entières](Harmoniques-et-valeurs-terminales.md)

## Une même ordonnée pour les deux signes de la base

Une première conclusion vaut pour **toute** orbite avec \(\theta\) transcendante et \(\Delta r(\lambda)\in\ell^3\), où \(\Delta r_n=r_{n+1}-r_n\). Prenons \(\gamma_0=(\theta^2-1)\lambda\) et \(Y_0=2\pi\gamma_0\). Pour chaque \(\chi=\pm1\), l'ensemble des \(c\in\mathbb Q\) pour lesquels la série à \(cY_0\) converge est exactement \(H_{\gamma_0}\) ou \(\tfrac12 H_{\gamma_0}\). En effet, au multiplicateur \(2\gamma_0\) le terme tend vers zéro exactement pour \(c\in\tfrac12 H_{\gamma_0}\). Si \(c\in H_{\gamma_0}\), alors \(c(a_{n+2}(\lambda)-a_n(\lambda))\) est finalement entier. Le terme est \(\chi^n\sin(2\pi c(r_{n+2}(\lambda)-r_n(\lambda)))\). La série linéarisée télescope au pas deux et l'erreur cubique est sommable puisque \(r_{n+2}-r_n=\Delta r_{n+1}+\Delta r_n\). La classification (6) donne l'assertion. Ce résultat ne requiert aucune borne sur \(\Pi(\lambda)\).

Supposons \(\theta\) transcendante, \(0\ne\lambda\in M_\theta\), \(\Pi(\lambda)\) borné et \((r_{n+1}(\lambda)-r_n(\lambda))_n\in\ell^3\). En particulier toutes ces hypothèses supplémentaires sont satisfaites si \(r_n(\lambda)=O(n^{-1/2})\). Normalisons \(\nu=\lambda(\theta^t-1)/Q\) par (1) et posons
\[
                \gamma=(\theta^2-1)\nu,\qquad Y=2\pi\gamma .
\]
Pour chacun des deux signes \(\chi=\pm1\), les ensembles de multiples rationnels ont la forme suivante :

| Condition au point \(x=\chi\theta,\ y=cY,\ c\in\mathbb Q\) | Ensemble des \(c\) |
|---|---|
| Le terme général tend vers zéro | \(\tfrac12\mathbb Z\) |
| La série converge dans l'ordre naturel | \(\mathbb Z\) ou \(\tfrac12\mathbb Z\) |
| La série converge absolument | \(\{0\}\) |

Voici la preuve. Le polynôme \(X^2-1\) est primitif, donc \(\Pi(\gamma)=\{1\}\). Pour \(c=a/b\) irréductible, \(2c\gamma\in M_\theta\) si et seulement si \(b\mid2\) par (4), puisque \(2c(X^2-1)\) doit avoir ses coefficients entiers. C'est l'équivalence pour le terme général. Si \(m=b/\gcd(b,2)>1\), les arrondis de \(\gamma\) sont non nuls modulo \(m\) à une infinité de rangs. On obtient même \(\limsup_n|\sin(cY(\chi\theta)^n)|\ge\sin(\pi/m)\).

Sur la queue, \(w_n=r_n(\nu)=(r_{n+t}(\lambda)-r_n(\lambda))/Q\) appartient à \(\ell^3\), comme somme finie de translatés des différences de \(r(\lambda)\). Pour \(c\) entier, le terme à \(cY\) vaut \(\chi^n\sin(2\pi c(w_{n+2}-w_n))\). La partie linéaire télescope au pas deux car \(\chi^2=1\) et \(w_n\to0\). Le reste est absolument sommable par la majoration cubique du reste du sinus. Pour \(c=k/2\) avec \(k\) impair, l'entier de phase est \(k(a_{n+2}(\nu)-a_n(\nu))\), dont la parité est indépendante de \(k\). Ainsi le terme diffère de \(k\) fois celui à \(Y/2\) par un \(O_k(|w_{n+2}-w_n|^3)\). Les demi-entiers non entiers ont donc tous le même caractère. Toute convergence à \(c\ne0\) est conditionnelle par le critère quadratique publié de Pisot. [Critère quadratique, Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

Plus précisément, posons \(\tau_n=(-1)^{a_n(\nu)}\) et \(\sigma_n=\tau_n\tau_{n+2}\). La seconde ligne du tableau comprend \(1/2\) si et seulement si
\[
            \sum_{n\ge2}\chi^n w_n(\sigma_{n-2}-\sigma_n)
                  \quad\text{converge}. \tag{7}
\]
En effet, après linéarisation, la somme à \(Y/2\) est celle de \(\pi\chi^n\sigma_n(w_{n+2}-w_n)\). Réindexer le premier terme donne (7), à des termes de bord convergents près. Cette condition se lit aux rangs où \(a_{n-2}(\nu)\) et \(a_{n+2}(\nu)\) ont des parités opposées. Il en existe une infinité, car une parité finalement de période quatre contredirait \(\Pi(\nu)=\{1\}\).

Ces conclusions concernent l'ordonnée construite \(Y\) et ses multiples. L'existence de l'orbite transcendante de départ et la convergence éventuelle à l'ordonnée initiale \(\pi\lambda\) restent ouvertes.
