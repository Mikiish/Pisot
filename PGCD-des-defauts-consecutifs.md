# Le PGCD des défauts quadratiques sur chaque queue

Soient \(\theta>1,\ \lambda\ne0,\ a_n\in\mathbb Z\) et \(r_n=\lambda\theta^n-a_n\to0\). Écrivons
\[
 D_n=a_na_{n+2}-a_{n+1}^2,\quad
 G_M=\gcd_{n\ge M}|D_n|,\quad R_M=\sup_{n\ge M}|r_n|.
\]
On prend \(G_M=0\) si tous ces défauts sont nuls. Si \(\theta\) est transcendante, \(G_M\) est un entier positif à chaque rang. Pour \(g\ge1\) notons \(q(g)=\prod_{p^j\parallel g}p^{\lceil j/2\rceil}\), le plus petit entier positif dont le carré est divisible par \(g\). La preuve sur papier donne
\[
 \limsup_{M\to\infty}\frac{q(G_M)^2}{M R_M^2}
 \le 2e\,\theta^4\log\theta . \tag{1}
\]
En particulier \(G_M=o(M)\) pour toute orbite transcendante. Si \(|r_n|=O(n^{-1/2})\), le PGCD de la queue doit même se stabiliser en un entier fini. À ce taux, une seule convergence \(D_n\to0\) dans \(\mathbb Z_p\) pour un premier fixé force donc \(\theta\) à être de Pisot et la convergence absolue de la série à \(y=\pi\lambda,\ x=\pm\theta\). Ces conclusions concernent les **défauts des arrondis**, sans hypothèse sur leurs signes. Les PGCD portent sur la queue infinie.

## Que force un défaut quadratique nul modulo une puissance première ?

