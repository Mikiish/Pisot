# Deux quotients de dilatation caractérisent les arrondis de Lucas

Soient \(\theta>1\), \(\lambda\ne0\) et des entiers \(a_n\) avec \(r_n=\lambda\theta^n-a_n\to0\). Les quotients suivants sont définis sur la queue :
\[
 q_n=\frac{a_{2n}}{a_n},\qquad t_n=\frac{a_{3n}}{a_n}.
\]
**Théorème sur papier.** Les trois conditions suivantes sont équivalentes.

1. Il existe un entier \(C\ge1\) tel que \(Cq_n,Ct_n\in\mathbb Z\) pour tout \(n\) assez grand.
2. À partir d'un rang fixe \(N\), \(a_n\) divise \(a_{kn}\) pour tous \(n\ge N\) et \(k\ge1\).
3. L'orbite a l'une des deux formes suivantes, les formules pour \(a_n\) valant sur la queue :
   - \(\theta\) est entier, \(\lambda\in\mathbb Z[1/\theta]\) et \(a_n=\lambda\theta^n\).
   - \(\theta\) est de Pisot quadratique de conjugué \(\beta\), et \(a_n=\lambda(\theta^n-\beta^n)\). Ici \(\lambda\in\mathbb Q(\theta)\) et \(\operatorname{Tr}(\lambda)=0\).

En particulier l'hypothèse 1 suffit à produire une récurrence linéaire entière d'ordre au plus deux, sans récurrence préalable. La classification de Granville traite les suites de divisibilité qui satisfont déjà une récurrence linéaire. Nous déduisons ici la récurrence de l'approximation additive et des deux quotients. [Granville, *Classifying linear division sequences*](https://arxiv.org/abs/2206.11823)

## Une seule chaîne de doublements suffit

Pour un rationnel \(z\), notons \(\operatorname{den}(z)\) son dénominateur réduit positif. Posons
\[
 D_n=\operatorname{ppcm}\{\operatorname{den}(q_n),\operatorname{den}(t_n),
           \operatorname{den}(q_{2n}),\operatorname{den}(q_{3n})\},\qquad
 E_n=\max_{k\in\{1,2,3,4,6\}}|r_{kn}/\lambda|.
\]
Les trois conditions du théorème sont aussi équivalentes à l'existence d'un entier \(h\ge1\) tel que
\[
 \limsup_{j\to\infty}D_{h2^j}^{\,2}E_{h2^j}<1. \tag{1}
\]
Les quotients n'emploient que les arrondis d'indices \(n,2n,3n,4n,6n\). Cette condition autorise des dénominateurs qui croissent. En particulier, il suffit qu'ils restent bornés sur les indices testés d'une seule chaîne. L'hypothèse initiale \(r_n\to0\) porte toujours sur tous les indices.

### Deux identités qui deviennent exactes

Fixons \(n\), écrivons \(u=\theta^n,\ e_i=r_{in}/\lambda,\ e=e_1\) et posons \(f=e^2-e_2,\ g=e^3-e_3,\ l=e_2^2-e_4\). La division de \(u^k-e_k\) par \(u-e\) donne
\[
 q_n=u+e+\frac f{u-e},\qquad
 t_n=u^2+ue+e^2+\frac g{u-e},\qquad
 q_{2n}=u^2+e_2+\frac l{u^2-e_2}.
\]
Avec \(Q_2=q_n^2-2t_n+q_{2n}\), on obtient l'identité exacte
\[
 Q_2=f+\frac{4ef-2g}{u-e}+\frac{f^2}{(u-e)^2}+\frac l{u^2-e_2}. \tag{2}
\]
Dans les estimations suivantes \(E=E_n\). Pour \(E\) borné, \(Q_2=f+O(E/u)\), avec une constante uniforme sur chaque plage bornée de \(E\). Comme \(E\to0\), \(|Q_2|\le E(1+o(1))\). Le nombre \(D_n^2Q_2\) est entier. L'hypothèse (1) donne donc finalement \(Q_2=0\) sur la chaîne.

