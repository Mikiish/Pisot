# Records des quotients et innovations des germes

Soient \(\theta>1\), \(\lambda>0\) et \(a_n=\lambda\theta^n+r_n\) des entiers, avec \(r_n=O(1)\). Sur la queue positive, posons
\[
 q_n=\frac{a_{n+1}}{a_n},\qquad d_n=a_{n+1}-\theta a_n=r_{n+1}-\theta r_n,
 \qquad U_n=\sup_{j\ge n}q_j,\qquad L_n=\inf_{j\ge n}q_j.
\]
On a \(U_n,L_n\to\theta\). Les preuves ci-dessous sont sur papier.

## Écarts aux quotients futurs

Définissons les écarts pondérés d'un record supérieur ou inférieur par
\[
 H_n^+=a_n(U_n-U_{n+1}),\qquad H_n^-=a_n(L_{n+1}-L_n),\qquad
 H_n=H_n^++H_n^-=a_n\operatorname{dist}(q_n,[L_{n+1},U_{n+1}]).
\]
Les deux écarts unilatéraux ne peuvent être simultanément strictement positifs. Pour chacun des signes, on a
\[
 H_n^\pm\le d_n^\pm\le\sum_{j\ge n}\frac{a_n}{a_j}H_j^\pm, \tag{1}
\]
où \(d_n^+=\max(d_n,0)\) et \(d_n^-=\max(-d_n,0)\). Pour le signe positif, la première borne utilise \(U_{n+1}\ge\theta\). La seconde résulte de \(d_n^+\le a_n(U_n-\theta)\) et du télescopage des différences de \(U\). Le signe négatif se traite avec \(L\).

Fixons \(1<s<\theta\). Sur une queue, \(a_n/a_j\le s^{-(j-n)}\) pour \(j\ge n\). La convolution par ce noyau est bornée sur chaque \(\ell^p\), \(1\le p<\infty\). Sur un intervalle \([M,N)\), le terme de bord de (1) est au plus \(s^{-(N-n)}\sup_{j\ge N}|d_j|\). En effet, la partie de la somme qui commence en \(N\) télescope jusqu'à \(a_n(U_N-\theta)\) ou \(a_n(\theta-L_N)\). En notant \(R_N=\sup_{j\ge N}|r_j|\), on obtient
\[
 \|d^\pm\|_{\ell^p[M,N)}\le C_{\theta,p}\bigl(\|H^\pm\|_{\ell^p[M,N)}+R_N\bigr),\qquad
 \|r\|_{\ell^p[M,N)}\le C_{\theta,p}\bigl(\|H\|_{\ell^p[M,N)}+R_N\bigr). \tag{2}
\]
Pour la seconde borne, on utilise aussi l'identité
\[
 r_n=\theta^{-(N-n)}r_N-\sum_{j=n}^{N-1}\theta^{-(j-n+1)}d_j.
\]
Globalement \(H\in\ell^p\) équivaut donc à \(r\in\ell^p\), l'autre sens venant de \(H\le|d|\). En particulier \(\sum H_n^2\) diverge en base transcendante, par le critère quadratique de Pisot. Si les \(a_n\) sont les arrondis canoniques d'une orbite dont les distances tendent vers zéro, \(\sum H_n^2<\infty\) équivaut au caractère de Pisot de la base. Pour une suite d'arrondi de Boyd quelconque, le test porte sur le reste de la suite donnée. Une translation entière de cette suite peut changer le résultat. [Critères de Pisot](Recherche.md#théorèmes-publiés) · [Translations des germes](Germes-et-decalages.md#nombre-exact-de-germes-pour-une-orbite-homocline)

## Test fini et innovations de différence

Si \(a\) est un germe de Boyd, alors \(|q_{j+1}-q_j|\le 1/(2a_{j+1})\) sur la queue d'arrondi. Pour calculer un écart fini \(H_{n,h}\), remplaçons dans la définition de \(H_n\) l'intervalle de tous les quotients futurs par l'intervalle engendré par \(q_{n+1},\ldots,q_{n+h}\). Les sommes géométriques donnent
\[
 0\le H_{n,h}-H_n\le\frac{s^{-h}}{2(s-1)}. \tag{3}
\]
La même borne vaut pour les deux écarts unilatéraux. En effet, tout quotient ultérieur est à distance au plus \(s^{-h}/(2(s-1)a_n)\) du dernier quotient testé. Le test utilise seulement les entiers jusqu'au rang \(n+h+1\). Un choix \(h=h(n)\) d'ordre \(\log n\) permet de rendre les erreurs sommables. Pour certifier une borne rationnelle \(s>1\) sur les rapports futurs, il suffit, à un rang \(n\) où la récurrence d'arrondi est valable, de vérifier \(q_n>s+1/[2(s-1)a_n]\) et de sommer les accroissements jusqu'à un éventuel premier franchissement de \(s\).

