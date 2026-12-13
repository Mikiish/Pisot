# Ce qu'un bloc de sinus permet d'exclure en degré borné

Soient \(\theta>1,\ \lambda\ne0,\ \chi\in\{-1,1\}\). Écrivons \(\lambda\theta^n=a_n+r_n\) avec \(a_n\) entier le plus proche, et \(s_n=\sin(\pi\lambda(\chi\theta)^n)\). Pour un intervalle entier fini non vide \(I=[N,M]\), posons
\[
 R_I=\max_I|r_n|,\quad E_u(I)=\sum_{n\in I}|u_n|^2,\quad
 \omega_I=\max_{[p,q]\subset I}\left|\sum_{n=p}^q s_n\right|.
\]
En particulier \(2R_I\le\max_I|s_n|\le\omega_I\). Les résultats de cette note sont des déductions sur papier. Le test porte sur un intervalle fini, et les arrondis peuvent être formés pour toute base réelle.

## Inégalité sur les deux bords

Pour \(P(X)=\sum_{j=0}^d p_j X^j\in\mathbb Z[X]\) de degré \(d\ge1\), posons
\[
 L(P)=\sum|p_j|,\qquad m(P)=\min_{|z|=1}|P(z)|.
\]
Notons \(\partial_d I\) la réunion des \(d\) premiers et des \(d\) derniers indices de \(I\), en comptant chacun une seule fois. Si \(|I|\le2d\), on prend \(\partial_d I=I\).

**Lemme.** Si \(P(\theta)=0\), \(m(P)>0\) et \(L(P)R_I<1\), alors
\[
 m(P)^2 E_r(I)\ \le\ L(P)^2 E_r(\partial_d I).
 \tag{1}
\]
Plus généralement, si \(M-N\ge d\), posons \(B=|\lambda|\theta^{M-d}|P(\theta)|\). Sous \(B+L(P)R_I<1\),
\[
 m(P)^2 E_r(I)\ \le\ L(P)^2 E_r(\partial_d I)+\frac{B^2}{1-\theta^{-2}}.
 \tag{2}
\]

**Preuve.** Pour \(N\le n\le M-d\), on a
\[
 (P(S)a)_n=\lambda\theta^nP(\theta)-(P(S)r)_n .
\]
Cet entier a module strictement inférieur à un. Prolongeons par zéro les \(r_n\) hors de \(I\) en une suite \(u\) sur \(\mathbb Z\). Sur \([N,M-d]\), \(P(S)u\) vaut donc \(\lambda\theta^nP(\theta)\). La somme des carrés de ces valeurs est au plus \(B^2/(1-\theta^{-2})\). Sur les autres indices, \(P(S)u\) coïncide avec \(P(S)(u\,1_{\partial_d I})\), car une fenêtre de \(d+1\) indices qui rencontre à la fois \(I\) et son complément n'utilise que son bord. L'inégalité triangulaire dans \(\ell^2\) donne \(\|P(S)(u\,1_{\partial_d I})\|_2\le L(P)\sqrt{E_r(\partial_d I)}\). Sur le cercle, la transformée de \(P(S)u\) est le produit de la transformée de \(u\) par \(P(z^{-1})\). Parseval donne la borne inférieure \(m(P)\|u\|_2\). Les deux parties de la sortie ont des supports disjoints, d'où (2). Prendre \(B=0\) donne (1). Les intervalles trop courts pour contenir une fenêtre entière satisfont (1) directement.

En particulier, si \(P(\theta)=0\), chaque retrait de \(d\) sites de chaque côté laisse au plus la proportion \(1-m(P)^2/L(P)^2\) de l'énergie précédente. Cela s'itère sur le même bloc. Sur une queue avec \(r_n\to0\) et \(L(P)\sup_{n\ge N}|r_n|<1\), (1) donne d'abord \(E_r([N,\infty))<\infty\), puis, en faisant tendre \(M\) vers l'infini,
\[
 E_r([N+d,\infty))\le\left(1-\frac{m(P)^2}{L(P)^2}\right)E_r([N,\infty)).
\]

**Test pour un polynôme approchant la base.** La quantité
\[
 G_I(P)=\frac{m(P)^2}{\pi^2} E_s(I)-\frac{L(P)^2}{4}E_s(\partial_d I)
\]
se lit sur les sinus. Si \(G_I(P)>0,\ M-N\ge d\) et \(L(P)\omega_I<2\), alors
\[
 |\lambda|\theta^{M-d}|P(\theta)|
 \ \ge\ \min\left(1-\tfrac12 L(P)\omega_I,\ 
                   \sqrt{(1-\theta^{-2})G_I(P)}\right).
 \tag{3}
\]
En effet, ou bien le verrou entier \(B+L(P)R_I<1\) échoue, ou bien (2) s'applique, avec \(2|r_n|\le |s_n|\le\pi|r_n|\).

## Une borne explicite pour tous les polynômes minimaux de Pisot

Pour un nombre de Pisot \(\theta\le T\) de degré \(d\), son polynôme minimal \(P\) vérifie
\[
 L(P)\le 2^dT,\qquad
 m(P)\ge b_d(T):=2^{-d}(2d)^{-2d}T^{\,3-4d}. \tag{4}
\]
La première borne suit du produit des facteurs linéaires et de la mesure de Mahler \(M(P)=\theta\). Pour la seconde, écrivons \(P^*(X)=X^dP(1/X)\). Si \(P\) et \(P^*\) ont une racine commune, l'ensemble des conjugués est stable par inversion. Comme un seul est extérieur au disque et aucun n'est sur le cercle, \(P=X^2-aX+1\) avec \(a=\theta+\theta^{-1}\in\mathbb Z,\ a\ge3\). On a alors \(m(P)=a-2\ge1\).