L'identité (2) donne alors successivement \(f=O(E/u)\) et
\[
 f=2g/u+O(E/u^2).
\]
Ainsi \(q_n=u+e+2g/u^2+O(E/u^3)\) et \(t_n=u^2+ue+e^2+g/u+O(E/u^2)\). Posons \(Q_3=q_{3n}-3q_nt_n+2q_n^3\). En utilisant \(q_{3n}=u^3+e_3+O(E/u^3)\), il vient
\[
 Q_3=2g+O(E/u). \tag{3}
\]
En effet \(3(u+e)(u^2+ue+e^2)-2(u+e)^3=u^3+e^3\). La correction à \(3q_nt_n-2q_n^3\) provenant du quotient \(q_n\) vaut \(-6g+O(E/u)\), celle provenant de \(t_n\) vaut \(3g+O(E/u)\).

Pour contrôler le dénominateur, écrivons \(q_n=A/B\) en forme réduite. L'égalité \(q_n^2=2t_n-q_{2n}\) impose \(B^2\mid D_n\). De plus \(Q_3=q_{3n}+q_n(t_n-2q_{2n})\), donc \(D_n B Q_3\) est entier. On a
\[
 D_n B E\le D_n^{3/2}E=(D_n^2E)^{3/4} E^{1/4}\longrightarrow0
\]
sur la chaîne. L'estimation (3) donne donc finalement \(Q_3=0\) à chaque rang de cette même chaîne.

### Les racines se mettent au carré

Posons \(v_n=q_n^2-t_n\). Les égalités précédentes et l'identité exacte \(q_nt_{2n}=q_{3n}t_n=a_{6n}/a_n\) donnent
\[
 q_{2n}=q_n^2-2v_n,\qquad
 q_{3n}=q_n^3-3q_nv_n,\qquad
 v_{2n}=v_n^2. \tag{4}
\]
Pour la dernière, \(q_n\ne0\) donne \(t_{2n}=(q_n^2-3v_n)t_n\) et on soustrait de \(q_{2n}^2\). Les racines du polynôme rationnel \(X^2-q_n X+v_n\) se mettent donc au carré lorsqu'on double l'indice.

Aux grands rangs, \(q_n=u+e+O(E/u)\), \(v_n=ue+O(E+E^2)\). Le discriminant est positif, la grande racine \(\alpha\) est positive et équivalente à \(u\), la petite \(\beta_0=v_n/\alpha\) est \(o(1)\). Fixons un \(n\) assez grand sur la chaîne. En itérant (4) on a, pour tout \(j\ge0\),
\[
 q_{2^j n}=\alpha^{2^j}+\beta_0^{2^j}.
\]
La limite des racines \(2^j\)-ièmes est \(\alpha\), puisque \(\alpha>|\beta_0|\). Elle vaut aussi \(\theta^n\) car \(q_m/\theta^m\to1\). Ainsi \(\theta^n\) est racine du quadratique rationnel, et \(\theta\) est algébrique.

