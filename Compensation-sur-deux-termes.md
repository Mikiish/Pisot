# Une compensation sur deux termes consécutifs

## Un produit de trois distances à la base carrée

Soient \(x\in\mathbb R\), \(|x|>1\), \(\lambda\ne0\) et \(\lambda x^m=k_m+r_m\) avec \(k_m\in\mathbb Z\) et \(r_m\to0\). Au rang \(n\), écrivons \(a=r_{2n}, b=r_{2n+1}, c=r_{2n+2}\), et posons
\[
U_n=c-a,\qquad V_n=b,\qquad W_n=b-a-c .
\]
Pour tout \(t\in\mathbb R\),
\[
\sin(t(b-a))+\sin(t(c-b))
=\sin(tc)-\sin(ta)
-4\sin(tU_n/2)\sin(tV_n/2)\sin(tW_n/2). \tag{1}
\]
En effet, les deux expressions de la forme somme ou différence de deux sinus ont le facteur \(2\sin(t(c-a)/2)\). La différence des cosinus restants vaut \(-2\sin(tb/2)\sin(t(b-a-c)/2)\).

**Vérifié en Lean.** Les lemmes \(\texttt{Pisot.sin_double_sub_pair}\) et \(\texttt{Pisot.sum_sin_double_sub_pairs}\) donnent (1) à l’échelle \(t=2\) et sa somme exacte sur les \(2N\) premiers termes pour toute suite réelle. L’échelle générale s’obtient en appliquant les lemmes à \(v_m=tr_m/2\). Les théorèmes compilés `Pisot.converges_sin_increments_of_summable_pair_products` et `Pisot.converges_at_shifted_ordinate_of_summable_pair_products` donnent aussi la convergence des sommes partielles dans l’ordre naturel sous \(\sum_n|U_nV_nW_n|<\infty\), puis son application aux ordonnées \(2\pi k\lambda(x-1)\). [Déclarations et impressions des axiomes](Pisot.lean)

**Déduction sur papier.** La série \(\sum_m\sin(t(r_{m+1}-r_m))\) converge si et seulement si la série des produits à droite de (1) converge dans son ordre naturel. Les termes \(\sin(tc)-\sin(ta)\) télescopent. Pour un nombre impair de termes, le dernier sinus ajouté tend vers zéro.

Posons \(\beta=x^2\), \(P_1(X)=X^2-1\), \(P_2(X)=X\), \(P_3(X)=X-1-X^2\), et \(\mu_i=\lambda P_i(x)\). Les nombres \(U_n,V_n,W_n\) représentent respectivement \(\mu_i\beta^n\) modulo les entiers. Ils tendent tous vers zéro. Si \(t=2\pi k\) avec \(k\in\mathbb Z\), les sinus des accroissements sont ceux de la série initiale à l’ordonnée \(y=2\pi k\lambda(x-1)\). Même les signes du produit de trois sinus peuvent être lus sur les phases géométriques. La somme des trois corrections entières est \(2(k_{2n+1}-k_{2n})\), donc paire.

