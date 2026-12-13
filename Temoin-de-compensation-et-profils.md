# Une compensation à phases libres, sans paires opposées

**Construction sur papier.** Il existe une suite réelle algébrique terme à terme \(v_n\to0\), sans terme nul ni deux termes distincts de même module, possédant simultanément les propriétés suivantes. On note \(S\) le décalage en avant, \(I_j=[2^j,2^{j+1})\cap\mathbb N\) et \(B(a)=\limsup_j\sum_{n\in I_j}|a_n|^2\).

- Pour tout polynôme réel \(P\), tout \(t\in\mathbb R\) et toute racine de l’unité \(\zeta\), la série \(\sum_{n\ge0}\zeta^n\sin(t(P(S)v)_n)\) converge dans son ordre naturel, ainsi que sa restriction à chaque progression arithmétique.
- Pour chaque polynôme complexe \(P(X)=\sum_{h=0}^d p_hX^h\), l’énergie de \(P(S)v\) sur \(I_j\) tend vers \(\sum_h|p_h|^2\). En particulier le spectre des blocs de \(v\) tend faiblement vers la mesure de Haar de masse un sur le cercle.
- Pour toute fonction \(g(z)=\sum_{n\ge0}g_nz^n\) analytique de caractéristique bornée dans le disque, la distance au profil fixé \(g_\bullet=(g_n)\) est donnée par l’égalité, dans \([0,+\infty]\),
\[
 B(P(S)v-g_\bullet)=\sum_h|p_h|^2+B(g_\bullet).
\]
Le profil nul atteint la distance minimale pour chaque filtre. Une seule suite \(v\) convient à tous les choix de \(P,t,\zeta,g\).

## Différences de phases quadratiques sur chaque bloc

Posons \(w_0=0\). Sur \(I_j\), avec \(m=2^j\), soit \(d_j\) le plus grand factoriel ne dépassant pas \(\max(1,j)\). Pour tout \(\ell\in\mathbb Z\), définissons
\[
 b_m(\ell)=m^{-1/2}\cos(\pi\ell^2/m),\qquad
 w_{m+\ell}=b_m(\ell+d_j)-b_m(\ell)\quad (0\le\ell<m).
\]
Ainsi \(d_j\to\infty\), \(d_j\le j\) pour \(j\ge1\), et tout entier positif fixé divise \(d_j\) à partir d’un certain rang. On a \(|w_n|\le 2/\sqrt m\) sur ce bloc. Par conséquent \(w\to0\) et \(\sum |w_n|^3<\infty\), puisque la contribution du bloc est au plus \(8/\sqrt m\).

La formule quadratique peut produire des termes opposés, car \(b_m\) est paire et de période \(m\) lorsque \(m\) est pair. Pour les éliminer, fixons récursivement un rationnel \(0<\epsilon_n<2^{-n-1}\) tel que \(v_n=w_n+\epsilon_n\) soit différent de zéro et de chacun des \(\pm v_i\), \(i<n\). On écarte seulement un ensemble fini à chaque rang. Tous les \(v_n\) sont algébriques, car \(\exp(\pi i\ell^2/m)\) est une racine de l’unité. La correction est dans \(\ell^1\), de même qu’après chaque filtre polynomial fixé. En particulier, sa norme \(\ell^2(I_j)\) tend vers zéro.

## Convergence avec les modulations périodiques

Fixons une racine de l’unité \(\zeta\). Dès que son ordre divise \(d_j\), les deux sommes définissant \(\sum_{\ell=A}^{B}\zeta^{m+\ell} w_{m+\ell}\), pour \(0\le A\le B<m\), se compensent sur l’intersection de l’intervalle \([A,B]\) avec son translaté de \(d_j\). Au plus \(2d_j\) termes subsistent, d’où
\[
 \left|\sum_{\ell=A}^{B}\zeta^{m+\ell}w_{m+\ell}\right|\le 2d_j\,2^{-j/2}.
\]
Ce majorant est sommable en \(j\) et vaut aussi pour chaque bloc incomplet. Le critère de Cauchy donne donc la convergence de \(\sum_n\zeta^n w_n\), puis de \(\sum_n\zeta^n v_n\). Tout décalage fixé de \(v\) donne la même conclusion par translation des indices. Pour \(P\) réel, \(P(S)v\in\ell^3\) et \(|\sin u-u|\le |u|^3/6\) donne la convergence du sinus annoncée, pour chaque \(t\). Enfin l’indicatrice d’une classe modulo \(q\) est une combinaison linéaire finie des \(n\mapsto e^{2\pi i h n/q}\). La restriction à une progression conserve donc la convergence.

