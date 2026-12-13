# Un quotient de doublement donne une loi d'addition

Soient \(\theta>1\), \(\lambda\ne0\) et des entiers \(a_n=\lambda\theta^n-r_n\), avec \(r_n\to0\). Par changement global de signe, on peut supposer \(\lambda>0\). Les \(a_n\) sont strictement positifs sur la queue. Posons \(q_n=a_{2n}/a_n\) sur cette queue.

**Théorème sur papier.** S'il existe un entier \(C\ge1\) tel que \(Cq_n\in\mathbb Z\) à partir d'un certain rang, la suite \((a_n)\) satisfait sur la queue une récurrence linéaire unitaire entière d'ordre au plus deux. Les formes possibles sont les suivantes.

1. \(\theta\) est entier, \(\lambda\in\mathbb Z[1/\theta]\), et \(a_n=\lambda\theta^n\) sur la queue.
2. \(\theta\) est de Pisot quadratique, de conjugué \(\beta\), et \(a_n=\lambda(\theta^n-\beta^n)\) sur la queue. On a \(\lambda\in\mathbb Q(\theta)\) et \(\operatorname{Tr}(\lambda)=0\).

Dans les deux cas, dès un rang fixe, \(a_n\mid a_{kn}\) pour tout \(k\ge1\). La série à l'ordonnée \(\pi\lambda\) converge absolument aux deux bases \(\pm\theta\).

## Identité d'addition et rang de Hankel

