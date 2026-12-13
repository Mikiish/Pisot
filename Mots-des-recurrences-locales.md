# Mots entiers d'une récurrence locale

Soient \(\theta>1\), \(\lambda\ne0\), \(a_n\in\mathbb Z\) et \(r_n=\lambda\theta^n-a_n\). On note \(S\) le décalage et \(L(U)\) la somme des modules des coefficients d'un polynôme. Pour \(P\in\mathbb Z[X]\) de degré \(d\) avec \(P(\theta)\ne0\), posons \(w=P(S)a\). Une seule sortie de la valeur zéro donne déjà une borne sur le reste après une lacune. En comparant deux mots entiers de \(w\), on obtient une contrainte à tous les départs. Les conclusions ci-dessous sont démontrées sur papier. [Première sortie après une lacune](Lacunes-des-accords.md#un-reste-forcé-après-la-lacune)

## Détermination du successeur

Prenons \(G\in\mathbb R[X]\) unitaire, \(F=(X-\theta)G\), \(h=\deg F\) et \(C=L(PF)\). On a
\[
 F(S)w_n=-(PF)(S)r_n .
\]
Si \(|r_i|\le\varepsilon\) aux rangs \(i=n,\ldots,n+d+h\), alors \(|F(S)w_n|\le C\varepsilon\). Supposons \(2C\varepsilon<1\). Pour deux départs satisfaisant cette hypothèse, l'égalité des \(h\) premières lettres de \(w\) entraîne l'égalité de la suivante. En effet, puisque \(F\) est unitaire, la différence des deux valeurs de \(F(S)w\) est alors la différence entière des deux successeurs, de module strictement inférieur à \(1\).

**Sur une queue.** Si \(\sup_{i\ge m}|r_i|\le\varepsilon\), tous les mots de \(h\) lettres de \(w\) de départ \(\ge m\) sont distincts. Deux mots égaux imposeraient de proche en proche deux queues identiques. Or \(w_n=\lambda P(\theta)\theta^n+O(\varepsilon L(P))\) sur cette queue, donc \(w_n\) y est non borné et ne peut devenir périodique. En particulier, tout intervalle de \(h+1\) lettres contient une lettre non nulle, puisque deux mots nuls consécutifs de longueur \(h\) sont impossibles.

Posons \(N=\lfloor\log_\theta(1/(2|\lambda P(\theta)|))\rfloor\) et \(A=2+2\varepsilon L(P)\). De \(m\) à \(N\), les lettres sont des entiers de module au plus \(1/2+\varepsilon L(P)\), donc l'alphabet comporte au plus \(A\) lettres. Il vient
\[
 \max(0,N-m-h+2)\le A^h . \tag{1}
\]
Le choix réel de \(G\) peut dépendre de \(P\). La longueur du multiple et le degré autorisé interviennent séparément dans (1). [Longueur réduite pour une base de Salem](Temoins-de-Salem.md)

**Sur un seul intervalle.** Supposons seulement \(|r_i|\le\varepsilon\) pour \(m\le i\le b\), et posons \(J=b-d\). Si deux mots de longueur \(h\) de départs \(m\le u<v\le J-h+1\) coïncident, l'égalité se propage jusqu'à \(w_J=w_{J-(v-u)}\). Chaque application du test de successeur lit des restes d'indice au plus \(J+d=b\). Or cette égalité implique
\[
 |\lambda P(\theta)|\theta^J(1-\theta^{-(v-u)})\le 2\varepsilon L(P).
\]
Ainsi, sous la seule condition terminale \(|\lambda P(\theta)|\theta^J(1-\theta^{-1})>2\varepsilon L(P)\), tous ces mots sont distincts et (1) vaut avec \(\min(N,J)\) à la place de \(N\). Cela donne un test fini même si l'on ignore tous les restes postérieurs à \(b\).

## Un horizon uniforme pour les polynômes à peu de racines extérieures

Soit \(P\in\mathbb Z[X]\) de degré \(d\ge1\). Notons \(k\) le nombre de ses racines de module \(>1\), **multiplicités comprises**, \(s=d-k\), et \(\mathcal M(P)=|p_d|\prod_{P(\alpha)=0}\max(1,|\alpha|)\) sa mesure de Mahler. Pour tout \(T\ge2\), posons \(\rho=(T-1)/(T+1)\). Il existe \(G\in\mathbb R[X]\) unitaire tel que
\[
 L(PG)\le (1+T)2^k\mathcal M(P),\qquad 1+\deg G\le H_s(T):=\lceil64(s+1)^4\rho^{-s}\rceil. \tag{2}
\]
Le polynôme \(P\) peut avoir des racines multiples et son coefficient dominant est quelconque.

