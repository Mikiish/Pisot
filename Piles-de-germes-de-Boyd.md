# Multiples d’un entier de départ pour les germes de Boyd

On note \(R(x)=\lfloor x+1/2\rfloor\) et \(B_\beta\) l’ensemble des entiers strictement positifs \(A\) pour lesquels il existe un germe \(E(A,B)\) de rapport \(\beta\). La règle de Boyd est imposée dès la paire initiale. Les preuves ci-dessous sont sur papier. Les deux vérifications finies pour \(E(7,15)\) utilisent l’arithmétique exacte. [Définition et estimations sur les germes](Germes-de-meme-rapport.md#une-dynamique-à-un-seul-entier-quand-le-rapport-dépasse-deux)

## Propagation des piles de doubles

Pour \(\beta>2\), tous les rapports successifs \(q_j=w_{j+1}/w_j\) d’un germe \(w\) de rapport \(\beta\) sont strictement supérieurs à \(2\). En effet, \(q_j\le2\) entraînerait \(w_{j+2}\le2w_{j+1}\), puis \(\beta\le2\). Comme \(|q_{j+1}-q_j|\le1/(2w_{j+1})\), la sommation géométrique donne \(|q_j-\beta|<1/(2w_j)\). Pour un départ \(A\), tous les \(q_j\) sont donc supérieurs à \(\beta-1/(2A)\). Une seconde sommation donne, pour \(A\) assez grand,
\[
 |\beta A-w_1|\le\rho_\beta(A):=\frac{1}{2(\beta-1-1/(2A))}. \tag{1}
\]
La première sommation montre déjà que \(w_1=T_\beta(A)\), où \(T_\beta(A)=R(\beta A)\). En particulier \(T_\beta(A)\in B_\beta\) et \(T_\beta(A)>2A\). Le même argument s’applique à chaque successeur.

Supposons désormais \(\beta>5/2\). Fixons \(A_0\) assez grand pour que \(\rho=\rho_\beta(A_0)<1/3\). Si \(A,2A\in B_\beta\) et \(A\ge A_0\), alors \(x=\beta A-T_\beta(A)\) vérifie \(|x|\le\rho\) et \(\|2x\|_{\mathbb Z}\le\rho\). Si \(2|x|>1/2\), on aurait \(\|2x\|_{\mathbb Z}=1-2|x|\ge1-2\rho>\rho\). Ainsi \(|x|\le\rho/2\), et
\[
 T_\beta(2A)=2T_\beta(A). \tag{2}
\]
Les deux successeurs appartiennent encore à \(B_\beta\) et satisfont la même relation au rang suivant. En appliquant (2) aux paires adjacentes, toute pile \(2^jA\in B_\beta\), \(0\le j\le k\), se propage à tous les successeurs avec la même hauteur. À chacun de ces rangs, \(2^jT_\beta(A)=T_\beta(2^j A)\), et (1) au dernier étage donne \(|\beta A-T_\beta(A)|\le\rho/2^k\).

La compatibilité de deux approximants entiers de \(t\) et \(2t\) sous \(3\rho<1\), ainsi que le gain \(\rho/2\) au premier étage, sont vérifiés en Lean. La propagation sur les germes est démontrée sur papier. [Énoncé compilé](Pisot.lean#L2745)

**Critère.** Soit \(u\) un germe de rapport \(\beta>5/2\) et de multiplicateur canonique \(\lambda=\lim u_n/\beta^n\). Les conditions suivantes sont équivalentes.

1. \(\|\lambda\beta^n\|_{\mathbb Z}\to0\).
2. Pour tout \(k\ge0\), il existe un rang \(n\) avec \(u_n\ge A_0\) auquel \(2^ju_n\in B_\beta\) pour \(0\le j\le k\).
3. Pour chaque \(k\), la pile de hauteur \(k\) est présente à tous les rangs assez grands.

La propagation donne l’implication de 2 vers 3. La hauteur maximale est non décroissante dès que \(u_n\ge A_0\), en admettant une hauteur infinie. La condition 3 donne \(u_{n+1}-\beta u_n\to0\). En appliquant l’inverse sommable de \(S-\beta\) à l’erreur bornée \(u_n-\lambda\beta^n\), on obtient \(u_n-\lambda\beta^n\to0\). Inversement, sous 1, cette même erreur tend vers zéro, puisque son module est asymptotiquement strictement inférieur à \(1/2\) quand \(\beta>2\). Pour chaque \(m\) fixé, les innovations de \(m u\) sont exactement \(m\) fois celles de \(u\), et ces dernières tendent vers zéro. Ainsi \(m u\) satisfait la règle de Boyd sur une queue, ce qui donne 3. [Bornes de Boyd et inverse sommable](Germes-et-decalages.md#deux-identités-de-différences)

Le seuil \(5/2\) vient de \(\rho<1/3\). À \(\rho=1/3\), la phase \(x=1/3\) satisfait les deux contraintes de distance et ne donne pas (2). Ce témoin concerne les seules contraintes de phase. Au rapport exact \(\beta=5/2\), \(B_\beta\) est vide, car \(|\beta w_n-w_{n+1}|<1/2\) impose que chaque \(w_n\) soit pair et que \(w_{n+1}=5w_n/2\), ce qui exigerait que \(w_0>0\) soit divisible par toute puissance de deux. La question d’une propagation au-dessous de ce seuil pour de véritables paires dans \(B_\beta\) reste ouverte ici.

Pour le cas rationnel au bord, Boyd a publié plus généralement l'exclusion de tout rapport réduit non entier \(p/q>q/2\). Il étudie aussi l'itération de l'arrondi à rapport rationnel dans les cas de son théorème 1. [Boyd, *Which rationals are ratios of Pisot sequences?*, corollaire 1](https://doi.org/10.4153/CMB-1985-041-6)

**Reformulation du problème de Pisot–Vijayaraghavan.** Il n’existe aucune orbite non nulle à restes tendant vers zéro en base transcendante si et seulement si tout germe de rapport \(\beta>5/2\) qui porte des piles de hauteur arbitraire, au sens de 2, satisfait une récurrence linéaire entière sur une queue. Dans un sens, le critère impose une orbite homocline. Si le rapport est algébrique, le théorème de Pisot–Vijayaraghavan donne un rapport de Pisot et des restes géométriquement petits. En appliquant le polynôme minimal aux entiers \(u_n\), on obtient une suite entière tendant vers zéro, donc la récurrence. Dans l’autre sens, partons d’une orbite exceptionnelle \((\theta,\mu)\) et choisissons \(h\) tel que \(\beta=\theta^h>5/2\). Les vrais arrondis de \(|\mu|\beta^n\) forment un germe sur une queue et vérifient 1. Toute récurrence pour ce germe donnerait, après division par \(\beta^n\) et passage à la limite, un polynôme entier non nul annulant \(\beta\), ce qui est impossible. [Théorème publié pour les bases algébriques](https://doi.org/10.4153/CMB-2006-010-9)

**Décalage à grand rapport.** Pour \(t\ge1\) fixé, soit \(v_n=u_{n+t}-u_n\) et \(\nu=\lambda(\beta^t-1)\). Si \(\beta>3\), les bornes de Boyd donnent \(\limsup|\beta v_n-v_{n+1}|\le1/(\beta-1)<1/2\). Dès lors \(v_{n+1}=T_\beta(v_n)\) sur une queue. Une rencontre tardive avec un élément de \(B_\beta\) synchronise toute la queue. La propagation des piles donne alors le même critère que ci-dessus pour \(\|\nu\beta^n\|_{\mathbb Z}\to0\), avec \(v_n\) à la place de \(u_n\). Le sens direct utilise l’équivalence entre cette homoclinie et \(v_n-\nu\beta^n\to0\). [Critère pour le multiplicateur déplacé](Germes-et-decalages.md#un-test-sur-les-innovations-pour-une-orbite-de-multiplicateur-déplacé)

## Contenu des germes primitifs

On appelle primitif un germe qui n’a pas de prédécesseur entier positif dans la règle de Boyd. Son contenu est le PGCD de tous ses termes. Si \(\beta>2\) est non entier et admet une orbite homocline non nulle, alors il existe dans cette même base des germes primitifs dont le contenu est divisible par \(2^k\) pour des \(k\) arbitrairement grands.

Prenons les vrais arrondis \(u_n\) de l’orbite positive correspondante. Fixons \(N\) assez grand pour que \(u_n>0\) et que la règle de Boyd soit satisfaite à partir de \(N\). Pour chaque \(k\ge0\), soit \(n_k\) le plus petit \(n\ge N\) à partir duquel \(2^ku\) suit la règle. Les innovations \(I_n\) de \(u\) tendent vers zéro, donc \(n_k\) est fini. Les contraintes \(2^kI_j\in(-1/2,1/2]\) sont emboîtées, donc \(n_k\) est croissant au sens large. Si les \(n_k\) étaient bornés, les innovations seraient nulles sur une queue. Le rapport des termes serait alors constant et rationnel. Son dénominateur réduit diviserait le premier entier de la queue à toute puissance, donc ce rapport serait entier. Ainsi \(n_k>n_{k-1}\) pour des \(k\) arbitrairement grands.

Pour une telle hausse, la paire du germe \(2^{k-1}u\) commençant au rang \(n_k\) a un prédécesseur \(p=2^{k-1}u_{n_k-1}\), puisque \(n_k-1\ge n_{k-1}\). Si cette paire est \((b,c)\), alors \(c>2b>4p\) et
\[
 \left|p-\frac{b^2}{c}\right|
 =\frac{p}{c}\left|c-\frac{b^2}{p}\right|<\frac18.
\]
Un prédécesseur positif \(p'\) pour la paire doublée \((2b,2c)\) obéirait à la même borne autour de \(2b^2/c\), car le rapport de ce germe prolongé est encore \(\beta>2\). Ainsi \(|p'-2p|<3/8\), donc \(p'=2p\). Cela imposerait la règle pour \(2^ku\) dès \(n_k-1\), en contradiction avec la minimalité de \(n_k\). Le germe supérieur est donc primitif. Tous ses termes sont divisibles par \(2^k\).

Si \(\beta\) est algébrique, tout polynôme entier non nul \(F\) annulant \(\beta\) borne le contenu \(g\) d’un germe de rapport \(\beta\) sans récurrence linéaire entière sur une queue. En effet, \(F(S)(u/g)=F(S)r/g\) est entier terme à terme, où \(r_n=u_n-\lambda\beta^n\). On a
\[
 \limsup_n |F(S)(u/g)_n|
 \le \frac{\|F\|_1}{2g(\beta-1)^2}.
\]
Si ce majorant est strictement inférieur à un, la suite entière \(F(S)(u/g)\) est nulle sur une queue. Ainsi \(g\le \|F\|_1/[2(\beta-1)^2]\) pour tout germe non récurrent. Si \(\beta\) est transcendant, toute récurrence pour un germe de rapport \(\beta\) donnerait un polynôme entier non nul annulant \(\beta\). Il suffirait donc, pour exclure les orbites homoclines transcendantes, de borner à chaque rapport fixé \(\beta>2\) la valuation \(2\)-adique du contenu des germes primitifs non récurrents. On pourrait en effet passer de toute base initiale \(\theta>1\) à une puissance \(\beta=\theta^h>2\) en conservant l’homoclinie et la transcendance. [Borne publiée sur l’erreur canonique](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=4)

### Des germes primitifs de Pell à contenu arbitraire

Soient \(\beta=1+\sqrt2\) et \(U_0=0,\ U_1=1,\ U_{n+2}=2U_{n+1}+U_n\). Pour chaque entier \(g\ge1\), on construit un germe primitif linéairement récurrent de rapport \(\beta\), de contenu exactement \(g\) et de premier terme \(A\) vérifiant \(2g^2<A\le5g^2\).

L’identité de Cassini \(U_{n+2}U_n-U_{n+1}^2=(-1)^{n+1}\) suit de la récurrence, car l’expression change de signe à chaque rang et vaut \(-1\) au rang zéro. Pour \(n\ge1\), l’innovation de \(gU\) vaut donc \((-1)^{n+1}g/U_n\). Si \(U_n=2g\), la congruence \(U_n\equiv n\bmod 2\) impose \(n\) pair. L’innovation vaut alors \(-1/2\), bord exclu par la convention \(R(x)=\lfloor x+1/2\rfloor\). Enfin la formule \(U_n=(\beta^n-\gamma^n)/(\beta-\gamma)\) avec \(\gamma=1-\sqrt2\) donne le rapport limite \(\beta\).

Soit \(N\ge3\) le premier rang où \(U_N>2g\). La suite \(gU\) satisfait strictement la règle d’arrondi à partir de \(N\), et la viole au rang \(N-1\) puisque \(U_{N-1}\le2g\). Tout prédécesseur \(p'\) de \((gU_N,gU_{N+1})\) vérifierait \(|p'-gU_N^2/U_{N+1}|<1/8\) d’après l’estimation ci-dessus. Par Cassini, \(|gU_{N-1}-gU_N^2/U_{N+1}|=g/U_{N+1}<1/4\). Ainsi \(p'\) coïnciderait avec \(gU_{N-1}\), qui échoue à l’arrondi. Le germe est primitif. Deux termes consécutifs de \(U\) sont premiers entre eux par l’algorithme d’Euclide appliqué à la récurrence. Enfin \(U_N=2U_{N-1}+U_{N-2}\le(5/2)U_{N-1}\le5g\), d’où la borne annoncée sur \(A=gU_N\).

Cet exemple montre que la borne de contenu à rapport algébrique requiert la non-récurrence. Il donne \(\log(A/g)=O(\log g)\), tandis qu’à rapport fixé les germes non récurrents de contenu \(g\) exigent \(\log(A/g)\gg g^2\) lorsque \(g\to\infty\). [Borne inférieure pour le premier terme](Divisibilite-des-combinaisons-d-arrondis.md)

## Tous les multiples dans une seule base irrationnelle

Pour \(\beta>2\) irrationnel, soit \(v_n\) une suite entière telle que \(v_n=\nu\beta^n+O(1)\) avec \(\nu>0\). Les conditions
\[
 v_n-\nu\beta^n\longrightarrow0
 \quad\Longleftrightarrow\quad
 \forall m\ge1\quad\exists N_m\quad\forall n\ge N_m\quad m v_n\in B_\beta \tag{3}
\]
sont équivalentes. Pour le sens direct, les innovations de \(v\) tendent vers zéro d’après l’identité \(I_n=d_{n+1}-\beta d_n-d_n^2/v_n\), avec \(d_n=v_{n+1}-\beta v_n\). Celles de \(m v\) valent \(m I_n\). La règle de Boyd est ainsi satisfaite strictement dès un rang assez grand.

Pour la réciproque, écrivons cette fois \(d_n=\beta v_n-v_{n+1}\) et posons \(\rho_0=1/[2(\beta-1)]<1/2\). Pour tout couple d’adhérence \((d,e)\) de \((d_n,d_{n+1})\), (1) implique \(\|md\|_{\mathbb Z},\|me\|_{\mathbb Z}\le\rho_0\) pour chaque entier \(m\). Un réel \(z\) dont tous les multiples vérifient cette borne est rationnel, car une rotation irrationnelle est dense. L’ordre \(q\) de sa classe est impair et vérifie \((q-1)/(2q)\le\rho_0\).

Choisissons donc \(q\ge1\) avec \(k=qd\in\mathbb Z\) et une sous-suite \(n_i\) réalisant \((d,e)\). Pour chaque \(m\) fixé, le germe débutant par \(mqv_{n_i}\) a, dès \(i\) assez grand, le successeur exact
\[
 R(\beta mq v_{n_i})=m(qv_{n_i+1}+k)=m C_i,
\]
car \(mq d_{n_i}\to mk\). Ainsi \(mC_i\in B_\beta\) pour tout \(m\) fixé à partir d’un rang dépendant de \(m\). Or \(\beta C_i\equiv qd_{n_i+1}+\beta k\pmod1\). Par (1), tous les multiples de \(qe+\beta k\) sont donc à distance au plus \(\rho_0\) des entiers. Ce nombre est rationnel, et \(e\) est rationnel. L’irrationalité de \(\beta\) impose \(k=0\), donc \(d=0\). Tous les points d’adhérence de la suite bornée \(d_n\) sont nuls. L’inverse sommable de \(S-\beta\) conclut.

Si \(v=u\) est un germe de rapport \(\beta>2\), son erreur canonique tend vers zéro dès que son multiplicateur est homocline. Si \(v_n=u_{n+t}-u_n\), la même implication résulte du critère du projet sur \(I_{n+t}-I_n\), applicable puisque leur diamètre est au plus deux. Pour une suite entière arbitraire, l’énoncé (3) porte sur l’erreur de ses propres entiers. Une orbite homocline du multiplicateur seul ne fournit pas cette convergence. Par exemple, pour le nombre de Pisot \(\beta=1+\sqrt2\), les entiers \(R(\beta^n)+1\) ont une erreur qui tend vers un. [Critères pour le germe et son décalage](Germes-et-decalages.md#un-test-sur-les-innovations-pour-une-orbite-de-multiplicateur-déplacé)

## Application au germe \(E(7,15)\)

Le rapport \(\beta\) de ce germe vérifie \(2129/1000<\beta<213/100\). En effet, \((u_9,u_{10})=(6351,13522)\) et la borne issue de la première sommation est \(|\beta-u_{10}/u_9|<1/(2u_9)\). Le même calcul au rang \(10\) donne le tube \([57579/27044,57581/27044]\). Il ne contient aucun rationnel de dénominateur au plus \(245\), comme le vérifie le code ci-dessous. [Rapport de \(E(7,15)\) et termes exacts](Germes-de-meme-rapport.md#isolement-autour-du-rapport-de-e715-pour-les-départs-au-plus-224)

Le critère (3) s’applique à \(v=u\) et à chaque \(v_n=u_{n+t}-u_n\), sans hypothèse sur l’irrationalité de ce rapport. Reprenons la preuve jusqu’à la rationalité de \(d,e,qe+\beta k\), qui ne l’utilise pas. Puisque \(\rho_0<443/1000\), leurs classes modulo un ont des dénominateurs dans \(\{1,3,5,7\}\). Ainsi la classe de \(\beta k\) a un dénominateur au plus \(35\). Par la borne de Boyd, \(\limsup|d_n|<1\) pour chacune des deux suites considérées, de sorte que \(1\le |k|\le6\) si \(k\ne0\). Le rapport serait alors rationnel de dénominateur au plus \(210\), exclu par le tube. On obtient donc \(d_n\to0\). Pour le décalage, le critère est en particulier équivalent à \(I_{n+t}-I_n\to0\). L’existence de ces multiples à tous les rangs assez grands et pour chaque \(m\) reste à décider.

**Autre critère avec deux bases.** Pour \(v=u\) ou \(v_n=u_{n+t}-u_n\), il suffit de demander, à tous les rangs assez grands pour chaque multiplicateur fixé, \(m v_n\in B_\beta\) pour \(1\le m\le61\) et \(2^jv_n\in B_{\beta^2}\) pour tout \(j\ge0\). Les doubles à la base \(\beta^2>5/2\) impliquent \(\|\beta^2v_n\|_{\mathbb Z}\to0\) en appliquant la contrainte de phase sur chaque pile finie. Pour les couples d’adhérence \((d,e)\) comme ci-dessus, \(\beta d+e\in\mathbb Z\). Les représentants centrés de \(d,e\) appartiennent à
\[
 L=\{z\in[-\rho,\rho]: \|mz\|_{\mathbb Z}\le\rho\text{ pour }1\le m\le61\},
 \qquad \rho=443/1000.
\]
Pour \(v=u\), la borne \(|d|,|e|\le\rho_0<\rho\) donne \(d,e\in L\). Pour le décalage, la borne est \(|d|,|e|\le1/(\beta-1)<443/500\), d’où \(d,e\in L'=(L+\mathbb Z)\cap[-443/500,443/500]\). On vérifie exactement que \(\beta L'+L'\) évite \(\pm1,\pm2\), uniformément sur l’intervalle du rapport ci-dessus. Cet ensemble est contenu dans \((-3,3)\), donc \(\beta d+e=0\) dans les deux cas. Par conséquent \(\beta d_n+d_{n+1}\to0\), ce qui force \(d_n\to0\) en prenant le module maximal asymptotique. Le sens inverse vient de \(v_n-\nu\beta^n\to0\). Pour chaque \(m\) fixé, les sous-suites \(m v_{n+2\ell}\) forment des germes de rapport \(\beta^2\) dès tout \(n\) assez grand, puisque leur erreur, uniformément en \(\ell\ge0\), tend vers zéro lorsque \(n\to\infty\). La condition à la base \(\beta^2\) porte ici sur tous les rangs assez grands pour chaque hauteur fixée.

Le calcul exact ci-dessous vérifie les deux comparaisons utilisées dans cette section. Il produit les treize intervalles fermés de \(L\) par intersections rationnelles, puis les vingt-cinq intervalles de \(L'\). La symétrie permet de tester seulement \(+1,+2\). La distance certifiée à ces deux entiers est au moins \(1341/6100000\).

```python
from fractions import Fraction as F

left, right = F(57579, 27044), F(57581, 27044)
for q in range(1, 246):
    p = -((-left.numerator * q) // left.denominator)
    assert F(p, q) > right

lo_beta, hi_beta, rho = F(2129, 1000), F(213, 100), F(443, 1000)
intervals = [(-rho, rho)]
for m in range(1, 62):
    refined = []
    for z in range(-m, m + 1):
        for left, right in intervals:
            low = max(left, (z - rho) / m)
            high = min(right, (z + rho) / m)
            if low <= high:
                refined.append((low, high))
    intervals = refined

assert len(intervals) == 13
cap = F(443, 500)
lifts = []
for shift in (-1, 0, 1):
    for left, right in intervals:
        low = max(-cap, left + shift)
        high = min(cap, right + shift)
        if low <= high:
            lifts.append((low, high))

assert len(lifts) == 25
assert (hi_beta + 1) * cap < 3
minimum_gap = F(1341, 6100000)
for left, right in lifts:
    low = min(lo_beta * left, hi_beta * left)
    high = max(lo_beta * right, hi_beta * right)
    for a, b in lifts:
        for target in (1, 2):
            assert max(target - high - b, low + a - target) >= minimum_gap
```
