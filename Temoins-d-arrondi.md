# Erreurs périodiques prescrites pour les suites d’arrondi

Ces déductions sur papier portent sur la règle

\[
E(a_0,a_1):\qquad a_{n+2}=\left\lfloor a_{n+1}^2/a_n+\tfrac12\right\rfloor.
\]

Pour tout mot rationnel fini de norme uniforme strictement inférieure à \(1/32\), on peut construire une base de Pisot \(2<\beta<3\), un multiplicateur \(\lambda>0\) et une suite entière positive vérifiant cette règle à partir d’un certain rang, dont les erreurs \(\lambda\beta^n-a_n\) tendent vers le mot répété. Ainsi, même un mot non constant prescrit arbitrairement près de zéro peut persister indéfiniment dans un véritable germe d’arrondi. À la fin on donne aussi des témoins constants d’amplitude jusqu’à \(1/2\) avec des bases tendant vers 2.

## Un polynôme de Pisot compatible avec chaque mot modulo un entier

Soient \(p,q\ge1\) deux entiers. Fixons \(M\in\mathbb Z\), \(M\ge3\), et posons

\[
F=X-M,\qquad G=X^p F-(X^p-1)^2,\qquad
P=X^p F\sum_{j=0}^{q-1}X^{pj}+X^p-1.
\]

Le polynôme \(P\) est unitaire de degré \(pq+1\), de terme constant \(-1\), et vérifie

\[
(X^p-1)P=X^{p(q+1)}F-G.
\]

**Localisation des racines.** Sur le cercle unité, en écrivant \(z=e^{it}\), on a \(G(z)/z^p=F(z)+T\), où \(T=2-2\cos(pt)\). Par suite

\[
|G(z)|^2-|F(z)|^2=T\big(2\cos t-2M+T\big)\le0.
\]

Si \(T>0\), alors \(\cos t<1\) et la dernière inégalité est stricte. Pour \(0<\varepsilon<1\), le théorème de Rouché montre que \(X^{p(q+1)}F-(1-\varepsilon)G\) a exactement \(p(q+1)\) zéros à l’intérieur du disque et un zéro à l’extérieur. En faisant tendre \(\varepsilon\) vers zéro, on obtient au plus un zéro strictement extérieur, compté avec multiplicité, pour \((X^p-1)P\). Tout zéro sur le cercle vérifie \(z^p=1\), et pour un tel \(z\) on a \(P(z)=qF(z)\ne0\). Enfin \(P(M-1)\le-1\) et \(P(M)=M^p-1>0\). Il existe donc une racine simple \(\beta\in(M-1,M)\), et toutes les autres racines de \(P\) sont de module strictement inférieur à un. Le polynôme est irréductible sur \(\mathbb Q\), car un facteur unitaire entier de degré positif omettant \(\beta\) aurait un terme constant entier non nul de module strictement inférieur à un. En particulier \(\beta\) est une unité de Pisot.

Dans \((\mathbb Z/q\mathbb Z)[X]/(X^p-1)\), le polynôme \(P\) vaut \(qF=0\). Toute suite \(p\)-périodique modulo \(q\) vérifie donc la récurrence \(P(S)=0\) modulo \(q\), où \(S\) désigne le décalage vers l’avant.

## Réalisation et calcul des innovations

Soient \(k_0,\ldots,k_{p-1}\in\mathbb Z\), prolongés périodiquement, et \(s_i=k_i/q\). En initialisant les \(pq+1\) premiers termes d’une suite \(v\) par les \(k_i\) répétés, puis en prolongeant par \(P(S)v=0\), on obtient une suite entière telle que \(v_n\equiv k_n\pmod q\) à tout rang. Pour \(\rho\) strictement compris entre le module maximal des autres racines de \(P\) et 1, la décomposition de la récurrence donne \(v_n=A\beta^n+O(\rho^n)\). On peut assurer \(A>0\) en ajoutant à \(v_n\) un multiple entier positif convenable de \(q\operatorname{Tr}_{\mathbb Q(\beta)/\mathbb Q}(\beta^n)\). Cette suite vérifie la même récurrence et ajoute un multiple positif de \(q\) au coefficient \(A\).

Posons \(a_n=(v_n-k_n)/q\) et \(\lambda=A/q\). On obtient

\[
a_n=\lambda\beta^n-s_n+O(\rho^n).
\]

En particulier \(a_n>0\) pour \(n\) assez grand. Si \(\max_i|s_i|<1/2\), alors \(a_n\) est l’entier le plus proche de \(\lambda\beta^n\) à partir d’un certain rang. Pour \(D_n=a_na_{n+2}-a_{n+1}^2\), le développement de cette identité donne, sur la classe \(n\equiv i\pmod p\),

\[
\frac{D_n}{a_n}=a_{n+2}-\frac{a_{n+1}^2}{a_n}
=-s_{i+2}+2\beta s_{i+1}-\beta^2s_i+O(\rho^n+\beta^{-n}).
\]

Il suffit donc que \(\max_i|s_{i+2}-2\beta s_{i+1}+\beta^2s_i|<1/2\) pour que chaque queue assez éloignée soit exactement un germe d’arrondi. Une condition explicite suffisante est \(\max_i|s_i|<1/[2(M+1)^2]\). Prendre \(M=3\) donne la constante annoncée. Si l’on choisit comme départ un rang \(H\) multiple de \(p\), le multiplicateur du germe réindexé est \(\lambda\beta^H\) et la phase du mot est préservée.

