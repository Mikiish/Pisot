# Distance des restes aux coefficients d'une fonction analytique

Soient \(\theta>1\) transcendant, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\) avec \(a_n\in\mathbb Z\). Pour une suite complexe \(u\), posons
\[
 I_j=[2^j,2^{j+1})\cap\mathbb N,\qquad
 B(u)=\limsup_{j\to\infty}\sum_{n\in I_j}|u_n|^2 .
\]
**Proposition sur papier.** Pour toute fonction \(g(z)=\sum_{n\ge0}g_nz^n\) de la classe de Smirnov \(N^+\) du disque unité, on a simultanément
\[
 B(r-g_\bullet)\ \ge\ \frac{2000}{5387\,\theta^4},\qquad
 \theta^2\limsup_{n\to\infty}\sqrt n\,|r_n-g_n|
 \ \ge\ c_0,\qquad c_0=0{,}93702550\ldots>937/1000. \tag{1}
\]
Cela comprend tous les espaces de Hardy \(H^p,\ p>0\). Si \(B(r)<\infty\), (1) vaut pour toute fonction analytique de caractéristique bornée dans le disque. La constante \(c_0\) est la racine carrée de \(G/I_\varphi\) pour le poids \(\varphi(x)=x^{1/7}(1+7x/5)\) défini dans la preuve pondérée. Ces deux minorations portent sur la différence avec **chaque** profil fixé, sans borne préalable sur sa norme. [Poids et valeur exacte de la constante](Energie-dyadique-ponderee.md#comparaison-ponctuelle-avec-le-seuil-publié-par-hata)

### Le passage d'un quotient borné aux matrices finies

Notons \(H_m(u)=(u_{i+j})_{0\le i,j<m}\) et \(T_m(t)=(t_{i-j}\mathbf1_{i\ge j})_{0\le i,j<m}\), pour les coefficients de Taylor d'une fonction \(t\). Cette dernière matrice comprime la multiplication par \(t\) sur \(H^2\), donc \(\|T_m(t)\|\le\|t\|_\infty\). Les normes \(\|\cdot\|_F,\|\cdot\|_1\) désignent ici la norme de Frobenius et la somme des valeurs singulières. Si \(u\in H^2\), alors \(\|H_m(u)\|_F=o(\sqrt m)\). Chaque \(|u_n|^2\) a en effet un poids au plus \(1\) dans \(\|H_m(u)\|_F^2/m\), et ce poids tend vers zéro à \(n\) fixé.

Pour \(f=s/t\) avec \(s,t\in H^\infty\) et \(t(0)\ne0\), on a
\[
 T_m(t)H_m(f)T_m(t)^{\mathsf T}
 =H_m(s)T_m(t)^{\mathsf T}
 -H_m((t-t(0))/z)T_m(zs)^{\mathsf T}. \tag{2}
\]
La transposition est ordinaire, y compris pour des coefficients complexes. Le noyau formel du Hankel de \(u\) est \((zu(z)-wu(w))/(z-w)\). En y multipliant le noyau de \(f\) par \(t(z)t(w)\), l'identité se vérifie après réduction au même dénominateur, puis extraction des coefficients d'indices \(i,j<m\). Les deux symboles de Hankel à droite sont dans \(H^2\). Le membre de gauche a donc une norme de Frobenius \(o(\sqrt m)\). Cette estimation est celle qui intervient dans le lemme 1 de Cantor. La présence de pôles de \(f\) ailleurs que zéro est permise. [Cantor, *Power series with integral coefficients*, pp. 362–365](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf)

### Poids et déterminant entier

Écrivons \(e_n=r_n-g_n\), \(A(z)=\sum a_nz^n\) au voisinage de zéro et \(f=\lambda/(1-\theta z)-g\), de sorte que \(A=f-\sum e_nz^n\). La série \(A\) a un pôle en \(1/\theta\), son autre terme \(-\sum r_nz^n\) étant holomorphe dans le disque. Elle est donc non rationnelle sur \(\mathbb Q\) et, par le critère de Kronecker, \(|\det H_m(a)|\ge1\) pour une infinité de tailles \(m\). Il suffit de traiter \(B(e)<\infty\). La borne ponctuelle est automatique si \(\limsup\sqrt n\,|e_n|=\infty\).

Prenons un poids \(\varphi\) positif, borné et minoré, en escalier à un nombre fini de sauts ou lipschitzien sur \([0,1]\). Posons \(D=\operatorname{diag}(\sqrt{\varphi(i/m)})\), \(T=T_m(t)\), où \(s=tf\) et \(s,t\in H^\infty\). La borne dyadique sur \(e\) donne \(\|H_m(e)\|_F=O(\sqrt m)\) en comptant les anti-diagonales. Plus précisément, le poids du bloc \(I_j\) dans le carré de cette norme divisé par \(m\) est majoré par \(\min(1,2^{j+1}/m)\) pour \(2^j<2m\), et ces majorants ont une somme bornée.

Si \(D_{ii}=d_i\), alors
\[
 \frac1m\|DT-TD\|_F^2
 =\sum_{k\ge0}|t_k|^2\,\frac1m\sum_{0\le i<m-k}|d_{i+k}-d_i|^2
 \longrightarrow0 .
\]
Pour \(k\) fixé, dans le cas en escalier, \(O_\varphi(k)\) indices traversent une discontinuité. Dans le cas lipschitzien, le changement de poids est \(O_\varphi(k/m)\). La convergence dominée utilise \(t\in H^2\). Comme \(\|UV\|_1\le\|U\|_F\|V\|_F\), commuter les deux matrices \(D\) à travers \(T,T^{\mathsf T}\) dans \(DTH_m(e)T^{\mathsf T}D\) coûte \(o(m)\) en norme trace. Par (2), \(\|DTH_m(f)T^{\mathsf T}D\|_1=o(m)\). Aux tailles de déterminant non nul, la moyenne arithmétique des valeurs singulières de \(DTH_m(a)T^{\mathsf T}D\) domine leur moyenne géométrique. Il vient
\[
 |t(0)|^2\left(\prod_{i<m}\varphi(i/m)\right)^{1/m}
 \le \|t\|_\infty^2\,\frac{\|D H_m(e)D\|_F}{\sqrt m}+o(1). \tag{3}
\]
Les erreurs sont uniformes pour une famille finie de poids et un \(t\) fixé.

Écrivons \(b=1/\theta\), \(B_b(z)=(b-z)/(1-bz)\). La fonction \(F=B_b f\) appartient à \(N^+\), puisque \(B_b/(1-\theta z)=b/(1-bz)\). Écrivons \(F=u/v\) avec \(u,v\in H^\infty\), \(v\) extérieur, \(v(0)>0\) et \(\|v\|_\infty\le1\). Soit \(v_L\) extérieur, positif en zéro, de module au bord \(\max(|v|,1/L)\), \(L\ge1\). La formule des fonctions extérieures donne \(\|1/v_L\|_\infty\le L\), \(\|v/v_L\|_\infty\le1\) et \(v_L(0)\to v(0)\) par intégrabilité de \(\log|v|\). On peut donc prendre
\[
 t=B_b v/v_L,\qquad s=u/v_L,\qquad \|t\|_\infty\le1,\quad |t(0)|\longrightarrow\theta^{-1}.
\]
On passe d'abord à la limite sur les tailles \(m\) dans (3), puis en \(L\). [Classe de Smirnov et quotients à dénominateur extérieur, Aleman et Malman, §3.1](https://arxiv.org/pdf/1805.11842#page=10)

Pour être explicite, soit \(G(\varphi)=\exp(2\int_0^1\log\varphi)\) et prolongeons \(\varphi\) par zéro. Le découpage des anti-diagonales donne \(\|D H_m(e)D\|_F^2/m\le(B(e)+\delta)S(q_m,\varphi)+o(1)\) pour tout \(\delta>0\), où \(q_m=2^{\lfloor\log_2m\rfloor}/m\) et \(S(q,\varphi)\) est la somme des maxima de \(\varphi*\varphi\) sur \([2^j q,2^{j+1}q]\), \(j\in\mathbb Z\). Les cinq poids déjà certifiés assurent \(\min_\varphi S(q,\varphi)/G(\varphi)\le5387/2000\) pour chaque \(q\). Choisir le poids à chaque taille dans (3) donne la première inégalité de (1). Si \(L_e=\limsup\sqrt n\,|e_n|<\infty\), la majoration de Frobenius vaut aussi \(L_e^2 I_\varphi+o(1)\) en limite supérieure, où \(I_\varphi=\int_{[0,1]^2}\varphi(x)\varphi(y)/(x+y)\,dx\,dy\). La seconde inégalité suit de (3) avec les poids régularisés \((x+\varepsilon)^{1/7}(1+7x/5)\), puis \(\varepsilon\downarrow0\). [Calcul des poids et des intégrales](Energie-dyadique-ponderee.md) · [Certificat en fractions](crible_poids_dyadiques.py)

### Avec une énergie dyadique bornée

Si \(g=s/t\) est analytique de caractéristique bornée, on peut éliminer les zéros communs à l'origine et normaliser \(t(0)=1\). Si \(B(g_\bullet)<\infty\), alors
\[
 \|H_m(g)\|_1=o(m). \tag{4}
\]
En effet, pour \(C=\|t\|_\infty\ge1\), les \(k\) valeurs singulières de \(T\) inférieures à \(\varepsilon\in(0,1)\) satisfont \(1=|\det T|\le\varepsilon^k C^{m-k}\). Dans une décomposition en valeurs singulières, inversons sur les valeurs au moins égales à \(\varepsilon\) et mettons zéro ailleurs. La matrice obtenue \(L\) vérifie \(\|L\|\le1/\varepsilon\), et \(P=LT\) est une projection orthogonale de corang \(k\). Par (2), \(\|P H_m(g) P^{\mathsf T}\|_1=o_\varepsilon(m)\). La différence avec \(H_m(g)\) est de rang au plus \(2k\) et de norme de Frobenius \(O(\sqrt m)\). Sa norme trace est donc \(O(\sqrt{km})\). Comme \(k/m\le\log C/\log(C/\varepsilon)\), faire tendre \(\varepsilon\) vers zéro prouve (4).

Si \(B(r), B(e)<\infty\), on a \(B(g_\bullet)<\infty\). Dans \(D H_m(a)D\), le terme géométrique est de rang un et la première valeur singulière est \(O(\theta^{2m})\). La somme des \(m-1\) dernières est majorée par \(\|D H_m(e)D\|_1+o(m)\), par entrelacement sous une perturbation de rang un et (4). L'intégralité, puis l'inégalité entre moyennes arithmétique et géométrique sur ces \(m-1\) valeurs, donnent directement
\[
 (\textstyle\prod_{i<m}\varphi(i/m))^{1/m}
 \le(\theta^2+o(1))\bigl(\|D H_m(e)D\|_F/\sqrt m+o(1)\bigr)+o(1)
\]
aux tailles non singulières. Les mêmes poids donnent (1).

### Parité des arrondis à l'ordonnée initiale

Soient \(x=\chi\theta\), \(\chi\in\{-1,1\}\), \(s_n=\sin(\pi\lambda x^n)\), \(p_n=(-1)^{a_n}\). Supposons \(F_s(z)=\sum s_nz^n\in H^1\). Si une suite \(q_n\in\{-1,1\}\) vérifie pour un entier fixé \(h\ge1\)
\[
 \sup_j\#\{n\in I_j:q_{n+h}\ne q_n\}<\infty ,
\]
alors, pour une orbite de base transcendante,
\[
 \limsup_j\sum_{\substack{n\in I_j\\p_n\ne q_n}}r_n^2
 \ \ge\ \frac{500}{5387\,\theta^4}. \tag{5}
\]
En particulier, si \(p_n=q_n\) sur la queue, la base est de Pisot et la série converge absolument. Un exemple de prédiction admise pour \(h=1\) consiste à alterner le signe d'un bloc dyadique au suivant.

En effet, l'inversion locale du sinus par la série de l'arcsinus dans l'algèbre de convolution \(L^1(\mathbb T)\), suivie de la rotation \(z\mapsto\chi z\), donne \(\sum p_n r_n z^n\in H^1\). Pour chaque classe \(b\bmod h\), prolongeons les valeurs \(q_{b+hk}\) en une suite \(m_b(n)\) constante de \(b+hk\) à \(b+h(k+1)-1\), avec un préfixe arbitraire. Sur un bloc dyadique le nombre de sauts est borné par l'hypothèse, en autorisant le bloc adjacent pour les bords. La projection sur la classe \(b\bmod h\) est une moyenne pondérée de \(h\) rotations du cercle. Le symbole \(m_b\), prolongé par zéro aux fréquences négatives, a variation dyadique bornée. Le théorème périodique de Bakas, Rodríguez-López et Sola envoie \(H^1\) dans \(L^{1,\infty}\). En l'appliquant aux dilatées radiales puis en intégrant les fonctions de répartition, on obtient une fonction de \(H^p\) pour chaque \(0<p<1\). En sommant sur les \(h\) classes, les coefficients de cette fonction \(g\) sont \(q_n p_n r_n\). Ainsi \(r_n-g_n=2r_n\mathbf1_{\{q_n\ne p_n\}}\), et (1) donne (5). [Inversion par l'arcsinus](Niveaux-des-harmoniques.md#critère-spectral-à-une-seule-ordonnée) · [Bakas, Rodríguez-López et Sola, §3, formule (9)](https://arxiv.org/pdf/1802.01372#page=4)

Pour comparaison, si le masque \(p_n\) sur la queue est la suite des coefficients de Fourier d'une mesure complexe finie, sa génératrice appartient à \(H^p\) pour \(0<p<1\) par la représentation de Cauchy. Une correction polynomiale permet de traiter le préfixe. Comme les coefficients sont entiers, le théorème de Cantor donne une fonction rationnelle. La récurrence correspondante a un nombre fini d'états sur l'alphabet \(\{-1,1\}\), donc le masque est finalement périodique. Réciproquement, une mesure atomique sur les racines de l'unité représente le motif périodique, et une densité polynomiale corrige le préfixe. La condition sur les changements dans (5) admet ainsi des masques supplémentaires. [Transformées de Cauchy et espaces de Hardy, §3.1](https://arxiv.org/pdf/1805.11842#page=10) · [Cantor, théorème 1](https://www.ias.edu/sites/default/files/Cantor%20-%20Power%20series%20with%20integral%20coefficients.pdf#page=4)

L'hypothèse \(F_s\in H^1\) contrôle la moyenne du module sur les cercles \(|z|=\rho\), uniformément en \(\rho\). La convergence ordinaire de la série ne fournit directement qu'une limite de ses sommes partielles à l'ordonnée considérée. Le passage entre ces deux informations pour une orbite transcendante reste ouvert. Les résultats (1) à (5) sont des preuves sur papier. Le calcul rationnel des constantes est documenté séparément dans la note sur les poids.

### Une longueur de compensation et les profils de parité

**Proposition sur papier.** Soient \(x=\chi\theta\), \(\chi\in\{-1,1\}\), \(\theta>1\), \(\lambda=y/\pi\ne0\), et \(r_n=\lambda\theta^n-a_n\to0\), où \(a_n\) est un entier le plus proche de \(\lambda\theta^n\). Posons \(p_n=(-1)^{a_n}\) et \(s_n=\sin(yx^n)\). Supposons que pour un seul entier \(h\ge1\),
\[
 T_{n,h}=\sum_{j=0}^{h-1}s_{n+j},\qquad (T_{n,h})_n\in\ell^2.
\]
Si \(\theta\) est transcendante, tout motif finalement périodique \(q_n\in\{-1,1\}\) satisfait
\[
 \limsup_j\sum_{\substack{n\in I_j\\p_n\ne q_n}}r_n^2
 \ \ge\ \frac{500}{5387\,\theta^4},\qquad
 \theta^2\limsup_{n\to\infty}\sqrt n\,|r_n|\,\mathbf1_{\{p_n\ne q_n\}}
 \ \ge\ \frac{c_0}{2},
\]
avec les blocs \(I_j\) et la constante \(c_0\) de (1). Si la parité est finalement périodique, \(\theta\) est donc de Pisot et la série converge absolument. La convergence préalable de la série et une borne sur \(B(r)\) sont superflues pour ce critère.

En effet, \(s_{n+h}-s_n=T_{n+1,h}-T_{n,h}\) appartient à \(\ell^2\). Posons \(v_n=\chi^np_nr_n\). Sur la queue, la branche réelle principale de l'arcsinus donne \(\arcsin(s_n)=\pi v_n\), puisque \(s_n=\sin(\pi v_n)\) et \(v_n\to0\). Elle est uniformément lipschitzienne sur \([-1/2,1/2]\), qui contient les \(s_n\) assez tard. Ainsi \((v_{n+h}-v_n)_n\in\ell^2\). On a donc \((1-z^h)F_v\in H^2\), où \(F_v(z)=\sum v_nz^n\). Les coefficients de degré au moins \(h\) sont exactement les différences précédentes. Le polynôme \(1-z^h\) est extérieur et borné dans le disque, d'où \(F_v\in N^+\). On a même \(F_v\in H^p\) pour tout \(0<p<2/3\), car \((1-z^h)^{-1}\in H^t\) pour \(0<t<1\) par intégrabilité des singularités aux racines de l'unité, puis on applique Hölder avec \(1/p=1/2+1/t\).

Écrivons \(g_n=\chi^n q_n v_n=q_np_nr_n\). Pour un motif de période \(d\), la décomposition \(q_n=\sum_{k=0}^{d-1}c_k\omega^{kn}\), avec \(\omega=e^{2\pi i/d}\), donne \(F_g(z)=\sum_k c_k F_v(\chi\omega^k z)\in N^+\). Une correction polynomiale suffit si la périodicité commence après un préfixe. On applique (1) à \(g=F_g\), puisque \(r_n-g_n=(1-q_np_n)r_n\). Pour un motif à valeurs dans \(\{-1,1\}\), ce défaut est \(2r_n\mathbf1_{\{p_n\ne q_n\}}\). Les facteurs \(4\) et \(2\) dans les deux bornes viennent respectivement du carré et du module. Si \(p_n=q_n\) sur la queue, cela exclut une base transcendante. La classification pour une base algébrique avec \(r_n\to0\) conclut que \(\theta\) est de Pisot, avec décroissance exponentielle des restes. [Classification publiée](https://doi.org/10.4153/CMB-2006-010-9)

Les mêmes bornes valent le long de toute progression \(n=a+bk\), avec \(a\ge0\), \(b\ge1\), en remplaçant \(\theta\) par \(\theta^b\) et en formant les blocs dyadiques en \(k\). En effet, la preuve utilise seulement les différences à pas fixe dans \(\ell^2\). Par télescopage on a \((s_{n+L}-s_n)_n\in\ell^2\) pour \(L=\operatorname{ppcm}(h,b)\), ce qui donne des différences au pas \(L/b\) sur la progression. Les restes y forment une orbite de base \(\theta^b\) et de multiplicateur \(\lambda\theta^a\), avec le signe \(\chi^b\) et l'ordonnée \(yx^a\). Une parité finalement périodique sur une seule progression suffit donc à exclure la transcendance de \(\theta\), car \(\theta^b\) est transcendante lorsque \(\theta\) l'est.

Deux conditions supplémentaires sur un profil \(q\) assurent aussi \(F_g\in N^+\), donc l'application de (1) au défaut \(((1-q_np_n)r_n)_n\).

- Si \(q\) est borné et \(\sum_n|q_{n+L}-q_n|^2|r_n|^2<\infty\) pour un multiple fixé \(L\) de \(h\), alors \((v_{n+L}-v_n)_n\in\ell^2\) par télescopage. La différence \(q_{n+L}v_{n+L}-q_nv_n\) est la somme de \(q_{n+L}(v_{n+L}-v_n)\) et de \((q_{n+L}-q_n)v_n\), tous deux dans \(\ell^2\). Le même argument avec le dénominateur \(1-z^L\) s'applique à \(F_{qv}\), puis une rotation donne \(F_g\).
- Si \(q_n=\sum_k c_k\zeta_k^n\), \(|\zeta_k|=1\) et \(\sum_k |c_k|^p<\infty\) pour un \(0<p<2/3\), alors \(F_g(z)=\sum_k c_kF_v(\chi\zeta_k z)\). La série converge uniformément sur tout disque fermé de rayon inférieur à un, car \(\sum_k|c_k|<\infty\). L'inégalité \(|\sum_j u_j|^p\le\sum_j |u_j|^p\) et le lemme de Fatou donnent \(F_g\in H^p\subset N^+\).

#### Récurrences modulo 2 des parités

Sous les mêmes hypothèses, si \(\theta\) est transcendante, tout multiple pair \(L\) de \(h\) vérifie
\[
 B\bigl((r_n\mathbf1_{\{p_{n+L}\ne p_n\}})_n\bigr)\ \ge\ \frac{500}{5387\,\theta^4}.
\]
En effet, \(r_n^*=r_{n+L}-r_n\) est sur la queue le reste de l'orbite de multiplicateur non nul \(\lambda(\theta^L-1)\). L'entier \(a_{n+L}-a_n\) est finalement le plus proche puisque \(r_n^*\to0\). Comme \(\chi^L=1\),
\[
 r_n^*=(p_{n+L}p_n-1)r_n+\chi^{n+L}p_{n+L}(v_{n+L}-v_n).
\]
Le dernier terme est dans \(\ell^2\) et ne change donc pas \(B\), par l'inégalité triangulaire pour la norme \(\ell^2\) de chaque bloc dyadique. La première borne de (1) avec \(g=0\), appliquée à \(r^*\), donne le résultat.

Plus généralement, soient \(b_n=a_n\bmod 2\), \(Sb_n=b_{n+1}\), et \(Q\in\mathbb F_2[X]\) tel que \(Q(0)=1\). Notons \(e_n=(Q(S^h)b)_n\) le défaut de la récurrence. On peut prendre \(M\) pair tel que \(Q\mid X^M+1\), car \(X\) est inversible dans l'anneau fini \(\mathbb F_2[X]/(Q)\). Pour \(Q=1\), tout \(M\) pair convient. Soit \(R=(X^M+1)/Q\), et soit \(m_R\) le nombre de coefficients non nuls de \(R\). Le changement \(p_{n+hM}\ne p_n\) impose \(e_{n+hi}=1\) pour au moins un exposant \(i\) de \(R\), par l'identité \(b_{n+hM}+b_n=(R(S^h)e)_n\). On a \(\bigl||r_{n+hi}|-|r_n|\bigr|\le |v_{n+hi}-v_n|\) et cette dernière suite est dans \(\ell^2\). Par conséquent \(B((r_n\mathbf1_{\{e_{n+hi}=1\}})_n)=B((r_n\mathbf1_{\{e_n=1\}})_n)\). Dans cette égalité, le décalage d'un nombre fixé de rangs modifie seulement les extrémités de chaque bloc, dont la contribution tend vers zéro puisque \(r_n\to0\). En sommant sur les exposants de \(R\), on obtient
\[
 B\bigl((r_n\mathbf1_{\{e_n=1\}})_n\bigr)\ \ge\ \frac{500}{5387\,\theta^4 m_R}.
\]

### Un seul arc pour la série à l'ordonnée initiale

Soit \(q_n\in\{-1,1\}\) un motif périodique fixé. Si \(B(r)<\infty\) et \(B(r_n\mathbf1_{\{q_n\ne p_n\}})=0\), il suffit que la distribution \(F_s=\sum s_ne^{int}\) soit localement \(L^2\) sur **un arc ouvert non vide** pour que \(\theta\) soit de Pisot. Cette hypothèse autorise une infinité d'erreurs dans le motif. On peut notamment prendre pour \(q\) la parité exacte lorsqu'elle est finalement périodique.

Posons \(v_n=\chi^n q_n\), \(u_n=v_n r_n\). Alors \(B(s-\pi u)=0\). En effet, l'erreur cubique dans \(\sin(\pi r_n)\) a une énergie sur le bloc dominée par \(C\sup_{I_j}|r_n|^4\sum_{I_j}|r_n|^2\to0\), et les erreurs de signe ont l'énergie supposée nulle en limite.

Supposons \(\theta\) transcendant. Soit \(d\) le nombre de fréquences non nulles dans la transformée de Fourier discrète du mot périodique \(v\), en comptant la fréquence zéro si son coefficient est non nul. La génératrice de \(v_na_n\) a au moins un pôle de module \(1/\theta\), car \(\sum v_n\lambda\theta^nz^n\) a \(d\ge1\) pôles distincts et \(\sum u_nz^n\) est holomorphe dans le disque. Les Hankel entiers des \(v_na_n\) ont donc une infinité de déterminants non nuls. Pour tout polynôme complexe fixé \(P\) avec \(P(0)=1\), on obtient
\[
 B(P(S)u)\ge 1/(3\theta^{4d}). \tag{6a}
\]
En effet, appliquons aux lignes le filtre \(P(S_m)\), où \(S_m\) est le décalage en avant tronqué du carré \(m\times m\). Cette matrice a déterminant un. Le signal géométrique transformé est de rang au plus \(d\), et chacune des \(d\) premières valeurs singulières du Hankel entier transformé est \(O_P(\theta^{2m})\). Sur le reste \(u\), le défaut par rapport à \(H_m(P(S)u)\) est porté par les \(\deg P\) dernières lignes et a norme de Frobenius \(o(\sqrt m)\) puisque \(u_n\to0\). Par entrelacement de rang \(d\) et moyenne quadratique sur les \(m-d\) dernières valeurs singulières, on trouve \(\limsup_m\|H_m(P(S)u)\|_F^2/m\ge\theta^{-4d}\). Le comptage des anti-diagonales avec le poids constant donne (6a). [Comptage dyadique](Energie-dyadique-ponderee.md#choix-des-poids)

Soit \(\Pi_j\) la projection de Fourier sur \(I_j\), et soit \(\psi\) lisse, à support dans l'arc de régularité locale et égale à un près d'un sous-arc fermé \(J\) d'intérieur non vide. La fonction \(\psi F_s\) est dans \(L^2\), donc \(\|\Pi_j(\psi F_s)\|_2\to0\). Pour un monôme \(e^{ikt}\), le commutateur avec \(\Pi_j\) n'utilise qu'au plus \(2|k|\) coefficients de bord de \(F_s\). Sa norme tend vers zéro à \(k\) fixé car \(s_n\to0\), et elle est majorée par \(\sqrt{2|k|}\sup_n|s_n|\). La décroissance des coefficients de \(\psi\) permet de sommer par convergence dominée. Ainsi \(\|\psi\Pi_j F_s\|_2\to0\), et \(B(s-\pi u)=0\) donne la même disparition de masse sur \(J\) pour les polynômes des blocs de \(u\).

Avec la convention \(\sum_{n\in I_j}u_n z^{-n}\), réfléchissons l'arc \(J\). Multiplier le polynôme du bloc par \(P(z)\) et former celui de \(P(S)u\) ne diffèrent qu'aux bords, pour un coût \(o(1)\) dans \(L^2\). Ainsi \(B(P(S)u)\le B(r)\sup_{\mathbb T\setminus J}|P|^2\), en écrivant toujours \(J\) pour l'arc réfléchi. Ce majorant peut être rendu arbitrairement petit avec \(P(0)=1\). Pour le voir, prenons un polynôme trigonométrique réel de moyenne nulle strictement négatif hors de \(J\), obtenu en approchant uniformément une bosse continue non négative à support dans l'intérieur de \(J\), puis en soustrayant la moyenne. Il est la partie réelle au cercle d'un polynôme analytique \(H\) avec \(H(0)=0\). L'exponentielle \(\exp(LH)\) devient uniformément petite hors de \(J\) quand \(L\to\infty\), et ses polynômes de Taylor ont terme constant un. Ceci contredit (6a).

On dispose aussi d'un critère global lorsque \(B(r)\) peut être infini. Supposons seulement \(B((r_n^3)_n)=0\), \(B(r_n\mathbf1_{\{q_n\ne p_n\}})=0\), et \(F_s\) analytique de caractéristique bornée. Alors \(B(s-\pi u)=0\). La génératrice des entiers \(v_n a_n\) est la somme d'une fonction méromorphe de caractéristique bornée, \(\sum v_n\lambda\theta^nz^n-F_s/\pi\), et d'une série d'erreur d'énergie dyadique tendant vers zéro. Soit \(t\in H^\infty\), \(t(0)=1\), un dénominateur de ce quotient à numérateur borné. D'après (2), le double produit de Toeplitz du premier Hankel a norme de Frobenius \(o(\sqrt m)\). Le Hankel de l'erreur a déjà cette propriété par le comptage des anti-diagonales, donc son double produit l'a aussi. Le déterminant entier est inchangé par les deux facteurs \(T_m(t)\). L'inégalité entre moyennes géométrique et quadratique impose sa nullité finale, en contradiction avec les pôles de module \(1/\theta\) si \(\theta\) était transcendant. Les deux critères concluent par le théorème de Pisot pour une base algébrique. [Classification publiée](https://doi.org/10.4153/CMB-2006-010-9)

### Support singulier fini des queues de la série

**Proposition sur papier.** Soient \(x=\chi\theta\), avec \(\chi\in\{-1,1\}\), \(\theta>1\) et \(\lambda=y/\pi\ne0\). Notons \(a_n\) un entier le plus proche de \(\lambda\theta^n\), \(r_n=\lambda\theta^n-a_n\) et \(s_n=\sin(yx^n)\). Supposons que la série signée converge, que la parité \(p_n=(-1)^{a_n}\) soit finalement périodique et que \(r_n=O(n^{-\beta})\) pour un \(\beta>0\). Si la distribution périodique des queues
\[
 T_U(t)=\sum_{n\ge0}U_n e^{int},\qquad U_n=\sum_{k\ge n}s_k,
\]
a un support singulier fini, alors \(\theta\) est de Pisot et la série converge absolument. La même conclusion vaut si la distribution \(T_s=\sum_{n\ge0}s_ne^{int}\) a un support singulier fini. Le support singulier est le complément du plus grand ouvert sur lequel la distribution est une fonction \(C^\infty\).

**Preuve.** Comme \(s_n=U_n-U_{n+1}\), on a \(T_s=(1-e^{-it})T_U+U_0e^{-it}\). Son support singulier est donc contenu dans celui de \(T_U\). Considérons le cas où \(E=\operatorname{sing\,supp}T_s\) est fini. Retrancher un nombre fini de termes modifie seulement un polynôme trigonométrique. Sur la queue, \(|s_n|\le 1/2\) et
\[
 \arcsin(s_n)=\pi\chi^n p_n r_n.
\]
Fixons \(\sigma>0\) et choisissons \(k\ge0\) avec \(\beta(2k+3)>\sigma+1/2\). Le développement de \(\arcsin t\) jusqu'à \(t^{2k+1}\), évalué aux \(s_n\), laisse une erreur \(O(|s_n|^{2k+3})=O(n^{-\beta(2k+3)})\). Les coefficients de cette erreur, pondérés par \((1+n)^\sigma\), sont dans \(\ell^2\). La distribution de l'erreur est donc globalement dans \(H^\sigma\).

Pour chaque puissance \(s_n^j\) de la troncature, la distribution correspondante est la convolution circulaire \(T_s^{*j}\), normalisée de sorte que les coefficients de Fourier se multiplient. Son support singulier est contenu dans l'ensemble \(jE\) des sommes de \(j\) points de \(E\) modulo \(2\pi\). En effet, pour toute proximité fixée de \(E\), une coupure lisse décompose \(T_s\) en une distribution supportée dans ce voisinage et une fonction lisse. Dans la puissance convolutive, chaque terme contenant un facteur lisse est lisse. Le terme restant est supporté dans la somme des voisinages. En rétrécissant le voisinage, on obtient l'inclusion. Par conséquent, la distribution de \((\arcsin(s_n))_n\) est localement dans \(H^\sigma\) hors de la réunion finie des ensembles \(jE\), pour \(j=1,3,\ldots,2k+1\).

Sur la queue, multiplier les coefficients par \(\chi^np_n\) défait le signe devant \(\pi r_n\). Le masque est périodique sur cette queue, donc sa multiplication coefficient par coefficient est une somme finie de rotations du cercle, à une correction polynomiale près. La distribution des restes est ainsi localement dans \(H^\sigma\) sur un ouvert de mesure pleine. Pour une base transcendante, la mesure normalisée de cet ouvert est au plus \(1/(1+2\sigma)\), contradiction. Le critère de Pisot–Vijayaraghavan pour les bases algébriques conclut puisque \(r_n\to0\). Les restes d'une telle orbite décroissent alors géométriquement. [Obstruction locale pour les vrais restes](Spectre-des-restes.md#un-arc-de-régularité-suffit-à-imposer-une-base-de-pisot) · [Classification algébrique](https://doi.org/10.4153/CMB-2006-010-9)

**Taille imposée aux singularités.** Dans le cas transcendant, soit \(E\) le support singulier de \(T_U\), ou celui de \(T_s\). Notons \(m\) le nombre de coefficients de Fourier non nuls du masque périodique \(\chi^np_n\), fréquence constante comprise. Pour \(\ell\ge1\) impair et \(\beta(\ell+2)>1/2\), la preuve précédente donne, en mesure normalisée,
\[
 m\,\operatorname{mes}\!\left(\bigcup_{\substack{1\le j\le\ell\\ j\ {\rm impair}}} jE\right)
     \ \ge\ 1-\frac{1}{2\beta(\ell+2)} .
\]
En effet, le complément des \(m\) translatés de cette réunion est un ouvert de régularité locale \(H^\sigma\) pour les restes, pour chaque \(0<\sigma<\beta(\ell+2)-1/2\). On applique la majoration de mesure de cet ouvert et on fait croître \(\sigma\) jusqu'au seuil. En particulier \(E\) a dimension supérieure de boîte au moins \(1/\ell\) : si elle était plus petite, la somme de \(j\le\ell\) copies de \(E\) aurait une dimension supérieure de boîte \(<1\), en prenant les sommes d'un recouvrement par petits intervalles. Pour \(\beta>1/6\) on obtient déjà \(\operatorname{mes} E\ge(1-1/(6\beta))/m\).

**Conséquence pour une orbite hypothétique.** Supposons seulement une orbite transcendante de restes \(r_n=O(n^{-\beta})\) pour \(\beta>1/3\), sans hypothèse sur sa parité ou sur la série signée à \(\pi\lambda\). À l'ordonnée déplacée \(y_*=2\pi\lambda(\theta^2-1)\), les arrondis sont finalement pairs et les restes sont \(w_n=2(r_{n+2}-r_n)\). À chacune des bases \(\chi\theta\), le terme linéaire \(\pi\chi^n w_n\) télescope au pas deux et l'erreur cubique est sommable. Les deux séries convergent conditionnellement par le critère quadratique de Pisot. Le masque \(\chi^n\) a une seule fréquence. Le support singulier de la distribution des queues a donc, pour chacun des deux signes, une mesure au moins \(1-1/(6\beta)\). Au taux critique \(\beta=1/2\) il y a davantage : la distribution des restes \(w_n\) n'est localement dans \(L^2\) sur aucun arc, car son énergie dyadique est bornée et son multiplicateur est non nul. La différence entre \(\sin(\pi w_n)\) et \(\pi w_n\) est dans \(\ell^1\), donc sa série de Fourier est continue. La rotation donnée par \(\chi^n\), puis l'identité entre les distributions des termes et des queues, montrent ainsi que **la distribution des queues de chacune de ces deux séries convergentes n'est localement dans \(L^2\) sur aucun arc**. [Borne spectrale pour une vraie orbite](Spectre-des-restes.md#un-arc-de-régularité-suffit-à-imposer-une-base-de-pisot) · [Convergence aux deux bases à l'ordonnée déplacée](Filtres-de-longueur-variable.md#réduction-du-critère-cubique-dans-le-corps-de-la-base)

**Profil libre.** La suite \(s_n^*=e^{-1}(-1)^n L_n(2)\), où \(L_n\) est le polynôme de Laguerre, illustre la portée du critère. Sa génératrice est
\[
 F_*(z)=\frac{1}{1+z}\exp\!\left(-\frac{1-z}{1+z}\right).
\]
Elle se prolonge holomorphiquement à travers tout point du cercle distinct de \(-1\). Son module au bord est \(|1+e^{it}|^{-1}\), ce qui exclut l'appartenance à \(H^1\) par le lemme de Fatou. L'asymptotique de Laguerre donne, avec une constante \(C>0\),
\[
 L_n(2)= C n^{-1/4}\cos\!\left(2\sqrt{2n}-\frac{\pi}{4}\right)+O(n^{-3/4}).
\]
Pour \(N\le M\le2N\), la somme de \(e^{4i\sqrt{2n}}\) de \(N\) à \(M\) est \(O(\sqrt N)\), par comparaison à l'intégrale puis intégration par parties après le changement de variable \(u=\sqrt x\). La sommation d'Abel avec le poids \(n^{-1/2}\) borne donc la contribution oscillante dans la somme des carrés. On obtient \(\sum_{N\le n<2N}|s_n^*|^2\asymp\sqrt N\). [Génératrice de Laguerre, DLMF 18.12.13](https://dlmf.nist.gov/18.12.E13) · [Asymptotique et phase, DLMF 18.15.14–15](https://dlmf.nist.gov/18.15.E14)

La deuxième différence arrière de \(b_n=L_n(2)\) vaut \(L_n^{(-2)}(2)=O(n^{-5/4})\). Pour cette estimation, la formule explicite des coefficients donne \(L_n^{(-2)}(2)=4(n-2)!L_{n-2}^{(2)}(2)/n!\) dès \(n\ge2\), et l'on applique l'asymptotique avec paramètre \(2\). Pour tout intervalle de rangs, la somme de \((-1)^n\) fois cette deuxième différence vaut quatre fois la somme de \((-1)^n b_n\) sur cet intervalle, à des termes de bord tendant vers zéro près. La série naturelle du profil converge donc par le critère de Cauchy. Par Abel, sa somme vaut \(F_*(1)\). La génératrice de ses queues est \((zF_*(z)-F_*(1))/(z-1)\), dont la singularité apparente en \(1\) est amovible. Le profil a donc lui aussi des queues de support singulier fini. Il s'agit d'une suite libre de termes, sans réalisation par les arrondis d'une orbite géométrique dans cette construction. [Différence de Laguerre, DLMF 18.9.13](https://dlmf.nist.gov/18.9.E13) · [Coefficients, DLMF 18.5.12](https://dlmf.nist.gov/18.5.E12) · [Asymptotique, DLMF 18.15.14](https://dlmf.nist.gov/18.15.E14)

### Convergence signée à distance de tout profil de caractéristique bornée

**Contre-modèle sur papier.** Il existe une suite réelle \(r_n\to0\) telle que \(\sum_n\sin(t r_n)\) converge pour tout \(t\in\mathbb R\) et que, pour toute fonction analytique \(g(z)=\sum_{n\ge0}g_nz^n\) de la classe de Nevanlinna du disque,
\[
 B(r-g_\bullet)=2+B(g_\bullet). \tag{6}
\]
L'égalité vaut dans les réels positifs étendus. Pour \(B(g_\bullet)<\infty\), on obtient plus précisément, pour \(m=2^j\to\infty\),
\[
 \sum_{4m\le n<8m}|r_n-g_n|^2
 =2+\sum_{4m\le n<8m}|g_n|^2+o(1). \tag{7}
\]
Le choix \(g=0\) atteint la distance minimale \(2\) en énergie dyadique.

Pour \(m=2^j\), \(j\ge0\), posons
\[
 b_{2m+\ell}=m^{-1/2}\cos(\pi\ell^2/m)\quad(0\le\ell<2m),
 \qquad r_{2k}=b_k,\quad r_{2k+1}=-b_k,
\]
avec \(b_0=b_1=0\). Les intervalles \([2m,4m)\) partitionnent les indices \(k\ge2\). Les sommes de sinus sur les paires sont nulles pour tout \(t\), et le terme restant dans une somme de longueur impaire tend vers zéro.

**Énergie et matrices de Fourier.** Soit \(\Gamma_m=\sum_{\ell=0}^{m-1}\exp(2\pi i\ell^2/m)\). En développant le carré du module et en écrivant les deux indices sous la forme \(y+h,y\bmod m\), on obtient
\[
 |\Gamma_m|^2
 =\sum_{h\bmod m}e^{2\pi i h^2/m}\sum_{y\bmod m} e^{2\pi i\,2hy/m}
 \le 2m .
\]
Seuls les \(h\) tels que \(m\mid 2h\) contribuent, et ils sont au plus deux. La formule du cosinus double donne donc \(\sum_{4m\le n<8m}|r_n|^2=2+2\operatorname{Re}\Gamma_m/m\to2\). En particulier \(B(r)=2\). Pour \(t\ne0\), les carrés des sinus ont une masse par bloc tendant vers \(2t^2\). La série \(\sum_n\sin(t r_n)\) converge donc conditionnellement.

Pour \(s\ge0\), \(1\le L\le m\), \(s+2L\le2m\) et \(\varepsilon\in\{0,1\}\), considérons
\[
 R_{ij}=r_{4m+2(s+i+j)+\varepsilon},\qquad
 G_{ij}=g_{4m+2(s+i+j)+\varepsilon},\qquad 0\le i,j<L .
\]
À un signe près, \(R\) est la partie réelle de la matrice de terme \(m^{-1/2}\exp(\pi i(s+i+j)^2/m)\). En développant le carré, cette dernière est une sous-matrice de la matrice de Fourier unitaire \(m^{-1/2}(\exp(2\pi i\,ij/m))_{i,j<m}\), multipliée à gauche et à droite par des diagonales unitaires. Ainsi \(\|R\|\le1\). Pour \(s=0\) et \(L=m\), chaque classe de \(i+j\bmod m\) apparaît \(m\) fois. Il vient \(\|R\|_F^2=(m+\operatorname{Re}\Gamma_m)/2=m/2+O(\sqrt m)\).

Supposons \(B(g_\bullet)<\infty\). Chaque \(G\) se lit dans \(H_{4m+1}(g)\) aux lignes \(2m+s+2i\) et aux colonnes \(2m+s+2j+\varepsilon\). Par (4), \(\|G\|_1\le\|H_{4m+1}(g)\|_1=o(m)\). La dualité entre norme d'opérateur et norme trace donne \(|\sum_{i,j}R_{ij}\overline{G_{ij}}|=o(m)\). En particulier, pour \(s=0,L=m\), le développement du carré de Frobenius donne \(\|R-G\|_F^2/m\ge1/2-o(1)\). Les deux parités portent sur des indices disjoints et chaque indice intervient au plus \(m\) fois. Cela donne déjà une masse d'erreur d'au moins \(1-o(1)\) sur le bloc.

**Passage à la constante optimale.** Fixons une puissance de deux \(M\), et prenons \(L=m/M\) pour \(m\ge M\). Pour chaque parité, additionnons les produits scalaires précédents aux décalages \(s=tL\), \(0\le t\le2M-2\), puis divisons par \(L\). La somme pondérée de \(r_{4m+2\ell+\varepsilon}\overline{g_{4m+2\ell+\varepsilon}}\) vaut \(o_M(1)\) puisque \(M\) est fixé. Le poids de \(\ell\) est
\[
 v_\ell=\frac1L\sum_{t=0}^{2M-2}w_L(\ell-tL),
 \qquad w_L(u)=\#\{0\le i,j<L:i+j=u\}.
\]
Deux triangles successifs se complètent à hauteur \(L\). Ainsi \(0\le v_\ell\le1\) et \(v_\ell=1\) hors des deux marges de longueur \(L\) du bloc \(0\le\ell<2m\). La somme de \(|r_{4m+2\ell+\varepsilon}|^2\) sur ces marges est au plus \(2L/m=2/M\). Par Cauchy–Schwarz et la borne dyadique sur \(g\), enlever les poids coûte \(O_g(M^{-1/2})\). En faisant tendre d'abord \(m\), puis \(M\) vers l'infini, on trouve
\[
 \sum_{4m\le n<8m}r_n\overline{g_n}\longrightarrow0 .
\]
L'identité (7) et le cas fini de (6) suivent en développant le carré. Si \(B(g_\bullet)=\infty\), l'inégalité triangulaire sur les blocs et \(B(r)=2\) donnent \(B(r-g_\bullet)=\infty\). Pour \(t\ne0\), on a aussi \(\sin(t r_n)-tr_n=O_t((n+1)^{-3/2})\). Cette correction est dans \(\ell^1\). En appliquant (6) au profil \(g/t\), on obtient \(B((\sin(t r_n))_n-g_\bullet)=2t^2+B(g_\bullet)\). En particulier la génératrice des sinus est hors de la classe de Nevanlinna et de tous les espaces \(H^p\), \(p>0\).

La convergence signée peut donc coexister, sur des phases libres, avec une minoration de l'erreur sur chaque grand bloc pour tout profil d'énergie dyadique bornée dans la classe de Nevanlinna. L'arithmétique exclut ces paires à base transcendante. Si \(r_n=\lambda x^n-a_n\), avec \(|x|>1\), \(\lambda\ne0\) et \(a_n\in\mathbb Z\), les égalités \(r_{2k+1}=-r_{2k}\) imposent \(\lambda(1+x)(x^2)^k=a_{2k}+a_{2k+1}\in\mathbb Z\). Le quotient de deux de ces entiers non nuls à des rangs consécutifs donnerait \(x^2\in\mathbb Q\).