**Le quotient par le facteur intérieur et unitaire.** Soit \(U\) le produit unitaire des facteurs linéaires de \(P\) associés aux racines de module \(\le1\), avec leurs multiplicités. Il est réel par conjugaison. Pour \(s>0\), notons \(v_n\in\mathbb R^s\) les coordonnées de \(X^n\bmod U\) dans la base \(1,X,\ldots,X^{s-1}\). Les \(s\) premiers vecteurs forment la base canonique. Pour \(n\le N\), chaque coordonnée de \(v_n\) a module au plus \(2^s(N+s)^s\).

En effet, chaque suite de coordonnées vérifie la récurrence de polynôme \(U\). Sa série génératrice a pour dénominateur \(U^*(z)=z^s U(1/z)=\prod(1-\alpha z)\). Pour la coordonnée \(i\), numérotée à partir de zéro, le numérateur est la troncature de \(z^iU^*(z)\) aux degrés \(<s\), par les \(s\) conditions initiales. Sa longueur est au plus \(2^s\). Le coefficient de rang \(n\) de \(1/U^*\) a module au plus \(\binom{n+s-1}{s-1}\), en développant les \(s\) facteurs géométriques. La borne annoncée en découle.

**Croissance du volume.** Pour \(n\ge s\), posons \(K_n=\operatorname{conv}\{\pm v_0,\ldots,\pm v_{n-1}\}\). Le volume de \(K_s\) vaut \(2^s/s!\). Si \(v_n\notin T K_n\), une forme linéaire \(u\) vérifie \(\max_{K_n}u=1\) et \(u(v_n)>T\). Le translaté \((1-\rho)v_n+\rho K_n\) est contenu dans \(K_{n+1}\) par convexité. Comme \((1-\rho)T-\rho=1\), on a \(u>1\) sur ce translaté et il est disjoint de \(K_n\). Ainsi \(\operatorname{vol}(K_{n+1})\ge(1+\rho^s)\operatorname{vol}(K_n)\).

Si cela se produit à chaque rang de \(s\) à \(N-1\), le cube de côté \(2^{s+1}(N+s)^s\) qui contient \(K_N\) impose
\[
 (N-s)\log(1+\rho^s)\le s^2\log 2+s^2\log(N+s)+\log(s!).
\]
Pour \(N=H_s(T)\), le membre de gauche est au moins \(N\rho^s/4\ge16(s+1)^4\), puisque \(N\ge2s\). Celui de droite est au plus \(13(s+1)^3\) pour \(s\ge1\), en utilisant \(\rho^{-1}\le3\) et \(N+s\le 130(s+1)^4 3^s\).

**Polynôme obtenu.** Il existe donc \(s\le n<N\) et des réels \(g_j\) tels que \(v_n=\sum_{j<n}g_jv_j\) et \(\sum_{j<n}|g_j|\le T\). Le polynôme unitaire \(W=X^n-\sum_{j<n}g_jX^j\) a longueur \(\le1+T\) et est divisible par \(U\). Le facteur extérieur \(P/U\), qui contient le coefficient dominant de \(P\), a longueur \(\le 2^k\mathcal M(P)\). Ainsi \(G=W/U\) donne (2). Pour \(s=0\), prendre \(G=1\) suffit.