## Énergie des filtres

Écrivons \(\gamma_{m,h}(\ell)=m^{-1/2}\exp(\pi i(\ell+h)^2/m)\). Pour des entiers \(h,k\), le produit des cosinus donne
\[
 \sum_{\ell=0}^{m-1}b_m(\ell+h)b_m(\ell+k)
 =\tfrac12\operatorname{Re}\!\sum_{\ell=0}^{m-1}
 \bigl(\gamma_{m,h}(\ell)\overline{\gamma_{m,k}(\ell)}
       +\gamma_{m,h}(\ell)\gamma_{m,k}(\ell)\bigr).
\]
Le premier terme de la somme vaut zéro si \(h-k\not\equiv0\bmod m\), et vaut un si \(h=k\). Le second terme est de module au plus \(\sqrt{2/m}\), uniformément en \(h,k\). En effet, à une phase constante près, il vaut \(m^{-1}\sum_{\ell<m}\exp(2\pi i(\ell^2+(h+k)\ell)/m)\). Dans le carré du module de la somme non normalisée, groupons les deux indices par leur différence \(a\bmod m\). La somme en \(\ell\) s’annule sauf si \(2a=0\bmod m\). Il reste au plus deux contributions de module \(m\).

Sur le bloc, hors des \(d\) derniers indices, \((P(S)w)_{m+\ell}\) est la combinaison des \(b_m(\ell+h+d_j)\) et \(b_m(\ell+h)\) de coefficients \(p_h\) et \(-p_h\). Prolonger la formule à ces derniers indices coûte \(O_P(\sqrt{d/m})\) en norme \(\ell^2\), puisque chaque terme réel ou prolongé est \(O_P(m^{-1/2})\). Pour \(j\) assez grand, les \(2(d+1)\) décalages sont deux à deux distincts modulo \(m\), car \(d<d_j\) et \(d_j+d<m\). Le calcul précédent donne donc la limite \(\frac12\sum_h(|p_h|^2+|-p_h|^2)=\sum_h|p_h|^2\). La perturbation sommable donne la même limite pour \(v\). En polarisant pour \(P=1+cX^h\), ou en reprenant le calcul avec deux décalages distincts de \(v\), toutes les corrélations à décalage fixé non nul tendent vers zéro. Le dernier bord a \(O_h(1)\) termes de produit \(O_h(1/m)\). Parseval et la densité des polynômes trigonométriques donnent alors la convergence faible de \(|\sum_{n\in I_j} v_n z^n|^2\,d\sigma(z)\) vers \(d\sigma\).

## Orthogonalité aux profils analytiques

