# Motifs consécutifs de la série et approximation exponentielle

Soient \(x=\pm\theta\), \(\theta>1\), \(y\ne0\) et \(s_n(k)=\sin(kyx^n)\). Les résultats ci-dessous sont démontrés sur papier. Le premier test porte uniquement sur \(s_n(1)\). Le second fait varier l'ordonnée par les harmoniques et mesure les fréquences des motifs en **temps**, à l'intérieur d'une fenêtre de rangs prescrite.

## Un test à l'ordonnée initiale

Calculons à partir des modules observés
\[
 v_n=\pi^{-1}\arcsin|s_n(1)|=\|(y/\pi)\theta^n\|_{\mathbb Z},\qquad
 D_n(d,H)=\min_{0<\|h\|_\infty\le H}
       \left\|\sum_{j=0}^{d-1}h_jv_{n+j}\right\|_{\mathbb Z},
 \qquad h\in\mathbb Z^d .
\]
Fixons \(I_M=[M,2M]\cap\mathbb Z\). Pour **chaque** ordonnée fixée \(y\ne0\), les deux assertions suivantes sont équivalentes.

1. La base \(\theta\) est transcendante.
2. Pour tous les entiers \(d,H\ge1\) et tout \(\eta>0\), il existe \(C<\infty\) tel que
   \[
   \liminf_{M\to\infty}\frac{\#\{n\in I_M:D_n(d,H)>e^{-CM}\}}{|I_M|}\ge 1-\eta .
   \tag{1}
   \]

En effet, chaque \(v_{n+j}\) est congru à l'une des deux valeurs \(\pm(y/\pi)\theta^{n+j}\) modulo un. Ces changements de signes, qui peuvent varier avec le rang, permutent les vecteurs entiers de la boîte symétrique. Le minimum est exactement celui des \(\|(y/\pi)P(\theta)\theta^n\|_{\mathbb Z}\) pour tous les polynômes entiers non nuls de degré \(<d\) à coefficients dans \([-H,H]\). Si \(\theta\) est algébrique, une boîte contient un polynôme annulateur, et alors \(D_n=0\) à **chaque** rang. Si \(\theta\) est transcendante, ces amplitudes sont en nombre fini et toutes non nulles. La borne (3) ci-dessous, puis l'inégalité de l'union, donnent (1). L'équivalence reste vraie en remplaçant \(2M\) par \((1+\delta)M\) pour un \(\delta>0\) fixé.

**Application aux compensations de la série initiale.** Pour une base transcendante et tout \(d\) fixé, la proportion des départs où deux des modules \(|s_n(1)|,\ldots,|s_{n+d-1}(1)|\) sont à distance \(\le e^{-C'M}\) a une limite supérieure au plus \(\eta\), avec \(C'\) convenablement choisi. En effet, sur les bons rangs de (1) avec \(H=1\), toutes les différences \(|v_{n+i}-v_{n+j}|\), \(i\ne j\), dépassent \(e^{-CM}\). Sur \([0,1/2]\), l'identité de différence des sinus donne
\[
 |\sin(\pi u)-\sin(\pi v)|\ge 2|u-v|^2 .
\]
Elle suit de \(\cos(\pi(u+v)/2)\ge\sin(\pi|u-v|/2)\) et de la concavité du sinus. Ainsi, si \(L_n\to\infty\), les débuts de paires adjacentes vérifiant \(|s_n(1)+s_{n+1}(1)|\le e^{-nL_n}\) ont proportion tendant vers zéro sur \(I_M\).

### Un critère de convergence absolue à une seule ordonnée

Supposons \(s_n(1)\to0\). Alors \(\sum_n s_n(1)\) converge absolument si et seulement s'il existe \(d,H\ge1\) tels qu'à une infinité d'échelles \(M\), au moins la moitié des \(n\in I_M=[M,2M]\cap\mathbb Z\) vérifient
\[
 D_n(d,H)\le \theta^{-(8q+2)M},\qquad q=(2H+1)^d-1 .
\]
En base transcendante, les \(q\) polynômes donnent des amplitudes non nulles. La somme des \(q\) bornes (3) est au plus \(4q/(8q+1)<1/2\). Le test implique donc une base algébrique, et avec \(s_n(1)\to0\), le théorème de Pisot et la formule de trace donnent la convergence absolue. Réciproquement, la convergence absolue implique la sommabilité quadratique des distances, donc une base de Pisot, et son polynôme minimal fournit une boîte où \(D_n=0\) à tout rang. Le vecteur testé peut être choisi après observation du bloc de \(d\) termes et peut changer d'un rang à l'autre. Le degré, la hauteur et le seuil restent communs à toutes les échelles. Il s'agit d'une caractérisation sans borne a priori sur \(d,H\), pas d'une décision finie à partir d'un préfixe. [Critères publiés de Pisot et de Pisot–Vijayaraghavan](Recherche.md#théorèmes-publiés)

### Quand une compensation de deux termes force une queue nulle

Soient \(s_n=\sin(yx^n)\), \(\theta=|x|>1\), \(y\ne0\), et supposons **seulement** \(s_n\to0\). Alors \(s_n\) est finalement nul si et seulement si, pour une infinité d'entiers \(M\), au moins la moitié des \(n\in[M,2M]\cap\mathbb Z\) vérifient
\[
                |s_n+s_{n+1}|\le\theta^{-18M}.                     \tag{6}
\]
Dans ce cas, \(\theta\) est entière et \((y/\pi)\theta^N\) est entier pour un \(N\ge0\). La condition (6) concerne deux termes consécutifs de la série à l'ordonnée initiale, avec leurs signes effectifs.

En effet \(v_n\to0\), et la dérivée de \(\sin(\pi v)\) est \(>1\) près de zéro. Un rang qui satisfait (6) vérifie donc \(|v_n-v_{n+1}|\le\big||s_n|-|s_{n+1}|\big|\le\theta^{-18M}\). Selon la façon dont les deux phases ont été ramenées à \([0,1/2]\), l'un des deux multiplicateurs non nuls \(\nu=(y/\pi)(\theta\pm1)\) vérifie \(\|\nu\theta^n\|_{\mathbb Z}\le\theta^{-18M}\). Si toutes les puissances de \(\theta\) étaient irrationnelles, (3) avec \(\delta=1\), \(C=18\log\theta\), bornerait la proportion limite supérieure de l'union par \(8/17<1/2\). Une puissance \(\theta^h=p/q\) est donc rationnelle positive. Écrivons \((y/\pi)\theta^n=a_n+r_n\) avec \(a_n\) entier et \(r_n\to0\). L'entier \(qa_{n+h}-pa_n=pr_n-qr_{n+h}\) tend vers zéro, donc s'annule finalement. Ainsi \(r_{n+h}=(p/q)r_n\) sur la queue, et \(p/q>1\) impose \(r_n=0\) sur chaque classe modulo \(h\). Le rapport \(a_{n+1}/a_n=\theta\) est alors rationnel. Son dénominateur réduit \(b\) vérifie \(b^j\mid a_n\) pour tout \(j\) à un rang fixe assez grand avec \(a_n\ne0\), donc \(b=1\). La réciproque découle de la nullité des termes.

La constante \(18\) est une borne suffisante. À \(\theta=(1+\sqrt5)/2,\ x=\theta,\ y=2\pi\), la trace donne \(s_n=\sin(-2\pi(-1/\theta)^n)\). Les sommes de deux termes sont \(O(\theta^{-n})\), donc le seuil plus faible \(\theta^{-M/2}\) est satisfait sur tout le bloc pour \(M\) assez grand alors que \(s_n\ne0\) pour \(n\ge1\). À \(x=3,\ y=\pi/2\), les paires ont même une somme exactement nulle et \(s_n\) alterne entre \(1\) et \(-1\). Ce second exemple explique l'hypothèse \(s_n\to0\). La convergence signée seule ne fournit pour les sommes par paires que \(o(1)\).

## Combien de rangs peuvent être proches d'un entier ?

Soient \(\delta>0\), \(I_M=[M,\lfloor(1+\delta)M\rfloor]\cap\mathbb Z\), \(\nu\ne0\), et supposons que \(\theta^h\) soit irrationnel pour chaque entier \(h\ge1\). Posons
\[
 A=(1+\delta)\log\theta,\qquad
 S_M(C)=\{n\in I_M:\|\nu\theta^n\|_{\mathbb Z}\le e^{-CM}\}.
 \tag{2}
\]
Pour tout \(C>\delta\log\theta\),
\[
 \limsup_{M\to\infty}\frac{|S_M(C)|}{|I_M|}
 \le \min\!\left(1,\frac{2(1+\delta)\log\theta}{C-\delta\log\theta}\right).
 \tag{3}
\]
L'amplitude est fixée. La borne de limite ne dépend pas de sa valeur.

**Preuve.** Remplaçons \(\nu\) par sa valeur absolue. Sur toute sous-suite de densité minorée par un nombre \(s>0\), deux bons rangs \(l,l+h\) sont à distance bornée en fonction de \(s\). Quitte à extraire, \(h\ge1\) est fixe. Pour les bons rangs, écrivons \(a_n\) pour l'entier le plus proche de \(\nu\theta^n\). Il est positif pour \(M\) assez grand. Réduisons la fraction \(r=a_{l+h}/a_l=u/v\), \(u,v\) entiers positifs premiers entre eux. Alors
\[
 |r/\theta^h-1|\ll_{\nu,\theta,h} e^{-CM}\theta^{-M},
 \qquad \log v\le AM+O_\nu(1),\qquad v\longrightarrow\infty .
\]
La dernière limite résulte de l'irrationalité de \(\theta^h\), puisque \(r\to\theta^h\).

Fixons \(0<D<C-\delta\log\theta\). Pour deux bons rangs \(m,m+th\) dans \(I_M\), on a
\[
 |a_{m+th}-r^t a_m|\ll_{\nu,\theta,h,\delta}(1+M)\exp[-(C-\delta\log\theta)M].
 \tag{4}
\]
Pour le vérifier, écrivons \(r=\theta^h(1+e)\). On a \(|(1+e)^t-1|\ll M|e|\) pour \(t=O(M)\). Les erreurs d'arrondi coûtent au plus \(e^{-CM}(1+O(\theta^{th}))\), et la différence des puissances coûte \(O(M\theta^{m+th}|e|)\). Dans les deux cas, on utilise \(m+th\le(1+\delta)M\) et \(m\ge M\). Dès que \(t\log v\le DM\), la multiplication de (4) par \(v^t\) donne un entier de module \(<1\). Ainsi \(a_{m+th}=r^t a_m\) exactement.

Dans chaque classe modulo \(h\), groupons les bons rangs consécutifs de la liste tant que leur écart \(th\) vérifie \(t\log v\le DM\). Sur une chaîne dont le premier et le dernier rang sont à distance \(th\), les égalités successives imposent \(v^t\mid a_m\) au premier rang \(m\). La chaîne comporte donc au plus \(1+(AM+O(1))/\log v\) sites. Une coupure consomme plus de \(DM/\log v\) pas de longueur \(h\). En sommant les longueurs disponibles dans toutes les classes, le nombre de chaînes est au plus \(h+(|I_M|+O(h))\log v/(DM)\). Multiplions les deux bornes et divisons par \(|I_M|\). Le terme de bord tend vers zéro car \(h\) est fixe et \(\log v\to\infty\). Les autres termes sont au plus \(2A/D+o(1)\). Faisons tendre \(D\) vers \(C-\delta\log\theta\). L'argument s'applique à toute sous-suite où une proportion positive subsiste, ce qui prouve (3).

La conclusion concerne la fréquence des approximations. Dubickas a publié une construction de bases transcendantes dont certaines puissances approchent un entier plus vite que toute précision prescrite, sur des sous-suites. La preuve ci-dessus contrôle la fréquence de tels rangs sur chaque fenêtre proportionnelle. [A. Dubickas, *Numbers Whose Powers Are Arbitrarily Close to Integers*, théorème 1](https://doi.org/10.3390/axioms14060420)

## Fréquence temporelle des motifs à presque toutes les harmoniques

Supposons \(\theta\) transcendante. Soient \(M=M(K)\to\infty\) entier avec \(M=o(\log K)\), \(\delta>0\) fixé et \(I_M\) comme en (2). Pour un entier \(d\ge1\) et des intervalles \(B_0,\dots,B_{d-1}\subset[-1,1]\), notons \(T_k\) la proportion des départs \(n\in I_M\) tels que
\[
    s_{n+j}(k)\in B_j\qquad(0\le j<d).
\]
On peut aussi exiger que tout le motif soit contenu dans \(I_M\), au prix de \(O_d(1/M)\). Pour tout \(\varepsilon>0\),
\[
 \lim_{K\to\infty}\sup_{L\in\mathbb Z}
 \frac1K\#\left\{L<k\le L+K:
   \left|T_k-\prod_{j<d}\int_{B_j}\frac{du}{\pi\sqrt{1-u^2}}\right|>\varepsilon\right\}=0 .
 \tag{5}
\]
Ainsi, pour tout \(d\) fixé, une proportion tendant vers un des harmoniques a dans \(I_M\) une fréquence de paquets de \(d\) sinus tous \(>1/2\) qui tend en probabilité vers \(3^{-d}\). Le même résultat vaut pour les paquets tous \(<-1/2\). En particulier le maximum des modules des sommes sur les sous-intervalles de \(I_M\) tend vers l'infini en probabilité sur les blocs de \(K\) harmoniques. Les deux signes de \(x\) sont permis. Au tour précédent, l'excursion au-delà de \(\lceil(\log K)^2\rceil\) concernait des rangs pouvant être éloignés les uns des autres. Ici, tous les rangs d'un motif sont consécutifs et la fenêtre doit satisfaire \(M=o(\log K)\). [Excursions à des rangs séparés](Niveaux-des-harmoniques.md#des-rangs-communs-qui-distinguent-presque-toutes-les-harmoniques)

**Preuve de (5).** Posons \(t_n=yx^n/(2\pi)\). Pour un caractère entier non nul \(h\in\mathbb Z^d\), la distance de \(\sum h_jt_{n+j}\) aux entiers vaut \(\|\nu\theta^n\|_{\mathbb Z}\), avec \(\nu=(y/(2\pi))\sum h_jx^j\ne0\). Hors de \(S_M(C)\), la moyenne de ce caractère aux points \(k(t_n,\ldots,t_{n+d-1})\) pour \(L<k\le L+K\) est \(O(e^{CM}/K)\), uniformément en \(L\), par la somme géométrique. Pour chaque \(C\) fixé, ce terme tend vers zéro. Prenons la limite supérieure en \(K\), puis faisons tendre \(C\) vers l'infini dans (3). La moyenne jointe sur \(k,n\) converge donc vers Haar pour les fonctions continues et les indicatrices de boîtes à frontière négligeable, en toute dimension fixée.

Il faut encore passer de cette moyenne jointe aux fréquences temporelles de chaque harmonique typique. Sur \(\mathbb T^d\), centrons l'indicatrice du motif de sinus en lui retranchant sa moyenne de Haar, et appelons \(F\) la fonction obtenue. Remplaçons \(F\) à chaque départ par sa moyenne glissante sur \(l\) départs successifs. La moyenne sur \(I_M\) change de \(O(l/|I_M|)\), uniformément en \(k\). Par Jensen, son carré est borné par la moyenne sur \(I_M\) du carré des moyennes glissantes, à une erreur tendant vers zéro pour \(l\) fixé. Après moyenne en \(k\), la loi jointe en dimension \(d+l-1\) donne la limite de ce majorant. Sous Haar produit, deux fenêtres disjointes sont indépendantes. La variance de la moyenne glissante est donc au plus \((2d-1)\|F\|_2^2/l\). Faisons tendre \(l\) vers l'infini, puis appliquons l'inégalité de Tchebychev. Cela prouve (5) et son uniformité en \(L\).

L'énoncé pour tous les motifs caractérise aussi la transcendance. Si \(x\) est algébrique de degré \(r\), les phases consécutives en dimension \(r+1\) satisfont à tout rang la relation entière donnée par le polynôme minimal. Leur image par les sinus appartient à l'image compacte d'un sous-groupe de dimension \(r\), de mesure nulle en dimension \(r+1\) puisque l'application est lipschitzienne. Une boîte ouverte de mesure positive pour la loi des sinus manque donc pour tous les \(k,n\).

## Deux limites du test

Une puissance rationnelle peut changer la fréquence des petites distances sur des fenêtres entières. Supposons \(\theta^h=A/B>1\) avec \(A,B\) entiers premiers entre eux. Choisissons \(\delta>0\) avec \(B^{1+\delta}<A\). Les multiples de \(B^{\lfloor(1+\delta)N\rfloor}/A^N\) forment une grille de pas tendant vers zéro. À chacune de ces amplitudes, les phases sont entières à tous les rangs \(hj\) pour \(N\le j\le\lfloor(1+\delta)N\rfloor\). Dans tout intervalle initial éloigné de zéro, on peut donc emboîter des intervalles compacts d'intérieur non vide sur lesquels ces distances sont \(<e^{-j_0N}\), en augmentant \(N\) à chaque étape \(j_0\). Une amplitude de l'intersection donne des fenêtres sur lesquelles une proportion au moins \(1/h-o(1)\) des rangs est bonne à toute précision exponentielle fixée. Il s'agit de plages séparées.

Enfin (5) autorise un ensemble exceptionnel de \(o(K)\) harmoniques dans chaque bloc. L'harmonique \(k=1\) peut en faire partie à chaque \(K\). L'implication de la convergence ordinaire de \(\sum s_n(1)\) vers une violation de (1) ou de (5) reste ouverte. Aucune hypothèse de convergence, de vitesse des restes ou de périodicité des arrondis n'a été utilisée pour démontrer ces deux résultats.

## Contrôle fini au germe de Boyd

Soient \(u_0=7,u_1=15,\ u_{n+2}=\lfloor u_{n+1}^2/u_n+1/2\rfloor\), \(\theta=\lim u_{n+1}/u_n\) et \(\lambda=\lim u_n/\theta^n\). À l'ordonnée \(y=\pi\lambda\), les vrais \(D_n(3,1)\) satisfont aux encadrements suivants.

| Plage inclusive | Rangs où \(D_n(3,1)>1/100\) | Encadrement de \(10^{12}\min D_n(3,1)\) |
|---|---:|---:|
| \([1024,2048]\) | \(414/1025\) | \([18925621,18925622]\) |
| \([2048,4096]\) | \(838/2049\) | \([3945694,3945695]\) |
| \([4096,8192]\) | \(1781/4097\) | \([2864550,2864551]\) |
| \([8192,16384]\) | \(3541/8193\) | \([3782980,3782981]\) |

Le calcul utilise les treize triplets non nuls de \(\{-1,0,1\}^3\) à signe global près. Le quotient \(u_{n+T}^2/u_{n+2T}\) approche \(\lambda\theta^n\) à \(2^{-T}+2^{-2T-1}\) près. Avec \(T=64\) et une troncature de pas \(2^{-56}\), l'erreur sur chaque minimum est \(\le4\cdot2^{-56}\). Le minimum sur les triplets est invariant par les changements de signes des coordonnées lors du calcul de \(v_n\). Plus de deux rangs sur cinq passent donc le seuil \(1/100\) sur chacune des quatre plages. Ce certificat fini concerne le multiplicateur canonique et cette boîte d'indices. Le comportement asymptotique du germe reste ouvert. [Preuve de la borne du quotient](Sommes-signees-sur-un-chemin-d-arrondis.md#un-test-à-valeurs-algébriques-pour-le-germe-de-boyd) · [Calcul reproductible par python3 -B certifier_motifs_boyd.py](certifier_motifs_boyd.py)

Lean vérifie la comparaison \(2(v-u)^2\le\sin(\pi v)-\sin(\pi u)\) utilisée ci-dessus. La compilation se reproduit par la commande `lake build Pisot`. Les arguments de densité, le critère à l'ordonnée initiale et la loi des motifs sont sur papier. [Lemme compilé](Pisot.lean#L2555)