Pour \(p,q,M\) fixés, la même base \(\beta\) réalise simultanément, avec des multiplicateurs individuels, tous les mots satisfaisant la condition ci-dessus. Pour chaque mot, on peut de plus choisir \(\lambda\) dans tout intervalle ouvert de \((0,+\infty)\). En effet, ajouter à \(a_n\) la trace de \((b+c\beta)\beta^n\), pour \(b,c\in\mathbb Z\), ajoute \(b+c\beta\) au multiplicateur et laisse les limites du reste sur chaque classe intactes. Le sous-groupe \(\mathbb Z+\mathbb Z\beta\) est dense, car \(\beta\) est irrationnel.

Pour chaque entier \(j\), les distances \(\|j\lambda\beta^n\|_{\mathbb Z}\) tendent sur chaque classe à \(\|js_i\|_{\mathbb Z}\). Ainsi, pour \(x=\pm\beta\), la série à l’ordonnée \(y=j\pi\lambda\) converge exactement lorsque tous les \(js_i\) sont entiers. Dans ce cas les termes sont \(O_j(\rho^n)\) et la convergence est absolue. Sinon le terme général échoue à tendre vers zéro sur au moins une classe. Par exemple le mot \((1,-1,0)/37\) est réalisé avec \(M=3\), \(p=3\), \(q=37\), et les entiers \(j\) donnant la convergence sont exactement les multiples de 37. La construction exclut ainsi les multiplicateurs indiqués pour ces germes explicites. Elle laisse ouverte l’existence d’une orbite transcendante.

## À quel rang le mot peut-il apparaître ?

Fixons \(M,p,s\) et faisons varier \(q\) parmi les multiples du dénominateur du mot. L’équation \(P(\beta)=0\) donne

\[
0<M-\beta=\frac{\beta^p-1}{\beta^p\sum_{j=0}^{q-1}\beta^{pj}}
<\beta^{-p(q-1)}.
\]

En particulier \(\beta\to M\) quand \(q\to\infty\). Supposons que, pour une classe \(i\), \(\delta=\|s_{i+1}-Ms_i\|_{\mathbb Z}>0\), et normalisons \(1<\lambda<2\). Écrivons \(r_n=\lambda\beta^n-a_n\). À chaque rang \(n\equiv i\pmod p\) pour lequel \(|r_n-s_i|\) et \(|r_{n+1}-s_{i+1}|\) sont au plus \(\delta/[2(M+1)]\), on a

\[
\frac\delta2\le\|r_{n+1}-Mr_n\|_{\mathbb Z}
=\|\lambda\beta^n(\beta-M)\|_{\mathbb Z}
\le \lambda\beta^n(M-\beta)<2\beta^{n-p(q-1)}.
\]

Il s’ensuit que \(n>p(q-1)-\log(4/\delta)/\log(M-1)\). Ainsi, même pour un mot fixe et des multiplicateurs bornés, le début d’une queue suffisamment proche du mot tend vers l’infini pour ces bases lorsque le mot viole la congruence \(s_{i+1}\equiv Ms_i\pmod1\).

## Témoins constants de plus grande amplitude

Soit \(s\in\mathbb Q\), \(|s|<1/2\), de dénominateur \(q\). Pour chaque \(h\ge2\) tel que \(h\equiv1\pmod q\), prenons

\[
P_h(X)=X^h-\sum_{i=0}^{h-1}X^i.
\]

Sa racine réelle \(\beta_h\in(1,2)\) est unique dans cet intervalle, par stricte décroissance de \(\sum_{j=1}^h x^{-j}\). Les racines restantes sont de module inférieur à un. En effet \((X-1)P_h=X^h(X-2)+1\) et \(r^h(2-r)>1\) pour \(1<r<\beta_h\), en utilisant \(P_h(r)<0\). Rouché sur \(|z|=r\) compte alors exactement \(h\) zéros de ce produit dans le disque. Quand \(r\downarrow1\), seule la racine supplémentaire 1 peut être unitaire, puisque \(|2-z|=1\) sur \(|z|=1\) impose \(z=1\) et \(P_h(1)\ne0\). Enfin \(\beta_h\to2\) car \(\beta_h^h(2-\beta_h)=1\) et \(\beta_h\ge\beta_2>1\).

Prenons \(v_0=\cdots=v_{h-1}=1\) et \(v_{n+h}=\sum_{i=0}^{h-1}v_{n+i}\). Tous les \(v_n\) sont congrus à 1 modulo \(q\). On a \(v_n=A\beta_h^n+O(\rho^n)\) pour un \(\rho<1\), avec \(A>0\) par positivité et croissance de \(v_n\). Choisissons un entier \(L\) tel que \(L+s>0\), et posons

\[
a_n=(L+s)v_n-s\in\mathbb Z,\qquad \lambda=(L+s)A.
\]

Alors \(\lambda\beta_h^n-a_n\to s\) et \(D_n/a_n\to-s(\beta_h-1)^2\), de module strictement inférieur à \(1/2\). La queue obéit donc à l’arrondi exact pour chaque \(h\) retenu. Les conclusions précédentes sur les multiples entiers de l’ordonnée s’appliquent, avec \(q\mid j\) comme critère.
