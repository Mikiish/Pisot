# Une innovation rationnelle aux places réelle et premières

Soient \(a_n\) des entiers, \(\Delta a_n=a_{n+1}-a_n\), \(c\ge2\) entier et \(p\mid c\) premier. Considérons la suite rationnelle
\[
 G_n=\Delta^2 a_n-\frac{c(\Delta a_n)^2}{1+c a_n}.
\]
Le dénominateur est premier à \(p\), y compris quand \(p\mid a_n\). On peut donc calculer \(G_n\bmod p^k\) à tout rang. Pour un germe de Boyd positif \(a_n=\lambda\theta^n+O(1)\), \(\theta>1,\lambda>0\), son innovation \(I_n=a_{n+2}-a_{n+1}^2/a_n\) vérifie
\[
 G_n-I_n=\frac{(\Delta a_n)^2}{a_n(1+c a_n)}
         =\frac{(\theta-1)^2}{c}+O(\theta^{-n}).
\]
Ainsi pour tout \(t\ge1\) fixé, \(\Delta_t G_n=G_{n+t}-G_n\) et \(\Delta_t I_n\) diffèrent d'une suite exponentiellement petite. L'identité rationnelle ci-dessus est compilée sur tout corps sous les deux hypothèses de non-annulation des dénominateurs. L'estimation asymptotique est sur papier. [Identité vérifiée dans Lean](Pisot.lean#L2699)

## Des périodes du second membre aux récurrences des entiers

**Lemme sur papier.** Supposons que \(G_{n+T_j}\equiv G_n\bmod p^j\) pour tout \(n\ge b_j\), avec \(T_j\ge1\). Posons \(c_p=p\) pour \(p\) impair et \(c_2=4\). Alors, avec \(S\) le décalage, le polynôme unitaire
\[
 P_k(X)=\prod_{j=1}^k(X^{c_p T_j}-1)
\]
vérifie \(P_k(S)a_n\equiv0\bmod p^k\) pour tout \(n\ge B_k=\max_{j\le k} b_j\). Les périodes peuvent être choisies indépendamment d'un niveau au suivant.

Fixons la précision \(k\). À partir d'un état formel \((X,Y)\) au rang \(n\), le passage au rang suivant est donné modulo \(p^k\) par l'application polynomiale
\[
 (X,Y)\longmapsto
 \left(Y,\ 2Y-X+G_n+c(Y-X)^2\sum_{\ell=0}^{k-1}(-cX)^\ell\right).
\]
On a utilisé l'inverse de \(1+cX\) dans \((\mathbb Z/p^k\mathbb Z)[X]\). Les valeurs de \(G\) sont des coefficients fixés. Notons \(\Phi_{n,h}\) la composition de \(h\) transitions depuis le rang \(n\).

Modulo \(p\), la transition est affine, de partie linéaire \(A=\left(\begin{smallmatrix}0&1\\-1&2\end{smallmatrix}\right)\), avec \((A-1)^2=0\). Sur un bloc de \(T_i\) pas, la partie linéaire devient \(A^{T_i}=1+T_i(A-1)\). En coordonnées homogènes la matrice \(M\) du bloc vérifie donc \((M-1)^3=0\), quel que soit le terme de translation. À partir de \(b_i\) ce bloc affine se répète modulo \(p\). Par le binôme en caractéristique \(p\), \(M^{c_p}=1\). Pour \(h_i=c_pT_i\), l'identité \(\Phi_{n,h_i}(X,Y)=(X,Y)\) modulo \(p\) est ainsi une égalité **des coefficients**. Dans Lean, le [lemme de retour pour une différence seconde forcée](Pisot.lean#L2676) vérifie pour les suites le multiple \(p^2T_i\), suffisant aussi pour les conclusions de croissance ci-dessous.

