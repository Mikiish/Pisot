# Énergie des restes sur chaque queue

Soient \(\theta>1\) transcendant, \(\lambda\ne0,\ a_n\in\mathbb Z\), \(r_n=\lambda\theta^n-a_n\to0\) et \(R_M=\sup_{n\ge M}|r_n|\). Pour tout \(c>0\), posons \(d=\lceil cM\rceil\). Sur papier, on obtient
\[
 \liminf_{M\to\infty}\ \sup_{n\ge M}\sum_{i=0}^{d-1}r_{n+i}^2
 \ \ge\ \theta^{-4-2/c}. \tag{1}
\]
Le bloc d'énergie élevée peut commencer bien après \(M\). La majoration supplémentaire \(|r_n|\le A/\sqrt n\) sur la queue le localise dans un intervalle \([M,BM)\) pour \(B\) fixe, et impose alors une énergie cumulée d'ordre \(\log N\).

**Antériorité.** Cantor, puis Decomps-Guilloux et Grandet-Hugot, ont publié des critères de petitesse uniforme en fonction du multiplicateur. Appliqués à \(|\lambda|\theta^M\), ils donnent déjà \(R_M\gg_\theta M^{-1/2}\). En particulier le théorème 2.1 et le commentaire (2.13) de Cantor, ou le théorème 5.1 des deux autrices, donnent le coefficient asymptotique \(1/[(1+\theta)^2\sqrt{2e\log\theta}]\). La preuve de Cantor contrôle des fenêtres de longueur fixée, dont on peut déduire une version de (1) avec \((1+\theta)^{-4}\theta^{-2/c}\). Le calcul ci-dessous utilise la transformation des colonnes pour obtenir \(\theta^{-4-2/c}\). [Cantor, pp. 44–49](https://matwbn.icm.edu.pl/ksiazki/aa/aa34/aa3415.pdf#page=2) · [Decomps-Guilloux et Grandet-Hugot, §5](https://matwbn.icm.edu.pl/ksiazki/aa/aa50/aa5026.pdf#page=6)

## Une transformation des colonnes

Prenons les fenêtres chevauchantes \(W_n=(a_{M+n+i})_{0\le i<d}\). Rappelons que, par transcendance, leurs lignes engendrent \(\mathbb R^d\), et que choisir la première ligne qui sort de chaque espace déjà atteint majore les distances de Gram–Schmidt par les écarts entre deux lignes successives. [Démonstration par les lignes entières](Indice-des-lignes-d-arrondis.md)

Appliquons le même choix aux lignes transformées par l'application triangulaire de déterminant un
\[
 (Tx)_i=\sum_{j=0}^{d-1-i}\theta^{-j}x_{i+j}.
\]
Les déterminants carrés sont inchangés. La composante géométrique de \(TW_0\) à l'indice \(i\) est \((d-i)\lambda\theta^{M+i}\). Comme \(\sum_{h\ge1}h^2\theta^{-2h}<\infty\), sa norme est \(O_{\theta,\lambda}(\theta^{M+d})\). La composante des erreurs est \(O_\theta(\sqrt d R_M)\), absorbée dans la même majoration pour \(M,d\) grands. Par télescopage,
\[
 [T(W_{n+1}-\theta W_n)]_i
   =\theta r_{M+n+i}-\theta^{-(d-1-i)}r_{M+n+d}.
\]
Cette identité est compilée dans [Pisot.sum_window_innovation_eq](Pisot.lean#L1671). En posant \(C_\theta=(1-\theta^{-2})^{-1/2}\), et \(Q_{M,d}=\sup_{n\ge M}(\sum_{i<d}r_{n+i}^2)^{1/2}\), la norme de chaque écart est donc au plus \(\theta Q_{M,d}+C_\theta R_M\). Si tous les déterminants d'ordre \(d\) sont divisibles par \(q^{d-1}\), pour un entier \(q\ge1\), celui fourni par le choix des lignes donne
\[
 q\le (C\theta^{M+d})^{1/(d-1)}
              (\theta Q_{M,d}+C_\theta R_M). \tag{2}
\]
Ici \(C\) dépend de l'orbite et de \(\theta\), et peut être choisi indépendamment de \(M,d\). Prendre \(q=1\), \(d=\lceil cM\rceil\) et \(R_M\to0\) donne (1). Avec \(Q_{M,d}\le\sqrt d R_M\), choisir \(c=2\log\theta\) dans (2) donne
\[
 \liminf_M\sqrt M R_M\ge\frac{1}{\theta^2\sqrt{2e\log\theta}} .
\]
Plus généralement, si \(q=q_M\) peut varier et si la divisibilité tient pour ces largeurs, alors
\[
 q_M\le\bigl(\theta^2\sqrt{2e\log\theta}+o(1)\bigr)\sqrt M\,R_M. \tag{3}
\]
L'erreur relative dans la constante est indépendante de \(q_M\).

## Localisation au taux critique et série signée

Supposons \(|r_n|\le A/\sqrt n\) à partir d'un certain rang. Fixons \(c>0\), \(H=\theta^{-4-2/c}\) et choisissons \(B>1+c\) si grand que
\[
 A^2\log\frac{B}{B-c}<H.
\]
Une fenêtre de longueur \(d=\lceil cM\rceil\) qui dépasse la borne supérieure de \([M,\lfloor BM\rfloor)\) commence après \(\lfloor BM\rfloor-d\). Son énergie est au plus \(A^2\log(B/(B-c))+o(1)\), en sommant les inverses des indices. Ce majorant strict et (1) donnent
\[
 \liminf_{M\to\infty}\sum_{M\le n<\lfloor BM\rfloor}r_n^2\ge H,\qquad
 \liminf_{N\to\infty}\frac{\sum_{n<N}r_n^2}{\log N}\ge \frac{H}{\log B}. \tag{4}
\]
La seconde inégalité s'obtient en juxtaposant les intervalles par \(M_{i+1}=\lfloor BM_i\rfloor\) à partir d'un départ assez grand. La borne opposée \(O(\log N)\) suit de l'hypothèse ponctuelle.

Pour \(s_n=\sin(\pi\lambda(\chi\theta)^n)\), \(\chi=\pm1\), l'énergie du même bloc a une limite inférieure au moins \(\pi^2 H\). Si la série signée converge, notons \(\omega_M\) le supremum des modules des sommes sur les intervalles finis contenus dans \([M,\infty)\), et \(K_M\) le nombre de groupes consécutifs de signes dans \([M,\lfloor BM\rfloor)\) après suppression des zéros. Chaque groupe apporte une somme de modules au plus \(\omega_M\). Comme \(\max_{n\ge M}|s_n|\le\pi A/\sqrt M\), on obtient
\[
 \liminf_{M\to\infty}\frac{K_M\omega_M}{\sqrt M}
 \ \ge\ \frac{\pi H}{A}.
\]
La condition de Cauchy impose \(\omega_M\to0\). Un tel point conditionnel devrait donc avoir \(K_M/\sqrt M\to\infty\) sur **tous** ces blocs. Ceci laisse ouverte la convergence signée à l'ordonnée \(\pi\lambda\). En revanche \(r_n=O(n^{-1/2})\) entraîne \(r\in\ell^3\). Si une telle orbite transcendante existe, le critère télescopique du projet donnerait une convergence conditionnelle à l'ordonnée déplacée \(2\pi\lambda(\theta-1)\) pour la base positive \(\theta\). [Critère à l'ordonnée déplacée](Recherche.md#construction-à-une-autre-ordonnée)

## Une borne ponctuelle avec un départ proportionnel à la largeur

Posons \(L=\limsup_n\sqrt n\,|r_n|\). Pour \(\varphi(v)=1\) ou \(\varphi(v)=v^{1/7}(1+7v/5)\), écrivons
\[
 K_\varphi(s)=\int_0^1\frac{\varphi(v)}{s+v}\,dv\qquad(s>0).
\]
Sous les hypothèses de cette note, le produit des longueurs de Gram–Schmidt donne sur papier
\[
 \theta^2 L\ \ge\ \sup_{t\ge0} C_\varphi(\theta,t),\qquad
 C_\varphi(\theta,t)=\theta^{-t}\exp\!\left(
 \frac12\int_0^1\log\varphi(v)\,dv
 -\frac12\int_0^1\log K_\varphi(t+u)\,du\right). \tag{5}
\]

Supposons \(L<\infty\) et fixons \(A>L\). Pour \(t>0\), prenons \(M=\lfloor td\rfloor\), et notons \(0=n_0<n_1<\cdots<n_{d-1}\) les rangs retenus. Après \(T\), multiplions la coordonnée \(i\) par \(\sqrt{w_i}\), où \(w_i=\varphi((i+1)/d)\). Le déterminant transformé a un module au moins \(\prod_{i<d}\sqrt{w_i}\) et la première longueur est au plus \(C\theta^{M+d}\). Pour \(1\le j<d\), la projection tue le prédécesseur de la ligne de rang \(n_j\), et \(n_j-1\ge j-1\). L'identité télescopique et \(|r_n|\le A/\sqrt n\) sur la queue majorent donc la longueur correspondante par
\[
 \theta A\left(\sum_{i<d}\frac{w_i}{M+j-1+i}\right)^{1/2}
 + O_{\theta,\varphi}(R_M).
\]
La somme entre parenthèses vaut \(K_\varphi(t+j/d)+o(1)\) uniformément en \(j\). En effet, après division des dénominateurs par \(d\), la somme de Riemann approche l'intégrale sur le compact où \(t+j/d\in[t,t+1]\), et les décalages de taille \(O(1/d)\) dans les dénominateurs sont uniformément négligeables. Comme \(\min_{s\in[t,t+1]}K_\varphi(s)>0\) et \(R_M\to0\), le logarithme de chaque majorant vaut \(\log(\theta A)+\frac12\log K_\varphi(t+j/d)+o(1)\) uniformément.

Prenons les logarithmes du minorant du déterminant et du produit des majorants, puis divisons par \(d\). La somme \(d^{-1}\sum_{i<d}\log w_i\) tend vers \(\int_0^1\log\varphi\). Pour le second poids, ceci utilise \(d^{-1}\sum_{i=1}^{d}\log(i/d)\to-1\) par la formule de Stirling. La contribution de la première longueur est au plus \((t+1)\log\theta+o(1)\). En passant à la limite, puis en faisant décroître \(A\) vers \(L\), on obtient (5) pour \(t>0\). Pour \(0<t<1\) et \(0<u\le1\), on a \(K_\varphi(t+u)\ge\frac13\int_0^1\varphi\) et \(K_\varphi(t+u)\le\|\varphi\|_\infty/u\). Le passage à \(t=0\) suit par convergence dominée, avec un majorant de la forme \(C+|\log u|\) pour le module du logarithme.

Pour \(\varphi=1\), on a \(K_1(s)=\log(1+1/s)\). Le cas \(t=0\) redonne la constante publiée par Hata, \(0{,}90258454\ldots\). Pour \(t>0\),
\[
 \frac{d}{dt}\log C_1(\theta,t)
 =-\log\theta+\frac12\bigl(\log K_1(t)-\log K_1(t+1)\bigr).
\]
Cette dérivée tend vers \(+\infty\) lorsque \(t\downarrow0\). La borne non pondérée de (5) améliore donc strictement la constante de Hata pour chaque \(\theta>1\). [Hata, pp. 154–155](https://www.impan.pl/shop/en/publication/transaction/download/product/83242#page=2)

Un minorant explicite suit de \(K_1(s)\le[s(s+1)]^{-1/2}\). En effet, si \(x=\tfrac12\log(1+1/s)\), alors \([s(s+1)]^{-1/2}=2\sinh x\ge2x\). On obtient
\[
 C_1(\theta,t)\ge \theta^{-t}\exp\!\left(\frac14\int_t^{t+2}\log s\,ds\right)
 =e^{-1/2}\theta^{-t}\frac{(t+2)^{(t+2)/4}}{t^{t/4}}.
\]
Le logarithme du membre de droite a pour dérivée \(-\log\theta+\tfrac14\log((t+2)/t)\). Son maximum est atteint en \(t=2/(\theta^4-1)\), ce qui donne
\[
 \theta^2L\ \ge\ \sqrt{\frac{2}{e(1-\theta^{-4})}} . \tag{6}
\]

La note sur les Hankel pondérés certifie déjà un seuil uniforme supérieur à \(937/1000\). Pour son poids \(\varphi(v)=v^{1/7}(1+7v/5)\), la borne (5) en \(t=0\) est même strictement supérieure à son seuil \(\sqrt{G(\varphi)/I_\varphi}\). En effet, \(F(u)=\varphi(u)K_\varphi(u)\) vérifie \(\int_0^1F=I_\varphi\), et \(C_\varphi(\theta,0)^2=G(\varphi)/\exp(\int_0^1\log F)\). La stricte inégalité de Jensen s'applique puisque \(F\) est positive sur \((0,1]\) et tend vers zéro en zéro. On peut prendre le maximum de cette borne uniforme et des bornes dépendant de \(\theta\). [Seuil pondéré et certificat du projet](Energie-dyadique-ponderee.md#comparaison-ponctuelle-avec-le-seuil-publié-par-hata)

## Une partie absolument continue dans chaque limite spectrale locale

Sous \(|r_n|\le A/\sqrt n\) sur la queue, gardons \(H=\theta^{-4-2/c}\) et \(I_M=[M,\lfloor BM\rfloor)\cap\mathbb N\), avec \(c>0\), \(B>1+c\) et \(A^2\log(B/(B-c))<H\) comme dans (4). Soit \(\sigma\) la mesure de Haar de masse un sur le cercle \(\mathbb T\). **Déduction sur papier.** Toute limite faible \(\nu\) des mesures
\[
 d\nu_M(z)=\left|\sum_{n\in I_M} r_n z^{-n}\right|^2d\sigma(z)
\]
satisfait \(\nu_{\rm ac}(\mathbb T)\ge H\). Les masses sont bornées par \(A^2\log B+o(1)\). La borne vaut pour chaque limite à \(B\) fixé. Les preuves antérieures du projet portaient sur une extraction de blocs dyadiques ou sur des spectres cumulés. [Limites dyadiques](Energie-dyadique-ponderee.md#une-limite-de-spectres-dyadiques-possède-une-partie-absolument-continue) · [Spectres cumulés](Energie-double-logarithme.md#spectre-lorsque-lénergie-est-de-lordre-du-double-logarithme)

Choisissons \(\kappa>1\) tel que \(\kappa^2A^2\log(B/(B-c))<H\). Pour un polynôme complexe non nul \(P\), écrivons
\[
 \mathcal M(P)=\exp\int_{\mathbb T}\log|P(z)|\,d\sigma(z),\qquad
 \|P\|_\infty=\max_{z\in\mathbb T}|P(z)|.
\]
Si \(\|P\|_\infty\le\kappa\mathcal M(P)\), alors
\[
 \liminf_{M\to\infty}\int_{\mathbb T}|P|^2\,d\nu_M\ge H\mathcal M(P)^2. \tag{7}
\]

Pour le démontrer, remplaçons dans \(P\) chaque facteur \(z-\alpha\) pour \(|\alpha|<1\) par \(1-\overline\alpha z\), et ajustons la phase constante. Le polynôme \(Q\) ainsi obtenu vérifie \(|Q|=|P|\) sur le cercle et \(Q(0)=\mathcal M(P)>0\) par la formule de Jensen. Notons \(m=\deg Q\). Avec \(d=\lceil cM\rceil\), soit \(S_d(x_0,\ldots,x_{d-1})=(x_1,\ldots,x_{d-1},0)\). Dans la convention \(x\mapsto\sum_{i<d}x_i z^{-i}\), \(Q(S_d)\) est la multiplication par \(Q(z)\) suivie de la projection orthogonale sur les puissances \(z^{-i}\), \(0\le i<d\). Parseval donne donc \(\|Q(S_d)\|_{2\to2}\le\|P\|_\infty\).

Transformons chaque ligne \(W_n\) par \(Q(S_d)T\). Le choix des premiers rangs indépendants reste valable. Le déterminant des lignes retenues a maintenant un module au moins \(\mathcal M(P)^d\), car \(Q(S_d)\) est triangulaire de diagonale \(Q(0)\). La première longueur de Gram–Schmidt est \(O_{P,\theta,\lambda}(\theta^{M+d})\). Pour les suivantes, appliquons \(Q(S_d)\) à l'identité télescopique. Le terme de bord de cette identité reste de norme \(O_{P,\theta}(R_M)\) par la borne d'opérateur. Sur les coordonnées \(0\le i<d-m\), le terme principal du filtre vaut exactement \(\theta(Q(S)r)_{s+i}\), où \(s=M+n\) est le départ de l'innovation \(T(W_{n+1}-\theta W_n)\). Sur les \(m\) dernières coordonnées, les termes manquants de la convolution ont chacun un module \(O_{P,\theta}(R_M)\). Comme \(m\) est fixé, leur norme est encore \(O_{P,\theta}(R_M)\), uniformément en \(s\ge M\). Ainsi les dernières longueurs sont majorées par
\[
 \theta\sup_{s\ge M}\left(\sum_{i<d}|(Q(S)r)_{s+i}|^2\right)^{1/2}+O_{P,\theta}(R_M).
\]
En prenant la puissance \(2/(d-1)\) dans la comparaison des déterminants, le minorant devient \(\mathcal M(P)^{2d/(d-1)}\). Comme \((M+d)/(d-1)\to 1+1/c\) et \(R_M\to0\), on retrouve la borne (1) pour \(Q(S)r\), multipliée par \(\mathcal M(P)^2\).

Pour une fenêtre de départ \(s\ge M\) qui déborde de \(I_M\), on a \(s>\lfloor BM\rfloor-d\). Les coefficients de \(Q(z)\sum_{s\le n<s+d+m}r_nz^{-n}\) aux puissances \(z^{-(s+i)}\), \(0\le i<d\), sont les \((Q(S)r)_{s+i}\). Parseval et la somme des inverses des indices donnent donc, uniformément sur ces fenêtres,
\[
 \sum_{i<d}|(Q(S)r)_{s+i}|^2
 \ \le\ \|P\|_\infty^2\sum_{s\le n<s+d+m}r_n^2
 \ \le\ \|P\|_\infty^2 A^2\log\frac{B}{B-c}+o(1).
\]
Ce majorant est strictement sous \(H\mathcal M(P)^2\). L'énergie de \(Q(S)r\) sur \(I_M\) a donc une limite inférieure au moins égale à cette constante. En multipliant le polynôme tronqué de \(I_M\) par \(Q\), seuls un nombre borné de coefficients aux deux bords diffèrent du polynôme de \(Q(S)r\) sur \(I_M\). Tous les restes en jeu ont un indice au moins \(M\), donc le défaut de norme \(L^2(\sigma)\) vaut \(O_P(R_M)\). Les normes des polynômes sont bornées par l'hypothèse ponctuelle et Parseval, donc l'écart de leurs énergies est \(o(1)\). Avec \(|Q|=|P|\), cela donne (7).

Pour passer de (7) à la partie absolument continue, fixons une limite faible \(\nu=\nu_{\rm ac}+\nu_s\). Pour chaque entier \(j\ge2\), choisissons un compact \(K_j\) de mesure de Haar nulle portant au moins \(\nu_s(\mathbb T)-1/j\) de masse singulière et un ouvert \(U_j\supset K_j\) de mesure de Haar au plus \(j^{-2}\). Soit \(f_j\) continue, comprise entre \(-j\) et \(0\), égale à \(-j\) sur \(K_j\) et nulle hors de \(U_j\). Approchons-la uniformément à \(1/j\) près par la partie réelle d'un polynôme analytique \(H_j\), au moyen d'un polynôme trigonométrique réel. Puis approchons \(e^{H_j}\) par un polynôme \(P_j\) sur le disque fermé, à une erreur inférieure à \(1/j\) et à la moitié du module minimum de \(e^{H_j}\) sur ce disque. Ainsi \(P_j\) est sans zéro dans le disque fermé, \(\mathcal M(P_j)=|P_j(0)|\to1\) par \(\int|f_j|\,d\sigma\le1/j\), et \(\|P_j\|_\infty\le1+o(1)\). Sur \(K_j\), leurs modules tendent uniformément vers zéro. Hors de \(U_j\), ils tendent uniformément vers un. Comme \(\nu_{\rm ac}(U_j)\to0\), on obtient \(\int|P_j|^2d\nu\to\nu_{\rm ac}(\mathbb T)\). Pour chaque \(j\) assez grand, le quotient \(\|P_j\|_\infty/\mathcal M(P_j)\) est inférieur à \(\kappa\). On passe d'abord à la limite des blocs dans (7) avec \(P_j\) fixé, puis on fait tendre \(j\) vers l'infini. D'où \(\nu_{\rm ac}(\mathbb T)\ge H\).

**À l'ordonnée initiale.** Pour \(s_n=\sin(\pi\lambda(\chi\theta)^n)\), posons \(p_n=\chi^n(-1)^{a_n}\). Supposons qu'il existe, pour chaque bloc \(I_M\), un masque périodique \(q_{M,n}\in\{-1,1\}\) de période uniformément bornée tel que
\[
 \sum_{n\in I_M}r_n^2\mathbf1_{\{q_{M,n}\ne p_n\}}\longrightarrow0.
\]
Cette hypothèse tient en particulier si la parité est finalement périodique, ou si chaque bloc admet un motif de période bornée avec \(o(M)\) désaccords. Alors toute limite faible des mesures \(\bigl|\sum_{n\in I_M}s_nz^{-n}\bigr|^2d\sigma\) a une masse absolument continue au moins \(\pi^2H\).

En effet, \(s_n/\pi=p_nr_n+O(|r_n|^3)\) donne sur \(I_M\) un écart de norme \(\ell^2\) tendant vers zéro avec \(q_{M,n}r_n\). Le terme cubique et l'erreur paritaire tendent tous deux vers zéro, et Parseval transfère cet écart aux mesures spectrales car les normes restent bornées. Le long d'une sous-suite de limite, on peut fixer le mot périodique \(q\) et extraire une limite pour \(\nu_M\). Si \(q\) a période \(k\), posons \(\zeta=e^{2\pi i/k}\) et écrivons \(q_n=\sum_{j<k}b_j\zeta^{-jn}\). La modulation des coefficients par \(q\) est l'opérateur \(F(z)\mapsto\sum_{j<k}b_j F(\zeta^j z)\), unitaire sur \(L^2(\sigma)\) puisque \(|q_n|=1\) sur la base de Fourier. Il commute avec la multiplication par une fonction continue invariante sous la rotation \(z\mapsto\zeta z\). Les mesures des deux polynômes avant et après modulation ont donc exactement la même moyenne sur ces \(k\) rotations. L'égalité passe aux limites faibles. Une telle moyenne préserve la masse absolument continue, puisque les rotations préservent \(\sigma\) et que l'union finie des ensembles qui portent les parties singulières reste de mesure de Haar nulle. Cela donne la borne pour les sinus à l'ordonnée \(\pi\lambda\).
