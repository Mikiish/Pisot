# Grilles géométriques de Poisson

Soient \(\theta>1\), \(\chi\in\{-1,1\}\), \(y\ne0\), \(L=\log\theta\) et \(v=\log|y|\). On note \(P_\delta(v)\) le profil de Poisson de [Dualité de Mellin](Dualite-de-Mellin.md), avec les coefficients \(c(t)=\Gamma(-it)\sinh(\pi t/2)/(iL)\) et le multiplicateur \(e^{-\delta|t|}\). Pour \(y<0\), le profil correspondant à la série de sinus est \(-P_\delta(v)\). Ce signe global est sans effet sur la convergence et les énergies.

Pour \(s>0\), on choisit \(\varepsilon_N|y|=s\theta^{-N}\) et \(\delta_N=\arctan\varepsilon_N\). Pour tout \(\theta>1\), les phases exceptionnelles forment une seule classe \(\mathcal E_\theta=s_*\theta^{\mathbb Z}\). Pour \(s\notin\mathcal E_\theta\) les deux propriétés suivantes valent.

- La suite \(P_{\delta_N}(v)\) a une limite finie si et seulement si \(\sum_{n\ge0}\chi^n\sin(y\theta^n)\) converge. À un signe global près pour \(y<0\), la limite radiale ajoute la queue correspondant aux indices négatifs.
- Pour tout \(p>0\), les accroissements \(P_{\delta_N}(v)-P_{\delta_{N-1}}(v)\) appartiennent à \(\ell^p\) si et seulement si \((\sin(y\theta^n))_{n\ge0}\) appartient à \(\ell^p\). En particulier, une énergie radiale quadratique finie force \(\theta\) à être Pisot. Elle est finie pour une base de Pisot lorsque \(\|(y/\pi)\theta^n\|_{\mathbb Z}\to0\).

## Le filtre des accroissements

Soit \((a_n)_{n\ge0}\) une suite bornée, prolongée par zéro pour \(n<0\). Pour le profil de Poisson, on prend \(a_n=\chi^n\sin(y\theta^n)\). On note \(S_N=\sum_{0\le n<N}a_n\), avec \(S_N=0\) pour \(N\le0\), et on pose
\[
A_N(s)=\sum_{n\ge0}a_n e^{-s\theta^{n-N}},\qquad
b_s(k)=e^{-s\theta^k}-e^{-s\theta^{k+1}},\qquad
B_s(z)=\sum_{k\in\mathbb Z}b_s(k)z^k.
\]
Alors \(D_N(s)=A_N(s)-A_{N-1}(s)=\sum_k b_s(k)a_{N+k}\). Pour \(k\to-\infty\), \(b_s(k)\sim s(\theta-1)\theta^k\), tandis que la queue positive décroît plus vite que toute exponentielle. Ainsi \(B_s\) est holomorphe pour \(|z|>\theta^{-1}\), et \(B_s(1)=1\) par télescopage.

