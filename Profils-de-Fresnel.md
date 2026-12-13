# Coupures de Fourier et profil de Fresnel

Soient \(\theta>1\), \(L=\log\theta\), \(\chi=(-1)^\tau\), \(\tau\in\{0,1\}\), et \(v\in\mathbb R\). Posons
\[
 p_n=e^v\theta^n,\qquad A_m(v)=\sum_{n=-\infty}^{m}\chi^n\sin p_n,\qquad
 t_k=(2k+\tau)\pi/L\quad(k\in\mathbb Z).
\]
La somme à gauche de \(m\) est bien définie, puisque les \(p_n\) sont sommables quand \(n\to-\infty\). La distribution \(W(v)=\sum_{n\in\mathbb Z}\chi^n\sin(e^v\theta^n)\) vérifie \(W(v+L)=\chi W(v)\). Ses coefficients de Fourier et sa troncature symétrique sont
\[
 c(t)=\frac{\Gamma(-it)\sinh(\pi t/2)}{iL},\qquad
 D_R(v)=\sum_{|t_k|\le R}c(t_k)e^{it_kv},
\]
avec \(c(0)=\pi/(2L)\) lorsque \(\tau=0\). La formule des coefficients résulte de la transformation de Mellin du sinus. [Dualité de Mellin](Dualite-de-Mellin.md)

**Résultats sur papier.** Lorsque \(m\to\infty\), la coupure à la moyenne géométrique de deux fréquences successives vérifie
\[
 D_{\sqrt{p_m p_{m+1}}}(v)=A_m(v)+O_{\theta,v}(p_m^{-1/2}). \tag{1}
\]
Au voisinage de \(p=p_m\), pour \(z\) dans tout compact réel fixé,
\[
 D_{p+z\sqrt p}(v)= A_{m-1}(v)+
 \frac{\chi^m}{\sqrt{2\pi}}\operatorname{Re}\left(
 e^{i(p-\pi/4)}\int_{-\infty}^{z} e^{-is^2/2}\,ds\right)
 +O_{\theta,v,z}(p^{-1/10}), \tag{2}
\]
avec erreur uniforme sur ce compact. Les troncatures \(D_R(v)\) divergent en tout point \(v\). Si \(A_m(v)\to S\), l'ensemble des valeurs d'adhérence de \(D_R(v)\), pour \(R\to\infty\), est exactement
\[
 [S-C_F,S+C_F],\qquad
 C_F=\frac{1}{\sqrt{2\pi}}\int_0^{\sqrt{\pi/2}}
               \cos(\pi/4+s^2/2)\,ds=0{,}24379748\ldots . \tag{3}
\]
La constante est indépendante de \(\theta,\chi,v\).

Hardy et Littlewood ont étudié en 1916 des séries à phase en \(k\log k\) par une identité impliquant \(\Gamma\) et par la formule de Stirling. Leur §5 introduit une restriction sur la base lorsqu'ils traitent séparément parties réelle et imaginaire. Les formules (1) à (3) sont démontrées ci-dessous pour la distribution réelle et les deux réseaux \(t_k\). [Hardy–Littlewood, *A remarkable trigonometrical series*, §§2, 4 et 5](https://doi.org/10.1073/pnas.2.10.583)

## La coupure entre deux fréquences stationnaires

Fixons \(R=\sqrt{p_m p_{m+1}}\). Choisissons une fonction réelle paire \(\psi\in C_c^\infty(\mathbb R)\), égale à \(1\) pour \(|t|\le1-\delta\) et nulle pour \(|t|\ge1+\delta\). Prenons \(\delta>0\) assez petit pour que \([(1-\delta)R,(1+\delta)R]\) reste à distance au moins \(c_\theta R\) de \(p_m,p_{m+1}\). Écrivons \(\check\psi(w)=(2\pi)^{-1}\int\psi(t)e^{itw}\,dt\). Le multiplicateur \(\psi(t_k/R)\) s'applique à \(W\) par convolution sur une période avec le noyau
\[
 K_R(w)=\sum_{\ell\in\mathbb Z}\chi^\ell R\check\psi(R(w+\ell L)).
\]
En effet, l'intégrale sur \([-L/2,L/2]\) contre \(e^{-it_kw}\) donne \(\psi(t_k/R)\) par dépliement, car \(e^{it_k\ell L}=\chi^\ell\).

