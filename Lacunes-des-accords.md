# Longueur et espacement des lacunes d’accords

Soient \(\beta>4^{1/5}\) transcendante, \(\mu\ne0\) et \(A_k=\mu\beta^k-b_k\in\mathbb Z\), avec \(b_k\to0\). Sur une progression d’une orbite initiale, \(\beta=\theta^s\) et \(\mu=\lambda\theta^{n_0}\). Posons
\[
 D_k=A_{k+1}^2/A_{k+2}-A_k,\qquad F_k=A_{k+2}^2/A_{k+4}-A_k.
\]
Les dénominateurs sont non nuls sur la queue. L’intensité d’accord \(m_k\) vaut \(\min(|D_k|,|F_k|)\) si \(D_kF_k>0\), et zéro sinon. Il existe \(H,c_0>0\) tels que, sur une infinité de blocs dyadiques \([N,2N)\), au moins \(c_0\sqrt N\) indices vérifient \(m_k>e^{-H\sqrt k}\). Ce résultat sur papier concerne l’existence de l’orbite, indépendamment de la convergence de sa série de sinus.

## Un polynôme de petite taille sur une lacune

Fixons \(c>0\). Appelons ici lacune un intervalle entier \([M,M+L)\) tel que \(m_k\le e^{-cL}\) partout. On note \(\mathcal M(P)\) la mesure de Mahler multiplicative et \(s(P)=\deg P+\log\mathcal M(P)\). Il existe \(K,C,\sigma>0\), dépendant seulement de \(\beta,c\), tels que pour tout \(M\) assez grand et tout \(K\sqrt M\le L\le M\) formant une lacune, il existe un polynôme primitif non constant \(P\in\mathbb Z[X]\) vérifiant
\[
 s(P)\le C M/L,\qquad 0<|P(\beta)|\le e^{-\sigma M}. \tag{1}
\]
De plus \(P(S)A_k=0\) pour au moins \(L/8\) départs consécutifs du premier tiers de la lacune, où \(S\) est le décalage. Le premier rang admissible peut dépendre de l’orbite.