Pour voir la positivité totale de la suite bilatérale \(b_s\), écrivons
\[
b_s(k)=\int_{\log s+kL}^{\log s+(k+1)L}g(u)\,du,
\qquad g(u)=e^u e^{-e^u}.
\]
Le noyau \(g(u-v)=e^u e^{-v}\exp(e^u(-e^{-v}))\) est strictement totalement positif. Les facteurs de ligne et de colonne sont positifs, et les deux arguments \(e^u\) et \(-e^{-v}\) croissent strictement pour le noyau totalement positif \(e^{xy}\). Pour des indices \(i_1<\cdots<i_q\) et \(j_1<\cdots<j_q\), la multilinéarité écrit le mineur de \((b_s(i-j))\) comme l’intégrale du déterminant de \((g(u_r-j_\ell L))\), chaque \(u_r\) parcourant la cellule d’indice \(i_r\). Ces cellules sont ordonnées, donc le déterminant est positif presque partout. [Fallat et Johnson, *Totally Nonnegative Matrices*, §0.2, p. 16](https://assets.press.princeton.edu/chapters/i9492.pdf#page=16)

Le théorème bilatéral d’Edrei s’applique à cette suite totalement positive, dont les deux queues excluent le cas géométrique. Il représente \(B_s\) sous forme d’un produit méromorphe dont les zéros dans \(\mathbb C^\times\) sont réels négatifs et les pôles réels positifs. Le seul zéro possible sur le cercle unité est donc \(-1\). L’énoncé intégral est consultable dans le théorème 1 de Dyachenko. [Edrei, *Trans. Amer. Math. Soc.* 74 (1953), 367–383](https://doi.org/10.2307/1990808) · [Dyachenko, *Hurwitz matrices of doubly infinite series*, théorème 1](https://arxiv.org/pdf/1608.04440#page=2)

## Un seul zéro simple de phase par période

On pose \(\mathcal E_\theta=\{s>0:B_s(-1)=0\}\). Pour \(\alpha>0\), considérons
\[
g_\alpha(u)=e^{\alpha u-e^u},\qquad
h_\alpha(t)=\sum_{k\in\mathbb Z}(-1)^k g_\alpha(t+kL),\qquad
F_\alpha(t)=\int_0^L h_\alpha(t+u)\,du.
\]
La série est normalement convergente sur les compacts de \(|\Im t|<\pi/2\). Sur la queue positive, le module est gouverné par \(e^{-e^{\Re t+kL}\cos(\Im t)}\), et sur la queue négative par \(e^{\alpha kL}\). Les fonctions \(h_\alpha\) et \(F_\alpha\) sont donc analytiques, réelles sur \(\mathbb R\) et antipériodiques de pas \(L\). L’intégration par cellules donne \(F_1(t)=B_{e^t}(-1)\). Grâce à l’antipériodicité et à \(g_\alpha'=\alpha g_\alpha-g_{\alpha+1}\),
\[
F_\alpha'=-2h_\alpha,\qquad F_{\alpha+1}=\alpha F_\alpha-F_\alpha'.
\]

Vérifions que \(F_\alpha\) a un seul zéro simple modulo \(L\) lorsque \(\alpha\) est un entier assez grand. Si \(X_\alpha\) a la densité \(x^{\alpha-1}e^{-x}/\Gamma(\alpha)\) sur \((0,\infty)\) et si \(q(w)=(-1)^{\lfloor w/L\rfloor}\), alors
\[
\frac{F_\alpha(t)}{\Gamma(\alpha)}=\mathbb E\,q(\log X_\alpha-t).
\]
Puisque \(\mathbb E(X_\alpha/\alpha)=1\) et \(\operatorname{Var}(X_\alpha/\alpha)=1/\alpha\), on a \(\log X_\alpha-\log\alpha\to0\) en probabilité. Pour un \(\eta>0\) fixé, si \(\operatorname{dist}(t,\log\alpha+L\mathbb Z)\ge\eta\), l’écart entre l’espérance et \(q(\log\alpha-t)\) est au plus \(2\mathbb P(|\log X_\alpha-\log\alpha|\ge\eta/2)\). Le signe est donc celui de \(q(\log\alpha-t)\), uniformément sur cet ensemble pour \(\alpha\) assez grand.

Choisissons \(0<\eta<L/2\) assez petit pour que
\[
c=\min\{e^{-\eta}(e^L-1)-L,\ L-e^{\eta}(1-e^{-L})\}>0.
\]
Si \(|t-\log\alpha|\le\eta\) et \(k\ne0\), alors
\[
\log\frac{g_\alpha(t+kL)}{g_\alpha(t)}
=\alpha\bigl[kL-e^{t-\log\alpha}(e^{kL}-1)\bigr]
\le-\alpha c|k|.
\]
Pour \(k>0\), on utilise \(e^{kL}-1\ge k(e^L-1)\). Pour \(k<0\), on utilise \(1-e^{kL}\le |k|(1-e^{-L})\). Les termes d’indice non nul sont donc ensemble, en valeur absolue, strictement inférieurs à \(g_\alpha(t)\) pour \(\alpha\) assez grand. Ainsi \(h_\alpha(t)>0\) sur ce voisinage. La fonction \(F_\alpha\) y est strictement décroissante, avec dérivée strictement négative et signes opposés aux deux bords. Elle y a exactement un zéro simple. Le contrôle de signe en dehors des voisinages et l’antipériodicité donnent exactement un zéro simple modulo \(L\).

Pour redescendre en \(\alpha\), soit \(f\) réelle analytique, non nulle et antipériodique de pas \(L\). Notons ses zéros distincts modulo \(L\) par \(t_1<\cdots<t_r<t_1+L\), de multiplicités \(m_1,\ldots,m_r\). Le dérivé de \(e^{-\alpha t}f(t)\) possède au moins \(m_i-1\) zéros comptés avec multiplicité en \(t_i\). Par Rolle, il a aussi un zéro dans chacun des \(r\) intervalles ouverts entre zéros consécutifs, en incluant \((t_r,t_1+L)\). Comme ce dérivé vaut \(-e^{-\alpha t}(\alpha f-f')\), le nombre de zéros modulo \(L\), comptés avec multiplicité, ne diminue pas sous \(f\mapsto\alpha f-f'\). Aucun des \(F_j\) pour \(1\le j\le\alpha\) ne peut être identiquement nul, par la relation de récurrence. Ils ont chacun au moins un zéro par antipériodicité. En descendant de \(F_\alpha\) à \(F_1\), il s’ensuit que chacun a exactement un zéro simple modulo \(L\). Ainsi \(B_s(-1)\) a un seul zéro simple dans chaque \([s_0,s_0\theta)\) pour \(s_0>0\).

## Inversion, convergence et énergie

Pour \(s\notin\mathcal E_\theta\), l’inverse \(1/B_s\) est holomorphe dans un anneau ouvert contenant le cercle unité. Ses coefficients de Laurent \(d_s(k)\) décroissent exponentiellement dans les deux directions, par les formules de Cauchy. On a donc, pour tout \(N\in\mathbb Z\),
\[
a_N=\sum_{k\in\mathbb Z}d_s(k)D_{N+k}(s).
\]
Les échanges de sommes sont justifiés par les normes \(\ell^1\) des deux filtres et la bornitude de \(a\). Si \(A_N(s)\) converge, \(D_N(s)\to0\), et l’inversion donne \(a_N\to0\). Or
\[
A_N(s)-\sum_{0\le n<N}a_n
=\sum_{k\in\mathbb Z}a_{N+k}\bigl(e^{-s\theta^k}-\mathbf 1_{k<0}\bigr)
\longrightarrow 0.
\]
Les poids entre parenthèses sont absolument sommables, et \(a_{N+k}\to0\) à \(k\) fixé. Cela établit aussi le sens inverse à partir de la convergence ordinaire.

Les deux convolutions préservent \(\ell^p(\mathbb Z)\) pour tout \(p>0\), par l’inégalité de Young si \(p\ge1\) et par sous-additivité de \(x^p\) si \(0<p<1\). Dans le second cas les filtres sont eux-mêmes dans \(\ell^p\) grâce à leur décroissance exponentielle. Les indices \(N<0\) de \(D_N(s)\) décroissent plus vite que toute exponentielle puisque \(|A_N(s)|\le\sum_{n\ge0}e^{-s\theta^{|N|+n}}\).

Pour transférer ces conclusions au profil radial, la [comparaison de Mellin](Dualite-de-Mellin.md) donne, en écrivant \(\sigma=\operatorname{sgn}(y)\),
\[
\sigma P_{\delta_N}(v)=A_N(s)+C_y+O_{\theta,y,s}(\theta^{-N/2}),
\qquad C_y=\sum_{n<0}\chi^n\sin(y\theta^n).
\]
La queue \(n<0\) est absolument convergente et son remplacement par \(C_y\) coûte \(O_{\theta,y,s}(\theta^{-N})\), par \(|1-e^{-s\theta^{n-N}}|\le s\theta^{n-N}\). L’erreur sur les accroissements est donc dans tous les \(\ell^p\) et la constante disparaît. Pour \(p=2\), utiliser \(|\sin(\pi u)|\ge2\|u\|_{\mathbb Z}\) et le critère quadratique de Pisot avec le multiplicateur non nul \(y/\pi\). Réciproquement, si \(\theta\) est Pisot et si les restes tendent vers zéro, l’application de la récurrence minimale aux restes donne des entiers tendant vers zéro. Elle est donc satisfaite sur la queue. Le mode en \(\theta^n\) disparaît puisque les restes tendent vers zéro, et tous les autres modes décroissent exponentiellement. [Pisot, *La répartition modulo 1 et les nombres algébriques*, chap. IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

**Deux phases fixées.** Les phases \(1\) et \(\sqrt\theta\) sont distinctes modulo \(\theta^{\mathbb Z}\), donc au moins une des deux est générique pour chaque \(\theta>1\). La convergence sur les deux grilles équivaut à celle des sommes ordinaires. L’appartenance des accroissements à \(\ell^p\) sur les deux grilles équivaut à \(a\in\ell^p\), pour tout \(p>0\). Dans le cas sinus, l’énergie quadratique finie sur les deux grilles équivaut à la conjonction \(\theta\) Pisot et \(\|(y/\pi)\theta^n\|_{\mathbb Z}\to0\). La bornitude des valeurs sur une grille quelconque équivaut à celle des sommes ordinaires, car la comparaison des coupures ci-dessus donne \(A_N(s)-S_N=O_{\theta,s}(\|a\|_\infty)\), y compris à la phase exceptionnelle.

## Inversion à la phase exceptionnelle

Fixons \(s_*\in\mathcal E_\theta\). Le zéro de \(B_{s_*}(z)\) en \(z=-1\) est lui aussi simple. En effet, \((s,z)\mapsto B_s(z)\) est holomorphe pour \(\Re s>0\) et \(|z|>\theta^{-1}\), par convergence normale locale. La simplicité en \(s\) permet de résoudre \(B_s(z)=0\) au voisinage de \((s_*,-1)\) sous la forme \(s=\sigma(z)\). Cette fonction holomorphe est réelle pour \(z\) réel, par unicité. La factorisation locale de \(B_s(z)\) par \(s-\sigma(z)\) a un facteur non nul en \((s_*,-1)\). Si le zéro de \(B_{s_*}\) en \(-1\) était d’ordre \(m\ge2\), on aurait
\[
\sigma(z)=s_*+c(z+1)^m+O((z+1)^{m+1}),\qquad c\in\mathbb R\setminus\{0\}.
\]
Choisissons \(\tau\in\{-1,1\}\) tel que \(w^m=\tau\) ait une racine non réelle. Pour \(\rho>0\) assez petit, l’équation \(\sigma(-1+\rho w)=s_*+c\rho^m\tau\) a une racine voisine de cette racine non réelle, par Rouché sur un petit disque autour de celle-ci. Le symbole \(B_s\) aurait donc un zéro non réel pour le paramètre réel positif \(s=s_*+c\rho^m\tau\). Cela contredit le théorème d’Edrei.

On peut donc écrire \(B_{s_*}(z)=(1+z)C(z)\), où \(C\) et \(1/C\) sont holomorphes dans un anneau ouvert contenant le cercle unité, avec \(C(1)=1/2\). Notons \(E\) le décalage avant, \((Eu)_N=u_{N+1}\), et interprétons les symboles de Laurent comme des convolutions en \(E\). Les coefficients de \(C\) et \(1/C\) décroissent exponentiellement. D’où
\[
D_N(s_*)=\bigl(C(E)(1+E)a\bigr)_N,
\qquad
D(s_*)\in\ell^p\ \Longleftrightarrow\ (a_N+a_{N+1})_{N\ge0}\in\ell^p.
\]
Pour les limites, définissons \(U_N=(S_N+S_{N-1})/2\). Puisque \((1-E^{-1})S=E^{-1}a\), on a
\[
(1-E^{-1})\bigl(2C(E)E^2 U\bigr)=C(E)(1+E)a=(1-E^{-1})A(s_*).
\]
La convolution avec \(U\) est bien définie puisque \(U_N=O(1+|N|)\). Les deux suites \(2C(E)E^2U\) et \(A(s_*)\) tendent vers zéro lorsque \(N\to-\infty\), donc elles sont identiques. L’inversion vaut aussi pour les suites à croissance au plus linéaire et donne
\[
A_N(s_*)\ \text{converge}\quad\Longleftrightarrow\quad
\frac{S_N+S_{N-1}}2\ \text{converge}.
\]
Les deux limites sont égales, puisque \(2C(1)=1\). Pour le profil de Poisson de la série sinus, on transfère cette équivalence en ajoutant la queue \(C_y\) et le signe global comme ci-dessus. L’équivalence \(\ell^p\) porte alors sur \(\sin(y\theta^N)+\chi\sin(y\theta^{N+1})\), le facteur \(\chi^N\) étant de module un.

## Une grille exceptionnelle pour une série de sinus

Pour \(\theta=3\), \(\chi=1\) et \(y=\pi/2\), on a \(a_n=(-1)^n\). Si \(s_*\in\mathcal E_3\), l’annulation bilatérale donne
\[
D_N(s_*)=(-1)^N\sum_{k\ge-N}(-1)^k b_{s_*}(k)
=-(-1)^N\sum_{k<-N}(-1)^k b_{s_*}(k)=O_{s_*}(3^{-N}).
\]
Les valeurs amorties aux paramètres \(\varepsilon_N=(s_*/|y|)3^{-N}\) convergent donc, comme les valeurs de Poisson correspondantes. Les sommes ordinaires alternent entre \(0\) et \(1\). Les accroissements radiaux sont même dans tous les \(\ell^p\), tandis que \(|a_n|=1\) à chaque rang.

Plus précisément, pour toute phase \(s\) on a ici \(A_N(s)+A_{N-1}(s)=e^{-s3^{-N}}\) par décalage d'indice. Par convergence dominée, \((-1)^ND_N(s)\to B_s(-1)\). Les deux limites, aux rangs pairs puis impairs, valent donc \((1+B_s(-1))/2\) et \((1-B_s(-1))/2\). La phase exceptionnelle donne exactement \(1/2\) pour la série amortie unilatérale.

**Encadrement par calcul rationnel.** Le représentant \(s_*\in[1,3)\) vérifie \(1{,}3704<s_*<1{,}3705\). Aux deux extrémités, des intervalles rationnels contenant \(10^{12}B_s(-1)\) sont respectivement \([4107032,4107819]\) et \([-8505485,-8504698]\). Pour reproduire ces bornes, sommer les cellules \(k=-20,\ldots,3\) et ajouter une erreur bilatérale d'au plus \(s3^{-20}+2^{-110}\), par télescopage des poids positifs des deux queues. Pour chaque \(x=s3^k\) intervenant dans les exponentielles, encadrer \(e^{-x/128}\) entre les sommes de Taylor d'ordres \(17\) et \(16\), car \(0\le x/128<1\). Arrondir les bornes vers l'extérieur aux multiples de \(10^{-22}\), puis élever sept fois au carré en arrondissant vers l'extérieur à chaque étape. La continuité et l'unicité sur \([1,3)\) donnent l'encadrement annoncé.