Sinon \(F=PP^*\) est de degré \(m=2d\), de coefficient dominant \(p_0=P(0)\ne0\), et n'a aucune racine multiple. Apparions chaque racine \(\alpha_i\) de \(P\) avec \(1/\overline{\alpha_i}\). Dans chaque paire, notons \(u_i,v_i\) les membres de plus petit et de plus grand module, et \(b_i=|u_i|=|v_i|^{-1}<1\). Dans la matrice de Vandermonde des racines de \(F\), soustrayons la ligne de \(u_i\) à celle de \(v_i\). Comme ces deux nombres ont le même argument, pour \(0\le j<m\),
\[
 |v_i^j-u_i^j|=|v_i|^j(1-b_i^{2j})
 \le j|v_i|^{m-1}(1-b_i^2).
\]
Les deux lignes ont alors normes au plus \(\sqrt m\) et \(m^{3/2}|v_i|^{m-1}(1-b_i^2)\). Le discriminant est un entier non nul. L'inégalité de Hadamard et l'identité \(|p_0|\prod_i|v_i|=M(F)=\theta^2\) donnent
\[
 1\le\sqrt{|\operatorname{disc}F|}
 \le m^{2d}\theta^{2(m-1)}\prod_{i=1}^d(1-b_i^2).
\]
Pour \(|z|=1\), la distance de \(z\) à \(\alpha_i\) est au moins \(||\alpha_i|-1|\). En prenant le produit, on obtient \(|P(z)|\ge\theta\prod_i(1-b_i)\ge2^{-d}\theta\prod_i(1-b_i^2)\). Cela donne (4), y compris en degré un.

## Un certificat fini de degré

Fixons \(D\ge1\) et \(T>1\), posons \(L_D=2^D T\) et \(b=b_D(T)\). **Un seul bloc \(I\) exclut toutes les bases de Pisot de degré au plus \(D\) dans \((1,T]\)** si
\[
 L_D\,\omega_I<2,\qquad
 E_s(I)>\frac{\pi^2L_D^2}{4b^2}E_s(\partial_D I).
 \tag{5}
\]
On peut remplacer le membre de droite de la seconde condition par la borne moins précise \(\pi^2D L_D^2\omega_I^2/(2b^2)\). La preuve applique (1) et (4) au polynôme minimal éventuel, de degré \(d\le D\). Les mêmes tests fonctionnent avec \(\max_I|s_n|\) à la place de \(\omega_I\). Pour un polynôme connu, ses vraies valeurs \(L(P),m(P)\) donnent souvent un meilleur test.

Ainsi, pour tout \(0<c\le1\), un bloc d'énergie \(E_s(I)\ge c\) et d'oscillation \(0<\omega_I<\sqrt c\) impose à une base de Pisot \(\theta\le T\) la borne
\[
 \log(\sqrt c/\omega_I)\ll d\log(2dT)
\]
avec constante absolue. Si \(L(P)R_I\ge1\), on utilise directement \(2/\omega_I\le L(P)\le 2^dT\). Sinon, substituer (4) dans (1) donne l'affirmation. La troncature \(c\le1\) permet de traiter le premier cas indépendamment de la longueur du bloc.

**Comparaison avec les exemples.** Pour \(P=X^{d}-4X^{d-1}-1\), on a \(L(P)=6\) et \(m(P)\ge2\) par l'inégalité triangulaire inverse. Dès que \(R_I<1/6\), (1) donne \(E_r(I)\le9E_r(\partial_d I)\le18dR_I^2\). Les exemples où les \(d-1\) premiers restes ont tous un module proche de \(\delta\) atteignent l'ordre de grandeur \(d\delta^2\). La perte avec le degré est donc nécessaire même dans une famille dont le minimum sur le cercle est uniformément minoré. [Exemples à parités prescrites et contrôle de toute la queue](Ombres-de-Pisot-et-Cauchy.md)

**Calcul fini.** Pour la racine \(\theta\in(4,5)\) de \(X^6-4X^5-1\), un \(\lambda\in\mathbb Z[\theta]\) explicite donne sur \([0,4]\) cinq restes à \(10^{-12}\) près de \((0,0,1/100,0,0)\). Le test (5), avec \(D=2,T=5\), donne \(L_D\omega_I\le0.800000000001\), \(E_s(I)\ge0.0004\) et un membre droit énergétique inférieur à \(1.67\cdot10^{-18}\). On exclut donc tous les degrés un et deux de base de Pisot dans cet intervalle de recherche, pour les deux signes de \(x\). La base de l'exemple est de degré six, par Rouché et irréductibilité ; les données et le test sont certifiés par intervalles rationnels. [Certificat et coefficients de \(\lambda\)](certifier_bloc_degre.py)

Commande reproductible depuis le dossier du projet :

~~~powershell
python certifier_bloc_degre.py --decalage 160 --bits 1024
~~~

Pour une base algébrique et une véritable orbite avec \(r_n\to0\), le théorème publié de Pisot–Vijayaraghavan donne une base de Pisot. Sous cette hypothèse, (5) exclut aussi toutes les bases algébriques du degré indiqué. Un bloc fini de degré exclu grand reste compatible avec un exemple de degré supérieur. Une convergence conditionnelle exigerait, à paramètres fixés, des blocs excluant chaque degré. [Kwapisz, théorème 1](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf) · [Critère dyadique utilisé dans le projet](Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe)
