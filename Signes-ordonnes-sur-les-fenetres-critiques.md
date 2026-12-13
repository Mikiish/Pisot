# Signes ordonnés sur les fenêtres critiques

Soient \(x=\chi\theta\), \(\chi\in\{-1,1\}\), \(\theta>1\) transcendant et \(\lambda\ne0\). Écrivons \(\lambda\theta^n=a_n+r_n\) avec \(a_n\in\mathbb Z\), et supposons \(|r_n|\le A/\sqrt n\) sur une queue. Posons \(s_n=\sin(\pi\lambda x^n)=\chi^n(-1)^{a_n}\sin(\pi r_n)\). Si \(\sum s_n\) converge dans son ordre naturel, les signes vus à des sites tirés au poids \(|s_n|\), puis lus dans l'ordre des indices, satisfont une loi quantitative. Elle vaut sur **chaque** fenêtre \([M,BM)\) assez tardive, avec \(B>1\) fixé, y compris pour des mots de longueur \(O(M^{1/3})\). Les déductions de cette note sont démontrées sur papier.

## Tirer les sites au poids de leur amplitude

Pour un intervalle fini d'entiers \(I\) et des réels \(s_n\), posons
\[
 V=\sum_I|s_n|,\qquad R=\max_I|s_n|,\qquad
 \omega=\max_{J\subset I}\left|\sum_Js_n\right|,
\]
où \(J\) parcourt les sous-intervalles. Supposons \(V>0\). Tirons indépendamment \(k\) sites avec probabilités \(|s_n|/V\), trions leurs indices et lisons leurs signes. Notons \(P_k\) la loi obtenue et \(U_k\) la loi uniforme sur \(\{-1,1\}^k\). Si au moins \(k\) sites ont un poids positif, \(P_k^*\) désigne la loi conditionnelle aux sites tous distincts. Elle attribue à chaque \(n_1<\cdots<n_k\) une probabilité proportionnelle à \(\prod_j|s_{n_j}|\) avant la lecture des signes. Ce conditionnement précise la convention d'échantillonnage.

**Lemme.** Pour une constante absolue \(C\) et tout \(k\ge1\),
\[
 d_{\rm TV}(P_k,U_k)\le Ck^{3/2}\frac{\omega}{V},\qquad
 d_{\rm TV}(P_k^*,U_k)\le Ck^{3/2}\frac{\omega}{V}
                       +\binom{k}{2}\frac{R}{V}.                         \tag{1}
\]
La seconde inégalité s'applique dès que le conditionnement est défini. Ici \(d_{\rm TV}\) est le supremum de la différence absolue des probabilités d'un événement.

**Coordonnée de masse.** Découpons \([0,1]\), dans l'ordre des indices, en intervalles de longueurs \(|s_n|/V\) et de couleurs \(f=\operatorname{sgn}s_n\). Une primitive de \(f\) est l'interpolation linéaire des sommes de préfixes divisées par \(V\). Son oscillation vaut \(\delta=\omega/V\). Ainsi \(|\int_J f|\le\delta\) pour tout intervalle réel \(J\subset[0,1]\), y compris si ses extrémités coupent deux atomes. Écrivons \(T_1<\cdots<T_k\) pour les statistiques d'ordre de \(k\) uniformes indépendantes sur \([0,1]\), et \(T_0=0\). Les signes \(Y_j=f(T_j)\) ont la loi \(P_k\).

**Les \(k-1\) premiers tirages.** Conditionnellement aux positions déjà lues, dont la dernière est \(t=T_{j-1}\), le prochain point est le minimum de \(m=k-j+1\) uniformes sur \([t,1]\). Sa densité est décroissante, de maximum \(m/(1-t)\). L'intégration par parties contre \(u\mapsto\int_t^u f\) donne
\[
 \left|\mathbb P(Y_j=1\mid T_1,\ldots,T_{j-1})-\tfrac12\right|
 \le \frac{\delta m}{2(1-t)}.
\]
Pour \(2\le j\le k-1\), \(1-T_{j-1}\) a la densité bêta de paramètres \(m+1,j-1\). L'intégration de \(u^{-2}\) contre cette densité donne
\[
 \mathbb E\frac{m^2}{(1-T_{j-1})^2}=\frac{m k(k-1)}{m-1}\le 2k^2 .
\]
Pour \(j=1\), la même majoration vient de \(T_0=0\).