Fixons \(p^j\mid G_M\), avec \(j\ge1\) et \(M\) assez grand pour que les \(a_n\) soient non nuls pour tout \(n\ge M\). Notons \(t_n=v_p(a_n)\). Si \(n\ge M+1\) et \(2t_n<j\), la congruence \(a_{n-1}a_{n+1}\equiv a_n^2\bmod p^j\) impose
\[
 t_{n-1}+t_{n+1}=2t_n .
\]
Une descente stricte vers un tel \(t_n\) est impossible, car elle se prolongerait au même pas vers des entiers négatifs. Cette implication combinatoire est compilée dans [Pisot.le_next_of_below_threshold_of_second_difference](Pisot.lean#L1693). En écrivant \(h=\lceil j/2\rceil\), on en déduit que tout niveau haut \(t_n\ge h\) est suivi uniquement de niveaux hauts, et qu'à un niveau bas \(t_n<h\) on a \(t_{n+1}\ge t_n\).

**Une même raison dès le départ \(M\).** Si \(t_M\ge h\), tous les termes valent zéro modulo \(p^h\). Sinon, prenons \(c=a_{M+1}/a_M\in\mathbb Z_p\) et écrivons \(E_n=a_{n+1}-c a_n\). On a \(E_M=0\) et
\[
 a_n E_{n+1}=D_n+a_{n+1}E_n .
\]
Si \(p^h\mid E_n\) et \(t_n<h\), les deux termes à droite sont divisibles par \(p^{h+t_n}\), puisque \(h+t_n\le j\) et \(t_{n+1}\ge t_n\). Si \(t_n\ge h\), tous les termes suivants sont divisibles par \(p^h\). Par récurrence, \(a_{n+1}\equiv c a_n\bmod p^h\) à tout rang \(n\ge M\). La preuve utilise \(\mathbb Z_p\) uniquement pour diviser un entier par une unité après extraction de la puissance de \(p\).

## Retour aux tailles réelles

L'exposant \(\lceil j/2\rceil\) de la congruence précédente est optimal, même sur de vraies orbites de Pisot. Écrivons \(j=2h+\varepsilon\), \(\varepsilon\in\{0,1\}\), et choisissons \(A\ge3\) divisible par \(p\). Partons de \(b_0=b_1=1,\ b_2=1+p^\varepsilon\) et posons \(b_{n+3}=A b_{n+2}+b_n,\ a_n=p^h b_n\). Le polynôme \(X^3-AX^2-1\) est irréductible par le test des racines rationnelles. Son unique racine réelle \(\theta\) est \(>A\) (ses deux extrema locaux sont strictement négatifs). Ses deux autres racines ont module \(\theta^{-1/2}\). La suite entière positive \(a_n\) tend vers l'infini et sa décomposition sur ces trois racines donne \(a_n=\lambda\theta^n+O(\theta^{-n/2})\) avec \(\lambda>0\). Elle donne donc les arrondis sur une queue.

On a \(p^j\mid D_n\) pour tout \(n\), par le facteur \(p^{2h}\) et, si \(\varepsilon=1\), parce que \(b_n\equiv1\bmod p\) à tout rang. La transition sur les triples est inversible modulo \(p^{\varepsilon+1}\), donc le triple initial y revient à des rangs \(M\) arbitrairement grands. À un tel rang, \(D_M/p^{2h}\equiv p^\varepsilon\bmod p^{\varepsilon+1}\), et \(v_p(G_M)=j\). Une progression de raison \(c\) modulo \(p^{h+\varepsilon+1}\) exigerait, après division par \(p^h\), à la fois \(c\equiv1\) et \(c\equiv1+p^\varepsilon\bmod p^{\varepsilon+1}\).

### Application de la borne de déterminant

Si tous les \(D_n\) s'annulaient à partir de \(M\), le quotient \(a_{n+1}/a_n\) serait finalement constant et rationnel, alors qu'il tend vers \(\theta\). Pour \(\theta\) transcendant, fixons donc \(g=G_M\ge1\). Le théorème chinois fournit un entier \(c\) tel que \(a_{M+n}\equiv a_M c^n\bmod q(g)\) à tout rang \(n\ge0\). Les colonnes d'un tableau de fenêtres de la queue sont donc toutes multiples de la première modulo \(q(g)\). Chaque déterminant d'ordre \(d\) est divisible par \(q(g)^{d-1}\), en soustrayant de chaque colonne après la première un multiple convenable de celle-ci. Appliquons l'[inégalité (3) sur les fenêtres chevauchantes](Energie-sur-chaque-queue.md#une-transformation-des-colonnes) avec \(d=\lceil 2M\log\theta\rceil\). Cela donne directement (1). À vitesse critique les entiers positifs \(G_M\) sont bornés et \(G_M\mid G_{M+1}\), d'où la stabilisation. La classification aux bases algébriques termine l'implication arithmétique. [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

**Si le contenu des queues se stabilise.** Supposons que \(\gcd_{n\ge M}|a_n|=b\) soit indépendant de \(M\) pour \(M\) assez grand. Alors \(G_M/b\) lui-même est un module de progression géométrique sur la queue à partir de \(M\). En effet, posons \(u_n=a_n/b\). Chaque queue de \(u\) est primitive. Si \(p^j\mid G_M/b^2\), la congruence \(u_nu_{n+2}\equiv u_{n+1}^2\bmod p\) montre que \(p\mid u_n\) à un seul rang \(n\ge M\) entraînerait \(p\mid u_k\) pour tout \(k\ge n\). Ainsi tous les \(u_n\) sont des unités modulo \(p^j\), et les rapports \(u_{n+1}/u_n\) y sont constants. Le théorème chinois puis la multiplication par \(b\) donnent l'affirmation. La même estimation fournit
\[
 G_M\le \bigl(\theta^2\sqrt{2e\log\theta}+o(1)\bigr)b\sqrt M\,R_M.
\]
En particulier \(G_M=o(\sqrt M)\) pour une orbite transcendante de contenu stabilisé.

**Exemple sur une vraie orbite.** Pour \(Q=p^h\ge2\), prenons les racines \(\theta>\!1>\beta>0\) de \(X^2-(Q+2)X+Q\) et \(\lambda=1\). Sur une queue, les vrais arrondis sont \(a_n=\theta^n+\beta^n\) et \(r_n=-\beta^n\). On trouve exactement \(D_n=(\theta-\beta)^2 Q^n=(Q^2+4)Q^n\), donc \(G_M=(Q^2+4)Q^M\) pour \(M\) assez grand. Ce PGCD de croissance exponentielle est compatible avec la convergence absolue, puisque la base est quadratique de Pisot.

**À l'ordonnée initiale.** Si \(s_n=\sin(\pi\lambda(\pm\theta)^n)\) a une série convergente et si \(\theta\) est transcendante, son module de Cauchy \(\omega_M=\sup_{v\ge u\ge M}|\sum_{n=u}^v s_n|\) est au moins \(\sup_{n\ge M}|s_n|=(\pi+o(1))R_M\). Ainsi (1) impose \(\liminf_M \sqrt M\,\omega_M/q(G_M)\ge\pi/(\theta^2\sqrt{2e\log\theta})\). La tendance de \(\omega_M\) vers zéro laisse ouverte la possibilité d'un PGCD borné et d'une convergence conditionnelle.

## Le PGCD sur des plages finies

Pour \(\delta>0\), posons \(N=\lfloor(1+\delta)M\rfloor\) et
\[
 g_{M,\delta}=\gcd_{M\le n\le N}|D_n|,\qquad
 E_{M,\delta}=\sum_{n=M}^{N+2}|r_n|^2 .
\]
On prend encore le PGCD égal à zéro lorsque tous les défauts sont nuls. Sur une plage finie, une progression géométrique supplémentaire peut provenir du bord droit. La description suivante donne une divisibilité utilisable sur chaque plage séparément. Les résultats de cette section sont démontrés sur papier.

### Deux progressions de sens opposés

Soient \(x_0,\ldots,x_L\) des entiers non nuls, \(L\ge2\), \(p\) premier et \(j\ge1\). Supposons \(p^j\mid x_ix_{i+2}-x_{i+1}^2\) pour tout \(0\le i\le L-2\). Avec \(h=\lceil j/2\rceil\), il existe \(u,v,c,d\in\mathbb Z_p\) tels que
\[
 x_i\equiv u c^i+v d^{L-i}\pmod{p^h}\qquad(0\le i\le L).
 \tag{2}
\]
La puissance d'exposant zéro vaut \(1\), y compris pour une raison nulle.

Écrivons \(t_i=v_p(x_i)\). À tout rang intérieur où \(t_i<h\), on a \(2t_i<j\), donc \(t_{i-1}+t_{i+1}=2t_i\). Si une composante consécutive des rangs où \(t_i<h\) était encadrée de deux rangs de valuation au moins \(h\), les valuations sur la composante **et ses deux voisins** seraient une progression arithmétique. L'interpolation entre les deux valeurs extrêmes donnerait \(t_i\ge h\) partout sur la composante. Chaque composante touche donc un bord.

Si toutes les valuations sont basses, elles forment une progression arithmétique sur le mot entier. Orientons-le dans le sens où elles sont croissantes au sens large. Si le mot possède des sites hauts, sa composante basse éventuelle partant du bord gauche a des valuations croissantes jusqu'au premier site haut inclus, par la même identité aux sites bas intérieurs. Si elle est réduite au premier site, l'inégalité résulte directement du franchissement du seuil.

Dans l'un ou l'autre segment ainsi orienté, prenons \(c=x_1/x_0\in\mathbb Z_p\) en numérotant depuis son bord. Pour \(e_i=x_{i+1}-c x_i\), on a \(e_0=0\) et
\[
 x_i e_{i+1}=x_ix_{i+2}-x_{i+1}^2+x_{i+1}e_i .
\]
Tant que \(t_i<h\) et \(t_{i+1}\ge t_i\), la divisibilité \(p^h\mid e_i\) implique \(p^h\mid e_{i+1}\), car \(h+t_i\le j\). Les valeurs du segment coïncident donc modulo \(p^h\) avec \(x_0 c^i\), jusqu'au premier site haut inclus s'il existe. Dès ce site, cette progression reste nulle modulo \(p^h\). On traite la composante de droite en lisant depuis la droite. Les deux contributions occupent ainsi les composantes basses correspondantes et valent zéro aux sites hauts. En l'absence de composante d'un côté, on prend son coefficient nul. Cela prouve (2), y compris pour un mot entièrement haut.

En particulier, si \(g>0\) divise tous les défauts du mot, **tout mineur de Hankel \(\Delta\) d'ordre \(k\ge2\)** formé avec des entrées \(x_{i_\alpha+l_\beta}\) dans le mot satisfait
\[
 q(g)^{\,k-2}\mid\Delta .
 \tag{3}
\]
Pour chaque \(p^j\parallel g\), les deux termes de (2) donnent deux produits extérieurs modulo \(p^h\). Pour le second, on écrit \(L-i-l=(L-\max i-\max l)+(\max i-i)+(\max l-l)\), avec trois exposants positifs ou nuls. Relevons ces produits extérieurs sur \(\mathbb Z_p\), puis développons le déterminant en colonnes. Tout terme non nul contient au moins \(k-2\) colonnes provenant de l'erreur divisible par \(p^h\). Le produit sur les premiers donne (3). Le mot \((1,p^h,p^{2h},p^h,1)\) a tous ses défauts divisibles par \(p^{2h}\), et son Hankel d'ordre trois réduit modulo \(p\) a rang deux. Les deux bords peuvent effectivement contribuer.

Le module \(p^h\) de (2) est également optimal pour les mots entiers. Prenons \(X=p^{j+1}\) et le mot \((X,X,p^h,X,X)\). Ses défauts sont divisibles par \(p^j\), car \(2h\ge j\). Toute représentation de la forme (2) modulo \(p^{h+1}\) entraînerait
\[
 -d x_{i+2}+(1+cd)x_{i+1}-c x_i\equiv0\pmod{p^{h+1}}\qquad(i=0,1,2),
\]
comme on le vérifie sur chacune des deux progressions. Aux indices \(0\) et \(1\), cela impose successivement \(p\mid d\) et \(p\mid1+cd\), ce qui est impossible. Ce témoin concerne le lemme sur un mot fini.

### Trois bornes selon la taille de la plage et l'énergie

Supposons \(\theta>1\) transcendant, \(\lambda\ne0\) et \(a_n=\lambda\theta^n-r_n\) entiers, avec \(r_n=O(1)\). Pour chaque \(\delta>0\) fixé, on a
\[
 g_{M,\delta}>0\ \text{finalement},\qquad
 \lim_{M\to\infty}\frac{\log g_{M,\delta}}M=0.
 \tag{4}
\]
En effet, fixons \(k\ge3\) et \(0<\gamma<\delta\). Sur toute plage assez tardive, il existe un Hankel contigu d'ordre \(k\) non nul de départ \(n\in[M,(1+\gamma)M]\). C'est le lemme sur les plages de Hankel nulles, qui utilise Desnanot–Jacobi et suppose les erreurs bornées. Ce Hankel tient dans le mot \(a_M,\ldots,a_{N+2}\). Si tous les défauts y étaient nuls, tous les rapports successifs seraient égaux et le mineur s'annulerait. La borne de rang un sur la partie géométrique donne \(|\Delta|\le C_k\theta^n\) par développement dans les lignes. Comme \(g\le q(g)^2\), (3) donne \(\limsup M^{-1}\log g_{M,\delta}\le 2(1+\gamma)\log\theta/(k-2)\). On fait tendre \(k\) vers l'infini après avoir pris la limite supérieure en \(M\). [Lemme des plages de Hankel nulles](Denominateurs-des-doubles.md#des-plages-de-hankel-nulles-à-une-base-algébrique)

Pour chaque \(\delta>0\), il existe en outre \(C>0\) et une infinité de départs \(M\to\infty\) tels que
\[
 q(g_{M,\delta})^2\le C E_{M,\delta}.
 \tag{5}
\]
En particulier, si \(r_n\to0\), on a \(g_{M,\delta}=o(M)\) le long de ces départs. Voici la localisation. Les Hankel initiaux \((a_{i+l})_{0\le i,l<m}\) sont inversibles pour une infinité de \(m\), par le critère de Kronecker appliqué au pôle transcendant \(1/\theta\) de la série génératrice. L'erreur bornée suffit pour l'analyticité de sa partie restante dans le disque unité. En retirant les \(\lfloor m/4\rfloor\) premières lignes et colonnes, on garde un rang au moins \(m/2\). Partageons chacun des deux ensembles d'indices restants en un nombre borné en fonction de \(\delta\) d'intervalles, chacun de longueur au plus \(\min(1,\delta)m/8\) pour \(m\) assez grand. Par sous-additivité du rang des rectangles prolongés par zéro, l'un d'eux a rang \(k\ge c_\delta m\). Si \(M\) est la somme de ses deux indices minimaux, \(M\asymp m\) et tous les indices de ses entrées appartiennent à \([M,N]\). Ce rectangle fournit un mineur entier non nul \(\Delta\) d'ordre \(k\). [Hankel initiaux et critère de Kronecker](Spectre-des-restes.md)

Posons \(U=\sqrt{E_{M,\delta}}\). Les indices utilisés dans une ligne du mineur sont distincts, donc sa partie d'erreur a une norme au plus \(U\). Sa partie géométrique a une norme au plus \(|\lambda|\sqrt{k}\,\theta^{2m}\). En développant le déterminant et en annulant les termes ayant deux lignes géométriques, on trouve
\[
 1\le q(g_{M,\delta})^{k-2}\le|\Delta|
 \le U^{k-1}\bigl(U+|\lambda| k^{3/2}\theta^{2m}\bigr).
\]
Puisque \(U=O(\sqrt m)\) et \(k\ge c_\delta m\), la puissance \(1/(k-2)\) de \(U\bigl(U+|\lambda| k^{3/2}\theta^{2m}\bigr)\) est bornée pour \(m\) assez grand. Cela donne (5).

Enfin, supposons qu'il existe \(A>0\) et \(0<\alpha\le1\) tels que pour tout \(n\) assez grand et tout \(1\le l\le n\),
\[
 \sum_{n\le i<n+l}|r_i|^2\le A^2(l/n)^\alpha .
\]
Alors il existe \(\delta>0\) et \(C<\infty\) tels que **pour tout \(M\) assez grand**, \(1\le g_{M,\delta}\le C\). En effet, en prenant \(d=M\) et \(\gamma=1/2\) dans la minoration spectrale des matrices locales de restes, on obtient un \(B>1\) tel que la matrice \((r_{n+i})_{M\le n<\lfloor BM\rfloor,\,0\le i<M}\) a rang strictement supérieur à \(\lfloor M/2\rfloor\) sur toute plage tardive. La matrice des \(a_{n+i}\) a donc rang au moins \(\lfloor M/2\rfloor\), puisque la partie géométrique est de rang un. Prenons \(\delta=B\). Un mineur entier non nul d'ordre \(k\ge\lfloor M/2\rfloor\) est alors contenu dans le mot considéré. Dans chaque ligne de ce mineur, la norme des erreurs est au plus \(A\), par l'hypothèse avec \(l=M\le n\). La contribution géométrique est au plus \(|\lambda|\sqrt M\,\theta^{(B+1)M}\). Le développement précédent donne \(|\Delta|\le\exp(O(M))\), et (3) borne \(q(g_{M,\delta})\) par une constante. Le PGCD de la queue infinie \(G_M\) divise \(g_{M,\delta}\), donc les \(G_M\) se stabilisent aussi dans ce régime. [Minoration du rang sur chaque plage](Matrice-locale-des-restes.md#une-minoration-sur-une-fraction-du-spectre)

Le calcul du PGCD dans (4) et (5) utilise seulement les arrondis jusqu'à \(N+2\). Une croissance exponentielle sur une infinité de plages de rapport fixé contredirait (4) pour une orbite transcendante à erreurs bornées. L'implication depuis la convergence des sommes signées vers une telle croissance, ou vers une violation de (5), reste ouverte.
