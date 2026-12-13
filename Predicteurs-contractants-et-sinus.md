# Prédire les restes et les sinus avec une somme de coefficients de module total au plus un

Soient \(\theta>1\) transcendant, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\) avec \(a_n\in\mathbb Z\). L'existence d'un tel couple est l'hypothèse ouverte de cette note. On écrit \(S u_n=u_{n+1}\) et on utilise uniquement des décalages strictement futurs. Les résultats ci-dessous sont démontrés sur papier.

Pour une suite \(u\) tendant vers zéro, posons
\[
 D_N(u)=\inf_{\sum_{h\ge1}|c_h|\le1}\ \sum_{n=0}^{N-1}
    \left|u_n-\sum_{h\ge1}c_hu_{n+h}\right|^2 .
\]
Les coefficients peuvent être complexes, avoir un support infini et changer avec \(N\). Pour l'orbite supposée ci-dessus, **\(D_N(r)\to+\infty\)**, sans hypothèse de vitesse sur \(r_n\) ou sur ses énergies dyadiques.

La même conclusion vaut pour \(u_n=\sin(2\pi\lambda(\chi\theta)^n)\), \(\chi=\pm1\), donc à l'ordonnée doublée. À l'ordonnée initiale \(u_n=\sin(\pi\lambda(\chi\theta)^n)\), elle vaut en particulier si la parité des \(a_n\) est finalement automatique dans une base entière \(k\ge2\).

En laissant maintenant \(\theta>1\) quelconque et en gardant \(\lambda\ne0,\ r_n\to0\), on obtient même l'équivalence
\[
 \sup_N D_N(r)<\infty\quad\Longleftrightarrow\quad
 \sum_n r_n^2<\infty\quad\Longleftrightarrow\quad \theta\text{ est un nombre de Pisot}.
\]
En effet, le théorème analytique ci-dessous fournit un entier \(h\) tel que \((1-S^h)^2r\in\ell^2\) dès que les \(D_N(r)\) sont bornés. Cette suite donne des erreurs de carré sommable pour le multiplicateur \(\lambda(1-\theta^h)^2\ne0\) à la même base. Le théorème quadratique publié de Pisot impose alors que \(\theta\) soit un nombre de Pisot. Réciproquement, pour une telle base tout multiplicateur dont les restes tendent vers zéro donne une décroissance géométrique de ces restes. Enfin, si \(r\in\ell^2\), les coefficients tous nuls suffisent pour borner les \(D_N(r)\). Cette démonstration de l'équivalence utilise uniquement le lemme analytique et les théorèmes publiés. [Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Classification des multiplicateurs par Kwapisz](https://doi.org/10.4153/CMB-2006-010-9)

## Un filtre qui donnerait un résidu de carré sommable

Supposons \(u\in c_0\) et \(\sup_N D_N(u)<\infty\). On peut extraire d'ajustements sur des préfixes croissants une suite \(c\) convergeant coordonnée par coordonnée, de somme des modules au plus un. Pour \(n\) fixé, dans toutes les prédictions la somme des termes de retard \(h>H\) est majorée en module par \(\sup_{j>n+H}|u_j|\). En passant à la limite sur chaque préfixe fixé, il vient donc \(e=(1-f(S))u\in\ell^2\), où \(f(z)=\sum_{h\ge1}c_h z^h\). Réciproquement, un tel filtre fixe borne tous les \(D_N(u)\).

Si \(f=0\) ou si \(f\) est un monôme, \(1-f\) est déjà un polynôme de terme constant un. S'il y a au moins deux coefficients non nuls, choisissons leurs indices \(a<b\), posons \(d=b-a\), \(\delta=\min(|c_a|,|c_b|)>0\) et prenons \(\eta=(c_b/|c_b|)/(c_a/|c_a|)\). Dans la série de \(f\), on peut extraire la paire \(\delta(c_a/|c_a|)z^a(1+\eta z^d)\). Les coefficients restants ont une somme de modules au plus \(1-2\delta\). Sur le cercle unité, avec \(Q(z)=1-\eta z^d\), on obtient
\[
 1-|f(z)|\ \ge\ \delta(2-|1+\eta z^d|)
 =\delta\,\frac{|Q(z)|^2}{2+|1+\eta z^d|}
 \ \ge\ \frac{\delta}{4}|Q(z)|^2 .
\]
Ainsi \(G_m=Q^2(1+f+\dots+f^{m-1})\) a un module au plus \(4/\delta\) sur ce cercle pour tout \(m\). Le cas \(|f(z)|=1\) donne directement \(Q(z)=0\).

