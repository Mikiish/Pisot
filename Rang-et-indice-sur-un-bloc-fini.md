# Récurrences des arrondis sur un bloc fini

Soient \(\theta>1\) transcendante, \(\lambda\ne0\), \(a_n\in\mathbb Z\), \(r_n=\lambda\theta^n-a_n\). Fixons un pas entier \(s\ge1\). Pour des départs \(n=N+si\), \(i\ge0\), notons \(W_{n,h}=(a_n,\ldots,a_{n+h-1})\) la fenêtre de largeur \(h\). Les bornes sur les rangs de départ ci-dessous laissent une marge pour les dernières coordonnées de chaque fenêtre.

**Théorème sur papier.** Supposons \(|r_n|\le A/\sqrt n\) sur une queue. Il existe \(B>1\) tel que, pour tout \(N\) assez grand,

1. les fenêtres de largeur \(\lfloor N/2\rfloor\) de départs \(N+si\le BN\) engendrent \(\mathbb Q^{\lfloor N/2\rfloor}\) sur \(\mathbb Q\) ;
2. il existe un entier \(Q_0\ge1\) indépendant de \(N\) **et de la largeur** tel que, pour \(1\le d\le\lfloor N/4\rfloor\), le réseau \(L_{N,d}\) engendré sur \(\mathbb Z\) par les fenêtres \(W_{N+si,d}\) de départs \(N+si\le BN\) contienne \(Q_0\mathbb Z^d\).

Ainsi, sur chaque bloc assez tardif, les fenêtres sont de rang \(d\) modulo tous les premiers \(p\nmid Q_0\), simultanément pour toutes ces largeurs. À largeur fixée l'indice \(J_N=[\mathbb Z^d:L_{N,d}]\) est borné. La première conclusion exclut une récurrence linéaire rationnelle d'ordre \(<\lfloor N/2\rfloor\) valable à tous les départs du bloc, même si ses coefficients sont choisis après lecture du bloc. Les conclusions restent valables sous l'hypothèse plus générale qu'il existe \(A>0,\ \alpha>0\) tels que
\[
 \sum_{j=0}^{L-1}r_{n+j}^2\le A^2(L/n)^\alpha
 \qquad(n\text{ assez grand},\ 1\le L\le n). \tag{1}
\]
Le taux ponctuel donne (1) avec \(\alpha=1\). On peut choisir \(B,Q_0\) en fonction de \(\theta,s,A,\alpha\). Le premier rang valable peut en outre dépendre de l'orbite. [Borne antérieure sur le réseau de la queue entière](Reseau-entier-des-fenetres-a-largeur-fixee.md#un-test-directement-sur-les-entiers-de-départ) · [Hypothèse locale d'énergie](Energie-locale-de-plusieurs-progressions.md) · [Spectre réel des matrices de restes](Matrice-locale-des-restes.md)

## Combien de lignes indépendantes peuvent apparaître tard ?

Prenons \(w=N\). Les lignes de largeur \(w\) sur la queue entière sont de rang \(w\). En effet, toute relation rationnelle commune, divisée par \(\theta^n\) aux départs \(n=N+si\), ferait passer à la limite un polynôme rationnel non nul s'annulant en \(\theta\). Sélectionnons les premières lignes qui augmentent le rang jusqu'à \(w\). Leur déterminant est un entier non nul. La première ligne, au rang \(N\) pour \(N\) grand, est de norme \(O_{\theta,\lambda}(\theta^{2N})\).

À chaque sortie suivante, de rang \(n\), le prédécesseur \(W_{n-s,w}\) appartient à l'espace déjà engendré. La distance de la nouvelle ligne à cet espace est au plus
\[
 \|W_{n,w}-\theta^s W_{n-s,w}\|_2.
\]
La composante géométrique disparaît. Par (1), cette distance est au plus \(K=\max(1,(1+\theta^s)A)\), et même \(K(b-1)^{-\alpha/2}\) si \(n>bN\), dès que \(N\ge s\) et \(b>2\). Si \(q\) des sorties ont lieu après \(bN\), le produit des distances successives majore le déterminant par
\[
 1\le C_{\theta,\lambda}\,\theta^{2N} K^N(b-1)^{-\alpha q/2}.
\]
Choisissons \(b\) fixe avec \((b-1)^{\alpha/(8s)}>2\theta^2K\). Pour \(N\) assez grand, il vient \(q<N/(4s)\). La proportion de lignes indépendantes déjà acquises à \(bN\) dépasse donc \(1-1/(4s)\).