En particulier, la condition multiplicative
\[
\sum_{n\ge0}\prod_{i=1}^{3}\|\mu_i\beta^n\|_{\mathbb Z}<\infty \tag{2}
\]
entraîne la convergence à **toutes** les ordonnées \(2\pi k\lambda(x-1)\). Elle équivaut à la convergence absolue de la série des produits de (1) pour chaque \(k\ne0\), car \(\sin(tu/2)\sim tu/2\) en zéro et les trois représentants sont finalement les restes les plus proches. Si \(|x|\) est transcendant, toute ordonnée ainsi obtenue pour \(k\ne0\) donne une convergence conditionnelle, par la classification publiée. La réalisation de (2) par une telle orbite reste ouverte. [Pisot, chap. IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

Il existe aussi un critère signé au même endroit. Si \(\sum_n |U_nV_nW_n|(U_n^2+V_n^2+W_n^2)<\infty\), la série des accroissements converge pour un \(t\ne0\) si et seulement si \(\sum_n U_nV_nW_n\) converge, et alors elle converge pour tout \(t\). En effet, la correction au premier terme \(-t^3 U_nV_nW_n/2\) dans (1) est absolument sommable par Taylor. L’hypothèse est satisfaite, en particulier, si \(r\in\ell^5\).

La relation avec le critère à un seul accroissement est exacte au degré trois,
\[
U_nV_nW_n=-\big[ab(b-a)+bc(c-b)\big].
\]
Le critère absolu antérieur entraîne donc (2) par l’inégalité triangulaire. Le modèle ci-dessous montre que la réciproque échoue pour des suites réelles. En outre, la convergence à une ordonnée \(y\) entraîne celle à \(x^j y\) pour tout \(j\in\mathbb Z\), par translation de la série. Ainsi (2) donne un ensemble dense d’ordonnées à l’abscisse initiale, car le pas des multiples de \(2\pi\lambda(x-1)x^j\) tend vers zéro lorsque \(j\to-\infty\).

## Une obstruction lorsque le petit facteur change avec le rang

Pour les trois facteurs, la [preuve par deux longueurs de progressions](Couverture-par-un-nombre-fini-de-multiplicateurs.md) donne l'algébricité dès que leur minimum est \(O(\beta^{-\alpha n})\) avec \(\alpha>0\), sans hypothèse sur le choix du facteur. Pour \(\alpha>1\), une des puissances \(\beta,\beta^2,\beta^3\) est rationnelle. Les arguments plus anciens ci-dessous donnent des preuves distinctes sous des hypothèses supplémentaires. La comparaison avec les réduites de \(x\) traite aussi la seule sommabilité du produit et exclut deux abscisses transcendantes explicites, \(w\) et \(w+\sqrt2\). [Preuve par les changements de quotient](Retours-de-trois-couleurs.md) · [Comparaison rationnelle et algébrique](Approximations-et-trois-facteurs.md)

**Lemme sur papier.** Soient \(\beta>1,\ q\ge1,\ \nu_1,\ldots,\nu_q\in\mathbb R\setminus\{0\}\). Écrivons \(\delta_n=\min_i\|\nu_i\beta^n\|_{\mathbb Z}\) et
\[
D_q=\max_{1\le h,k\le q}\frac{h+k}{\gcd(h,k)}.
\]
Si \(\delta_n=o(\beta^{-(D_q-1)n})\), il existe \(1\le h\le q\) tel que \(\beta^h\in\mathbb Q\). Pour \(q\ge2\), \(D_q=2q-1\), atteint par les pas \(q-1,q\). Pour \(q=1\), \(D_1=2\).

**Preuve.** Étiquetons chaque rang par un indice réalisant le minimum. Dans \([n,n+q]\), deux rangs \(m,m+h\), avec \(1\le h\le q\), portent une même étiquette \(i\). Soient \(A,B\) les entiers les plus proches de \(\nu_i\beta^m,\nu_i\beta^{m+h}\). Comme les \(\nu_i\) appartiennent à une famille finie sans zéro, \(|A|\asymp\beta^n\) uniformément pour \(n\) grand. Le rationnel positif \(R_n=B/A\) a un dénominateur \(O(\beta^n)\) et
\[
|R_n-\beta^h|
\le \frac{\delta_{m+h}+\beta^h\delta_m}{|A|}
=o(\beta^{-D_q n}).
\]
Choisissons pareillement \(R_{n+1}\), de pas \(k\). Si \(g=\gcd(h,k)\), les nombres \(R_n^{k/g}\) et \(R_{n+1}^{h/g}\) sont tous deux à \(o(\beta^{-D_q n})\) de \(\beta^{hk/g}\). Leurs exposants restent bornés. Si ces rationnels différaient, leur écart vaudrait au moins l’inverse du produit de leurs dénominateurs, donc serait \(\gg\beta^{-(h+k)n/g}\). Cette minoration est incompatible avec l’estimation précédente à tous les rangs assez grands. Les racines réelles positives \(R_n^{1/h}\) coïncident donc d’un rang au suivant. Leur limite est \(\beta\), ce qui donne la rationalité annoncée.

**Application.** Avec les trois multiplicateurs de (2), \(\min(|U_n|,|V_n|,|W_n|)=o(\beta^{-4n})\) impose que \(x^{2h}\) soit rationnel pour un \(h\le3\). En présence de l’orbite initiale, \(|x|\) est alors de Pisot par le théorème publié pour les bases algébriques. Tous les conjugués de \(|x|\) ont le même module puisque \(|x|^{2h}\in\mathbb Q\). La condition de Pisot force donc **\(|x|\) entier**. Pour les deux seuls facteurs \(V_n,W_n\), le seuil suffisant est \(o(\beta^{-2n})\). Ces estimations visent le facteur le plus petit à chaque rang. La sommabilité du produit (2) autorise des décroissances beaucoup plus lentes. [Théorème de Pisot–Vijayaraghavan, énoncé de Kwapisz](https://doi.org/10.4153/CMB-2006-010-9)

À base transcendante il y a même **au plus un** couple \((n,i)\) tel que \(\mu_i\beta^n\in\mathbb Q\). En effet ces nombres ont la forme \(\lambda (X^{2n}P_i(X))|_{X=x}\). Les polynômes correspondant à deux couples distincts ne sont jamais proportionnels sur \(\mathbb Q\), d’après leurs supports et leurs décalages. Comme aucun ne s’annule en \(x\), deux valeurs rationnelles fourniraient une équation polynomiale entière non triviale pour \(x\). Cela exclut sur une orbite transcendante la répétition de compensations exactes de ce type.

**Seuil amélioré pour deux ou trois multiplicateurs, sans restriction sur les étiquettes.** Pour \(q\in\{2,3\}\), il suffit que \(\delta_n=O(\beta^{-\alpha n})\) avec \(\alpha>q-1\) pour obtenir \(\beta^h\in\mathbb Q\) pour un \(1\le h\le q\). Choisissons \(L\) tel que \(q+(q-1)/L<1+\alpha\). Dans \([n,n+qL+q]\), prenons une paire de même étiquette à distance \(h<q\) s’il en existe. On obtient comme précédemment \(R_n=\beta^h+O_L(\beta^{-(1+\alpha)n})\) et un dénominateur \(O_L(\beta^n)\).

En l’absence d’une telle paire, chaque sous-mot de longueur \(q\) contient les \(q\) couleurs une fois. Le mot se répète au pas \(q\) sur la fenêtre. Une même couleur permet donc de former une chaîne de \(L\) quotients au pas \(h=q\). Ils sont égaux, dès que \(n\) est grand, puisque deux rationnels distincts auraient un écart \(\gg_L\beta^{-2n}\), alors que \(1+\alpha>2\). Si leur valeur réduite est \(P/Q\), les extrémités de la chaîne sont des entiers \(A\) et \(A(P/Q)^L\). Ainsi \(Q^L\mid A\). Le dénominateur de ce \(R_n\) est donc \(O_L(\beta^{n/L})\).

Comparons à nouveau deux fenêtres consécutives en prenant les puissances \(k/g,h/g\) comme ci-dessus. Si leurs deux pas sont \(<q\), l’exposant du produit des dénominateurs est au plus \(2\) pour \(q=2\), et \(3\) pour \(q=3\). Si un seul pas vaut \(q\), l’exposant est au plus \(q+(q-1)/L\). Si les deux valent \(q\), il est au plus \(2/L\). Ces exposants sont tous \(<1+\alpha\). L’égalité des rationnels comparés et la rationalité d’une puissance suivent. Pour \(q=2\), le nombre d’or et les multiplicateurs \(1,2\) illustrent le cas limite. Les distances y sont \(O(\beta^{-n})\) par la trace, et aucune puissance positive de ce nombre n’est rationnelle.

## Toute vitesse exponentielle lorsque les motifs réapparaissent

**Déduction sur papier.** Supposons qu’il existe \(\alpha>0,\ C>0\) et un choix \(s_n\in\{1,\ldots,q\}\) tel que
\[
\|\nu_{s_n}\beta^n\|_{\mathbb Z}\le C\beta^{-\alpha n}\qquad(n\text{ assez grand}). \tag{3}
\]
Fixons un entier \(d>1/\alpha\). Si, pour un pas \(h\ge1\) fixé, les départs \(u_j\) de progressions monochromatiques de longueur \(2d+1\) satisfont \(u_{j+1}/u_j\to1\), alors \(\beta^h\) est algébrique de degré au plus \(d\). La couleur est autorisée à varier d’une progression à la suivante. Il suffit que le choix \(s\) ait **l’une** des propriétés suivantes pour qu’un tel \(h\) existe.

- Les fréquences de tous ses mots finis existent. Pour \(W=W(q,2d+1)\), au moins un mot de longueur \(W\) a alors une fréquence positive. Il contient, par van der Waerden, une progression monochromatique de la longueur voulue. Les indices d’occurrence d’un mot de fréquence \(f>0\) vérifient \(n_j\sim j/f\). La progression qu’ils transportent garde le même pas. La récurrence uniforme du mot infini suffit également, puisque tout mot fini qui y apparaît revient à écarts bornés.
- Le choix est \(k\)-automatique pour un \(k\ge2\). Son \(k\)-noyau, l’ensemble des suites \((s_{k^t n+i})_{n\ge0}\) pour \(t\ge0,\ 0\le i<k^t\), a un nombre fini \(K\) d’éléments. Prenons \(k^t\ge W(K,2d+1)\). Colorions les colonnes \(0\le i<k^t\) par leur suite entière. Une progression de colonnes \(i_0,i_0+h,\ldots,i_0+2dh\) de même couleur fournit les départs \(k^t n+i_0\) pour tous les \(n\), à écarts constants. [Théorème fini de van der Waerden, preuve de Graham et Rothschild](https://fanchung.ucsd.edu/ron/papers/74_01_van_der_waerden.pdf)

**Preuve du critère de réapparition.** À chaque départ \(u=u_j\), posons \(\xi=\beta^h\) et arrondissons \(\nu_{s_u}\beta^{u+\ell h}\) à un entier \(A_\ell\) pour \(0\le\ell\le2d\). On a \(|A_0|\asymp\beta^u\) et
\[
\max_{1\le\ell\le2d}|A_0\xi^\ell-A_\ell|\ll\beta^{-\alpha u}.
\]
Les constantes peuvent dépendre du pas et de la longueur, qui sont fixés. Pour chaque \(X\) grand, prenons le dernier départ \(u\le \log_\beta(X/B)\), avec \(B\) assez grand pour que \(|A_0|\le X/2\). Le rapport de deux départs consécutifs tendant vers un, \(u=(1+o(1))\log_\beta X\). Le membre de droite est \(O(X^{-\alpha'})\) pour tout \(\alpha'<\alpha\), et ces approximations sont disponibles pour **tout** \(X\) assez grand. En choisissant \(1/d<\alpha'<\alpha\), le théorème 2a de Davenport–Schmidt impose que \(\xi\) soit algébrique de degré au plus \(d\). Plus généralement, pour un \(\xi\) transcendant et un pas fixe dont il existe une infinité de départs, la même preuve impose \(\limsup_j u_{j+1}/u_j\ge\alpha d\). [Davenport–Schmidt, *Acta Arithmetica* 15 (1969), théorème 2a, p. 395](https://matwbn.icm.edu.pl/ksiazki/aa/aa15/aa15132.pdf#page=2) · [Schleischitz, définition (1) et borne (15)](https://arxiv.org/pdf/1603.09236#page=3)

Dans l’application aux trois facteurs, (3) et l’une des hypothèses sur les étiquettes rendent \(x\) algébrique. L’orbite initiale donne donc \(|x|\) de Pisot. Son degré est au plus \(\lfloor1/\alpha\rfloor+1\). En effet, pour un nombre de Pisot \(\theta\), \(\mathbb Q(\theta)=\mathbb Q(\theta^M)\) pour \(M\ge1\). Sinon un autre plongement au-dessus de \(\mathbb Q(\theta^M)\) donnerait un conjugué distinct de même module que \(\theta\). Appliquer cela avec \(M=2h\) et \(d=\lfloor1/\alpha\rfloor+1\). Pour des étiquettes arbitraires, van der Waerden appliqué séparément à chaque fenêtre peut faire varier le pas avec l’échelle. Le contrôle uniforme pour un même \(\xi\) est alors précisément l’hypothèse manquante de cette preuve.

## Un modèle pour éprouver le critère du produit

**Construction sur papier pour des suites réelles.** Prenons \(A_n=(n+1)^{-1/3}\cos(2\pi\sqrt2\,n^2)\). Choisissons \(\eta_n\in\{0,1\}\) constant et alternativement égal à zéro et un sur les intervalles \([2^{2^j},2^{2^{j+1}})\), avec choix arbitraire au début. Posons
\[
r_{2n}=A_n,\qquad r_{2n+1}=\eta_n(A_n+A_{n+1}).
\]
Sur chaque paire \(V_nW_n=0\). La formule (1) donne la convergence des sinus des accroissements pour tout \(t\). Pourtant l’ancienne condition \(\sum_m|r_m r_{m+1}(r_{m+1}-r_m)|<\infty\) échoue. Lorsque \(\eta_n=1\), la contribution au rang \(m=2n\) est \(|A_n A_{n+1}(A_n+A_{n+1})|\). Le couple de phases quadratiques en \(n,n+1\) est équidistribué modulo un. Par le critère de Weyl, toute combinaison entière non nulle de ces phases a un coefficient irrationnel, quadratique ou linéaire. Sur chaque grand bloc \([N,2N)\) entièrement de ce type, les deux cosinus dépassent simultanément \(1/2\) sur une proportion des indices minorée par une constante positive. La contribution au bloc est donc minorée par une constante positive. [Critère antérieur pour un seul accroissement](Recherche.md#construction-à-une-autre-ordonnée) · [Théorème de Weyl sur les phases polynomiales](https://www.epfl.ch/labs/pde/wp-content/uploads/2020/03/Lecture2.1.pdf)

Plus généralement, **aucune combinaison linéaire fixe non triviale** \(F_n=\sum_i c_i r_{p_i n+j_i}\) de branches distinctes (\(p_i\ge1,\ j_i\ge0\) entiers) n’est dans \(\ell^3\). En posant \(n=2s\), on peut choisir une infinité de blocs dyadiques disjoints \(N\le s<2N\) où tous les indices \(p_i s+\lfloor j_i/2\rfloor\) restent dans la même plage prescrite de \(\eta\), puisque les rapports des bornes de ces plages tendent vers l’infini. S’il intervient au moins un décalage pair avec coefficient non nul, choisir \(\eta=0\) laisse exactement les termes de décalage pair. Sinon, choisir \(\eta=1\) multiplie pour chaque pente \(p\) le polynôme des coefficients \(\sum_{p_i=p}c_i X^{(j_i-1)/2}\) par \(1+X\). Il reste dans les deux cas une combinaison fixe non nulle de \(A_{ps+l}\) distincts.

Les phases \(\sqrt2(ps+l)^2\) ont des cosinus orthogonaux en moyenne sur \([N,2N)\), de carré moyen \(1/2\). Cela suit du même théorème de Weyl en prenant la somme et la différence des phases pour deux couples distincts. En remplaçant \((ps+l+1)^{-1/3}\) par \(p^{-1/3}s^{-1/3}(1+O(1/N))\), on obtient \(\sum_{N\le s<2N}|F_{2s}|^2\gg N^{1/3}\). Par Hölder, \(\sum_{N\le s<2N}|F_{2s}|^3\gg1\). Les constantes peuvent dépendre de la combinaison choisie. En particulier, aucun des trois facteurs \(U,V,W\) n’est dans \(\ell^3\).

On peut aussi supprimer les égalités linéaires exactes du modèle. Choisir \(\tau\in(0,1)\) transcendant sur le corps dénombrable engendré par tous les \(r_m\), puis remplacer \(r_m\) par \(r_m+\tau^{m+1}\). Toute relation linéaire rationnelle non triviale avec \(1\) imposerait alors une équation en \(\tau\). Le produit demeure absolument sommable puisque \(\min(|V_n|,|W_n|)=O(\tau^{2n})\). Les perturbations des branches sont dans \(\ell^1\), ce qui conserve leur non-appartenance à \(\ell^3\). La construction montre que (2) peut subsister quand le critère absolu antérieur échoue et que toutes les combinaisons fixes considérées sont hors de \(\ell^3\). Elle ne fournit pas de couple géométrique \((x,\lambda)\).

## Une contrainte sur les multiples de l’ordonnée

L’exemple avant perturbation satisfait une borne uniforme en \(t\) et en la longueur des sommes partielles, par le télescopage exact de (1). Sur une orbite géométrique de base transcendante, une telle borne sur les multiples entiers de l’ordonnée est soumise à une restriction arithmétique.

**Proposition sur papier.** Pour \(x\) transcendant, \(|x|>1\), \(\mu\ne0\) et \(A\ge0\), l’ensemble
\[
\left\{k\in\mathbb N_{>0}:\ \sup_N\left|\sum_{n<N}\sin(2\pi k\mu x^n)\right|\le A\right\}
\]
est de densité naturelle nulle. Cela s’applique à \(\mu=\lambda(x-1)\) indépendamment de la convergence des restes. La proposition autorise que chaque \(k\) ait sa propre borne.

**Preuve.** L’application \(P\mapsto\mu P(x)\) est \(\mathbb Q\)-linéaire et injective sur \(\mathbb Q[X]\). L’image réciproque de \(\mathbb Q\) a donc dimension au plus un. En prenant \(n_0\) au-delà du degré d’un éventuel générateur de ce sous-espace, la famille \(1,\mu x^{n_0},\ldots,\mu x^{n_0+D}\) est libre sur \(\mathbb Q\) pour chaque \(D\). Les vecteurs de phases modulo 1 obtenus en multipliant par \(k\) sont équidistribués sur le tore fini correspondant. Pour chaque caractère non trivial, cela se vérifie en sommant une progression géométrique de raison différente de \(1\).

Prenons \(J\) blocs disjoints de longueur \(m>4A\) après \(n_0\). Dans chacun, l’événement où tous les sinus dépassent \(1/2\) a mesure \(3^{-m}\). Une telle excursion contredit la borne \(A\) sur les sommes partielles, car elle dépasse \(2A\). Les blocs ont des coordonnées disjointes et les frontières ont mesure nulle. Par équidistribution, la densité supérieure de l’ensemble de la proposition est au plus \((1-3^{-m})^J\). On fait tendre \(J\) vers l’infini. Ainsi, sur une orbite homocline initiale, une borne commune sur un ensemble d’harmoniques de densité supérieure positive entraînerait l’algébricité de \(x\), puis le caractère de Pisot de \(|x|\).

## Des fréquences logarithmiques sans réapparition multiplicative

**Construction sur papier.** Il existe un mot ternaire \(s\) dont chaque lettre a fréquence naturelle \(1/3\) et chaque mot fini de longueur \(m\) a fréquence logarithmique \(3^{-m}\). Pourtant, pour tout pas \(h\ge1\) et toute longueur \(L\ge2\), les départs monochromatiques \(u_j\) sont infinis et \(\limsup_j u_{j+1}/u_j=+\infty\).

Partons d’un mot ternaire normal \(b\) sur \(\{1,2,3\}\), c’est-à-dire dont chaque mot fini de longueur \(m\) a fréquence naturelle \(3^{-m}\). Un tel mot existe par la loi forte des grands nombres pour des lettres indépendantes uniformes. Pour chaque mot, on applique la loi aux départs de chaque classe modulo \(m\), où les blocs lus sont disjoints. Les décomptes portent sur les départs, ce qui inclut les occurrences chevauchantes. Pour \(j\ge1\), posons
\[
A_j=2^{j^4},\qquad B_j=2^{j^4+j},\qquad h_j=1+v_2(j).
\]
Sur \(I_j=[A_j,B_j)\), remplaçons \(b_n\) par \(s_n=1+(\lfloor n/h_j\rfloor\bmod 3)\). Ailleurs, posons \(s_n=b_n\).

**Fréquences.** Si \(A_j\le N<A_{j+1}\), les modifications dans les blocs antérieurs concernent au plus \(B_{j-1}=o(A_j)\) rangs. Pour chaque lettre, sur le segment \([A_j,\min(N,B_j))\), le décompte dans \(b\) est le tiers de la longueur à \(o(N)\) près, par différence des deux décomptes de préfixes. Le motif de remplacement est périodique de période \(3h_j\), avec \(h_j\) occurrences de chaque lettre par période. Le décompte dans ce même segment a donc une erreur \(O(h_j)=o(N)\), y compris dans une période tronquée. Les fréquences naturelles des lettres restent \(1/3\).

La fréquence logarithmique d’un ensemble de départs \(S\) est la limite de \((\log N)^{-1}\sum_{1\le n\le N,\ n\in S}1/n\). Par sommation d’Abel, une fréquence naturelle donne la même fréquence logarithmique. Lorsque \(A_j\le N<A_{j+1}\), la masse harmonique des blocs modifiés jusqu’à \(N\) est \(O(\sum_{i\le j}(i+1))=O(j^2)\), contre \(\log N\ge j^4\log 2\). Les départs où un mot de longueur \(m\) change sont contenus dans l’union des \(m\) translatés fixes des blocs modifiés. Ces translatés incluent les départs qui chevauchent un bord de bloc. Chacun a encore densité logarithmique nulle, car un décalage fixe change la somme harmonique d’un ensemble d’au plus \(O_m(1)\). Les fréquences logarithmiques de \(b\) sont donc conservées.

**Lacunes.** Pour \(h\) et \(L\) fixés, la condition monochromatique ne dépend que d’un mot de longueur \(1+(L-1)h\). Les positions de la progression ont toutes la même lettre dans une proportion \(3^{1-L}\) de ces mots. Les départs ont donc fréquence logarithmique \(3^{1-L}>0\). Pour chacun des \(j\) tels que \(h_j=h\), les couleurs en \(n\) et \(n+h\) diffèrent lorsque \(A_j\le n<B_j-h\). Les deux départs consécutifs qui encadrent cet intervalle ont un rapport supérieur ou égal à \((B_j-h)/A_j\), qui tend vers l’infini le long de ces \(j\).

**Réalisation par des restes abstraits.** Fixons \(\beta>1\) et \(\alpha>0\), posons \(\rho=\beta^{-\alpha}\) et \(k(n)=\#\{m<n:s_m\ne1\}\). Définissons
\[
e_n=\frac1{1+k(n)}+\rho^n,\qquad
r_{2n}=e_n,\qquad
r_{2n+1}=
\begin{cases}
(e_n+e_{n+1})/2 & s_n=1,\\
\rho^n/2 & s_n=2,\\
e_n+e_{n+1}+\rho^n/2 & s_n=3 .
\end{cases}
\]
Comme \(k(n)\to\infty\), on a \(r_m\to0\). Avec \(U_n,V_n,W_n\) définis dans (1), le facteur désigné par \(s_n\) a pour module \((1-\rho)\rho^n\) si \(s_n=1\), et \(\rho^n/2\) si \(s_n=2\) ou \(3\). En couleur \(1\), les deux autres modules valent \((e_n+e_{n+1})/2\ge 1/(n+2)\). Dans les deux autres couleurs, \(|U_n|=e_n-e_{n+1}\ge 1/((n+1)(n+2))\), puisque \(k(n+1)=k(n)+1\). L’autre facteur non désigné vaut en module au moins \(e_n+e_{n+1}-\rho^n/2\). Le minimum est donc strictement réalisé par la couleur prescrite à partir d’un certain rang, et \(\sum_n|U_nV_nW_n|<\infty\).

Ce témoin écarte le passage des fréquences logarithmiques à la réapparition multiplicative requise par Davenport–Schmidt. Le minimum des trois modules décroît exponentiellement sur cette suite de restes abstraite. Une telle décroissance sur les phases géométriques de base commune de (3) impose maintenant l'algébricité par [le critère de couverture](Couverture-par-un-nombre-fini-de-multiplicateurs.md).