L'opérateur \(G_m(S)\) sur \(\ell^2(\mathbb N)\) a donc norme au plus \(4/\delta\). Cela suit de Parseval en prolongeant la suite par zéro sur les indices négatifs, puis en restreignant le résultat de la convolution aux indices positifs ou nuls. La somme des modules des coefficients de \(f^m\) est au plus un et ses retards sont au moins \(m\), donc \(\|f(S)^m u\|_\infty\le\sup_{j\ge m}|u_j|\to0\). Dans l'identité
\[
 G_m(S)e=Q(S)^2u-Q(S)^2 f(S)^m u ,
\]
le membre de gauche reste borné dans \(\ell^2\) et le membre de droite converge coordonnée par coordonnée vers \(Q(S)^2u\). Le lemme de Fatou donne \(Q(S)^2u\in\ell^2\). On a ainsi obtenu un polynôme de terme constant un qui envoie \(u\) dans \(\ell^2\).

Appliqué à \(u=r\), ceci contredit le déterminant formé par des lignes indépendantes d'entiers \(a_n,\ldots,a_{n+M-1}\). Plus précisément, pour chaque polynôme \(P\) de terme constant un, les fenêtres de \(P(S)r\) de largeur \(M\) et de départ \(s\ge M\) ont un supremum de normes de limite inférieure au moins \(\theta^{-3}\). Pour un degré fixé, les termes de bord sont \(O_P(\sup_{j\ge M}|r_j|)\). Ceci prouve l'affirmation sur \(D_N(r)\). Pour les suites abstraites, l'exposant deux du facteur \(Q^2\) joue un rôle effectif. Même avec deux masses strictement positives aux pas 1 et 2, le premier écart peut avoir une énergie infinie. [Preuve du critère de déterminant](Prediction-par-tous-les-decalages.md#prédiction-par-un-filtre-fixe-sur-la-demi-droite) · [Contre-modèle à coefficients positifs](Limite-du-premier-ecart-pour-un-filtre-contractant.md)

## Retrouver les restes à partir des sinus

Pour toute suite **réelle** \(u\in c_0\) telle que les \(D_N(u)\) soient bornés, la preuve précédente donne un entier \(h\ge1\) avec \((1-S^h)^2u\in\ell^2\). En effet, on peut prendre la partie réelle de chaque coefficient du prédicteur, ce qui diminue ou conserve le budget et l'erreur. Avec deux coefficients non nuls, on a alors \(\eta=\pm1\). Prendre \(h=2d\) rend \((1-X^h)^2\) divisible par \(Q^2\). Dans le cas du monôme réel \(c z^a\) avec \(|c|<1\), l'inverse géométrique donne \(u\in\ell^2\) par l'identité télescopique. Pour \(c=\pm1\), le choix \(h=2a\) convient. Tout multiple de \(h\) convient encore.

Pour un tel \(h\), on a aussi \((1-S^h)u\in\ell^4\). Considérons chaque progression de pas \(h\) et écrivons \(v_j=u_{j+1}-u_j\) sur cette progression réindexée. Par sommation par parties dans \(\sum_{j=0}^N v_j^3(u_{j+1}-u_j)\), en notant \(X_N=\sum_{j=0}^N v_j^4\), on obtient
\[
 X_N\le 2\|u\|_\infty\|v\|_\infty^3+
       3\|u\|_\infty\|\Delta v\|_2\sqrt{X_N}.
\]
En effet \(|v_j^3-v_{j-1}^3|\le\tfrac32|v_j-v_{j-1}|(v_j^2+v_{j-1}^2)\). Ceci borne \(X_N\). Pour toute fonction \(F\) de classe \(C^2\) près de zéro, le développement de Taylor au point médian de trois valeurs successives de la suite, c'est-à-dire en \(u_{n+h}\), majore \(|(1-S^h)^2 F(u)_n|\) par une constante fois
\[
 |(1-S^h)^2u_n|+|u_{n+h}-u_n|^2+|u_{n+2h}-u_{n+h}|^2 .
\]
Cette différence seconde appartient donc à \(\ell^2\) sur la queue.

Appliquons cela à \(F=\arcsin\). Pour \(u_n=\sin(\pi\lambda(\chi\theta)^n)\), on a exactement \(\arcsin(u_n)=\pi p_n r_n\) dès que \(|r_n|<1/2\). Si \(p_n\) est finalement périodique, remplaçons \(h\) par un multiple de sa période et du pas déjà trouvé. Il viendrait \((1-S^h)^2r\in\ell^2\), en contradiction avec le critère polynomial. À l'ordonnée \(2\pi\lambda\), l'identité devient \(\arcsin(u_n)=2\pi\chi^nr_n\) sur la queue. Le pas peut toujours être choisi pair, ce qui donne la conclusion pour chaque orbite candidate à cette ordonnée.

