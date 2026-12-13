# Hauteurs et modules de Cauchy au taux critique

Supposons \(\theta>1\) transcendante et \(\lambda\ne0\). On suppose qu'il existe des \(a_n\in\mathbb Z\) tels que
\[
 r_n=\lambda\theta^n-a_n,\qquad |r_n|\le \frac{A}{\sqrt{n+1}}\quad(n\ge0).
\]
Un majorant sur la queue suffit, quitte à augmenter \(A\). Pour \(\mu\in\mathbb R\), considérons la série à l'ordonnée \(y=2\pi\mu\) et aux abscisses \(x=\chi\theta\), où \(\chi\in\{-1,1\}\). Notons son module de Cauchy
\[
 \omega_M^\chi(\mu)=\sup_{V\ge U\ge M}
 \left|\sum_{n=U}^{V}\sin(2\pi\mu(\chi\theta)^n)\right|.
\]

**Déduction sur papier.** Fixons \(0<\delta<1/2\), \(0<\kappa<\log 2\) et \(0<q<1/2\). Il existe \(K\) tel que pour chaque entier \(d\) assez grand, avec \(N=\lceil Kd\rceil\), on obtienne au moins \(e^{\kappa d}\) multiplicateurs non nuls distincts de module \(O_{\theta,\lambda}(\theta^{(K+2)d})\). Ils ont des restes de module \(\le\delta\) à tous les rangs et un majorant commun tendant vers zéro,
\[
 \|\mu\theta^n\|_{\mathbb Z}\ \le\ 2\ell_{d,n},\qquad
 \ell_{d,n}=BA\sqrt{\frac{d\,\log(2+(N+n)/d)}{N+n}},
 \tag{1}
\]
où \(B\) est absolu. Pour ces mêmes multiplicateurs, la série converge conditionnellement aux deux abscisses, dans l'ordre naturel, et
\[
 \max_{\chi=\pm1}\omega_M^\chi(\mu)
 \ \ll\ \ell_{d,M}+A^3(d^3/M)^q
 \qquad(M\ge d^3).
 \tag{2}
\]
À précision de Cauchy fixée, un rang \(O(d^3)\) suffit pour toute la famille. On peut en outre obtenir \(\gg T^\alpha\) tels multiplicateurs positifs dans chaque anneau \([T,2T]\) assez grand, avec \(\alpha>0\), \(d\asymp\log T\) et des bornes de même forme. La prémisse d'existence de l'orbite critique reste ouverte. [Énergie des orbites critiques](Energie-sur-chaque-queue.md) · [Critère quadratique de Pisot](Recherche.md#théorèmes-publiés)

## Quantification à pas variable

Prenons les \(d\) exposants \(e_j=4\lfloor j/2\rfloor+(j\bmod 2)\), pour \(0\le j<d\). Ils sont distincts et appartiennent aux classes \(0,1\bmod 4\). Pour un mot binaire \(b\in\{0,1\}^d\), posons
\[
 X_n(b)=\sum_{j<d}(b_j-1/2)\,r_{N+n+e_j},\qquad
 Y_n(b)=\operatorname{arrondi}(X_n(b)/\ell_{d,n}).
\]
On choisit \(b\) uniformément et on fixe une convention aux demi-entiers. Les coordonnées de \(b\) sont indépendantes. Par la borne de Hoeffding,
\[
 \mathbb P(|X_n|\ge u)\le 2\exp\!\left(-\frac{2u^2(N+n)}{A^2d}\right)
 \qquad(u>0).
 \tag{3}
\]
En effet, le produit des cosinus hyperboliques dans la fonction génératrice des moments est majoré par \(\exp(v^2\sum_{j<d}r_{N+n+e_j}^2/8)\) au paramètre \(v\). On utilise ensuite \(\sum_{j<d}r_{N+n+e_j}^2\le A^2d/(N+n)\).

Posons \(\beta_n=(B^2/2)\log(2+(N+n)/d)\). Comme \((k-1/2)^2\ge k/4\) pour tout \(k\ge1\), on a
\[
 \mathbb P(|Y_n|\ge k)\ \le\ 2e^{-\beta_n k}.
\]
Comparons la loi de \(Y_n\) à la loi de masse \(Z(\beta_n)^{-1}e^{-\beta_n|k|}\) sur les entiers, où \(Z(\beta)=\sum_{k\in\mathbb Z}e^{-\beta |k|}\). La positivité de l'entropie relative et la somme de la dernière borne donnent, en logarithmes naturels,
\[
 H(Y_n)\le\log Z(\beta_n)+\beta_n\,\mathbb E|Y_n|
 \ \ll\ (1+\beta_n)e^{-\beta_n}\qquad(\beta_n\ge1).
\]
Le membre de droite, en fonction de \((N+n)/d\), est décroissant et intégrable sur \([1,\infty)\) si \(B\) est, par exemple, égal à \(4\). Une comparaison avec l'intégrale sur \([K-1,\infty)\) permet d'imposer \(\sum_{n\ge0}H(Y_n)\le\eta d\), avec \(\eta>0\) arbitrairement petit, en prenant \(K\) assez grand. On choisit aussi \(K\) de sorte que \(4\ell_{d,0}\le\delta\). La suite \(n\mapsto\ell_{d,n}\) est décroissante. Pour le code entier \(Y=(Y_n)_{n\ge0}\), la sous-additivité donne \(H(Y)\le\eta d\). Il suffit en effet d'un préfixe fini pour distinguer toutes les valeurs du code puisque l'ensemble des mots binaires est fini.

## Contrôle des cubes dans une même classe

Pour \(n\ge d^3\), donnons au cube le poids \((n/d^3)^q\). Par intégration de (3),
\[
 \mathbb E|X_n|^3\ll A^3\left(\frac{d}{N+n}\right)^{3/2},\qquad
 \mathbb E\sum_{n\ge d^3}(n/d^3)^q |X_n|^3\le C_q A^3.
 \tag{4}
\]
La seconde inégalité vient de \(\sum_{n\ge d^3}n^{q-3/2}\ll_q(d^3)^{q-1/2}\). Le facteur \(d^{3/2}\) du premier majorant est ainsi compensé par le rang de départ \(d^3\).

Soit \(G\) l'ensemble des mots pour lesquels la somme pondérée de (4) est au plus \(2C_qA^3\). Par Markov, \(\mathbb P(G)\ge1/2\). La loi conditionnelle sur \(G\) est uniforme sur ses mots. Le renseignement sur l'appartenance à \(G\) peut seulement diminuer l'entropie moyenne du code, donc \(\mathbb P(G)H(Y\mid b\in G)\le H(Y)\), et en particulier \(H(Y\mid b\in G)\le 2\eta d\). La probabilité du code le plus fréquent sous cette loi est au moins \(e^{-2\eta d}\), par \(H\ge-\log p_{\max}\). Une même classe contient ainsi au moins \(2^{d-1}e^{-2\eta d}\) mots de \(G\).

Fixons un représentant \(b^*\) de la classe. Pour chacun de ses autres mots \(b\), définissons
\[
 Q(X)=\sum_{j<d}(b_j-b_j^*)X^{e_j},\qquad P(X)=(1-X^2)Q(X),\qquad
 \mu=\lambda\theta^N P(\theta).
\]
Les supports de \(Q\) et \(X^2Q\) sont disjoints. Les coefficients de \(P\) appartiennent donc encore à \(\{-1,0,1\}\), et \(\deg P\le2d\). Par transcendance, les multiplicateurs obtenus sont non nuls et distincts. La somme géométrique des puissances de \(\theta\) majore leur hauteur par \(C_H\theta^{(K+2)d}\), pour une constante \(C_H\) dépendant de \(\theta,\lambda\). En choisissant \(2\eta<\log 2-\kappa\), le nombre de mots autres que \(b^*\) est au moins \(e^{\kappa d}\) pour \(d\) assez grand.

Notons \(S\) le décalage sur les suites et \(g_n=Q(S)r_{N+n}=X_n(b)-X_n(b^*)\). L'égalité des codes donne \(|g_n|\le \ell_{d,n}\). En utilisant \(|u-v|^3\le4(|u|^3+|v|^3)\) et l'appartenance des deux mots à \(G\), on obtient aussi
\[
 \sum_{n\ge M}|g_n|^3\ll_q A^3(d^3/M)^q\qquad(M\ge d^3).
 \tag{5}
\]

## Télescopage aux deux abscisses

L'identité de bord et la majoration de l'erreur cubique sur un intervalle fini sont compilées dans Lean. Le comptage par entropie et le passage à la famille d'ordonnées sont démontrés sur papier. [Télescopage signé](Pisot.lean#L2818) · [Majoration sur un intervalle](Pisot.lean#L2840)

Posons \(h_n=P(S)r_{N+n}=g_n-g_{n+2}\). L'entier \(P(S)a_{N+n}\) vérifie \(\mu\theta^n=P(S)a_{N+n}+h_n\). On a \(|h_n|\le 2\ell_{d,n}\le\delta\), d'où (1), et (5) donne le même majorant pour la queue des cubes de \(|h_n|\), à un facteur constant près. Pour \(\chi=\pm1\), la périodicité et l'imparité du sinus donnent
\[
 \sin(2\pi\mu(\chi\theta)^n)=\chi^n\sin(2\pi h_n).
\]
La somme de la partie linéaire se réduit aux bords puisque \(\chi^2=1\),
\[
 \sum_{n=U}^{V}\chi^n h_n
 =\chi^U g_U+\chi^{U+1}g_{U+1}
   -\chi^{V+1}g_{V+1}-\chi^{V+2}g_{V+2}.
\]
Son module est au plus \(4\ell_{d,M}\) pour \(V\ge U\ge M\). La borne \(|\sin(2\pi h)-2\pi h|\le (2\pi)^3|h|^3/6\) et (5) démontrent (2). Ce contrôle de tous les sous-intervalles assure la convergence dans l'ordre naturel. Pour \(M\ge \tau d^3\), le second terme de (2) est au plus \(A^3\tau^{-q}\) et le premier est majoré par \(BA\sqrt{\log(2+\tau)/\tau}\). Les deux tendent vers zéro avec \(\tau\), indépendamment de \(d\).

Pour chaque \(\mu\ne0\) ainsi obtenu, \(\sum_n\|\mu\theta^n\|_{\mathbb Z}^2=\infty\) par le critère publié de Pisot et la transcendance de \(\theta\). Comme \(|h_n|\le\delta<1/2\) et \(h_n\to0\), on a \(\sin^2(2\pi h_n)\asymp |h_n|^2\) sur la queue. Les carrés des sinus divergent donc aux deux abscisses, ce qui exclut la convergence absolue. La convention \(y=2\pi\mu\) fait disparaître exactement l'entier. À \(y=\pi\mu\), la parité de cet entier intervient dans le terme signé. [Critère publié et rôle du signe de la base](Recherche.md#théorèmes-publiés)

## Comptage dans chaque anneau

Fixons \(T\) assez grand et prenons \(d\) maximal tel que \(C_H\theta^{(K+2)d}\le T/4\). Les multiplicateurs construits appartiennent à \([-T/4,T/4]\). Pour \(m\ge0\), notons \(t_m=|\lambda|(\theta^2-1)\theta^m\), et prenons \(m\) tel que \(t_m\le T/4<t_{m+1}\). L'entier \(k=\lceil5T/(4t_m)\rceil\) est au plus \(5\theta+1\) et \(kt_m\in[5T/4,3T/2]\). Tous les translatés \(\mu+kt_m\) appartiennent donc à \([T,2T]\). Ils sont distincts et leur nombre est \(\gg T^{\kappa/((K+2)\log\theta)}\), puisque \(d=\log T/((K+2)\log\theta)+O(1)\).

La translation conserve les propriétés de série parce qu'elle se fait par un autre cobord au pas deux. Écrivons \(\epsilon=-\operatorname{sgn}(\lambda)\), de sorte que \(kt_m=k\epsilon\lambda(1-\theta^2)\theta^m\). La primitive des restes du nouveau multiplicateur est \(g_n+k\epsilon r_{m+n}\). On a \(m\sim\log T/\log\theta\) et \(N=Kd+O(1)\), donc \(m\ge N\) pour \(T\) assez grand. Uniformément en \(n\), le terme ajouté est de module \(O_\theta(A/\sqrt{N+n})\), donc de module \(O_\theta(d^{-1/2}\ell_{d,n})\). La réserve \(4\ell_{d,0}\le\delta\) permet de garder tous les nouveaux restes sous \(\delta\) et le même profil à un facteur constant près. La somme des cubes ajoutés sur \([M,\infty)\) est \(O_\theta(A^3/\sqrt{M+1})\), absorbée par (5) pour \(M\ge d^3\). Le télescopage et le contrôle de Cauchy s'appliquent alors aux deux abscisses pour les multiplicateurs du translaté. En termes d'ordonnées, l'anneau est \([2\pi T,4\pi T]\).

## Petites sommes sur tous les intervalles dès le rang zéro

Supposons seulement \(r_n\to0\) et \(v_n=r_n-r_{n+2}\in\ell^3\), toujours avec \(\theta>1\) transcendante. Pour tout \(\epsilon>0\), notons \(L_\epsilon(T)\) le nombre de \(\mu\in[T,2T]\) pour lesquels les deux séries en \(x=\pm\theta\), \(y=2\pi\mu\), convergent conditionnellement et vérifient \(\max_{\chi=\pm1}\omega_0^\chi(\mu)\le\epsilon\). Pour \(\epsilon\) grand ce cardinal peut, a priori, être infini. Pour tout entier \(a\ge0\), on a
\[
 \frac{L_\epsilon(T)}{(\log T)^a}\ \longrightarrow\ +\infty .
\]
Sous \(|r_n|\le A(n+1)^{-\alpha}\) avec \(1/3<\alpha\le1/2\), il existe \(c_\epsilon>0\) tel que pour tout \(T\) assez grand,
\[
 L_\epsilon(T)\ \ge\
 \exp\!\left(c_\epsilon(\log T)^{\,2\alpha-2/3}\log\log T\right).
 \tag{6}
\]
Ces ordonnées permettent de rendre petite la somme sur *chaque* intervalle fini, y compris les intervalles commençant à zéro, tout en ayant divergence de la somme des carrés.

**Preuve.** Prenons \(N=d\), puis sur chaque support \(J\subseteq\{1,\ldots,d\}\) de cardinal \(k\) posons \(Q(X)=\sum_{j\in J}\sigma_jX^j\), avec des signes indépendants uniformes. Posons \(R_N=\sup_{j\ge N}|r_j|\), \(C_N=\sum_{j\ge N}|v_j|^3\). Pour \(g_n=Q(S)r_{N+n}\), \(h_n=g_n-g_{n+2}=Q(S)v_{N+n}\), on a
\[
 \sup_n |g_n|\le kR_N,\qquad
 \mathbb E\sum_{n\ge0}|h_n|^3\le 3^{3/4} k^{3/2} C_N .
\]
En effet, le quatrième moment d'une somme de signes indépendants de coefficients \(b_j\) est au plus \(3(\sum b_j^2)^2\). Le troisième moment absolu est donc au plus \(3^{3/4}(\sum b_j^2)^{3/2}\le 3^{3/4}\sqrt{k}\sum |b_j|^3\). La somme en \(n\) donne la borne annoncée. Il existe sur chaque support un choix dont la somme des cubes vérifie cette même borne.

Le multiplicateur \(\mu=\lambda\theta^d(1-\theta^2)Q(\theta)\) est distinct pour chaque support, par transcendance. On a \(|\mu|\le C\theta^{2d}\) avec \(C\) indépendant de \(k,d\). Prenons \(d\) maximal tel que \(C\theta^{2d}\le T/4\). Comme dans la construction précédente, translatons la famille dans \([T,2T]\) en ajoutant \(b|\lambda|(\theta^2-1)\theta^m\), où \(m\ge d\) et \(1\le b\le5\theta+1\). La primitive reçoit un terme \(\pm b r_{m+n}\). La nouvelle primitive \(g'\) vérifie \(\|g'\|_\infty\le(k+b)R_d\) et tend vers zéro. Sa différence \(h'=(1-S^2)g'\) satisfait \(\sum_n|h'_n|^3\ll (k^{3/2}+b^3) C_d\) par l'inégalité cubique. Le télescopage et le reste de Taylor donnent la convergence, et sur tous les intervalles
\[
 \max_{\chi=\pm1}\omega_0^\chi
 \ \ll_\theta\ (k+1)R_d+(k^{3/2}+1)C_d .
 \tag{7}
\]
La périodicité du sinus identifie les termes aux sinus des vraies phases. La transcendance et le critère quadratique de Pisot donnent la divergence des carrés comme ci-dessus, car \(h'_n\to0\).

À \(k\) fixé, le membre de droite de (7) tend vers zéro. On obtient donc \(\binom dk\) multiplicateurs acceptables pour toute grande hauteur, ce qui donne le premier énoncé. Sous l'hypothèse de vitesse, \(C_d\ll d^{1-3\alpha}\). Prenons \(k=\lfloor c'_\epsilon d^{2\alpha-2/3}\rfloor\). Alors \(kR_d=O(d^{\alpha-2/3})=o(1)\) et le terme en \(k^{3/2}C_d\) est assez petit pour (7) en choisissant \(c'_\epsilon\) assez petit. Enfin \(\log\binom dk\ge k\log(d/k)\gg_\epsilon d^{2\alpha-2/3}\log d\), d'où (6). On peut de même imposer \(\epsilon_T=(\log T)^{-\eta}\) pour \(0<\eta<3\alpha-1\), en prenant \(k\asymp d^{2\alpha-2/3-2\eta/3}\) avec une constante assez petite. En effet, \(kR_d=o(d^{-\eta})\) puisque \(\alpha+\eta/3<2/3\), et \(k^{3/2}C_d=O(d^{-\eta})\).

## Échelle optimale au taux critique

Posons \(\mathcal E_\theta(T)=\inf_{\mu\in[T,2T]}\max_{\chi=\pm1}\omega_0^\chi(\mu)\), en autorisant la valeur \(+\infty\). Pour toute base transcendante \(\theta>1\), on a inconditionnellement
\[
 \liminf_{T\to\infty}\sqrt{\log T}\,\mathcal E_\theta(T)
 \ \ge\ \frac{\pi}{\sqrt{2e}\,(1+\theta)^2}.
 \tag{8}
\]
En effet, les intervalles réduits à un rang donnent \(\omega_0^\chi(\mu)\ge\sin(\pi\rho)\) avec \(\rho=\sup_{n\ge0}\|2\mu\theta^n\|_{\mathbb Z}\in[0,1/2]\). Pour \(T>1\), la contraposée du corollaire 5.1 de Decomps-Guilloux et Grandet-Hugot appliquée à \(2\mu\le4T\) donne \(\rho\ge1/[\sqrt{2e}(1+\theta)^2(2+\sqrt{\log(4T)})]\). On utilise la croissance du sinus sur \([0,\pi/2]\) et son équivalent en zéro. [Corollaire publié, p. 166](https://doi.org/10.4064/aa-50-2-155-170) · [Détail du passage aux multiplicateurs persistants](Espacement-des-multiplicateurs-persistants.md)

Si une orbite de cette base vérifie \(|r_n|\le A/\sqrt{n+1}\), alors pour **chaque** entier \(k\ge1\) fixé, il existe dans \([T,2T]\) au moins \(c_k(\log T)^k\) multiplicateurs de séries conditionnellement convergentes aux deux signes tels que
\[
 \max_{\chi=\pm1}\omega_0^\chi(\mu)
 \ \le\ C_{k,\theta,\lambda,A}/\sqrt{\log T}.
\]
C'est (7), car \(R_d,C_d=O(d^{-1/2})\). Sous cette hypothèse la meilleure valeur possible de \(\mathcal E_\theta(T)\) est donc d'ordre \(1/\sqrt{\log T}\). Les constantes des familles peuvent croître avec \(k\). L'inégalité (8) est une déduction du théorème publié. La construction des familles et la borne supérieure sont sur papier.

La même famille à \(k\) fixé atteint l'échelle optimale sur **toutes les queues à la fois**. Il existe des constantes \(c_\theta,C_{k,\theta,\lambda,A}>0\) telles que chaque \(\mu\) de cette famille et chaque signe vérifient, simultanément pour tout \(M\ge0\),
\[
 \frac{c_\theta}{\sqrt{\log T+M}}
 \ \le\ \omega_M^\chi(\mu)\ \le\
 \frac{C_{k,\theta,\lambda,A}}{\sqrt{\log T+M}}. \tag{9}
\]
Le minorant vaut pour tout \(\mu\in[T,2T]\) en base transcendante, sans hypothèse d'orbite. Il suffit de décaler les singletons dans la preuve de (8), en y remplaçant \(2\mu\) par \(2\mu\theta^M\), dont le logarithme est au plus \(\log(4T)+M\log\theta\). Pour la borne supérieure, la primitive de la construction contient \(k\) décalages de \(r\) de rang au moins \(d\) et le terme de translation à coefficient borné. À \(k\) fixé elle vérifie \(|g'_n|\ll_k(d+n)^{-1/2}\), donc \(|h'_n|\ll_k(d+n)^{-1/2}\). Les quatre bords sont \(O_k((d+M)^{-1/2})\), et la somme des cubes à partir de \(M\) est du même ordre puisque \(\sum_{n\ge M}(d+n)^{-3/2}\ll(d+M)^{-1/2}\). Enfin \(d\asymp\log T\). La majoration concerne des sommes sur tous les sous-intervalles de la queue. La minoration affirme qu'il en existe de suffisamment grandes.