**Un exemple où aucun horizon polynomial ne suffit.** Prenons \(P_R=\prod_{R<p<2R}\Phi_p\), sur les nombres premiers \(p\) de cet intervalle, et notons \(t\) leur nombre. Ce polynôme a mesure de Mahler \(1\), toutes ses racines sont unitaires et son degré vaut \(d=\sum_p(p-1)\asymp Rt\), où \(t\sim R/\log R\) par le théorème des nombres premiers. Pour chaque entier \(l\), soit \(x_l\) la moyenne sur \(p\) des moyennes de \(\omega^l\) sur les racines primitives \(p\)-ièmes. La moyenne interne vaut \(1\) si \(p\mid l\), et \(-1/(p-1)\) sinon. Ainsi \(x_0=1\) et \(|x_l|\le1/4\) pour \(R\) assez grand et \(1\le l<R^{t/4}\), car un tel entier est divisible par moins de \(t/4\) des nombres premiers considérés. Si un multiple unitaire \(X^n-\sum_{j<n}c_jX^j\) de \(P_R\) a longueur \(\le3\), diviser son identité aux racines par \(\omega^n\) puis moyenner donne \(1=\sum_{j<n}c_jx_{j-n}\), avec \(x_{-l}=x_l\). Comme \(\sum|c_j|\le2\), il faut \(n\ge R^{t/4}\ge\exp(c\sqrt{d\log d})\) pour un \(c>0\) absolu. Ce témoin concerne le coût du multiple dans (2). [Théorème des nombres premiers](https://dlmf.nist.gov/27.2#E3)

## Exclusion et portée du test

Si \(r_n\to0\), fixons des bornes \(B,k_0\) sur la mesure de Mahler et le nombre de racines extérieures. Pour chaque \(T\ge2\) **fixé**, choisissons \(m\) pour avoir \(\sup_{i\ge m}|r_i|\le\varepsilon=[3(1+\theta)(1+T)2^{k_0}B]^{-1}\). Ce choix est commun à toute la famille pour ce \(T\). Comme \(L(P)\le2^dB\), les formules (1) et (2) entraînent \(N\le m+H_d(T)+(2+2^{d+1}B\varepsilon)^{H_d(T)}\). Par conséquent, si \(P_j\) parcourt cette famille, \(d_j\to\infty\), \(P_j(\theta)\ne0\) et \(|P_j(\theta)|\to0\), on obtient
\[
 \limsup_j\frac{\log\log\log(1/|P_j(\theta)|)}{d_j}
 \le \log\frac{T+1}{T-1}.
\]
En effet, \(\log\log N\le\log H_d(T)+O_{T,B,k_0,\theta,\lambda,m}(\log(2d))\) quand \(N\) est grand, et la définition de \(N\) change le numérateur par \(o(1)\). Faire tendre \(T\) vers l'infini donne un membre de gauche **nul**. Ainsi une seule suite de polynômes avec les mêmes bornes \(B,k_0\) et une limite supérieure strictement positive **exclut toute orbite à \(r_n\to0\), pour chaque \(\lambda\ne0\)**. Le terme général exclut alors les séries \(\sum_n\sin(y(\pm\theta)^n)\) pour tout \(y\ne0\), en prenant \(\lambda=y/\pi\) et les arrondis aux plus proches entiers.

**Lacunes d'accords.** Si \(P(S)a\) est nul pendant \(\ell\) rangs consécutifs après \(m\), on a \(\ell\le h\le H_d(T)\). Ici \(\theta\) désigne la base transcendante de la progression de la note liée, donc \(P(\theta)\ne0\) pour tout polynôme local non nul. Les indices \(M,L\) sont comptés en pas de cette progression et \(\sup_{i\ge M}|r_i|\) porte sur les restes de cette même progression. Sur une lacune d'accords de longueur \(K\sqrt M\le L\le M\), ce polynôme a \(\ell\ge L/8\) et \(d\ll M/L\). Supposons que ces polynômes locaux aient une mesure de Mahler et un nombre de racines extérieures uniformément bornés. Comme \(\log L\gg\log M\), leurs degrés tendent vers l'infini. La borne \(\log \ell\le d\log((T+1)/(T-1))+O(\log(2d))\) pour tout \(T\) fixé donne \(\log L=o(d)\). Ainsi \(L=o(M/\log M)\). [Polynôme d'une lacune d'accords](Lacunes-des-accords.md#un-polynôme-de-petite-taille-sur-une-lacune)

Au taux critique \(\sup_{i\ge M}|r_i|=O(M^{-1/2})\), le prédicteur quadratique sur une plage donne la borne plus forte \(L\ll(M^2/\log M)^{1/3}\) sous la seule borne uniforme de mesure de Mahler. [Énergie minimale sur une plage](Energie-minimale-sur-une-plage.md)

Le critère impose une approximation de \(\theta\) par une famille arithmétique déterminée. Cette note ne construit pas de base transcendante qui viole sa borne. Les polynômes minimaux des nombres de Salem dans un intervalle borné satisfont (2) avec \(k=1\). Cela seul ne fournit pas de limite transcendante, encore moins la vitesse demandée. La construction de Liouville par recouvrement donne déjà des exemples sans aucun germe, par un argument indépendant. [Construction d'une base excluant toute orbite](Approximations-rationnelles.md#une-base-de-liouville-qui-exclut-toute-orbite-tendant-vers-les-entiers)

Un test plus fin pour un polynôme candidat consiste à minimiser \(L((X-\theta)PG)\) sur les \(G\in\mathbb R[X]\) unitaires d'un degré fixé. C'est un programme linéaire en les coefficients de \(G\) et les majorants de chaque module. Un seul choix certifié de \(G\) suffit pour appliquer (1) avec l'horizon effectivement obtenu, y compris si \(P\) sort de la famille (2).
