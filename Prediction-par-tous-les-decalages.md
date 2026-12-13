# Prédire les restes d'un bloc par leurs décalages futurs

Soient \(\theta>1\) transcendant, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\), avec \(a_n\in\mathbb Z\). Supposons que, pour certains \(A>0\), \(0<\alpha\le1\) et \(M_*\), on ait
\[
 \sum_{n=s}^{s+l-1}r_n^2\le A^2(l/s)^\alpha
 \qquad(s\ge M_*,\quad 1\le l\le s). \tag{D}
\]
En particulier \(r_n=O(n^{-1/2})\) suffit. Par décomposition en blocs dyadiques, tout intervalle de départ \(s\ge M_*\) et de longueur \(\le Bs\), avec \(B\ge1\), a une énergie \(\le C A^2\log(2+B)\). [Origine de l'hypothèse](Energie-locale-de-plusieurs-progressions.md)

**Résultat sur papier.** Il existe \(b_0>0\), dépendant seulement de \(\theta\), tel que pour tout \(K\ge1\) il existe un entier \(B_K>1\) et un rang \(M_K\) tels que
\[
 \inf_{\sum_{h\ge1}|c_h|\le K}
 \sum_{M\le n<B_K M}
 \left|r_n-\sum_{h\ge1}c_hr_{n+h}\right|^2
 \ \ge\ b_0 \qquad(M\ge M_K). \tag{1}
\]
Les coefficients peuvent être complexes, avoir un support infini et être choisis à nouveau à chaque \(M\). Ils sont communs aux rangs \(n\) du bloc. La borne vaut avec
\[
 \log B_K\ll_{\theta,A,\alpha}(1+K)(\log(2+K))^{3/2}. \tag{2}
\]
La série des vecteurs décalés converge absolument en norme euclidienne sur chaque bloc fini. Par juxtaposition, pour chaque \(K\) fixé, sur \([M,N)\) le membre de gauche est au moins \(b_0\lfloor\log(N/M)/\log B_K\rfloor\) dès \(M\ge M_K\).

## Les décalages courts

Écrivons \(u=\theta^{-3}>0\) et \(U=1+K\). Nous utiliserons les blocs \([S,bS)\) à départ entier. Il existe un entier \(b\ge4\), un \(\varepsilon\in(0,1/4)\) et un rang \(S_K\) tels que, pour tout polynôme complexe \(P\) de terme constant \(1\), de longueur de coefficients \(\le U\) et de degré \(m\le\varepsilon S\),
\[
 \|P(\mathcal S)r\|_{\ell^2([S,bS))}\ge u/2 \qquad(S\ge S_K), \tag{3}
\]
où \(\mathcal S\) est le décalage d'un rang. On peut prendre \(b=O_{\theta,A,\alpha}((1+K)^{2/\alpha})\) et \(\varepsilon^{-1}=O_{\theta,A,\alpha}((1+K)^{2/\alpha})\).

Reprenons les fenêtres \(W_n=(a_{S+n+i})_{0\le i<d}\), \(d=S\), et la transformation triangulaire \(T\) de la preuve sur chaque queue. Les lignes engendrent tout \(\mathbb R^d\), car une relation réelle de récurrence entre leurs colonnes donnerait aussi une relation rationnelle (les colonnes sont entières), puis un polynôme entier non nul s'annulant en \(\theta\). Sélectionnons les \(d\) premières lignes qui augmentent le rang. Leur déterminant est un entier non nul. Il garde son module après l'application de \(P(\mathcal S_d)T\) aux fenêtres, où \(\mathcal S_d\) est le décalage tronqué en dimension \(d\). Les deux transformations sont triangulaires de diagonale un. On a \(\|P(\mathcal S_d)\|_{2\to2}\le U\). [Identité des lignes et choix des rangs](Energie-sur-chaque-queue.md#une-transformation-des-colonnes)

La norme de la première ligne transformée est \(\le C_{\theta,\lambda}U\theta^{2S}\). Pour chaque autre ligne de rang \(n\), on peut soustraire la ligne précédente de la suite multipliée par \(\theta\), car celle-ci appartient à l'espace des lignes déjà sélectionnées. Avant application de \(P(\mathcal S_d)\), l'identité télescopique donne \(\theta(r_{s+i})_{i<d}\) et un terme de norme \(O_\theta(R_S)\), avec \(s=S+n-1\) et \(R_S=\sup_{j\ge S}|r_j|\). La différence entre le décalage tronqué et \(P(\mathcal S)r\) sur la fenêtre se forme à partir des seuls \(r_{s+d},\ldots,r_{s+d+m-1}\). Sa norme est \(\le U A\varepsilon^{\alpha/2}\), par (D) et l'inégalité de convolution. Hadamard, puis la racine d'ordre \(d-1\), donnent donc, uniformément en \(P\),
\[
 \sup_{s\ge S}\|P(\mathcal S)r\|_{\ell^2([s,s+d))}
 \ge u-UA\varepsilon^{\alpha/2}-o_K(1).
\]
En effet \((C_{\theta,\lambda}U\theta^{2S})^{-1/(S-1)}/\theta\to u\) et \(UR_S\to0\). Si une telle fenêtre déborde de \([S,bS)\), son départ est \(s>(b-1)S\), et sa norme est \(\le UA((1+\varepsilon)/(b-1))^{\alpha/2}\), en appliquant (D) aux \(d+m\) entrées puis la convolution. Choisissons \(\varepsilon\) et \(b\) pour que les deux coûts soient \(\le u/8\) chacun. Cela prouve (3). Le même raisonnement traite un polynôme dont les coefficients varient avec \(S\). [Filtres complexes de longueur variable](Filtres-de-longueur-variable.md)

## Éliminer les décalages intermédiaires et lointains

Fixons une famille de coefficients de somme des modules au plus \(K\). À l'échelle \(S\), appelons intermédiaires les retards \(\varepsilon S<h\le C b S\), où \(C\ge2\) est choisi tel que \(KA C^{-\alpha/2}\le u/8\). Sur \([S,bS)\), la somme des termes de retards \(h>CbS\) a norme au plus \(KA C^{-\alpha/2}\) par (D), puisque la fenêtre décalée a longueur \(\le bS\) et son départ dépasse \(CbS\). Quelle que soit sa position, une copie de la fenêtre a norme au plus \(V=C_1 A\sqrt{\log(2+b)}\) par la décomposition dyadique. La somme des termes intermédiaires a donc norme au plus \(V\) fois la masse de leurs coefficients.

Prenons un entier \(D>\max(b,Cb/\varepsilon)\), puis un entier \(J>8KV/u\). Pour \(S_i=MD^i\), \(0\le i<J\), les ensembles de retards intermédiaires sont disjoints. À l'une de ces échelles leur masse est \(\le K/J\). Les termes courts sur ce bloc forment l'erreur \(P(\mathcal S)r\) de (3), avec \(P(z)=1-\sum_{1\le h\le\varepsilon S_i}c_hz^h\). Après soustraction des deux autres contributions il reste une norme d'au moins \(u/4\). Cela donne (1) avec \(B_K=bD^{J-1}\) et \(b_0=u^2/16\). Les choix précédents permettent \(C=O((1+K)^{2/\alpha})\), \(\log D=O(\log(2+K))\) et \(J=O((1+K)\sqrt{\log(2+K)})\), d'où (2). Dans ce calcul, les constantes implicites peuvent dépendre de \(\theta,A,\alpha\).

## Autocorrélation à tout retard

Une autre conséquence, plus précise pour un seul retard, est la suivante. Pour des constantes \(B_*,M_0>1\) et \(0<\gamma<1\), on a simultanément pour tous les \(N\ge B_*M,\ M\ge M_0\) et \(h\ge1\),
\[
 \left|\sum_{M\le n<N}r_n r_{n+h}\right|
     \le (1-\gamma)\sum_{M\le n<N}r_n^2. \tag{4}
\]
La même borne vaut si l'on omet les termes avec \(n+h\ge N\).

Pour les décalages non tronqués, (1) appliqué à \(c_h=1\) puis \(c_h=-1\), avec \(K=1\), donne sur **chaque** bloc \([S,B_1S)\) une énergie au moins \(b_0\) pour chacun des deux signes. Ici \(B_1\) est le rapport obtenu dans (1) pour \(K=1\). Fixons \(N/M\) assez grand. Pour \(h\le N/2\), juxtaposons ces blocs à partir de \(M\) jusqu'à \(N/2\). Les deux distances au carré sur \([M,N)\) sont ainsi \(\gg \log(N/M)\), aussi bien avec que sans troncature puisque les indices décalés des blocs retenus restent \(<N\). Le carré de la norme de la copie décalée dépasse l'énergie \(E\) du bloc d'au plus \(\sum_{N\le n<N+h}r_n^2\le A^2\). Pour la copie tronquée, son carré est déjà \(\le E\). L'identité de polarisation donne \(E-|\sum r_nr_{n+h}|\gg\log(N/M)\), et \(E\ll\log(N/M)\) par (D). Pour \(h>N/2\), l'énergie de la copie est \(O_A(1)\) par découpage en deux blocs au plus. L'énergie \(E\gg\log(N/M)\) suit de (1) avec tous les coefficients nuls et de la même juxtaposition. Cauchy–Schwarz donne alors (4) en augmentant \(B_*\).

En particulier, dans le polynôme spectral \(\left|\sum_{M\le n<N}r_n z^n\right|^2\), tous les coefficients de Fourier d'indice non nul sont séparés du coefficient d'indice zéro en valeur absolue d'une même proportion. Le retard testé peut varier avec les données. Le corollaire algébrique de l'écart de corrélation pour des combinaisons finies à coefficients réels de somme des modules \(\le1\) est compilé sous le nom de `Pisot.correlation_gap_of_sum_abs_le_one`. [Lemme Lean](Pisot.lean#L1895)

## Alternative sans hypothèse de vitesse sur les restes

Les assertions qualitatives (1) et (4) restent vraies sous la seule hypothèse que
\[
 \lim_{t\downarrow0}\,\limsup_{s\to\infty}
 \sum_{n=s}^{s+\lfloor ts\rfloor} r_n^2=0. \tag{NC}
\]
Cette condition équivaut à la disparition de l'énergie sur toute suite de fenêtres de départ \(s_j\to\infty\) et de longueur \(o(s_j)\), par monotonie et extraction diagonale. Elle permet une majoration uniforme de l'énergie sur \([s,2s)\) pour \(s\) assez grand. En effet, pour un \(t>0\) fixé assez petit, toutes les fenêtres de longueur \(\lfloor ts\rfloor+1\) sur la queue ont énergie au plus un. Un nombre borné de telles fenêtres, avec des départs successifs, recouvre \([s,2s)\). La majoration \(O(\log(2+B))\) pour les fenêtres de longueur \(\le Bs\) en découle.

Dans la preuve de (3), à \(K\) fixé, (NC) rend d'abord arbitrairement petite l'énergie du bord de longueur \(m\le\varepsilon S\) pour \(\varepsilon\) assez petit, uniformément sur la queue. Ensuite, pour une fenêtre débordante, le rapport de la longueur d'entrée au départ vaut au plus \((1+\varepsilon)/(b-1)\) et peut être rendu arbitrairement petit à son tour. Pour les décalages lointains dans la preuve de (1), ce rapport est au plus \(1/C\). Ces trois choix précèdent celui de \(M_K\). Le coût \(V\) des termes intermédiaires reste borné pour \(b\) fixé. Cela démontre (1). Dans la preuve de (4), les énergies sur des fenêtres de longueur au plus deux fois leur départ restent uniformément bornées, ce qui termine aussi le raisonnement. Les bornes explicites (2) et (5) utilisent la vitesse de décroissance de (D).

En particulier toute orbite transcendante candidate vérifie l'alternative suivante. Soit il existe une suite d'intervalles \(J_j=[M_j,M_j+o(M_j))\) avec \(M_j\to\infty\) et \(\sum_{J_j}r_n^2\ge c>0\), soit les objections à la prédiction (1) et (4) valent pour tous les budgets fixés. Dans le premier cas, si la série signée converge, chaque \(J_j\) porte pour chacun des deux signes une masse \(\gg1/R_{M_j}\), répartie en \(\gg1/(R_{M_j}\omega_{M_j})\) groupes, où \(\omega_M\) est le module de Cauchy sur la queue. En effet \(\sum_{J_j}|s_n|\ge2\sum_{J_j}r_n^2/R_{M_j}\), le déséquilibre signé est \(\le\omega_{M_j}\) et chaque groupe contribue au plus \(\omega_{M_j}\). Les interstices de changement de récurrence ne sont pas nécessaires pour cette alternative. [Argument de compensation et autre localisation](Recollement-des-recurrences-locales.md)

## Prédiction par un filtre fixe sur la demi-droite

Soient \(c_h\in\mathbb C\), \(h\ge1\), avec \(\sum_h|c_h|<\infty\), et \(e_n=r_n-\sum_{h\ge1}c_hr_{n+h}\). Posons \(T(k)=\sum_{h\ge k}|c_h|\). Sur papier, chacune des deux conditions suivantes implique \(e\notin\ell^2\).

1. L'énergie de l'orbite sur les blocs dyadiques est bornée, \(\sup_{s\ge1}\sum_{s\le n<2s}r_n^2<\infty\).
2. Le filtre vérifie \(\sum_{k\ge1}T(k)^2<\infty\). Ici aucune hypothèse de répartition de l'énergie n'est requise. En particulier \(\sum_{h\ge1}\sqrt h\,|c_h|<\infty\) suffit, par l'inégalité triangulaire dans \(\ell^2\) appliquée aux vecteurs \((1_{k\le h})_k\).

Pour la preuve, fixons \(d=M\). Sur une fenêtre de départ \(s\ge M\), appliquons la matrice triangulaire \(I-\sum_{1\le h<M}c_h\mathcal S_M^h\) au vecteur des \(M\) restes. Notons \(v_{M,s}\) le résultat. Cette matrice a déterminant un et norme au plus \(U=1+\sum|c_h|\). La même sélection de lignes entières que dans (3), avant de rétablir les termes de bord, donne
\[
 \liminf_{M\to\infty}\ \sup_{s\ge M}\|v_{M,s}\|_2\ \ge\ \theta^{-3}.
\]
En effet \(1\le C U\theta^{2M}(\theta\sup_s\|v_{M,s}\|_2+C_\theta U R_M)^{M-1}\), où \(R_M=\sup_{j\ge M}|r_j|\). La différence avec la fenêtre des vrais \(e_n\), à la coordonnée \(i\) commençant à zéro, est une somme sur \(h\ge M-i\). Sa norme est au plus \(R_M(\sum_{k=1}^M T(k)^2)^{1/2}\). Sous la seconde condition, elle tend vers zéro uniformément en \(s\). Il suffit même que ce dernier majorant ait une limite inférieure nulle.

Sous la première condition, notons \(C^2\) le majorant dyadique. Pour un seul décalage \(h\), les entrées manquantes forment une fenêtre de longueur \(\min(h,M)\) et de départ \(s+\max(h,M)\), donc de norme au plus \(C\). En séparant \(h<H\) et \(h\ge H\), le coût du bord est au plus \(R_M\sqrt H\sum|c_h|+C T(H)\). Faire tendre \(M\) puis \(H\) vers l'infini termine la comparaison. Dans les deux cas, un résidu \(\ell^2\) aurait une norme tendant uniformément vers zéro sur toutes les fenêtres de départ \(s\ge M\), ce qui contredit le déterminant.

Le résultat vaut aussi pour les ajustements successifs de préfixes. Sous la première condition, pour chaque \(K<\infty\),
\[
 \lim_{N\to\infty}\ \inf_{\sum|c_h|\le K}
 \sum_{0\le n<N}\Big|r_n-\sum_{h\ge1}c_hr_{n+h}\Big|^2=+\infty .
\]
Sans aucune restriction sur l'orbite au-delà de celles du début de la note (\(\theta\) transcendant et \(r_n\to0\)), la même conclusion vaut avec le budget \(\sum_{k\ge1}T(k)^2\le K^2\) sur les filtres. En effet, si les erreurs totales restaient bornées sur une suite de préfixes croissants, on extrairait des coefficients convergeant coordonnée par coordonnée. Le filtre limite garde le budget par le lemme de Fatou, y compris pour le budget sur les queues par deux applications successives. Pour chaque \(n\), la contribution des retards \(h>H\) est majorée uniformément par \(K\sup_{j>n+H}|r_j|\), qui tend vers zéro. Le résidu du filtre limite serait donc dans \(\ell^2\) par passage à la limite sur chaque préfixe fixé. Cette preuve qualitative laisse ouvert le cas du seul budget \(\ell^1\) pour une orbite d'énergie dyadique non bornée.

Pour le budget \(\sum_h|c_h|\le1\), une preuve distincte par multiplicateurs de Fourier donne la divergence de l'erreur cumulée sur les préfixes sans hypothèse d'énergie. Elle fournit même un critère équivalent à « \(\theta\) est un nombre de Pisot » lorsque \(\lambda\ne0\) et \(r_n\to0\). Le cas général d'un budget fixé strictement supérieur à un et d'une énergie dyadique non bornée reste ouvert ici. [Prédicteurs contractants et sinus](Predicteurs-contractants-et-sinus.md)

## Combien coûte une prédiction sur un préfixe ?

Soit \(K_N\) l'infimum de \(\sum_h|c_h|\) sous la condition que l'erreur quadratique totale sur \([0,N)\) soit strictement inférieure à \(b_0\). Alors, pour \(N\) assez grand,
\[
 K_N\gg {\log N\over(\log\log N)^{3/2}}. \tag{5}
\]
En effet, le seuil \(S_K\) de (3) peut être pris de l'ordre de \(M_*+C_{\theta,\lambda,A,\alpha}(1+K)^{2/\alpha}\). La contribution de bord est \(O_\theta(UA S^{-\alpha/2})\) par (D) au rang \(l=1\), et pour borner le facteur de déterminant il suffit que \(S\gg_{\theta,\lambda}1+\log U\). Aucun des arguments suivants n'augmente ce seuil sur le rang initial. Prenons \(M=\lfloor\sqrt N\rfloor\) et \(K=c\log N/(\log\log N)^{3/2}\) avec \(c>0\) assez petit. Alors \(M\ge S_K\) et \(B_KM\le N\) par (2). L'inégalité (1) prouve (5).

L'interpolation exacte sur un préfixe de longueur fixée est possible. En effet, si les colonnes \((r_{n+h})_{0\le n<N}\), \(h\ge1\), ne remplissaient pas \(\mathbb R^N\) par combinaisons linéaires, un polynôme réel non nul \(P\) annulerait la suite des restes sur la queue. Le polynôme réel \((X-\theta)P\) annulerait alors la suite entière \(a\) sur la queue. Une relation rationnelle non nulle existerait par l'argument de rang des colonnes entières et imposerait l'algébricité de \(\theta\). Ainsi \(K_N\) est fini et (5) mesure une contrainte effective sur les coefficients de l'interpolation.

## Coefficients périodiques et série à l'ordonnée initiale

L'inégalité (1) subsiste si chaque classe \(n\bmod q\) a ses propres coefficients \(c_{n\bmod q,h}\), avec \(q\) fixé et \(\sum_h|c_{j,h}|\le K\) pour chaque classe \(j\). Les constantes peuvent désormais dépendre de \(q\). Voici les adaptations pour justifier cette liberté dans le choix du prédicteur.

Sélectionnons les premières lignes indépendantes parmi \(W_{qj}\) seulement. Elles engendrent encore tout \(\mathbb R^d\), car une relation réelle donnerait des coefficients rationnels, et après division par \(\lambda\theta^{S+qj}\) et passage à la limite le polynôme rationnel s'annulerait en \(\theta\). Remplaçons \(T\) par \(T_q=(I-\theta^{-q}\mathcal S_d^q)^{-1}\), qui est une somme finie. Pour la différence de deux fenêtres séparées de \(q\) indices, ce télescopage donne \(\theta^q(r_{s+i})_{i<d}\), à un bord de norme \(\le R_S\sqrt{q/(1-\theta^{-2q})}\) près. Plus précisément, si \(L_i=\lfloor(d-1-i)/q\rfloor\), le terme de bord en position \(i\) est \(-\theta^{-qL_i}r_{s+i+q(L_i+1)}\). La norme de la première fenêtre transformée par \(T_q\) reste \(O_{\theta,\lambda,q}(\theta^{S+d})\) par somme géométrique.

Pour les retards courts, la matrice qui agit ensuite sur chaque fenêtre est triangulaire de diagonale un. Sur sa ligne \(i\), le coefficient du retard \(h\) vaut \(-c_{(S+i)\bmod q,h}\) quand \(i+h<d\). Elle est commune à toutes les fenêtres sélectionnées, leurs départs étant congrus modulo \(q\). Sa norme est \(\le1+\sum_h\max_j|c_{j,h}|\le1+qK\), par la décomposition en diagonales décalées. La même estimation contrôle les termes manquants de la convolution aux bords. La preuve de (3) se poursuit avec \(U=1+qK\) et \(u=\theta^{-q-2}\). Pour les retards intermédiaires et lointains on utilise la masse \(\sum_h\max_j|c_{j,h}|\le qK\). Cela donne (1), (2) et (5) avec les constantes modifiées.

Supposons finalement périodique \(p_n=\chi^n(-1)^{a_n}\), où \(\chi\in\{-1,1\}\). Pour \(s_n=\sin(\pi\lambda(\chi\theta)^n)\), on a \(s_n/\pi=p_nr_n+O(|r_n|^3)\). Sur \([M,B_KM)\), pour \(K\) fixé, l'erreur cubique et chacune de ses copies futures ont une norme \(O_{K,q}(R_M^2)\), uniformément en leur retard, par (D). Après multiplication par \(p_n\), le prédicteur appliqué aux sinus agit donc sur les restes avec coefficients \(c_hp_np_{n+h}\), périodiques en \(n\), à une erreur de norme \(O_{K,q}((1+K)R_M^2)\) près. L'inégalité (1) s'applique ainsi aux sinus, avec une minoration positive et des constantes dépendant de \(q\), pour chaque budget \(K\) fixé. Déduire l'existence d'un tel prédicteur de la seule convergence d'une série signée demeure ouvert.

À l'ordonnée déplacée \(2\pi\lambda(\theta-1)\) et pour la base positive \(\theta\), (D) suffit pour obtenir la convergence conditionnelle d'une telle orbite transcendante, si elle existe. En effet, sur un bloc dyadique \(\sum |r_n|^3\le R_M\sum r_n^2=O(M^{-\alpha/2})\), donc \(r\in\ell^3\) et \(\Delta r\in\ell^3\). Le terme de sinus vaut \(\sin(2\pi(r_{n+1}-r_n))\). Sa partie linéaire télescope, son reste est sommable, et la classification publiée de la convergence absolue exclut celle-ci en base transcendante. [Critère du projet à l'ordonnée déplacée](Recherche.md#construction-à-une-autre-ordonnée) · [Théorèmes de Pisot et classification des multiplicateurs](https://doi.org/10.4153/CMB-2006-010-9)