Supposons \(B(g_\bullet)<\infty\). Pour le Hankel \(H_N(g)=(g_{i+j})_{0\le i,j<N}\), l’estimation de norme trace \(\|H_N(g)\|_1=o(N)\) est précisément la formule (4) de la [note sur les profils de caractéristique bornée](Distance-aux-profils-analytiques.md#avec-une-énergie-dyadique-bornée). Nous allons en déduire
\[
 \sup_{h\in\mathbb Z}\left|\sum_{\ell=0}^{m-1}
  \gamma_{m,h}(\ell)\overline{g_{m+\ell}}\right|\longrightarrow0
 \qquad(m=2^j\to\infty).
\]
La même estimation vaut pour le chirp conjugué.

Fixons une puissance de deux \(M\ge2\) et prenons \(m\ge M\), \(L=m/M\). Pour \(s=0,\ldots,M-2\), utilisons les \(L\) lignes d’indices \(i=0,\ldots,L-1\) et les \(L\) colonnes d’indices \(m+sL+j\), \(0\le j<L\), de \(H_{2m}(g)\). Le carré extrait a norme trace au plus \(\|H_{2m}(g)\|_1=o(m)\). Testons-le contre la matrice d’entrées \(\gamma_{m,h}(sL+i+j)\). Le développement du carré dans la phase montre que cette matrice est, à deux diagonales unitaires près, une sous-matrice de \((m^{-1/2}e^{2\pi\mathrm i ab/m})_{0\le a,b<m}\). Cette matrice de Fourier est unitaire, donc la matrice de test a norme d’opérateur au plus un, pour tout \(h\) et tout \(s\). La dualité entre norme trace et norme d’opérateur donne ainsi
\[
 \left|\sum_{i,j<L}
   \gamma_{m,h}(sL+i+j)\overline{g_{m+sL+i+j}}\right|=o(m)
\]
uniformément en \(h\). La conjugaison du chirp ne change pas cette borne.

Sommons ces tests et divisons par \(L\). Chaque terme d’indice \(m+\ell\) reçoit un poids compris entre zéro et un, égal à un pour \(L\le\ell<m-L\). En effet les nombres de représentations de \(r\) et \(r+L\) par \(i+j\) avec \(0\le i,j<L\) ont pour somme \(L\) pour \(0\le r<L\). Pour \(M\) fixé, le test pondéré tend vers zéro. La contribution omise aux deux marges est au plus \(\sqrt{2L/m}\,(\sum_{n\in I_j}|g_n|^2)^{1/2}\) par Cauchy–Schwarz. On prend d’abord \(m\to\infty\), puis \(M\to\infty\), ce qui démontre l’estimation uniforme.

Elle s’applique aux décalages \(h+d_j\) tout autant qu’aux décalages fixes. Pour tout \(P\), le produit scalaire sur \(I_j\) entre \(P(S)v\) et \(g_\bullet\) tend donc vers zéro, les erreurs de bord et de perturbation tendant vers zéro en norme \(\ell^2(I_j)\). En développant le carré et en prenant la limite supérieure, on obtient l’égalité de distance. Si \(B(g_\bullet)=+\infty\), l’inégalité triangulaire et la borne uniforme sur l’énergie de \(P(S)v\) donnent la même égalité avec la valeur \(+\infty\).

## Obstruction à une réalisation géométrique

Si \(v_n=\lambda\theta^n-a_n\) sur une queue avec \(\theta>1\), \(\lambda\ne0\) et \(a_n\in\mathbb Z\), alors \(\theta=(a_{n+1}+v_{n+1})/(a_n+v_n)\) est algébrique. Comme \(v_n\to0\), le théorème de Pisot pour une base algébrique et la classification des multiplicateurs entraînent que les distances décroissent géométriquement. Sur la queue \(|v_n|\) est cette distance, donc \(v\in\ell^2\). Or son énergie sur \(I_j\) tend vers un. La construction réalise ainsi les convergences signées et la distance aux profils sur des phases libres. [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

**Variante dans un corps de degré de transcendance un.** Fixons un transcendant \(\tau\in(0,1/2)\). Choisissons pour chaque \(n\) un rationnel \(c_n\) à distance au plus \(2^{-n}\) de \(w_n\), et posons \(v_n'=c_n+\tau^{n+1}\). La différence \(v'-w\) est absolument sommable. Les preuves de convergence, d'énergie et de distance aux profils s'appliquent donc à \(v'\) avec les mêmes constantes. Tous ses termes sont transcendants et appartiennent au seul corps \(\mathbb Q(\tau)\). Leurs modules sont deux à deux distincts par indépendance des monômes en \(\tau\) sur \(\mathbb Q\).

S'il existait des entiers \(a_n\) tels que les \(a_n+v'_n\) forment une progression géométrique sur une queue, écrivons \(A_n=a_n+c_n\in\mathbb Q\). L'annulation du mineur de Hankel d'ordre deux imposerait, pour chaque \(n\) de cette queue, l'identité polynomiale
\[
 (A_n+X^{n+1})(A_{n+2}+X^{n+3})-(A_{n+1}+X^{n+2})^2=0 ,
\]
car son membre de gauche s'annule en \(X=\tau\). Les deux termes de degré \(2n+4\) disparaissent. Le coefficient de \(X^{n+3}\) est \(A_n\), donc \(c_n=-a_n\) serait entier sur la queue. Puisque \(c_n\to0\), il serait finalement nul, en contradiction avec l'énergie de \(c\) qui tend vers un sur les blocs. Ce calcul isole la contrainte exacte exercée par une même progression géométrique, même pour des termes tous transcendants dans un corps commun.