Soit \(R_{i,n}(X,Y)\) la valeur de \(P_i(S)a_n\) obtenue en partant de l'état formel au rang \(n\), avec \(R_{0,n}=X\). On a
\[
 R_{i,n}=R_{i-1,n+h_i}\circ\Phi_{n,h_i}-R_{i-1,n}.
\]
Par récurrence, pour \(n\ge B_i\), les coefficients de \(R_{i-1,n+h_i}\) sont divisibles par \(p^{i-1}\). La composition avec \(\Phi_{n,h_i}\), identique à l'état initial modulo \(p\), les conserve donc modulo \(p^i\). D'autre part \(R_{i-1,n+h_i}=R_{i-1,n}\bmod p^i\) coefficient par coefficient, puisque toutes les entrées futures de \(G\) utilisées à ces deux départs sont congruentes modulo \(p^i\). Cela prouve l'induction. Il reste à évaluer en \((a_n,a_{n+1})\).

## Ce que ces périodes imposent au rapport du germe

Écrivons \(\kappa_p(k)\) pour la plus petite valeur de \(b+T\) donnant une période \(T\ge1\) après le rang \(b\) pour \(G\bmod p^k\), et \(+\infty\) si aucune ne convient.

**Critère à un premier, démontré sur papier.**

1. Si \(a_n=\lambda\theta^n+o(1)\), \(\lambda\ne0,\ \theta>1\), alors \(\theta\) est de Pisot si et seulement si \(\kappa_p(k)=O(p^{2k})\) pour un premier \(p\mid c\). En base de Pisot, on a même \(\kappa_p(k)=O(p^k)\) pour chacun de ces premiers.
2. Pour un germe de Boyd \(u\) de rapport \(>1\), prenons \(G\) sur **le germe initial** \(a=u\). Si \(\kappa_p(k)=O(p^{2k})\) pour un premier \(p\mid c\) et si \(\Delta_t I_n\to0\) à un pas fixé \(t\), alors le germe est récurrent sur une queue et \(\theta\) est de Pisot. Ainsi, sur un germe non récurrent, le contrôle à ce premier exclurait d'un coup tous les pas de la reformulation de Pisot–Vijayaraghavan. La période modulaire peut dépendre de \(k\), et elle est testée avant de choisir le pas réel \(t\).
3. Pour une suite entière quelconque \(a_n=\lambda\theta^n+O(1)\), si \(\kappa_p(k)=o(p^{2k})\) pour un premier \(p\mid c\), alors \(a\) est linéairement récurrente sur une queue. Cela s'applique sans condition de limite sur ses innovations.

**Preuve.** Sous la borne \(O(p^{2k})\), le lemme donne \(B_k+\deg P_k=O(p^{2k})\) par somme géométrique. Pour une matrice de Hankel \(H_m=(a_{i+j})_{i,j<m}\), prenons pour chaque ligne \(i\) un niveau \(k_i=\max(0,\lfloor\tfrac12\log_p(i/C)\rfloor)\) pour \(i>0\), et \(k_0=0\). La constante \(C\) assure \(B_{k_i}+\deg P_{k_i}\le i\) lorsque \(k_i>0\). Remplaçons la ligne \(i\) par la combinaison prescrite par \(P_{k_i}\) des lignes \(i-\deg P_{k_i},\ldots,i\). En ordre décroissant, la transformation conserve le déterminant car chaque polynôme est unitaire. Les entrées de la nouvelle ligne sont divisibles par \(p^{k_i}\). Il en résulte pour tout déterminant non nul
\[
 \log|\det H_m|\ge \log(p)\sum_{i<m}k_i\ge\tfrac12m\log m-O(m).
\]
Si les restes tendent vers zéro, l'extraction du signal de rang un et Hadamard donnent \(|\det H_m|^{2/m}=o(m)\). Les déterminants sont donc finalement nuls. Le critère de Kronecker donne une récurrence rationnelle sur la queue, dont le polynôme annule \(\theta\) en divisant par \(\theta^n\) et en passant à la limite. Le théorème de Pisot pour une base algébrique conclut. Dans l'autre sens, la récurrence unitaire des arrondis en base de Pisot donne les bornes \(O(p^k)\) pour leurs périodes avec préfixes ; l'expression de \(G\) les conserve puisque le dénominateur est inversible. [Deux estimations du déterminant et périodes de la matrice compagnon](Periodes-modulaires.md#un-critère-sur-un-seul-premier) · [Classification algébrique publiée](https://doi.org/10.4153/CMB-2006-010-9)