## Du rang presque plein au rang plein

Posons \(h=\lfloor N/2\rfloor\). Supposons qu'un \(P\in\mathbb Q[X]\) non nul de degré \(t<h\) donne \(P(S)a_n=0\) aux départs \(n=N+si\le(b+1)N\), où \(S\) est le décalage. Aux départs \(n\le bN\), tous les polynômes \(X^{su}P(X)\), \(0\le su\le N-1-t\), sont alors des relations entre les \(N\) colonnes. Ils sont indépendants par leurs degrés distincts, et leur nombre est supérieur à \(N/(4s)\) pour \(N\) grand. Cela contredit la borne de rang. On a ainsi le rang plein en largeur \(h\) aux départs jusqu'à \((b+1)N\).

## Un exposant uniforme jusqu'en largeur linéaire

Posons \(B=b+2\). Parmi les lignes de largeur \(h=\lfloor N/2\rfloor\), prenons les **premières** qui augmentent le rang. Elles sont toutes de départ \(\le(b+1)N\). Leur matrice carrée \(H\) a un déterminant entier \(\Delta\ne0\). La première ligne a norme \(O_{\theta,\lambda}(\theta^{N+h})\) et la distance de chacune des suivantes à l'espace précédent est au plus \(K\), par la même soustraction du prédécesseur. Ainsi \(|\Delta|\le e^{C N}\), avec \(C\) fixe.

Soient \(m\ge2\) et \(P=\sum_{i=0}^t v_i X^i\), de degré \(t<d\le\lfloor N/4\rfloor\), avec \(\gcd(m,v_0,\ldots,v_t)=1\). Supposons \(P(S)a_n\equiv0\bmod m\) à tous les départs du bloc. Les vecteurs de coefficients, complétés par des zéros en largeur \(h\), des polynômes
\[
 X^{su}P(X),\qquad 0\le u<k,\qquad
 k=1+\left\lfloor\frac{h-1-t}{s}\right\rfloor
\]
sont annulés par \(H\) modulo \(m\). En effet, chaque départ décalé reste \(\le(b+2)N\) et dans la même classe modulo \(s\). Pour chaque \(p^j\Vert m\), \(P\bmod p\) est non nul. Ses \(k\) décalés sont donc indépendants sur \(\mathbb F_p\), même si le degré baisse à la réduction. Complétons leurs colonnes en une base modulo \(p\) et relevons les colonnes ajoutées modulo \(p^j\). La matrice obtenue est inversible modulo \(p^j\). Un relèvement entier \(T\), conservant les \(k\) colonnes initiales, a un déterminant premier à \(p\), et les \(k\) premières colonnes de \(HT\) sont divisibles par \(p^j\). Il en résulte \(p^{jk}\mid\Delta\), puis
\[
                    m^k\mid\Delta,\qquad k\ge N/(4s)-O_s(1).
\]
En particulier \(m\le M\) avec \(M\) fixe, indépendant du bloc, de \(d\) et de \(P\). L'indépendance des décalés d'un polynôme non nul est l'étape compilée dans [Pisot.lean](Pisot.lean#L3036).

Le réseau \(L_{N,d}\) a rang plein. Si le groupe fini \(\mathbb Z^d/L_{N,d}\) a pour exposant \(e>1\), sa forme de Smith donne un quotient cyclique d'ordre \(e\). La surjection composée \(\mathbb Z^d\to\mathbb Z/e\mathbb Z\) est définie par des coefficients primitifs modulo \(e\) et s'annule sur le réseau. La borne précédente donne \(e\le M\). Ainsi \(Q_0=\operatorname{ppcm}(1,\ldots,\lfloor M\rfloor)\) convient pour toutes les largeurs. L'indice est majoré par \(M^d\).