Le théorème publié de Pisot–Vijayaraghavan s'applique maintenant à l'orbite complète. Il donne \(\theta\) de Pisot et \(\lambda\in\mathbb Q(\theta)\). Pour tout \(n\ge1\), \(\mathbb Q(\theta)=\mathbb Q(\theta^n)\), car un plongement qui fixe \(\theta^n\) doit envoyer \(\theta\) sur un conjugué de même module, et \(\theta\) est le seul. Le degré de \(\theta\) est donc au plus deux. [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

En degré un, \(\theta\) est entier et \(r_{n+1}-\theta r_n\) est un entier tendant vers zéro. Ainsi \(r_n\) est finalement nul. En degré deux, notons \(\beta\) et \(\lambda'\) les conjugués de \(\theta\) et \(\lambda\). La classification du multiplicateur donne sur toute la queue
\[
 a_n=\operatorname{Tr}(\lambda\theta^n)=\lambda\theta^n+\lambda'\beta^n.
\]
En détail, pour le polynôme minimal \(P\), on a \(\theta^N\lambda\in P'(\theta)^{-1}\mathbb Z[\theta]\) pour un \(N\), donc la trace est entière pour \(n\ge N\) par dualité. Son écart à \(\lambda\theta^n\) tend vers zéro. Sur la chaîne, le quadratique rationnel ayant \(\theta^n\) comme racine a pour autre racine \(\beta^n\), puisque le degré de \(\theta^n\) vaut deux. L'égalité \(a_{2n}=(\theta^n+\beta^n)a_n\) implique alors \((\lambda+\lambda')(\theta\beta)^n=0\). D'où \(\lambda'=-\lambda\), ainsi que la forme 3 sur **toute** la queue.

Réciproquement, la forme quadratique donne \(a_{kn}/a_n=\sum_{i=0}^{k-1}(\theta^n)^{k-1-i}(\beta^n)^i\), entier algébrique fixé par conjugaison, donc entier. En degré un, ce quotient est \(\theta^{(k-1)n}\). Ainsi 3 entraîne 2, puis 1, et 1 entraîne (1) puisque \(E_n\to0\).

Plus explicitement, dans le cas quadratique, posons \(A=\theta+\beta\), \(B=\theta\beta\) et \(U_n=(\theta^n-\beta^n)/(\theta-\beta)\). Les multiplicateurs possibles valent exactement \(c/(\theta-\beta)\), où \(c\ne0\) est rationnel et les premiers divisant son dénominateur divisent \(\gcd(A,B)\). En effet, \(a_n=cU_n\) sur la queue, avec \(U_0=0,\ U_1=1,\ U_{n+2}=AU_{n+1}-BU_n\). Si \(p\nmid B\), la récurrence est inversible modulo \(p\) et le couple \((U_n,U_{n+1})\) ne peut devenir nul. Si \(p\mid B\) et \(p\nmid A\), alors \(U_n\equiv A^{n-1}\bmod p\) pour \(n\ge1\). Enfin si \(p\mid\gcd(A,B)\), la récurrence donne \(v_p(U_n)\ge\lfloor n/2\rfloor\) pour \(n\ge1\). Toute puissance fixée de ce premier divise donc tous les \(U_n\) assez tardifs.

## Conséquence pour la série signée

Si une série \(\sum_n s_n\), \(s_n=\sin(yx^n)\), converge conditionnellement, alors \(\theta=|x|>1\) est transcendant, \(\lambda=y/\pi\ne0\), et les arrondis au plus proche vérifient \(r_n\to0\). Pour **chaque** entier \(h\ge1\),
\[
 \limsup_{j\to\infty} D_n^2\max_{k\in\{1,2,3,4,6\}}|s_{kn}|\ \ge\ |y|,
 \qquad n=h2^j. \tag{5}
\]
En effet \(|s_m|=(\pi+o(1))|r_m|\), pour les deux signes de \(x\), et la contraposée de (1) donne la borne. Pour les queues signées \(T_m=\sum_{i\ge m}s_i\), on obtient de même une limite supérieure au moins \(|y|/2\) pour \(D_n^2\max_{k,\,i\in\{0,1\}}|T_{kn+i}|\), avec les mêmes cinq valeurs de \(k\). Cela découle de \(s_m=T_m-T_{m+1}\).

Les contrôles de dénominateurs ne sont pas automatiques pour une série convergente. Prenons \(\theta=(1+\sqrt5)/2\) et son conjugué \(\beta=(1-\sqrt5)/2\). Pour \(\lambda=1/\sqrt5\), les arrondis sont finalement les nombres de Fibonacci et les deux quotients sont entiers. Pour \(\lambda=1\), les arrondis sont finalement \(L_n=\theta^n+\beta^n\), et \(L_{2n}/L_n=L_n-2(-1)^n/L_n\), de dénominateur au moins \(|L_n|/2\). Dans les deux cas, la série de sinus converge absolument. Pour une base transcendante hypothétique, (5) impose de grands dénominateurs même sur les chaînes de doublements, tout en laissant possible leur coexistence avec le critère de Cauchy.

## Contrôle Lean

Lean vérifie les identités de doublement déduites de \(Q_2=Q_3=0\) et de \(q_nt_{2n}=q_{3n}t_n\), ainsi que l'itération des deux racines quand (4) vaut sur une queue. L'itération sur une seule chaîne dans la preuve s'obtient par la même récurrence restreinte à cette chaîne. Lean vérifie aussi la décomposition exacte de \(Q_2\) et sa convergence vers zéro pour des restes normalisés tendant vers zéro. Le contrôle par les dénominateurs variables et la classification arithmétique sont sur papier. [Algèbre des paramètres](Pisot.lean#L1424) · [Itération vérifiée](Pisot.lean#L1440) · [Décomposition](Pisot.lean#L1461) · [Limite](Pisot.lean#L1486)
