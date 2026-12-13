# Un test des dilatations sur sept arrondis

Soient \(\theta>1\), \(\lambda\in\mathbb R\setminus\{0\}\) et \(a_m\in\mathbb Z\) tels que \(r_m=\lambda\theta^m-a_m\to0\). Posons \(J=\{1,2,3,4,6\}\). À chaque rang \(n\) assez grand, formons le PPCM \(D_n\) des dénominateurs réduits positifs des quatre rationnels
\[
 q_n=\frac{a_{2n}}{a_n},\qquad t_n=\frac{a_{3n}}{a_n},\qquad
 q_{2n}=\frac{a_{4n}}{a_{2n}},\qquad q_{3n}=\frac{a_{6n}}{a_{3n}} .
\]
Tous les dénominateurs sont non nuls sur la queue. Les sept entiers \(a_{kn}\), \(k\in J\cup\{18,19\}\), déterminent le nombre rationnel
\[
 v_n=\frac{a_{19n}}{a_{18n}},\qquad L_n=\frac{a_{18n}}{v_n^{18}},\qquad
 T_n=D_n^2\max_{k\in J}\left|v_n^k-\frac{a_{kn}}{L_n}\right|.
\]

**Critère sur papier.** S'il existe un entier \(n_0\ge1\) tel que \(\limsup_{j\to\infty}T_{2^j n_0}<1\), alors \(\theta\) est entier, ou bien \(\theta\) est de Pisot quadratique et \(\lambda\in\mathbb Q(\theta)\) est de trace nulle. L'hypothèse portant sur les sept arrondis est équivalente à celle du théorème sur la même chaîne. [Dilatations et suites de Lucas](Dilatations-et-suites-de-Lucas.md)

**Précision.** Écrivons \(u=\theta^n\) et \(x_k=r_{kn}/\lambda\). Pour chacun des sept indices fixés, \(a_{kn}=\lambda(u^k-x_k)\) avec \(x_k=o(1)\). Ainsi
\[
 v_n-u=\frac{u x_{18}-x_{19}}{u^{18}-x_{18}}=o(u^{-17}),\qquad
 \frac{L_n}{\lambda}=(1-x_{18}/u^{18})(u/v_n)^{18}=1+o(u^{-18}).
\]
Pour \(k\in J\), on obtient \(v_n^k-a_{kn}/L_n=x_k+o(u^{k-18})\). Le plus grand \(k\) vaut \(6\), donc l'erreur maximale est \(o(u^{-12})\). Or \(D_n\) divise \(|a_n a_{2n}a_{3n}|=O(u^6)\). En particulier
\[
 T_n-D_n^2\max_{k\in J}|r_{kn}/\lambda|\longrightarrow0.
\]
Le calcul de \(T_n\) utilise uniquement les entiers fournis. L'application du critère suppose que ceux-ci proviennent d'une même orbite à restes tendant vers zéro.

## Comparaison au rang \(n=2\)

Soient \(\phi=(1+\sqrt5)/2\), \(\psi=(1-\sqrt5)/2\), \(F_m=(\phi^m-\psi^m)/\sqrt5\) et \(S_m=\phi^m+\psi^m\). Les \(F_m\) sont les nombres de Fibonacci et les \(S_m\) sont les traces de \(\phi^m\), appelées nombres de Lucas. La base est \(\phi\) dans les deux cas. Les multiplicateurs respectifs sont \(1/\sqrt5\) et \(1\).

| Arrondis \(a_m\) | \((a_2,a_4,a_6,a_8,a_{12},a_{36},a_{38})\) | \((q_2,t_2,q_4,q_6)\) | \(D_2\) | \(\lfloor 1000 T_2\rfloor\) |
|---|---|---|---:|---:|
| \(F_m\) | \((1,3,8,21,144,14930352,39088169)\) | \((3,8,7,18)\) | \(1\) | \(381\) |
| \(S_m\) | \((3,7,18,47,322,33385282,87403803)\) | \((7/3,6,47/7,161/9)\) | \(63\) | \(1516023\) |

Les deux valeurs de la dernière colonne se vérifient par divisions entières. En écrivant \(b=a_{36}\), \(c=a_{38}\), on prend le maximum, sur \(k\in J\), des cinq quotients entiers
\[
 \left\lfloor
 \frac{1000D_2^2\left|c^k b^{19-k}-a_{2k}c^{18}\right|}{b^{19}}
 \right\rfloor .
\]
Le maximum est atteint en \(k=1\) dans chaque ligne.

Le calcul à un rang illustre le seuil. Pour trancher la limite sur une chaîne, les identités de ces deux suites donnent davantage. Avec \(a_m=F_m\), \(q_n=S_n\) et \(t_n=S_n^2-(-1)^n\) sont entiers pour tout \(n\ge1\). Ainsi \(D_n=1\) et \(T_n=\phi^{-n}+o(1)\to0\). Avec \(a_m=S_m\), l'identité \(S_{2n}=S_n^2-2(-1)^n\) impose \(D_n\ge S_n/\gcd(S_n,2)\). Or \(\max_{k\in J}|r_{kn}/\lambda|=\phi^{-n}\) pour cette orbite aussi. Comme \(S_n\sim\phi^n\), on obtient \(T_n\to+\infty\), y compris le long de chaque chaîne de doublements. La trace du multiplicateur distingue ici les deux comportements pour une même base de Pisot.