En particulier, à la précision binaire **fixe** \(2^j>M\), aucune récurrence de degré \(<\lfloor N/4\rfloor\) ayant au moins un coefficient impair ne tient sur tout le bloc. Cette affirmation permet des coefficients choisis séparément sur chaque bloc. La précision \(j\) peut dépendre de l'orbite.

## Approximation rationnelle de la série des arrondis

Prenons \(s=1\). Pour \(m>M\), soit \(F_m(z)=\sum_{n\ge0}(a_n\bmod m)z^n\). Il existe une constante \(C_*\), indépendante de \(m\), telle que pour tous polynômes \(U,V\) modulo \(m\) de degrés au plus \(D\) avec \(V(0)\) inversible,
\[
    V(z)F_m(z)-U(z)\equiv0\bmod z^T
    \quad\Longrightarrow\quad T\le C_*(D+1).
\]
En effet, si \(t=\deg V\), le coefficient de degré \(n+t>D\) est \((V^{\mathrm{rev}}(S)a)_n\bmod m\), où \(V^{\mathrm{rev}}(X)=X^tV(1/X)\) est primitif modulo \(m\). Prenons \(N=\max(N_0,4(D+1))\), où \(N_0\) est le seuil du théorème. Si \(T>\lfloor BN\rfloor+D\), ces coefficients sont nuls pour tout \(N\le n\le BN\), contradiction. Cela donne la borne annoncée, y compris pour les petites valeurs de \(D\). En particulier \(F_p\) est irrationnelle dans \(\mathbb F_p((z))\) pour tout premier \(p>M\), et l'ordre du contact rationnel est contrôlé uniformément par le degré.

On obtient ainsi un critère à un seul premier, par exemple \(2\). Sous (1), pour \(\lambda\ne0\), la base est de Pisot **si et seulement si** il existe des \(j_i\to\infty\) et des approximations rationnelles de \(F_{2^{j_i}}\) comme ci-dessus dont \(T_i/(D_i+1)\to\infty\). En base algébrique, le théorème de Pisot et la récurrence entière finale du dernier paragraphe donnent une expression rationnelle exacte avec dénominateur de terme constant \(1\) à toute précision. En base transcendante, la borne uniforme l'exclut. Le critère demande encore de construire de telles approximations pour l'appliquer à une orbite inconnue.

## Extension sans puissance dans la borne locale d'énergie

Toutes les conclusions sur le rang, l'exposant du réseau et le contact rationnel restent valables sous la seule hypothèse
\[
 \lim_{\delta\downarrow0}\limsup_{n\to\infty}
       \sum_{j=0}^{\lfloor\delta n\rfloor-1}r_{n+j}^2=0.                 \tag{E}
\]
Elle équivaut à la convergence vers zéro de l'énergie sur toute suite d'intervalles \([n_i,n_i+L_i)\) avec \(n_i\to\infty\) et \(L_i=o(n_i)\), par monotonie et extraction diagonale. Elle impose en particulier \(r_n\to0\). D'abord, choisissons \(\delta_0>0\) pour que la somme dans (E) soit finalement bornée par \(1\) à \(\delta_0\). Un découpage de \([n,2n)\) en au plus \(\lceil2/\delta_0\rceil+2\) intervalles de longueur \(\le\lfloor\delta_0 n\rfloor\) donne une borne uniforme \(A^2\) sur son énergie. Ainsi les distances utilisées en largeur \(N\) sont au plus \(K=\max(1,(1+\theta^s)A)\).

Ensuite fixons \(\eta>0\) tel que \(\theta^2 K\eta^{1/(4s)}<1\). Par (E), il existe \(\delta>0\) tel que, pour tout \(n\) assez grand, la norme des \(\lfloor\delta n\rfloor\) restes successifs soit au plus \(\eta/(1+\theta^s)\). Choisissons \(b>2+2/\delta\). Pour les départs après \(bN\), la distance au sous-espace antérieur est donc au plus \(\eta\). Si au moins \(N/(4s)\) augmentations de rang y avaient lieu, le mineur entier serait majoré par \(C(\theta^2K\eta^{1/(4s)})^N\to0\). Toutes les étapes suivantes de la preuve du théorème sont inchangées.