Pour l'assertion 2, posons \(d_n=u_{n+t}-u_n\). La limite réelle des différences d'innovations donne \(d_n=\lambda(\theta^t-1)\theta^n+o(1)\). **Les mêmes** \(P_k\) annulent \(d\bmod p^k\) sur les mêmes queues, par commutation avec \(S^t-1\). Appliquons l'argument de Hankel aux entiers \(d_n\). La récurrence obtenue pour \(d\) implique déjà celle de \(u\) en multipliant son polynôme par \(X^t-1\). [Inversion sur les suites bornées](Germes-et-decalages.md#un-test-sur-les-innovations-pour-une-orbite-de-multiplicateur-déplacé)

Pour l'assertion 3, \(B_k+\deg P_k=o(p^{2k})\). Pour chaque \(C>0\), la borne \(B_k+\deg P_k\le C p^{2k}\) vaut donc à partir d'un certain \(k\). La précédente extraction donne
\[
 \liminf_{\det H_m\ne0,\ m\to\infty}
 \frac{|\det H_m|^{2/m}}{m}\ \ge\ (e C p^2)^{-1}
\]
s'il y a une infinité de ces tailles. Ici le facteur \(e^{-1}\) vient de \(\log((m-1)!)=m\log m-m+o(m)\) et le facteur \(p^{-2}\) de la partie entière. Comme \(C\) est arbitraire, le quotient tendrait vers l'infini. Un reste borné donne au contraire \(|\det H_m|^{2/m}=O(m)\). La nullité finale des déterminants fournit directement la récurrence. En particulier, pour un rapport quelconque, l'hypothèse \(O(p^{(2-\varepsilon)k})\) à un seul premier suffit.

Les minorations de valuations s'additionnent pour les premiers distincts divisant le même \(c\). Si \(\kappa_p(k)=O(p^{k/\alpha_p})\) pour chacun des premiers considérés, le coefficient de \(m\log m\) dans le minorant devient \(\sum_p\alpha_p\). Un total strictement supérieur à \(1/2\) suffit avec des restes bornés ; un total égal à \(1/2\) suffit si les restes tendent vers zéro ou pour le germe initial sous l'hypothèse \(\Delta_t I_n\to0\).

## Quand les périodes ne sont connues qu'à certaines précisions

Soit \(v_n=\mu\theta^n+o(1)\) une suite entière, \(\mu\ne0\), \(\theta>1\). Posons \(R_M=\sup_{n\ge M}|v_n-\mu\theta^n|\). Supposons que pour \(1\le j\le k\), \(v\) satisfasse à partir du rang \(B_k\) une relation unitaire modulo \(p^j\) de degré \(D_j\). Dans les deux premières applications ci-dessus, on prend respectivement \(v=a\) et \(v=(S^t-1)u\). Les relations proviennent dans les deux cas du calcul de \(G\) sur la suite initiale.

**Critère sporadique, sur papier.** Si \(\theta\) est transcendante, alors nécessairement
\[
 \frac{B_k+\sum_{j=1}^k D_j}{p^{2k}}\longrightarrow+\infty
\]
sur toute suite de précisions \(k\to\infty\) pour lesquelles on dispose de telles relations. En particulier, il suffit pour conclure que \(\theta\) est de Pisot de trouver, à des précisions arbitrairement grandes, une seule période \(T_k\) de \(G\bmod p^k\) après \(b_k\), avec \(b_k+k^2T_k=O(p^{2k})\). En effet, la même période vaut à chaque niveau inférieur, d'où les relations de degrés \(D_j=jc_pT_k\) sur la queue commune \(B_k=b_k\).