Au conditionnement sur les seuls signes précédents, le biais est l'espérance conditionnelle du biais précédent. Son carré moyen est donc au plus \(\delta^2k^2/2\). La divergence relative d'une pièce de probabilité \(1/2+b\) à la pièce équitable est au plus \(4b^2\), par \(\log u\le u-1\). La règle de chaîne de la divergence borne celle des \(k-1\) premiers signes à \(U_{k-1}\) par \(2k^3\delta^2\). L'inégalité de Pinsker donne une distance en variation totale au plus \(k^{3/2}\delta\). [Polyanskiy et Wu, *Information Theory*, chapitres 2 et 4](https://ocw.mit.edu/courses/6-441-information-theory-spring-2016/pages/lecture-notes/)

**Dernier tirage et égalités d'indices.** Pour \(k\ge2\), conditionnellement à \(T_{k-1}\), le dernier point est uniforme sur l'intervalle restant. Le biais moyen en valeur absolue est au plus \((\delta/2)\mathbb E(1-T_{k-1})^{-1}=k\delta/2\), par la densité bêta de paramètres \(2,k-1\). Remplacer ce dernier signe par une pièce équitable indépendante des premiers coûte au plus ce biais moyen en variation totale, aussi après conditionnement sur les seuls signes précédents. Pour \(k=1\), le coût est au plus \(\delta/2\). Enfin, deux uniformes indépendantes tombent dans le même atome avec probabilité \(\sum_n(|s_n|/V)^2\le R/V\). L'union sur les paires et l'inégalité \(d_{\rm TV}(\mathcal L(Y),\mathcal L(Y\mid D))\le\mathbb P(D^c)\) achèvent (1).

## Application au taux critique