Soit \(\eta\in C_c^\infty((-L/2,L/2))\) égale à \(1\) près de zéro. Remplacer \(K_R\) par \(\eta(w)R\check\psi(Rw)\) coûte \(O_{\theta,v,B}(R^{-B})\) pour tout \(B>0\) après application à \(W(v-w)\). En effet, sur la période, les autres translatés et la partie retirée du translaté central ont toutes leurs dérivées d'un ordre fixé en \(O_B(R^{-B})\), par décroissance de Schwartz. La distribution sur la période est d'ordre fini. Localement, la série qui la définit converge sur les tests lisses à support compact. À gauche cela suit de \(|\sin p_n|\le p_n\), et à droite d'une intégration par parties dans la phase \(p_n e^{-w}\), qui donne \(O_\varphi(p_n^{-1})\) contre un test fixé \(\varphi\). On peut donc traiter le noyau localisé terme à terme pour chaque \(R\).

Pour \(p=p_n\le R^{3/2}\), on obtient
\[
 \int\eta(w)R\check\psi(Rw)\sin(pe^{-w})\,dw
 =\psi(p/R)\sin p+O_\theta(p/R^2).
\]
Sur le support de \(\eta\), remplacer \(e^{-w}\) par \(1-w\) coûte \(O(pw^2)\), dont l'intégrale contre le module du noyau est \(O(p/R^2)\). Prolonger l'intégrale linéarisée sur toute la droite coûte \(O_B(pR^{-B})\) par \(|\sin(p-pw)|\le p(1+|w|)\) hors du voisinage de zéro. La parité et l'inversion de Fourier de \(\psi\) donnent l'expression principale. La somme des erreurs sur ces \(p_n\) est \(O_\theta(R^{-1/2})\). Pour \(p_n>R^{3/2}\), deux intégrations par parties donnent \(O_\theta(R^2/p_n^2)\), car les dérivées d'ordre \(j\le2\) du noyau localisé sont \(O_\theta(R^j)\) en norme \(L^1\). La somme correspondante est \(O_\theta(R^{-1})\). Ainsi la coupure lisse vaut
\[
 \sum_n\chi^n\psi(p_n/R)\sin p_n+O_{\theta,v}(R^{-1/2})
 =A_m(v)+O_{\theta,v}(R^{-1/2}).
\]