**Preuve.** Si \(\theta\) est transcendante, les lignes \(W_n=(v_n,\ldots,v_{n+m-1})\), \(n\ge M\), engendrent \(\mathbb Q^m\). Toute relation rationnelle commune entre leurs colonnes donnerait, après division par \(\theta^n\), un polynôme annulateur de \(\theta\). Pour \(M\) assez grand, partons de \(W_M\ne0\) et retenons à chaque fois la première ligne indépendante des précédentes. Son prédécesseur appartient à l'espace déjà engendré. Sa distance à cet espace est au plus \((1+\theta)\sqrt m\,R_M\), par soustraction de \(\theta\) fois son prédécesseur. Le déterminant \(\delta\ne0\) des \(m\) lignes retenues vérifie ainsi
\[
 |\delta|\le C_{\theta,\mu}\theta^{M+m}
                 \big((1+\theta)\sqrt m\,R_M\big)^{m-1}.
\]
Cette borne est uniforme en \(M,m\), puisque la norme du premier vecteur se majore par une somme géométrique. [Détail du choix des lignes](Indice-des-lignes-d-arrondis.md#un-petit-déterminant-sans-borne-sur-la-position-de-sa-dernière-ligne)

Pour \(M\ge B_k\), la relation unitaire modulo \(p^j\) exprime chaque colonne d'indice \(\ge D_j\) à l'aide des \(D_j\) premières. La forme de Smith de la matrice carrée montre qu'au plus \(D_j\) de ses facteurs invariants ont une valuation \(<j\). Ainsi
\[
 v_p(\delta)\ \ge\ \sum_{j=1}^k(m-D_j)_+
                  \ \ge\ km-\sum_{j=1}^k D_j .
\]
Prenons \(M=\max(k,B_k)\) et \(m=p^{2k}\). Si \(M+\sum D_j=O(m)\) sur une sous-suite, la minoration donne \(\log|\delta|\ge km\log p-O(m)\). Dans la majoration, \(\sqrt m=p^k\) et \(M=O(m)\). Après division par \(m\) et soustraction de \(k\log p\), il resterait une quantité minorée uniformément et majorée par \(O(1)+(1-1/m)\log R_M\to-\infty\). Une erreur identiquement nulle sur une queue donnerait d'emblée \(\theta=v_{n+1}/v_n\) rationnel.

**Le seuil pour la condition cubique qui donne une série signée.** Si \(z_n=v_n-\mu\theta^n\) appartient à \(\ell^s\), \(2<s<\infty\), on peut remplacer \(p^{2k}\) par \(p^{2sk/(s-2)}\) dans le critère sporadique précédent. En effet, pour toute ligne retenue après la première, l'inégalité de Hölder donne
\[
 \|W_n-\theta W_{n-1}\|_2
 \le (1+\theta)m^{1/2-1/s}\|z\|_{\ell^s([M,\infty))}.
\]
En prenant \(m=\lceil p^{2sk/(s-2)}\rceil\), le facteur en \(m\) vaut \(p^k(1+o(1))\), tandis que la norme de la queue tend vers zéro. Le même déterminant donne la contradiction. En particulier, si \(\Delta_t I\in\ell^3\), l'inversion sur \(\ell^3\) donne \(z\in\ell^3\) pour \(v=(S^t-1)u\). Il suffit donc de \(\kappa_p(k)=O(p^{6k})\) à tous les niveaux, ou de \(b_k+k^2T_k=O(p^{6k})\) à des niveaux arbitrairement grands, pour exclure **tous** ces pas sur un germe non récurrent. Dans le premier cas on choisit des périodes à chaque niveau, ce qui donne \(B_k+\sum_{j\le k}D_j=O(p^{6k})\) par deux sommes géométriques. La portée pour la série signée est l'exclusion de la construction à l'ordonnée \(2\pi\lambda(\theta^t-1)(\theta^2-1)\) par cette condition cubique. [Démonstration du transfert à la série signée](Germes-et-decalages.md#un-test-sur-les-innovations-pour-une-orbite-de-multiplicateur-déplacé)

**Au taux critique, la taille des périodes peut être arbitraire.** Supposons seulement \(\liminf_{M\to\infty}\sqrt M\,R_M<\infty\). Alors, si \(G\) est finalement périodique modulo des puissances arbitrairement grandes d'un seul premier \(p\mid c\), la base \(\theta\) est de Pisot. Fixons en effet \(k\) et une relation de degré fini \(D_k\) au-delà de \(b_k\). À ce niveau, le même argument donne \(p^{k(m-D_k)}\le|\delta|\). Prenons \(m=M\to\infty\) sur une suite où \(\sqrt M\,R_M\le A\), avec \(A>0\) indépendant de \(k\). La majoration du déterminant, à la racine \(m\)-ième, donne \(p^k\le\theta^2(1+\theta)A\) sous l'hypothèse transcendante. Ceci borne \(k\) indépendamment de \(D_k,b_k\).

Sur un germe non récurrent, la périodicité finale de \(G(u)\) à toutes ces précisions exclut donc tout pas \(t\) tel que \(\Delta_t I_n=O(n^{-1/2})\). En effet l'erreur de \(v=(S^t-1)u\) est alors elle-même \(O(n^{-1/2})\), par l'inversion de \((\theta-S)^2\) dont les coefficients décroissent exponentiellement. On peut utiliser les mêmes majorations sur tous les rangs futurs. [Identité d'inversion](Germes-et-decalages.md#un-test-sur-les-innovations-pour-une-orbite-de-multiplicateur-déplacé)

### Un test sur la différence seconde entière, avec des modules variables

En divisant directement la suite filtrée par \(q\), on peut supprimer le facteur \(\log q\) associé à \(T_q+2\) dans le premier test de cette section. Le résultat vaut aussi pour les congruences données par un polynôme quelconque et tient compte de la somme des modules de ses coefficients. [Critère renforcé](Divisibilite-des-combinaisons-d-arrondis.md#ce-quimpose-la-convergence-des-différences-dinnovations)

On peut aussi employer une seule suite d'entiers, \(w_n=\Delta^2u_n\), et changer librement de module. Sur un germe non récurrent, supposons \(\Delta_t I_n\to0\) à un pas fixé. Si \(w\bmod q\) admet une période \(T_q\) à partir de \(b_q\) pour des entiers \(q\ge2\) arbitrairement grands, il est nécessaire que
\[
 \frac{b_q+(T_q+2)\log q}{q^2}\longrightarrow+\infty .
\]
Sous \(\Delta_t I\in\ell^s\), \(s>2\), le même énoncé vaut avec \(q^{2s/(s-2)}\) au dénominateur. Le module \(q\) peut être premier ou composé. En effet, sur la queue, \((S^{T_q}-1)(S-1)^2\) annule \(u\) et donc \(v=(S^t-1)u\) modulo \(q\). Pour \(M=\max(b_q,\lceil\log q\rceil)\), la division des colonnes par cette relation unitaire de degré \(D=T_q+2\) donne \(q^{(m-D)_+}\mid\delta\). Concrètement on retranche aux colonnes d'indice \(\ge D\), en ordre décroissant, la combinaison des colonnes précédentes prescrite par la relation. Les deux bornes archimédiennes s'appliquent avec \(m=\lceil q^2\rceil\) ou \(m=\lceil q^{2s/(s-2)}\rceil\). Si le quotient affiché restait borné le long d'une sous-suite, la perte \(D\log q\) et le coût de la première ligne y seraient \(O(m)\), tandis que la norme de la queue imposerait la même contradiction qu'au-dessus.

Au taux \(\liminf\sqrt M\,R_M<\infty\) pour \(v\), même une période et une prépériode arbitrairement longues donnent \(q\le\theta^2(1+\theta)\liminf\sqrt M\,R_M\). Ainsi, sur un germe non récurrent avec \(\Delta_t I_n=O(n^{-1/2})\), la différence seconde entière de **la suite initiale** est apériodique sur toute queue modulo chaque entier \(q\) assez grand. On obtient cette conclusion en fixant \(q\) puis en laissant \(m=M\to\infty\) aux rangs qui réalisent la limite inférieure.

## Réaliser un mot modulaire sur une véritable orbite

Tout mot périodique prescrit pour \(G\bmod q\) peut se réaliser sur un germe de rapport de Pisot, dès que tous les premiers divisant \(q\ge2\) divisent \(c\). En particulier une liste finie de valeurs prescrites modulo \(q\) peut être prolongée périodiquement et réalisée. Les périodes et le rapport peuvent dépendre du mot.

En effet, au rang où la valeur prescrite est \(g\), la transition sur \((a_n,a_{n+1})\bmod q\) est une bijection. À partir du successeur \((Y,Z)\), on retrouve
\[
 X=\frac{2Y+cY^2-(Z-g)}{1+c(Z-g)}\pmod q,
\]
par l'identité \(Z-g=(2Y-X+cY^2)/(1+cX)\). Le dénominateur est une unité. Sur une période complète du mot prescrit, on a donc une permutation finie des états. En itérant depuis un état quelconque, on obtient un mot périodique d'entiers modulo \(q\), de période \(L\), qui réalise le second membre.

Choisissons un entier \(D\ge3\) divisible par \(q\), puis des entiers initiaux strictement positifs avec ces \(L\) résidus. Prolongeons par \(a_{n+L}=D a_{n+L-1}+a_n\). Le mot modulo \(q\) se répète. Pour \(L\ge2\), Rouché sur le cercle unité montre que \(X^L-DX^{L-1}-1\) possède exactement \(L-1\) racines à l'intérieur. Sa racine extérieure est réelle et \(>D\) ; le polynôme est irréductible, car un facteur unitaire sans cette racine aurait son terme constant entier de module strictement inférieur à un, alors que le terme constant du produit vaut \(-1\). Pour \(L=1\) on obtient la base entière \(D+1\). La solution positive croissante sur la queue s'écrit donc \(\lambda\theta^n+O(\rho^n)\) pour un \(\lambda>0,\rho<1\). Les innovations tendent vers zéro. À partir d'un multiple de \(L\) assez tardif, ces entiers forment bien un germe de Boyd et donnent le mot de \(G\) voulu dès son premier rang. Ce résultat explique pourquoi un calcul sur une seule précision ou un seul préfixe laisse ouverte la classification du rapport. [Construction connexe à parité prescrite](Periodes-modulaires.md#parité-nulle-et-périodes-arbitraires-modulo-4)

## Calcul sur deux germes de Boyd

On a pris \(c=30\) pour tester la même suite rationnelle aux trois premiers. Le tableau donne, pour le mot de longueur \(16384\) aux rangs \(0\le n<16384\), le minimum de \(b+T\) parmi les égalités vérifiées sur tout le suffixe disponible. À précision \(p^k\) fixée, c'est un minorant pour une éventuelle queue périodique infinie.

| Germe | \(p\) | \(k=1\) | \(k=2\) | \(k=3\) | \(k=4\) |
|---|---:|---:|---:|---:|---:|
| \(E(7,15)\) | 2 | 16372 | 16378 | 16380 | 16381 |
| | 3 | 16375 | 16380 | 16381 | 16382 |
| | 5 | 16375 | 16382 | 16382 | 16383 |
| \(E(5,17)\) | 2 | 3 | 5 | 7 | 9 |
| | 3 | 8 | 24 | 72 | 216 |
| | 5 | 24 | 120 | 600 | 3000 |

Pour \(E(5,17)\), la récurrence \(a_{n+2}=4a_{n+1}-2a_n\) est certifiée dans le projet. À chaque précision du tableau, la paire d'état au début du suffixe minimal se répète exactement après la période trouvée, donc ces douze minima valent aussi pour le mot infini. Pour \(E(7,15)\), le calcul ne décide pas la périodicité finale. [Récurrence certifiée](Pisot.lean) · [Programme et paramètres](verifier_periodes_innovations_boyd.py)

~~~powershell
python -X utf8 verifier_periodes_innovations_boyd.py --longueur 16384 --coefficient 30
~~~