**Petits restes.** Écrivons \(q=4^{1/5}/\beta<1\). La comparaison des courbures donne \(|b_k|\ll_\beta\sum_{i\ge0}q^i m_{k+i}\) et \(m_k\ll_\beta\max_{0\le i\le2}|b_{k+i}|\). En coupant la convolution au bout de la lacune, on obtient \(|b_k|\le e^{-\tau L}\) pour \(M\le k<M+L/2\), dès que \(L\) est grand, avec \(\tau=\min(c,\log(1/q))/4\). [Comparaison des deux courbures](Courbures-a-deux-pas.md#comparaison-des-courbures-logarithmiques)

**Récurrence.** Posons \(h=2+\lceil 8\max(1,\log\beta)M/(\tau L)\rceil\). En prenant \(K\) assez grand, on a \(h\le L/16\). Dans les Hankel \(H_h(t)=(A_{t+i+j})_{0\le i,j<h}\) du quart initial, toute colonne d’erreurs a norme au plus \(\sqrt h\,e^{-\tau L}\), et les colonnes géométriques sont colinéaires. Hadamard, après développement dans les colonnes, donne
\[
 |\det H_h(t)|\le(\sqrt h\,e^{-\tau L})^h+
 C_{\beta,\mu}h\,\beta^{M+L}(\sqrt h\,e^{-\tau L})^{h-1}<1.
\]
En effet \(\log h=o(L)\) uniformément dans la plage considérée. Tous ces déterminants entiers sont nuls. La descente par Desnanot–Jacobi donne un ordre \(1\le j<h\) avec \(\det H_j(t)\ne0\) et une même récurrence primitive \(P\) d’ordre \(j\) sur des départs \(t,\dots,t+\ell-1\). Chaque descente perd au plus deux indices aux bords. En augmentant \(K\) pour avoir \(h\le L/32\), on garde \(\ell\ge L/8\) dans le premier tiers. [Descente et unicité de la récurrence locale](Denominateurs-des-doubles.md#des-plages-de-hankel-nulles-à-une-base-algébrique)

**Hauteur.** Soient \(T\) le compagnon rationnel de \(P\), \(p_j>0\) son coefficient dominant, \(U=H_j(t)\) et \(a=\ell-j+1\gg L\). Les colonnes de \(T^iU\) sont des états entiers pour \(0\le i\le a\). Le déterminant de \((T+YI)^a U\) est donc entier en \(Y\) et vaut \(\det U\,((-1)^jP(-Y)/p_j)^a\). La primitivité donne \(p_j^a\mid\det U\). Sur \(|z|=1\), les entrées de \((T^a-zI)U\) sont \(A_{t+a+i+l}-zA_{t+i+l}\). La partie géométrique est de rang un et le reste est uniformément borné. Le même développement donne, uniformément en \(z\),
\[
 \log|\det((T^a-zI)U)|\le (t+a+2j)\log\beta+O_{\beta,\mu}(1)+O_\beta(j\log(2j))=O_\beta(M)
\]
pour \(M\) assez grand, puisque \(j=O_{\beta,c}(\sqrt M)\). Pour les racines \(\alpha\) de \(P\) comptées avec multiplicité, la moyenne du logarithme de \(|\alpha^a-z|\) vaut \(a\log^+|\alpha|\). La moyenne du membre de gauche est ainsi au moins \(a\log\mathcal M(P)\), d’où la première inégalité de (1). À un départ de la récurrence,
\[
 |\mu|\beta^t|P(\beta)|\le e^{-\tau L}\|P\|_1,\qquad
 \|P\|_1\le2^j\mathcal M(P).
\]
Cela donne (1), par exemple avec \(\sigma=(\log\beta)/2\) sur la queue. La transcendance assure \(P(\beta)\ne0\).

## Un reste forcé après la lacune

Posons \(R_n=\sup_{k\ge n}|b_k|\). Après augmentation de \(K,C\), toute lacune ci-dessus vérifie
\[
 R_{M+L}\ge e^{-CM/L}. \tag{2}
\]
En effet, \(u_k=P(S)A_k\) est entier, nul sur la plage de récurrence et asymptotique à \(\mu P(\beta)\beta^k\). Au premier passage de zéro à une valeur non nulle après cette plage, on a
\[
 1\le |u_{k+1}-\beta u_k|
   =|((\beta-S)P(S)b)_k|\le(\beta+1)\|P\|_1 R_M .
\]
La sortie de zéro, prise avec \(z_k=P(S)b_k\), est vérifiée dans Lean. Pour déplacer ce témoin au-delà du bout de la lacune, on reprend la convolution des courbures pour chaque \(M\le k<M+L\). La somme jusqu’au bout est \(O_\beta(e^{-cL})\) et tous les termes ultérieurs sont \(O_\beta(R_{M+L})\). Ainsi \(R_M\ll_\beta e^{-cL}+R_{M+L}\). La borne sur \(\|P\|_1\) et \(L^2\ge K^2M\) permettent d’absorber \(e^{-cL}\) pour \(K\) assez grand. En particulier, \(R_M=O(M^{-a_0})\) pour un \(a_0>0\) impose \(L=O(M/\log M)\), y compris pour les lacunes plus courtes que \(K\sqrt M\). [Sortie de zéro dans Lean](Pisot.lean#L1824)

Une mesure de transcendance uniforme donne une autre borne. Si, pour tous les polynômes entiers non constants, \(-\log|P(\beta)|\le C_1(\deg P+\log(2H(P)))^\kappa\) avec \(\kappa\ge2\) et \(H(P)=\max_i|p_i|\), alors (1) donne \(L=O(M^{1-1/\kappa})\). L’hypothèse quantifie simultanément sur le degré et la hauteur. Dans les exposants classiques de Mahler, le seuil de hauteur est pris à degré fixé. [Waldschmidt, §2.3](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/miwLangMemorialVolume.pdf#page=15)

## Comparaison de deux lacunes

À chaque lacune longue, associons un facteur irréductible primitif \(G\) de \(P\), de coefficient dominant positif, tel que
\[
 s(G)\le C M/L,\qquad -\log|G(\beta)|\ge (\sigma/C)L\,s(G). \tag{3}
\]
Un tel facteur existe par (1) puisque \(s(P)\) et \(-\log|P(\beta)|\) sont les sommes des quantités correspondantes sur les facteurs, avec multiplicité.

Pour deux lacunes de départs \(M_1\le M_2\) satisfaisant les hypothèses de (1), il existe \(C_2=C_2(\beta,c)\) tel que
\[
                L_1L_2\ge C_2 M_2\quad\Longrightarrow\quad G_1=G_2 . \tag{4}
\]
Si les facteurs sont distincts, leur résultant est un entier non nul. L’identité de Bézout issue de la matrice de Sylvester, évaluée en \(\beta\), donne
\[
 1\le \exp\bigl(C_\beta s(G_1)s(G_2)\bigr)
       \bigl(|G_1(\beta)|+|G_2(\beta)|\bigr).
\]
En effet les coefficients de Bézout sont des mineurs de la matrice de Sylvester. Hadamard les majore par \(\|G_1\|_1^{\deg G_2}\|G_2\|_1^{\deg G_1}\). Les degrés des multiplicateurs sont inférieurs aux degrés respectifs de l’autre facteur, et \(\|G_i\|_1\le2^{\deg G_i}\mathcal M(G_i)\). Or (3) et l’hypothèse de (4) rendent chaque terme du majorant strictement inférieur à \(1/2\) pour \(C_2\) assez grand. C’est l’élimination utilisée dans le critère de Gel’fond, appliquée ici aux tailles de deux lacunes données. [Waldschmidt, théorème 11 et preuve, §2.2](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/miwLangMemorialVolume.pdf#page=13)

**Espacement.** Sur toute suite infinie de telles lacunes de départs strictement croissants, il y a une infinité de transitions avec \(L_iL_{i+1}<C_2M_{i+1}\). Sinon (4) impose un seul facteur sur toute une queue, puis (3) force sa valeur en \(\beta\) à être nulle. En particulier, pour \(1/2<\alpha<1\), si \(L_i\ge M_i^\alpha\), on doit avoir \(M_{i+1}\gg M_i^{\alpha/(1-\alpha)}\) infiniment souvent.

**Décompte des accords.** Appliquons (4) avec \(c=1\). Pour \(N=2^j\), posons \(L_j=\lceil D\sqrt N\rceil\), avec \(D\) fixé assez grand. Si chaque bloc dyadique assez tardif contenait une lacune de longueur \(L_j\) entièrement incluse dans le bloc, deux lacunes choisies sur blocs consécutifs satisferaient (4) puisque \(M_{i+1}<4N\). Le même facteur persisterait indéfiniment, ce qui contredit (3). Il y a donc une infinité de blocs où chaque intervalle de longueur \(L_j\) contient un \(k\) avec \(m_k>e^{-L_j}\). En juxtaposant \(\lfloor N/L_j\rfloor\) intervalles disjoints et en prenant \(H=D+1\), on obtient l’assertion annoncée pour \(m_k>e^{-H\sqrt k}\).