Pour \(\theta,\lambda,A\) comme en introduction, la borne d'énergie des restes fournit \(B>1\) et \(e_0>0\) tels que \(\sum_{M\le n<BM}r_n^2\ge e_0\) pour tout \(M\) assez grand. Sur \(I_M=[M,BM)\cap\mathbb N\) on a donc
\[
 R\le \pi A/\sqrt M,\qquad
 V\ge\frac{\sum s_n^2}{R}\ge\frac{4e_0}{\pi A}\sqrt M .
\]
On a utilisé \(|\sin(\pi r)|\ge2|r|\) pour \(|r|\le1/2\). La convergence signée donne \(\omega\le\omega_M\to0\), où \(\omega_M\) est le supremum des modules des sommes sur les intervalles finis de la queue. [Énergie sur chaque fenêtre de rapport fixé](Energie-sur-chaque-queue.md#localisation-au-taux-critique-et-série-signée)

Ainsi, pour tout \(K>0\), uniformément en \(1\le k\le K M^{1/3}\),
\[
 d_{\rm TV}(P_k^*,U_k)
 \ll_{\theta,\lambda,A,B} k^{3/2}\omega_M/\sqrt M+k^2/M=o(1).           \tag{2}
\]
Le conditionnement est défini pour \(M\) assez grand puisque le support a au moins \(V/R\gg M\) sites. La convergence en variation totale contrôle tout événement sur les mots, même choisi en fonction de \(M\). Pour un mot isolé de longueur variable, l'erreur est absolue. L'optimalité de l'exposant \(1/3\) reste ouverte dans ce raisonnement.

## Ordre et séparation de trois signes

Fixons \(k\ge2\). Pour \(1\le H\le\min(M,|I_M|)\), considérons tous les \(n_1<\cdots<n_k\) de \(I_M\) tels que \(n_k-n_1\le H\). Notons \(T\) la somme de leurs poids \(\prod_j|s_{n_j}|\), et \(D_\varepsilon\) la somme restreinte à un mot \(\varepsilon\in\{-1,1\}^k\). Uniformément en \(H\) assez grand en fonction des constantes et de \(k\),
\[
 T\asymp_k H^{k-1}M^{1-k/2},\qquad
 \left|\frac{D_\varepsilon}{T}-2^{-k}\right|
       \ll_k \frac{\sqrt M\,\omega_M}{H}.                                \tag{3}
\]
Les constantes peuvent aussi dépendre de l'orbite et de \(B,A\).

Pour la première borne, il y a \(O_k(MH^{k-1})\) tuples. Dans la partition de \(I_M\) en cellules de longueur \(H\) et une dernière cellule éventuellement plus courte, chacune pèse au plus \(RH\ll H/\sqrt M\). Comme \(V\gg\sqrt M\), au moins \(cM/H\) cellules pèsent chacune \(\ge cH/\sqrt M\), avec \(c>0\) assez petit. Sur une telle cellule, \(k\) tirages indépendants ont probabilité de répétition \(O_k(1/H)\). En gardant les sites distincts puis en divisant par \(k!\), sa contribution à \(T\) est donc \(\gg_k(H/\sqrt M)^k\).

Pour la seconde borne, remplaçons successivement le poids \((|s_n|+\varepsilon_i s_n)/2\) à chaque position par \(|s_n|/2\). Lorsque les autres indices sont fixés, les valeurs admissibles de l'indice testé forment un intervalle. Sa somme signée a module \(\le\omega_M\). Il y a \(O_k(MH^{k-2})\) choix des autres indices, de produit de poids au plus \(R^{k-1}\). La somme des erreurs est \(O_k(\omega_M H^{k-2} M^{(3-k)/2})\). Diviser par \(T\) donne (3). On peut aussi imposer des marques arbitraires aux indices fixés, par exemple un triplet de parités prescrit à chacune des deux extrémités. L'estimation **absolue** de l'erreur de remplacement du signe central persiste. Une estimation relative pour ces marques exige en outre une minoration de leur masse.

En particulier \(H=\lceil t\sqrt M\rceil\), pour tout \(t>0\) fixé, donne à chacun des huit ordres de trois signes une fraction \(1/8+o(1)\). Cela vaut aussi sur toute échelle \(H\to\infty\) avec \(\sqrt M\,\omega_M=o(H)\). Chaque orientation possède alors \(\gg_k MH^{k-1}\) tuples dont **toutes** les amplitudes sont \(\ge\eta/\sqrt M\), pour un \(\eta>0\) assez petit. En effet, supprimer les tuples avec une amplitude plus petite coûte au plus \(O_k(\eta H^{k-1}M^{1-k/2})\), et chaque tuple restant pèse \(O_k(M^{-k/2})\). [Test antérieur de présence des deux signes dans des cellules disjointes](Energie-locale-de-plusieurs-progressions.md#sommes-de-sinus-sur-les-blocs-de-parité-récurrents)

**Limite de la résolution pour des suites libres.** Fixons \(0<\alpha<1/2\), prenons \(N_1\) assez grand et posons \(h_j=\lfloor N_j^\alpha\rfloor,\ N_{j+1}=N_j+2h_j\). Dans chaque cycle, prenons \(h_j\) fois \(+1/\sqrt{N_j}\), puis \(h_j\) fois \(-1/\sqrt{N_j}\). La série converge puisque la somme d'un cycle est nulle et que ses sommes de préfixes ont module au plus \(h_j/\sqrt{N_j}\to0\). Pour tout \(B>1\), son énergie sur \([M,BM)\) est \(\asymp_B1\), et \(\omega_M\asymp M^{\alpha-1/2}\). La borne supérieure suit de l'amplitude des sommes partielles des cycles qui touchent la queue. Pour la borne inférieure, le premier cycle entier commençant après \(M\) débute en \(M+O(M^\alpha)\). Dans \([M,BM)\), deux changements successifs de signe sont donc distants de \(\gg M^\alpha\). Si \(H=o(\sqrt M\,\omega_M)\), les mots \(+-+\) et \(-+-\) y sont absents à cette portée. Le témoin porte sur des termes libres. Leur réalisation par les arrondis d'une même orbite demeure une condition arithmétique supplémentaire.

Pour les triplets **contigus de parités**, chaque mot binaire fini vérifie déjà \(|\#001-\#100|\le1\) et \(|\#011-\#110|\le1\). On télescope l'indicatrice des paires \(00\), puis \(11\). Les quatre autres triplets sont palindromes. Les poids aux centres, en revanche, peuvent distinguer un mot de son renversé, même si la série converge. Par exemple, répétons les motifs \(p=(+,+,-)\) et \(v=(1,2,-3)\), et posons \(s_n=v_n/(4\sqrt{n+1})\), \(r_n=\arcsin(p_ns_n)/\pi\). L'égalité \(p_n\sin(\pi r_n)=s_n\) et le test de Dirichlet donnent la convergence. Aux centres des mots \(-++\) et \(++-\), les limites de \(\sqrt n\,r_n\) valent respectivement \(1/(4\pi)\) et \(1/(2\pi)\). Le masque et les phases sont ici libres. Un test d'asymétrie à trois sites contigus requiert donc une propriété supplémentaire des véritables arrondis.

## Un test rationnel sur trois arrondis par site

Pour \(d\ge1\), calculons le rationnel
\[
 u_{n,d}=\chi^n(-1)^{a_n}
        \left(\frac{a_{n+d}^2}{a_{n+2d}}-a_n\right).
\]
Les dénominateurs sont non nuls sur la queue. Posons \(q=\theta^{-d}\). En développant le carré à partir de \(\lambda\theta^{n+d}=q\lambda\theta^{n+2d}\), on trouve exactement
\[
 \frac{a_{n+d}^2}{a_{n+2d}}-a_n
 =r_n-2q r_{n+d}+q^2r_{n+2d}
     +\frac{(r_{n+d}-q r_{n+2d})^2}{a_{n+2d}} .
\]
Le plafond critique, \(|a_{n+2d}|\gg_{\lambda,\theta}\theta^{n+2d}\) et le reste cubique du sinus donnent, uniformément en \(d\ge1\),
\[
 \sup_{n\in I_M}\sqrt M\,|u_{n,d}-s_n/\pi|
       \ll_{\lambda,\theta,A} \theta^{-d}+M^{-1}.                        \tag{4}
\]
Cette lecture à partir de trois entiers est celle du défaut d'arrondi à pas \(d\). [Formule du défaut rationnel](Equilibre-des-innovations.md#termes-rationnels-et-reconstruction-à-pas-un)

Pour \(k\) fixé, remplaçons les \(s_n\) par \(u_{n,d}\) dans (3). Les fonctions \(v\mapsto |v|\) et \(v\mapsto(\pm v)_+\) sont 1-lipschitziennes. Par (4), l'erreur sur chaque masse, comparée à celle calculée avec \(s_n/\pi\), est \(O_k((\theta^{-d}+M^{-1})H^{k-1}M^{1-k/2})\). La division par \(T\) conserve donc un coût \(O_k(\theta^{-d}+M^{-1})\) pour \(d,M\) assez grands. Prendre \(H=\lceil\sqrt M\rceil\) et tout \(d(M)\to\infty\) aussi lentement que souhaité donne un test de divergence. Si une fraction rationnelle d'un des huit mots reste à distance positive de \(1/8\) sur une infinité de fenêtres, la série diverge à l'ordonnée \(\pi\lambda\).

Pour \(k\) variable, la loi d'un tirage marqué \((n,\operatorname{sgn}s_n)\) change en variation totale d'au plus \(O(\theta^{-d}+M^{-1})\). En effet, la somme des écarts sur les masses positives et négatives non normalisées est majorée par \(\sum|u_{n,d}-s_n/\pi|\), et la masse de référence \(V/\pi\) est \(\gg\sqrt M\). Par couplage des \(k\) tirages, puis tri, le coût total est \(O(k(\theta^{-d}+M^{-1}))\). Pour les deux lois, le conditionnement aux sites distincts coûte \(O(k^2/M)\), par (4) et la borne sur \(V\). Ainsi la loi rationnelle satisfait aussi (2) avec un terme supplémentaire \(O(k(\theta^{-d}+M^{-1}))\). Le choix entier \(d(M)=\lceil(\log(2+M))^2\rceil\) convient simultanément pour toute base fixée \(\theta>1\) et tout \(k=O(M^{1/3})\).

Un écart persistant à l'une de ces lois sur les entiers d'une véritable orbite critique exclurait la convergence signée. La démonstration laisse ouverte l'existence de cette orbite et la question de savoir si ses arrondis imposent un tel écart.