Pour passer à la coupure franche, posons \(\Delta=2\pi/L\). Pour \(t>0\), Stirling donne
\[
 c(t)e^{itv}=\frac{\sqrt{2\pi}}{2L\sqrt t}
   \exp\big(i[\Phi(t)-\pi/4]\big)(1+O(t^{-1})),
 \qquad \Phi(t)=t(1+v-\log t).
\]
Les termes négatifs sont conjugués des positifs. Dans la bande de transition, les accroissements \(\Phi(t_k+\Delta)-\Phi(t_k)\) sont monotones et restent à une distance minorée de \(2\pi\mathbb Z\) pour \(R\) grand. En effet, \(\Delta\Phi'(t)=\Delta(v-\log t)\) atteint les multiples de \(2\pi\) exactement aux \(p_n\). Si des accroissements monotones demeurent dans une composante de \(\mathbb R\setminus2\pi\mathbb Z\), à distance \(\ge d\) de ses bords, les sommes consécutives de \(e^{i\Phi(t_k)}\) sont \(O(1/d)\) pour \(0<d\le1\). Pour le voir, écrire ce terme comme la différence de deux exponentielles successives divisée par \(e^{i(\Phi(t_{k+1})-\Phi(t_k))}-1\) et sommer par parties. Le sup et la variation du facteur inverse sont \(O(1/d)\), puisque \(1/(e^{i\alpha}-1)=-1/2-(i/2)\cot(\alpha/2)\). Dans la bande, le poids \(t^{-1/2}(\mathbf1_{t\le R}-\psi(t/R))\) a sup et variation \(O_\theta(R^{-1/2})\). L'erreur de Stirling y est absolument sommable au coût \(O_\theta(R^{-1/2})\). Cela prouve (1). [Formule de Stirling complexe, DLMF 5.11.3](https://dlmf.nist.gov/5.11#E3)

## Somme de Riemann sur l'échelle \(\sqrt p\)

À \(p=p_m\), on a \(\Phi'(p)=-mL\), \(\Phi''(p)=-1/p\). Écrivons \(t=p+s\sqrt p\). Pour \(|s|\le H=o(\sqrt p)\), le développement avec reste donne
\[
 \Phi(t)=p-mLt-s^2/2+O(|s|^3/\sqrt p),\qquad
 t^{-1/2}=p^{-1/2}(1+O(|s|/\sqrt p)).
\]
Sur le réseau \(t_k\), \(e^{-imLt_k}=\chi^m\) exactement. En prenant deux bornes fixes \(a<b\), les termes positifs et leurs conjugués donnent donc
\[
 D_{p+b\sqrt p}(v)-D_{p+a\sqrt p}(v)=
 \frac{\chi^m}{\sqrt{2\pi}}\operatorname{Re}
 \left(e^{i(p-\pi/4)}\int_a^b e^{-is^2/2}\,ds\right)
 +O_{\theta,a,b}(p^{-1/2}). \tag{4}
\]
Le pas de la somme de Riemann est \(\Delta/\sqrt p\), et un terme de bord vaut \(O_\theta(p^{-1/2})\). Cela explique la normalisation \(\sqrt{2\pi}/(L\Delta)=1/\sqrt{2\pi}\).

Pour (2), partons du milieu inférieur \(p/\sqrt\theta\) dans (1) et prenons \(H=p^{1/10}\). Entre ce milieu et \(p-H\sqrt p\), les accroissements restent à distance \(\gg_\theta H/\sqrt p\) de \(2\pi\mathbb Z\). La sommation par parties précédente, avec le poids \(t^{-1/2}\), donne une contribution \(O_\theta(1/H)\). Sur \([-H,z]\), l'erreur cumulée de phase et d'amplitude est \(O_{\theta,z}((1+H^4)/\sqrt p)\), par sommation de \((|s|^3+|s|)/\sqrt p\) sur le maillage avec son pas. L'erreur de Riemann est \(O_{\theta,z}((1+H^2)/\sqrt p)\), par la variation de \(e^{-is^2/2}\). Enfin \(\int_{-\infty}^{-H}e^{-is^2/2}\,ds=O(1/H)\) par intégration par parties. Le choix de \(H\) donne l'exposant de (2).

## Divergence et valeurs d'adhérence

La divergence en tout \(v\) découle déjà de (4). Prenons \(h=1/10\). Sur \([0,h]\) l'intégrale de Fresnel diffère de \(h\) d'au plus \(h^3/6\). Sur \([\sqrt\pi,\sqrt\pi+h]\) elle diffère de \(-ih\) d'au plus \(h(\sqrt\pi h/2+h^2/6)\). Comme \(\max(|\cos\alpha|,|\sin\alpha|)\ge1/\sqrt2\), pour tout grand \(m\) l'une de ces deux fenêtres donne une différence de troncatures de module au moins \(0{,}02\), indépendamment de la phase \(p_m\). Le critère de Cauchy échoue. Une fenêtre de largeur \(o(\sqrt p)\) autour de \(p\) donne toujours une différence \(o(1)\), par la borne individuelle \(c(t)=O_\theta(t^{-1/2})\).

Supposons maintenant \(A_m(v)\to S\). Alors \(\sin p_m\to0\), et \(\chi^m e^{ip_m}\) approche \(\{-1,1\}\). Sur chaque sous-suite où cette quantité a une limite \(\sigma\), la différence entre (2) et \(S\) tend vers \(\sigma G(z)\), avec
\[
 G(z)=\frac1{\sqrt{2\pi}}\operatorname{Re}
 \left(e^{-i\pi/4}\int_{-\infty}^z e^{-is^2/2}\,ds\right)
 =\frac1{\sqrt{2\pi}}\int_0^z \cos(\pi/4+s^2/2)\,ds .
\]
La dernière égalité utilise \(\int_{\mathbb R}e^{-is^2/2}ds=\sqrt{2\pi}\,e^{-i\pi/4}\), obtenue en amortissant la gaussienne avant de passer à la limite. Ainsi \(G\) est impaire, continue, et tend vers zéro aux deux infinis. Pour une suite quelconque de coupures \(R\to\infty\), choisir \(m\) tel que \(p_m/\sqrt\theta\le R\le p_m\sqrt\theta\). Si \((R-p_m)/\sqrt{p_m}\) reste borné, on extrait une limite de ce paramètre et on applique (2). Si son module tend vers l'infini, la somme entre \(R\) et le milieu situé du même côté de \(p_m\) est \(O_\theta(\sqrt{p_m}/|R-p_m|)\), par la même estimation des accroissements. La limite vaut alors \(S\) par (1). Inversement, sur une sous-suite à \(\sigma\) fixé, les coupures \(p_m+z\sqrt{p_m}\) fournissent chaque valeur de \(S+\sigma G(z)\). Arrondir à un point du réseau ne modifie pas la limite.

Pour calculer \(\max|G|\), les extrema positifs en abscisse correspondent à \(y=z^2/2=\pi/4+j\pi\), \(j\ge0\). En écrivant \(G(z)\) par la queue de son intégrale, on obtient à chacun de ces points
\[
 |G(z)|=\frac1{2\sqrt\pi}\int_0^\infty\frac{\sin s}{\sqrt{y+s}}\,ds
       =\frac1{2\pi}\int_0^\infty\frac{t^{-1/2}e^{-yt}}{1+t^2}\,dt .
\]
La seconde formule suit de la représentation de \((y+s)^{-1/2}\) par l'intégrale de Laplace. On peut insérer \(e^{-\varepsilon s}\), intégrer d'abord en \(s\), puis passer à la limite par domination en \(t\) et convergence de l'intégrale oscillante. Le membre de droite est positif et strictement décroissant en \(y\). Le premier extremum, en \(z=\sqrt{\pi/2}\), donne donc (3).

La même description s'étend aux points où les sommes naturelles divergent. Soit \(\mathcal K_v\) l'ensemble des limites dans \(\mathbb R\times\mathbb S^1\) de sous-suites de \((A_{m-1}(v),\chi^m e^{ip_m})\). Posons
\[
 H(z)=\frac{e^{-i\pi/4}}{\sqrt{2\pi}}\int_{-\infty}^z e^{-is^2/2}\,ds,
 \qquad H(-\infty)=0,\quad H(+\infty)=-i .
\]
L'ensemble de toutes les valeurs d'adhérence finies des coupures est
\[
 \left\{a+\operatorname{Re}(\xi H(z)):\ (a,\xi)\in\mathcal K_v,\ 
 z\in[-\infty,+\infty]\right\}.
\]
En effet, entre les deux milieux entourant \(p_m\), \(D_R-A_{m-1}\) reste borné uniformément en \(m,R\), par (2) pour \(|R-p_m|\le\sqrt{p_m}\) et par l'estimation non stationnaire au-delà. Une sous-suite de coupures ayant une limite finie permet donc d'extraire \((a,\xi)\) et une limite de \((R-p_m)/\sqrt{p_m}\) dans la droite achevée. Les limites infinies de ce dernier paramètre donnent les deux valeurs aux milieux par (1). Réciproquement, (2) réalise chaque paramètre fini, et les milieux réalisent les deux extrémités. En particulier les coupures ordinaires sont bornées exactement lorsque les \(A_m(v)\) le sont.

Pour \(\theta=2\) et \(v=\log(2\pi)\), tous les termes naturels de rang \(n\ge0\) sont nuls. Les coupures aux milieux et aux centres tendent vers la somme de la queue \(n<0\), tandis que l'ensemble des valeurs d'adhérence des coupures ordinaires est l'intervalle (3) pour chacun des deux signes \(\chi\).