Pour une suite positive \(X\), notons \(I(X)_n=X_{n+2}-X_{n+1}^2/X_n\). Soit \(C\) une somme finie de décalages strictement futurs de \(a\) à coefficients entiers non négatifs et au moins un coefficient non nul. À tout rang assez tardif, \(D=C-a\) est positive. Au rang \(n\), la convexité de \((A,B)\mapsto B^2/A\) donne les deux identités exactes
\[
\begin{aligned}
 I(a+C)_n-I(a)_n-I(C)_n
   &=\frac{a_n C_n}{a_n+C_n}\left(q_n-\frac{C_{n+1}}{C_n}\right)^2,\\
 I(C)_n-I(a)_n-I(D)_n
   &=\frac{a_n C_n}{C_n-a_n}\left(q_n-\frac{C_{n+1}}{C_n}\right)^2.
\end{aligned} \tag{4}
\]
La première identité est la variance pondérée des deux quotients. La seconde vient de la première appliquée à \(a,D\), puis de \(C=a+D\). Pour un décalage \(C=S^h a\), le défaut de différence est donc le défaut de somme multiplié par \((C_n+a_n)/(C_n-a_n)\), entre \(1\) et \((s+1)/(s-1)\). Pour des arrondis canoniques avec \(r_n\to0\), toutes ces suites entières, à coefficients fixés, satisfont sur une queue la récurrence de Boyd, car leurs innovations tendent vers zéro.

Les quotients \(C_{n+1}/C_n\) sont denses dans l'intervalle \([L_{n+1},U_{n+1}]\), en prenant les moyennes pondérées de deux quotients futurs et en faisant varier les coefficients entiers de la somme. On a ainsi le test exact
\[
 H_n^2=\inf_C \frac{a_n(C_n-a_n)}{C_n}\bigl(I(C)_n-I(a)_n-I(C-a)_n\bigr). \tag{5}
\]
Pour le test fini, il suffit de limiter les indices des décalages à \(1,\ldots,h\). Un seul quotient futur permet de calculer (4), tandis que l'intervalle des moyennes est nécessaire lorsque des quotients futurs se trouvent de part et d'autre de \(q_n\). Les défauts de (4) sans pondération sont \(O_s(a_n^{-1}\sup_{j\ge n}|d_j|^2)\), uniformément en \(C\). En effet, \(a_n|q_n-C_{n+1}/C_n|\le (1+s^{-1})\sup_{j\ge n}|d_j|\) par la moyenne pondérée des quotients, et \(C_n/a_n\ge s\). Le cumul de (5) conserve l'échelle quadratique par (2).

## Records à chaque échelle critique

Supposons \(\theta\) transcendante et \(r_n=O(n^{-1/2})\). Sur chaque bloc \([M,\lfloor BM\rfloor)\) assez tardif pour un rapport \(B>1\) fixé suffisamment grand, l'énergie des restes est minorée. La seconde borne de (2), avec \(R_N=O(N^{-1/2})\), donne alors une minoration positive de \(\sum H_n^2\) sur le même bloc. Comme \(H_n\le|d_n|=O(M^{-1/2})\), au moins \(cM\) rangs y ont \(H_n\ge c'/\sqrt M\), pour deux constantes positives. Leur quotient est séparé de tout quotient futur, du même côté, par au moins \(c'/(a_n\sqrt M)\). [Minoration d'énergie sur chaque bloc](Energie-sur-chaque-queue.md#localisation-au-taux-critique-et-série-signée)

Supposons en outre que la série à \(y=2\pi\lambda\) converge à la base positive \(\theta\). Le développement cubique du sinus donne la convergence de \(\sum r_n\), car \(r\in\ell^3\), puis celle de \(\sum d_n\). L'inverse de \(S-\theta\) dans (2) donne une minoration de l'énergie de \(d_n\) sur les blocs précédents. Son module maximal y est \(O(M^{-1/2})\), donc \(\sum|d_n|\gg\sqrt M\). Puisque \(\sum d_n=o(1)\) sur les blocs tardifs, chacune des masses \(\sum d_n^+\) et \(\sum d_n^-\) est \(\gg\sqrt M\). La première borne de (2) à \(p=1\) transfère ces minorations aux deux masses \(\sum H_n^+\) et \(\sum H_n^-\). Le majorant ponctuel donne donc \(\gg M\) records supérieurs **et** \(\gg M\) records inférieurs qui dépassent, de leur côté respectif, tous les futurs quotients d'au moins \(c/(a_n\sqrt M)\).

À la base négative \(-\theta\), la convergence à la même ordonnée donne celle de \(\sum(-1)^n d_n\). Posons alors \(U_{n,2}=\sup_{j\ge0}q_{n+2j}\) et \(L_{n,2}=\inf_{j\ge0}q_{n+2j}\). Les écarts pondérés sont \(a_n(U_{n,2}-U_{n+2,2})\) et \(a_n(L_{n+2,2}-L_{n,2})\). Les signes de \((-1)^n d_n\) correspondent aux signes de \(d_n\) aux rangs pairs et aux signes opposés aux rangs impairs. Le télescopage de (1) sur chaque parité transfère donc les deux masses à ces écarts. Les deux catégories obtenues sont les records supérieurs pairs ou inférieurs impairs, et les records inférieurs pairs ou supérieurs impairs. Chacune fournit \(\gg M\) rangs avec le même écart minimal sur sa progression. Ce passage par la série linéaire concerne l'ordonnée doublée \(2\pi\lambda\).