La conclusion pour les séries signées ci-dessous utilise en plus une sommabilité cubique. (E) seule ne donne pas cette sommabilité pour une suite réelle générale. Par exemple, sur chaque bloc \([2^j,2^{j+1})\) pour \(j\ge1\), plaçons \(j\) valeurs \(1/\sqrt j\) aux positions \(2^j+\lfloor k2^j/j\rfloor,\ 0\le k<j\), et zéro ailleurs. Un sous-intervalle de longueur \(L\) de ce bloc porte une énergie au plus \(L/2^j+2/j\). La suite vérifie donc (E), tandis que la somme des cubes sur le bloc est \(1/\sqrt j\). Cet exemple concerne des suites réelles libres. [Hypothèse d'énergie sans concentration dans les notes précédentes](Prediction-par-tous-les-decalages.md)

## Un témoin exact qui passe tous les tests de rang

Fixons un entier \(q\ge4\), \(\lambda=\sum_{k\ge1}q^{-2^k}\), \(b_t=\mathbf1_{\{2,4,8,\ldots\}}(t)\). Les vrais entiers les plus proches sont \(a_n=\lfloor\lambda q^n\rfloor\), car \(0<r_n=\sum_{2^k>n}q^{n-2^k}\le1/(q-1)<1/2\). Les chiffres donnent exactement \(a_{n+1}-q a_n=b_{n+1}\).

Pour \(N\) grand et \(1\le d\le N/4\), les fenêtres de départs entiers \(N\le n\le4N\) engendrent **tout** \(\mathbb Z^d\). En effet, soit \(P(X)=\sum_{j<d}c_jX^j\) une relation modulo un entier \(m\ge2\) sur ces départs. La différence des relations aux rangs \(n+1\) et \(n\), la seconde multipliée par \(q\), donne \(\sum_jc_j b_{n+1+j}=0\bmod m\) pour \(N\le n<4N\). Prenons la première puissance de deux \(t\ge2N\), donc \(t<4N\). Pour chaque \(j<d\), l'indice \(n=t-1-j\) est autorisé, et \(t\) est l'unique puissance de deux dans \([n+1,n+d]\). Il vient \(c_j=0\bmod m\). En particulier le rang est plein sur chaque \(\mathbb F_p\), d'où l'affirmation sur le réseau entier par la forme de Smith.

Si \(t\) est la première puissance de deux strictement supérieure à \(n\), on a \(r_n\le q^{n-t}/(1-q^{-1})\). Entre deux puissances consécutives, la somme des \(r_n^2\) est donc bornée par une même série géométrique. Tout \([N,2N)\) rencontre au plus deux de ces intervalles, d'où \(\sum_{N\le n<2N}r_n^2=O_q(1)\). Cela donne aussi \(r_n\to0\) en densité naturelle, puisque le nombre d'indices \(n\le H\) avec \(r_n\ge\varepsilon\) est \(O_{q,\varepsilon}(\log H)\). Pourtant \(r_{2^k-1}\to1/q\). Ainsi ni le rang entier maximal sur chaque bloc ni la borne d'énergie sur les seuls blocs dyadiques ne forcent la convergence des restes. À \(x=q,\ y=2\pi\lambda\), les termes correspondants du sinus tendent vers \(\sin(2\pi/q)>0\).

L'isolement de chaque coefficient par une telle impulsion unitaire, y compris les conditions de bord sur les deux départs, est vérifié sur tout anneau commutatif dans [Pisot.lean](Pisot.lean#L3058).

## Indice à largeur fixée par le réseau dual

Fixons \(d\) et prenons maintenant \(B=b+2\). Le réseau fini de largeur \(d\) est de rang plein, d'après le résultat en largeur \(h\). Son dual, de covolume \(1/J_N\), contient un \(v\ne0\) avec \(\|v\|_\infty\le 2J_N^{-1/d}\), par le théorème de Minkowski appliqué à un cube. Posons \(V(X)=\sum_{j<d}v_jX^j\) et \(c_i=v\cdot W_{N+si,d}\). Ces \(c_i\) sont entiers pour \(N+si\le BN\).

Prenons \(\ell=\lfloor N/(4s)\rfloor\). Les lignes \((c_i,\ldots,c_{i+\ell-1})\) de départs \(N+si\le(b+1)N\) contiennent uniquement des entiers. Elles ont rang \(\ell\). Une dépendance des colonnes fournirait en effet un \(Q\in\mathbb Q[X]\) non nul de degré \(<\ell\) tel que \(V(X)Q(X^s)\) soit une relation sur les départs jusqu'à \((b+1)N\). Ce produit est non nul et a degré \(<h\) pour \(N\) assez grand. Le paragraphe précédent l'exclut.

Sélectionnons encore les premières lignes indépendantes. Par (1), l'erreur de la ligne de \(c\) autour de sa partie géométrique a norme au plus \(dA\|v\|_\infty\). En effet chacune des \(d\) contributions utilise \(\ell\) indices espacés de \(s\) dans un intervalle de longueur \(\le N\) et de départ \(\ge N\). La distance d'une sortie à l'espace antérieur est donc au plus \(C_1 J_N^{-1/d}\), après soustraction du prédécesseur multiplié par \(\theta^s\). Cela vaut même pour la première sortie si la ligne de départ était nulle. Si elle était non nulle, sa norme est au plus \(e^{C_2N}J_N^{-1/d}\), par somme géométrique. L'intégralité du déterminant donne, en augmentant les constantes,
\[
       J_N^{\ell/d}\le e^{C_2N} C_1^{\ell-1}.
\]
Comme \(\ell\asymp_s N\), l'indice est uniformément borné.

## Un horizon donné par l'enveloppe des erreurs

Supposons seulement \(R_N=\sup_{j\ge N}|r_j|\to0\). Il existe \(c>0\), dépendant de \(\theta,s\), ayant la propriété suivante. Pour \(N\) grand, posons \(K_N=\max(1,(1+\theta^s)\sqrt N R_N)\) et prenons un entier \(U\ge N\) pour lequel
\[
        (1+\theta^s)\sqrt N R_U\le c K_N^{-4s}. \tag{2}
\]
Un tel \(U\) existe. Le rang rationnel de largeur \(h=\lfloor N/2\rfloor\) est plein sur les départs jusqu'à \(U+s+N\). À largeur \(d\) fixée, le réseau des départs jusqu'à \(U+s+2N\) vérifie
\[
        J_N\ll_{\theta,\lambda,s,d} K_N^d . \tag{3}
\]
Le membre de droite a le même ordre de majoration que pour le réseau de la queue entière. Le coût ici est l'attente de la baisse de \(R_U\).

En effet, à largeur \(w=N\), la distance d'une sortie est au plus \(K_N\), et pour \(n>U+s\) elle est au plus \(c K_N^{-4s}\). Si au moins \(N/(4s)\) sorties étaient tardives, le déterminant entier aurait un module au plus \(C\theta^{2N} K_N^N(c K_N^{-4s})^{N/(4s)}\le C(\theta^2c^{1/(4s)})^N\), pour \(c<1\). On choisit \(c\) pour que cette quantité tende vers zéro. Le passage au plein rang par décalages de \(P\) reste le même. Dans le dual du réseau fini, toutes les distances des nouvelles lignes, après la première, sont maintenant au plus \(C_1 K_N J_N^{-1/d}\). La première ligne au rang \(N\) coûte au plus \(e^{C_2N}J_N^{-1/d}\) ; si elle est nulle, la première sortie non nulle a elle aussi un prédécesseur dans l'espace antérieur. Aucune de ces bornes ne dépend de \(U\). Le déterminant de taille \(\ell=\lfloor N/(4s)\rfloor\) redonne (3).

En particulier, sous \(|r_n|\le A n^{-\gamma}\), \(0<\gamma\le1/2\), on peut prendre \(U\ll N^{1+(4s+1)(1/(2\gamma)-1)}\). Sur cet horizon polynomial, \(J_N\ll N^{d(1/2-\gamma)}\). Par exemple, pour \(\gamma=1/3\), \(s=1\), on obtient le plein rang de largeur \(\lfloor N/2\rfloor\) avant \(C N^{7/2}\). Au taux critique, (2) permet déjà \(U=O(N)\).

Pour les largeurs variables \(d\le\lfloor N/4\rfloor\), le mineur de largeur \(h\) obtenu avant \(U+s+N\) vérifie \(|\Delta|\le C_{\theta,\lambda}\theta^{N+h}K_N^{h-1}\). Les mêmes colonnes décalées donnent \(m^k\mid\Delta\) pour toute relation primitive sur les départs jusqu'à \(U+s+2N\). Comme \(h/k\le 2s+O_s(1/N)\) et \(K_N=O_{\theta,s,r}(\sqrt N)\), le module maximal est \(O_{\theta,\lambda,s,r}(K_N^{2s})\). La convergence sans taux ne donne ici aucun contrôle uniforme du rapport \(U/N\).

## Sans taux, arbitrage entre le début et le degré d'une récurrence

Supposons seulement \(r_n\to0\), \(\theta>1\) transcendante, \(\lambda\ne0\). Fixons \(s\ge1\). Si une relation primitive modulo \(m\), de degré \(t\), vaut à **tous** les départs \(N+si,\ i\ge0\), alors, pour \(N\) et \(m\) assez grands,
\[
        (N+1+t\log(2m))R_N^2\ \ge\ c_{\theta,\lambda,s}\,m^{2/s}.       \tag{4}
\]
En particulier, pour toute suite de telles relations de modules \(m_i\to\infty\), de degrés \(t_i\) et de départs \(N_i\) quelconques,
\[
         \frac{N_i+t_i\log m_i}{m_i^{2/s}}\longrightarrow+\infty.       \tag{5}
\]
La distinction entre le coût du préfixe et celui du degré précise la borne déjà obtenue en comptant les générateurs de tous les décalages depuis un départ fixe. [Borne antérieure](Indice-des-lignes-d-arrondis.md#tous-les-décalages-au-lieu-des-décimations)

**Preuve.** \(R_N>0\), car deux restes consécutifs nuls sur la queue imposeraient une base rationnelle. Choisissons une constante \(\kappa>0\) telle que \((1+\theta^s)\sqrt\kappa\le1/(e\theta)\). Prenons \(h=\lfloor\kappa m^{2/s}/R_N^2\rfloor\), assez grand pour que le plancher coûte au plus un facteur deux. Si \(t\ge h\), (4) suit directement. Sinon, les \(h\) premières augmentations de rang sur la progression fournissent un mineur \(\Delta\ne0\) avec
\[
 |\Delta|\le C_{\theta,\lambda}\theta^{N+h}
   \left(\frac{m^{1/s}}{e\theta}\right)^{h-1}.
\]
La relation donne, par les décalés de \(P\), \(m^k\mid\Delta\), où \(k=1+\lfloor(h-1-t)/s\rfloor\ge(h-t)/s\). En prenant les logarithmes et en simplifiant le terme \(h\log(m)/s\), on obtient \(h-1\le N\log\theta +(t-1)\log(m)/s + O_{\theta,\lambda}(1)\), d'où (4). Pour (5), on peut reculer le début de la relation vers la droite jusqu'au premier rang \(N'_i\equiv N_i\bmod s\) supérieur ou égal à \(\max(N_i,L)\). Alors \(0\le N'_i-N_i\le L+s\) et \(R_{N'_i}\le R_L\). Après division par \(m_i^{2/s}\), la limite inférieure est au moins \(c/R_L^2\), pour chaque \(L\) assez grand. On fait tendre \(L\) vers l'infini.

**Critère binaire sans hypothèse de vitesse.** Pour une orbite non nulle à restes tendant vers zéro, \(\theta\) est de Pisot si et seulement si, pour une suite \(j\to\infty\), il existe une relation modulo \(2^j\) avec au moins un coefficient impair, de degré \(t_j\), valable à partir de \(N_j\) à tous les rangs, et telle que
\[
                          N_j+j t_j=O(4^j).
\]
Le cas transcendant est exclu par (5) pour \(s=1\). Dans le cas algébrique, le polynôme minimal unitaire fournit une relation entière fixe sur la queue, comme expliqué ci-dessous. Le critère demande encore un mécanisme qui produise ces congruences à partir de la seule convergence des restes. S'il existe seulement des relations à degré borné en base transcendante, leurs départs doivent vérifier \(N_j/4^j\to\infty\) aux précisions où elles existent.

On peut remplacer le majorant \(j t_j\) par la somme des degrés minimaux aux niveaux \(1,\ldots,j\) sur la même queue. La [preuve par le module des décalés](Relever-une-recurrence-par-un-defaut-carre.md) donne aussi le saut exact du degré sous la forme d'un bit calculé par un filtre carré.

## Conséquence pour les deux séries signées

Sous (1), les restes appartiennent à \(\ell^3\). En effet sur \([2^j,2^{j+1})\) la somme des carrés est au plus \(A^2\), et le maximum des modules au plus \(A2^{-j\alpha/2}\) par (1) avec \(L=1\). Le produit majore la somme des cubes, et ces majorants sont sommables en \(j\).

Pour tout \(P\in\mathbb Z[X]\) non nul, posons \(u=P(S)r\), \(y=2\pi\lambda(\theta^2-1)P(\theta)\). Pour \(\chi=\pm1\),
\[
   \sin(y(\chi\theta)^n)=\chi^n\sin(2\pi(u_{n+2}-u_n)).
\]
La suite \(u\) appartient à \(\ell^3\) et tend vers zéro. Le terme linéaire télescope aux deux signes parce que \(\chi^2=1\), et le reste est absolument sommable par la majoration cubique du sinus. Ces ordonnées sont non nulles en base transcendante, et elles donnent toutes convergence conditionnelle aux deux abscisses par le théorème quadratique publié de Pisot. Elles forment, avec zéro, un sous-groupe dense, puisque \(\mathbb Z+\theta\mathbb Z\) est dense. La convergence à l'ordonnée initiale \(\pi\lambda\) reste une question distincte. [Identité aux ordonnées polynomiales](Transferts-entre-ordonnees-polynomiales.md) · [Étape de télescopage signée compilée](Pisot.lean#L2818) · [Théorème quadratique de Pisot, rappel dans Compositio](https://www.numdam.org/article/CM_1964__16__164_0.pdf#page=2)

## Portée de la borne locale

Sous (1), \(r_n\to0\). Si la base est algébrique, le théorème publié de Pisot et Vijayaraghavan donne une base de Pisot et un multiplicateur dans son corps. Pour le polynôme minimal \(P\), la suite entière \(P(S)a=-P(S)r\) tend vers zéro et s'annule sur une queue. Le rang des fenêtres de tout bloc tardif est alors au plus \(\deg P\). Ainsi, sous (1) et pour une orbite non nulle, une récurrence rationnelle d'ordre \(o(N_j)\) sur chacun de blocs de départs \([N_j,B_jN_j]\) avec \(N_j,B_j\to\infty\) **caractérise le cas de Pisot**. On peut aussi le caractériser par l'existence d'une largeur fixée \(d\) et de premiers \(p_j\to\infty\) pour lesquels les fenêtres sur de tels blocs ont un rang \(<d\) modulo \(p_j\). Dans les deux sens, \(s\) peut être fixé d'avance. [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

À largeur \(d\) fixée, les réseaux des queues entières finissent par se stabiliser, dans chaque classe de départ modulo \(s\) : ils sont emboîtés et leur indice est borné par celui des blocs. Désignons leur valeur finale dans une telle classe par \(L_*\). L'égalité avec le réseau du bloc reste une question supplémentaire. On peut en préciser l'obstacle. S'il n'existe aucun \(B'\ge B\) pour lequel l'égalité tienne à tout départ assez tardif de cette classe, il existe un **même** vecteur rationnel \(v\notin L_*^*\) et des blocs de rapports \(B_j\to\infty\) où \(v\cdot W_{n,d}\) est entier à tous les départs considérés. En effet, le dual d'un réseau d'indice \(\le C_d\), modulo \(\mathbb Z^d\), appartient à un groupe fini de dénominateur divisant \(\operatorname{ppcm}(1,\ldots,\lfloor C_d\rfloor)\). Une classe qui distingue le bloc de la queue revient donc le long d'une sous-suite. Réciproquement, de tels blocs empêchent l'égalité uniforme.