On peut aussi traiter les changements de signe d'énergie finie. Supposons que, pour un entier \(q\ge1\) et chacun de ses multiples \(h\ge1\),
\[
 \sum_{\{n:p_{n+h}\ne p_n\}} (r_n^2+r_{n+h}^2)<\infty .
\]
Il suffit de choisir le pas \(h\) commun comme ci-dessus. En effet, \(p_{n+h}(1-S^h)^2(pr)_n\) diffère de \((1-S^h)^2r_n\) uniquement par les termes d'extrémité \((p_{n+h}p_n-1)r_n\) et \((p_{n+h}p_{n+2h}-1)r_{n+2h}\), dont les carrés sont sommables. En conséquence, si \(D_N(u)\) était borné à l'ordonnée initiale d'une orbite transcendante, il existerait \(h_0\ge1\) tel que **pour chaque multiple** \(h\) de \(h_0\) l'énergie des changements \(p_{n+h}\ne p_n\), pondérée par \(r_n^2+r_{n+h}^2\), serait infinie.

Sur un préfixe, la même comparaison donne plus précisément
\[
  \sum_{\substack{0\le n<N\\p_{n+h}\ne p_n}}(r_n^2+r_{n+h}^2)
        \ \gg_{\theta,\lambda,h}\ \log\log N .
\]
En effet, \((1-S^h)^2r\) est lui-même une erreur d'approximation entière du multiplicateur non nul \(\lambda(1-\theta^h)^2\). Son énergie jusqu'à \(N-h\) est minorée en double logarithme, tandis que \((1-S^h)^2(pr)\) a une norme quadratique finie. [Minoration de l'énergie sur un préfixe](Energie-double-logarithme.md)

Enfin, si \(b_n=(-1)^{a_n}\) est finalement \(k\)-automatique, prenons un prolongement automatique de sa queue et notons \(L\) la taille de son \(k\)-noyau. Si les \(D_N(u)\) étaient bornés, on aurait \(A(S)v\in\ell^2\) pour \(A=(1-X^h)^2\) et \(v=\arcsin(u)/\pi\). Pour \(d=k^j>L\deg A\), au moins \(\deg A+1\) colonnes \(b_{d\ell+i}\), \(i\) dans un même ensemble \(I\subset[0,d)\), coïncident pour tout \(\ell\) assez grand. Les monômes \(X^i\), \(i\in I\), sont liés modulo \(A\) sur \(\mathbb Q\). Il existe donc des entiers \(c_i\) non tous nuls pour lesquels \(C=\sum_{i\in I}c_iX^i\) est divisible par \(A\). Ainsi \(C(S)v\in\ell^2\). Aux rangs \(d\ell\), la valeur absolue de \(C(S)v\) coïncide sur la queue avec celle de \(P(S)r\), où \(P(X)=\sum_{i\in I}c_i\chi^iX^i\). Or cette dernière suite sur la progression fournit des erreurs de carré sommable pour le multiplicateur non nul \(\lambda P(\theta)\) en base \(\theta^d\), elle-même transcendante. Le théorème quadratique de Pisot exclut cette possibilité. [Critère antérieur sur les angles principaux](Parite-automatique-et-compensation.md#récurrences-rationnelles-pour-les-angles-principaux) · [Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

La seule convergence d'une série réelle ne saurait fournir un tel filtre par un argument portant uniquement sur ses sommes partielles. Par exemple, plaçons \(j^{-1/2},-j^{-1/2}\) aux deux rangs \(2^j,2^j+1\), \(j\ge2\), et zéro ailleurs. La série converge et sa série des modules diverge. Pour chaque \(h\ge1\) fixé, sur la queue on a \((1-S^h)^2u_{2^j+1}=-j^{-1/2}\). La différence seconde a donc une énergie infinie pour tout \(h\) et le lemme analytique impose \(D_N(u)\to\infty\), comme pour les restes de l'orbite candidate. Pour la série de sinus, il reste à exploiter le lien entre les angles successifs et les entiers \(a_n\). Pour des blocs de rapport fixé et des budgets de coefficients supérieurs à un, on dispose d'autres bornes sous une hypothèse sur l'énergie locale. [Bornes sur des blocs](Prediction-par-tous-les-decalages.md)