L'identité sur le numérateur du quotient et l'annulation du déterminant d'ordre trois d'une somme de deux produits extérieurs sont compilées dans Lean. Le passage à la récurrence et la classification ci-dessous sont sur papier. [Déterminant](Pisot.lean#L1517) · [Numérateur](Pisot.lean#L1527)

Écrivons \(u_n=\theta^n\) et \(e_n=r_n/\lambda\). La division exacte donne

\[
q_n=u_n+e_n+\delta_n,
\qquad
\delta_n=\frac{e_n^2-e_{2n}}{u_n-e_n}=o(u_n^{-1}).
\]

Pour \(m,t\) sur la queue, posons \(D_{m,t}=a_tq_m+a_mq_t-2a_{m+t}\). Le développement annule exactement les deux termes mixtes en \(u\) et \(e\) et donne

\[
\frac{D_{m,t}}{\lambda}=2(e_{m+t}-e_me_t)
+(u_t-e_t)\delta_m+(u_m-e_m)\delta_t.
\]

Quand \(|t-m|\) est borné et \(\min(m,t)\to\infty\), les quotients \(u_t/u_m\) et \(u_m/u_t\) sont bornés, donc \(D_{m,t}\to0\) uniformément pour chaque borne fixée sur l'écart. Puisque \(D_{m,t}\in C^{-1}\mathbb Z\), on obtient sur la queue

\[
2a_{m+t}=a_tq_m+a_mq_t
\]

pour tous les couples à écart borné par cette borne. Prenons \(m=\lfloor N/2\rfloor+i\), \(t=\lceil N/2\rceil+j\), où \(0\le i,j\le2\). L'écart est au plus \(3\). La matrice \(2(a_{N+i+j})_{0\le i,j\le2}\) est ainsi la somme de deux matrices de rang au plus un. Cela vaut pour les origines \(N\) paires et impaires dès qu'elles sont assez grandes.

Pour obtenir une récurrence fixe, notons \(H_2(N)=a_Na_{N+2}-a_{N+1}^2\). L'identité de Desnanot–Jacobi et l'annulation des Hankel d'ordre trois donnent \(H_2(N)H_2(N+2)=H_2(N+1)^2\). Si \(H_2(N+1)\ne0\) pour un \(N\) assez grand pour que la relation s'applique, ses deux voisins sont non nuls. La relation propage alors la non-nullité sur la queue. Sinon, les \(H_2\) sont finalement tous nuls. Dans ce dernier cas, la positivité des \(a_n\) impose un rapport constant, égal à \(\theta\).

Dans le cas où les \(H_2\) restent non nuls, les deux premières lignes du Hankel définissent un unique couple rationnel \((P,Q)\) pour la relation \(a_{n+2}=P a_{n+1}-Q a_n\). Le rang au plus deux prolonge la relation à la troisième ligne. Le système suivant contient deux lignes communes dont le déterminant est non nul. Il définit donc le même couple \((P,Q)\). Cela donne une récurrence rationnelle fixe. Elle est entière, car son application compagnon préserve le sous-groupe de \(\mathbb Z^2\) engendré par les états \((a_n,a_{n+1})\) de la queue. Ce sous-groupe est un réseau de rang deux par la non-nullité de \(H_2\). Dans une base du réseau, l'application compagnon a des coefficients entiers, donc son polynôme caractéristique \(X^2-PX+Q\) est entier.

## Classification des suites

En rang un, \(a_{n+1}/a_n=\theta\) sur la queue. Un rapport rationnel constant qui conserve l'intégralité pendant une infinité d'itérations est entier. En effet, si son dénominateur réduit était supérieur à un, ses puissances introduiraient un dénominateur arbitrairement grand à partir d'un terme entier non nul. La comparaison avec \(\lambda\theta^n\) donne alors \(a_n=\lambda\theta^n\) sur la queue et \(\lambda\in\mathbb Z[1/\theta]\).

En rang deux, le quotient limite impose que \(\theta\) soit une racine de \(X^2-PX+Q\). Si elle était double, la solution aurait la forme \((A+Bn)\theta^n\). La limite \(a_n/\theta^n\to\lambda\) imposerait \(B=0\), ce qui contredit le rang deux. Avec une seconde racine \(\beta\) distincte, la solution est une combinaison des puissances de \(\theta\) et \(\beta\). Le rang deux impose un coefficient non nul devant \(\beta^n\). La limite \(a_n/\theta^n\to\lambda\) impose donc \(|\beta|<\theta\) et \(a_n=\lambda\theta^n+\mu\beta^n\) avec \(\mu\ne0\). Une racine nulle ne contribue pas sur la queue et réduirait le rang à un. La convergence de \(r_n=-\mu\beta^n\) vers zéro impose \(|\beta|<1\). Si \(\theta\) était rationnel, les deux racines seraient entières, ce qui imposerait \(\beta=0\). Ainsi \(\theta\) est quadratique de Pisot et \(\beta\) est son conjugué.

La trace \(T_n=\theta^n+\beta^n\) est entière. En comparant \(a_{2n}\) à \(T_n a_n\), on trouve

\[
q_n-T_n=-\frac{(\lambda+\mu)(\theta\beta)^n}{a_n}\longrightarrow0.
\]

Cette différence appartient à \(C^{-1}\mathbb Z\). Elle s'annule donc sur la queue, puis \(\mu=-\lambda\), puisque \(\theta\beta\ne0\). En posant \(U_n=(\theta^n-\beta^n)/(\theta-\beta)\), on a \(U_0=0\), \(U_1=1\) et \(U_{n+2}=PU_{n+1}-QU_n\), donc \(a_n=cU_n\) avec \(c=\lambda(\theta-\beta)\in\mathbb Q\). Cela donne \(\lambda\in\mathbb Q(\theta)\) et \(\operatorname{Tr}(\lambda)=0\). Pour tout \(k\ge1\),

\[
\frac{a_{kn}}{a_n}=\sum_{j=0}^{k-1}(\theta^n)^{k-1-j}(\beta^n)^j
\]

est un entier, car c'est un entier algébrique symétrique dans les deux conjugués, donc rationnel. Le cas entier donne le quotient \(\theta^{(k-1)n}\). Les formules montrent aussi la réciproque pour toute queue d'entiers de ces formes. Les restes sont nuls ou géométriquement décroissants, et \(|\sin(\pi\lambda(\pm\theta)^n)|\le\pi|r_n|\) aux deux signes de la base.

En degré deux, les dénominateurs permis de \(c\) ont exactement leurs facteurs premiers parmi ceux de \(\gcd(P,Q)\). Si un premier \(p\) divise le dénominateur de \(c\), il divise \(U_n\) sur la queue. Si \(p\nmid Q\), la récurrence se propage à rebours modulo \(p\) et contredit \(U_1=1\). Si \(p\mid Q\) et \(p\nmid P\), on a \(U_n\equiv P^{n-1}\pmod p\) pour \(n\ge1\). Enfin, si \(p\mid P,Q\), la récurrence donne \(v_p(U_n)\ge\lfloor n/2\rfloor\), ce qui autorise toute puissance de \(p\) au dénominateur de \(c\).

Pour \(\theta=(1+\sqrt5)/2\) et \(\beta=(1-\sqrt5)/2\), \(U_n\) est la suite de Fibonacci. Les queues admissibles pour le quotient exact sont \(a_n=cU_n\) avec \(c\in\mathbb Z\setminus\{0\}\), et le quotient doublé est la trace de Lucas \(T_n\). La suite \(a_n=T_n\) elle-même illustre la variante à défaut borné ci-dessous. [Preuve à deux quotients et itération de Lucas](Dilatations-et-suites-de-Lucas.md) · [Identités de cette itération vérifiées dans Lean](Pisot.lean)

## Variante à défaut entier borné

Supposons maintenant qu'il existe \(C\ge1\) et des entiers \(b_n\) tels que

\[
\rho_n=C a_{2n}-a_n b_n
\]

soit borné sur la queue. Le calcul du défaut d'addition \(D_{m,t}\to0\) à écart fixé ne demande aucune hypothèse de dénominateur sur \(q_n\). Pour tout entier \(h\ge1\) fixé, si les deux défauts aux rangs \(n,n+h\) restent bornés, on a, le long de ces rangs,

\[
\begin{aligned}
a_{n+h} b_n+a_n b_{n+h}-2C a_{2n+h}
&=C D_{n,n+h}-\rho_n\frac{a_{n+h}}{a_n}-\rho_{n+h}\frac{a_n}{a_{n+h}}\\
&=-\rho_n\theta^h-\rho_{n+h}\theta^{-h}+o(1).
\end{aligned}
\]

Si une paire d'entiers \((u,v)\ne(0,0)\) de défauts apparaît à des rangs arbitrairement tardifs, le membre de gauche, entier, converge le long de ces rangs vers un entier \(L\). On obtient \(u\theta^{2h}+L\theta^h+v=0\). Pour \(h=1\) et des défauts bornés sur toute la queue, une telle paire existe dès que les défauts ne sont pas finalement nuls. Ainsi \(\theta\) est algébrique de degré au plus deux. Si les défauts sont finalement nuls, le théorème du quotient exact s'applique.

Une fois l'algébricité de degré au plus deux obtenue, le polynôme minimal de \(\theta\), multiplié par un entier pour avoir des coefficients entiers, donne une récurrence exacte pour \(a_n\) sur la queue. Son défaut est entier et tend vers zéro, puisque \(r_n\to0\). Le raisonnement des états entiers ci-dessus rend unitaire entier le polynôme de la récurrence minimale. L'analyse de ses racines montre de nouveau que \(\theta\) est entier ou quadratique de Pisot. Dans le deuxième cas, \(a_n=\lambda\theta^n+\mu\beta^n\), avec \(\lambda,\mu\in\mathbb Q(\theta)\) et \(\mu=\lambda'\), le conjugué de \(\lambda\). Cela suit en résolvant deux valeurs entières consécutives du modèle et en conjuguant le système.

Comme \(q_n-\theta^n\to0\) et \(b_n=Cq_n-\rho_n/a_n\), la différence \(b_n-C\theta^n\) tend vers zéro. Si \(\theta\) est entier, cela force \(b_n=C\theta^n\), puis \(\rho_n=0\) sur la queue. En degré deux, \(C T_n\) est entier et diffère aussi de \(C\theta^n\) d'un terme tendant vers zéro. Donc \(b_n=C T_n\) sur la queue, et

\[
\rho_n=-C\operatorname{Tr}(\lambda)(\theta\beta)^n.
\]

Pour une orbite homocline de base quadratique de Pisot, il existe donc un tel défaut borné si et seulement si \(\theta\) est une unité ou \(\operatorname{Tr}(\lambda)=0\). La réciproque s'obtient en choisissant \(b_n=C T_n\). Pour la suite de Lucas \(a_n=T_n\) à la base dorée, \(\lambda=1\) et le défaut vaut \(-2C(-1)^n\). Cette variante donne encore la convergence absolue à \(\pi\lambda\) aux deux bases \(\pm\theta\).

Pour une base transcendante, l'identité à écart \(h\) fixe donne une contrainte locale même lorsque les défauts ne sont pas bornés globalement. Pour toute borne fixée, les paires \((\rho_n,\rho_{n+h})\) qui respectent cette borne sont finalement \((0,0)\). Autrement, une paire non nulle se répéterait sur une sous-suite et donnerait une équation algébrique pour \(\theta\). Cela ne borne pas le nombre de paires nulles.

## Borne quantitative sur les restes

Pour le quotient exact \(Cq_n\in\mathbb Z\), on peut remplacer l'hypothèse \(r_n\to0\) par une petitesse uniforme à la limite. Soit \(R=\limsup_n|r_n|<\infty\). Le calcul de \(D_{m,t}\) donne, pour \(h=t-m\) fixé,

\[
\frac{D_{m,t}}{\lambda}
=2e_{m+t}-\theta^h e_{2m}-\theta^{-h}e_{2t}
 +\bigl(\theta^{h/2}e_m-\theta^{-h/2}e_t\bigr)^2+o(1).
\]

En particulier, si \(C(2+\theta^3+\theta^{-3})(R+R^2/\lambda)<1\), les identités d'addition utiles pour les Hankel sont exactes et la récurrence entière d'ordre au plus deux s'ensuit. Les arguments de classification s'appliquent, sauf qu'une seconde racine de module \(1\) est d'abord possible. Elle vaudrait \(\beta=1\) ou \(-1\), avec \(\theta\) entier. Pour \(a_n=\lambda\theta^n+\mu\beta^n\) et \(\mu\ne0\), la grille \(C^{-1}\mathbb Z\) et les limites le long des parités imposent \(q_n=\theta^n-(\mu/\lambda)\beta^n\) finalement. L'identité \(a_{2n}=q_na_n\) donne \(\mu=-\lambda\). On aurait \(R=\lambda\) et \(\lambda|\theta-\beta|\ge1\), car \(a_{n+1}-\theta a_n\) est un entier non nul de ce module. Le membre de gauche du seuil serait alors au moins \(2(2+\theta^3+\theta^{-3})/(\theta+1)>1\), une contradiction. La classification reste donc la même et la décroissance des restes devient une conclusion.

La partie « rang de Hankel » du seuil se précise lorsqu'une congruence resserre la grille. Par exemple, si \(a_n\equiv a\pmod M\) sur la queue, avec \(a\) inversible modulo \(M\), alors \(C a_{2n}=a_n b_n\) donne \(b_n\equiv C\pmod M\). Ainsi \(C D_{m,t}\in M\mathbb Z\), ce qui permet de remplacer \(1\) par \(M\) au membre de droite du seuil pour obtenir la récurrence. Pour en déduire aussi la classification homocline avec ce seuil élargi, une condition supplémentaire telle que \(R<\lambda\) écarte les modes \(1\) et \(-1\).
