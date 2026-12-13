# Énergie minimale sur un intervalle de longueur proportionnelle au départ

Soient \(\theta>1\) transcendant, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\) avec \(a_n\in\mathbb Z\). Fixons \(0<c_-\le c_+<\infty\). Pour des entiers \(M,L\) avec \(c_-M\le L\le c_+M\), posons
\[
 R_M=\sup_{n\ge M}|r_n|,\qquad
 V_{M,L}=\left(\sum_{M\le n<M+L}|r_n|^2\right)^{1/2}.
\]

**Déduction sur papier.** Il existe \(C\), dépendant de l'orbite et de \(c_-,c_+\), tel que pour tout \(M\) assez grand et tout \(L\) dans cette plage,
\[
 \log^+(1/V_{M,L})\ \le\ C\big(\sqrt M+M R_M\big). \tag{1}
\]
En particulier, sous \(|r_n|\le A/\sqrt n\) sur la queue, **chaque** intervalle de ce type a une énergie quadratique au moins \(e^{-C'\sqrt M}\). La constante peut dépendre de \(c_-\), même lorsque ce rapport est très petit. L'hypothèse \(r_n\to0\) suffit pour la forme (1).

## Le coût d'une sortie de récurrence locale

Soient \(P\in\mathbb Z[X]\) de degré \(d\ge1\) et \(S\) le décalage. Supposons \(P(\theta)\ne0\) et \(w=P(S)a=0\) pendant au moins \(H=(d+1)^2\) départs consécutifs après ou au rang \(M\). La suite \(w_n=\lambda P(\theta)\theta^n-P(S)r_n\) est finalement non nulle. Soit \(v\) son premier rang non nul après cette plage. Il existe un intervalle \(J\subset [M,v+d]\), finissant en \(v+d\), de longueur au plus \(H+1\), tel que
\[
 \left(\sum_{n\in J}|r_n|^2\right)^{1/2}
       \ \ge\ {c\over\theta\,\mathcal M(P)},\qquad
 R_M\ \ge\ {c'\over\theta(d+1)\mathcal M(P)} . \tag{2}
\]
Ici \(c,c'>0\) sont absolues et \(\mathcal M\) inclut le module du coefficient dominant. Le rang \(v\) peut être éloigné de la plage.

En effet, appliquons le polynôme de prédiction de longueur finie à \((X-\theta)P\), après division par le coefficient dominant et avec \(K=d+1\). En revenant aux puissances croissantes du décalage, il fournit un multiple \(Q=(X-\theta)PG\) avec \(G\) unitaire, \(\deg Q\le H\) et
\[
 \|Q\|_{\ell^2(\mathrm{coeff})}\le C_0\theta\,\mathcal M(P).
\]
Le renversement se fait en degré \(H\), en complétant par des zéros. Une racine nulle du polynôme initial est ainsi conservée, puisque son facteur réciproque ne consomme aucun degré. La construction traite les racines multiples en répétant leurs facteurs. Elle utilise la factorisation de Fejér–Riesz et Parseval. Le problème extrémal pour un seul zéro sur le cercle a été résolu par Lachance, Saff et Varga. [Construction du prédicteur et preuve de sa majoration](Compensations.md#un-polynôme-de-prédiction-de-longueur-finie) · [Lachance, Saff et Varga, théorème 2.5](https://www.math.kent.edu/~varga/pub/paper_113.pdf#page=5)

Écrivons \(h=\deg Q-d\). Au départ \(v-h\), le terme dominant de \(((S-\theta)G(S))w\) est \(w_v\) et ses autres termes sont nuls. Comme \(Q(\theta)=0\), il vient \(0\ne w_v=-Q(S)r_{v-h}\). L'entier \(w_v\) a module au moins un. Cauchy–Schwarz sur \(J=[v-h,v+d]\cap\mathbb Z\) donne (2).

La même preuve permet de choisir l'horizon. Si la récurrence est nulle pendant \(\ell\) départs, pour tout entier \(d+1\le H'\le\ell\), prendre \(K=\lfloor H'/(d+1)\rfloor\) au lieu de \(d+1\). On obtient une fenêtre finale de longueur au plus \(H'+1\), contenue dans la queue à partir de \(M\), et
\[
 R_M\sqrt{H'+1}\ \ge\
 {1\over\theta\mathcal M(P)}
 \exp\!\left(-C{(d+1)^2\over H'}\right). \tag{3}
\]

## Extraction du polynôme sur la plage de petite énergie

Pour démontrer (1), supposons par contradiction qu'il existe des plages pour lesquelles, avec \(u=\log(1/V_{M,L})\),
\[
 {u\over \sqrt M+MR_M}\longrightarrow\infty .
\]
On peut prendre \(M\to\infty\), car deux restes consécutifs nuls sur la queue rendraient \(\theta\) rationnel. Prenons \(k=2+\lceil 2(M+L)\log(\theta)/u\rceil\). Alors \(k=o(\sqrt M)\) et \(kR_M\to0\).

Le calcul des récurrences locales s'applique avec \(V_{M,L}\) à la place de la somme des modules. Précisément, chaque ligne d'erreur d'un Hankel contigu entièrement dans la plage a norme euclidienne au plus \(V_{M,L}\). Son déterminant d'ordre \(k\) est majoré par \(V_{M,L}^{k}+Ck\theta^{M+L}V_{M,L}^{k-1}<1\). L'intégralité, puis la descente par les identités de Hankel, fournissent un polynôme primitif \(P\in\mathbb Z[X]\) de degré \(1\le d<k\), dont la récurrence est exacte sur \(L-O(k)\) départs à l'intérieur de l'intervalle. Dans l'estimation de la mesure de Mahler, les lignes d'erreur décalées et soustraites ont norme euclidienne au plus \(2V_{M,L}\). Le même calcul de déterminant donne
\[
 \mathcal M(P)^{L-O(k)}\le C(k+1)\theta^{M+L}.
\]
En particulier \(\mathcal M(P)\) est uniformément bornée. Aucun signe des \(r_n\) n'intervient dans cette extraction. [Descente des Hankel et calcul de la mesure de Mahler](Equilibre-des-innovations.md#récurrences-locales-sur-les-plages-à-faible-masse-minoritaire)

La transcendance assure \(P(\theta)\ne0\). Comme \((d+1)^2=o(M)\), la récurrence est exacte sur au moins \((d+1)^2\) départs. La seconde inégalité de (2) impose alors \((d+1)R_M\gg1\), en contradiction avec \(kR_M\to0\). Cela prouve (1).

Pour les sinus à \(y=\pi\lambda,\ x=\pm\theta\), on a finalement \(|\sin(yx^n)|\ge2|r_n|\). La même minoration, à constante près, vaut donc pour la norme quadratique des sinus sur chaque plage. Elle contrôle une somme de carrés indépendamment des signes. Elle reste compatible avec \(r_n\to0\) et avec des compensations dans les sommes partielles.

## Taille d'une lacune au taux critique

Supposons \(R_M\le A/\sqrt M\). Soient \(1\le L\le M\) et \(P(\theta)\ne0\) comme ci-dessus. Supposons que \(P(S)a\) s'annule à au moins \(c_1L\) départs consécutifs après ou au rang \(M\) et que \(1\le d\le c_2M/L\), avec \(c_1,c_2>0\) fixes. Ces deux propriétés sont celles du polynôme extrait d'une longue lacune d'accords. Pour chaque \(0<\varepsilon<1/6\) fixé, on a
\[
 \mathcal M(P)\le M^{1/6-\varepsilon}
 \quad\Longrightarrow\quad
 L\ \ll_{\theta,A,c_1,c_2,\varepsilon}\
       \left({M^2\over\log M}\right)^{1/3}\qquad(M\to\infty). \tag{4}
\]
Cela comprend les polynômes de mesure de Mahler bornée, quels que soient leur coefficient dominant entier non nul, leurs multiplicités ou le nombre de racines extérieures. [Extraction sur une lacune d'accords](Lacunes-des-accords.md#un-polynôme-de-petite-taille-sur-une-lacune)

En effet, si la plage d'annulation a moins de \((d+1)^2\) départs, alors \(L\ll(d+1)^2\ll M^2/L^2\). Sinon (2) donne \(d+1\gg M^{1/2}/\mathcal M(P)\ge M^{1/3+\varepsilon}\), donc \(L\ll M^{2/3-\varepsilon}\). Dans les deux cas, \(L\ll M^{2/3}\). La conclusion (4) est immédiate si \(L\ll\sqrt M\). Pour \(L\) supérieur à une constante assez grande fois \(\sqrt M\), on peut prendre \(H'=\lfloor c_1 L/2\rfloor\ge d+1\) dans (3). Le produit \(\theta\mathcal M(P)R_M\sqrt{H'+1}\) est alors \(O(M^{-\varepsilon})\). Par (3), \((d+1)^2/H'\gg\log M\), ce qui donne \(L^3\log M\ll M^2\). En particulier, si des lacunes dépassent cette échelle d'un facteur tendant vers l'infini, leurs polynômes extraits doivent vérifier \(\liminf\log\mathcal M(P)/\log M\ge1/6\).
