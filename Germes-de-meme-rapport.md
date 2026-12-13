# Germes d'arrondi de même rapport

Notons \(R(x)=\lfloor x+1/2\rfloor\). Une suite de Boyd \(E(a_0,a_1)\) part de deux entiers positifs et suit \(a_{n+2}=R(a_{n+1}^2/a_n)\) dès \(n=0\). Le rapport est \(\theta=\lim a_{n+1}/a_n\). Lorsqu'on part d'une queue, l'indice zéro désigne son premier rang où la règle est imposée. [Boyd, définition (1.1)](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=1)

## Une dynamique à un seul entier quand le rapport dépasse deux

**Déduction sur papier.** Si \(\theta>2\), alors à tout rang
\[
 a_{n+1}=R(\theta a_n),\qquad a_n=R(\lambda\theta^n),\qquad
 \lambda=\lim_{n\to\infty}a_n\theta^{-n}>0 .
\]

Posons \(q_n=a_{n+1}/a_n\). Si \(q_n\le2\), alors \(a_{n+1}^2/a_n\le 2a_{n+1}\). L'arrondi conserve cette borne entière, donc \(q_{n+1}\le2\), et la récurrence donnerait \(\theta\le2\). Ainsi \(a_{n+k}>2^k a_n\) pour \(k\ge1\). L'innovation d'arrondi donne exactement \(|q_{j+1}-q_j|\le 1/(2a_{j+1})\). En sommant sur la queue à partir de \(n\), on obtient
\[
 |q_n-\theta|\le\frac12\sum_{k\ge1}\frac1{a_{n+k}}<\frac1{2a_n}.
\tag{1}
\]
L'entier \(a_{n+1}\) est donc strictement à moins de \(1/2\) de \(\theta a_n\). Cette même majoration implique \(\sum_n|q_n-\theta|<\infty\), d'où la convergence du produit \(a_0\prod_{j<n}(q_j/\theta)=a_n\theta^{-n}\) vers \(\lambda>0\). Posons \(d_n=a_{n+1}-\theta a_n\). En sommant les différences des termes de la suite \((a_n\theta^{-n})_n\), il vient
\[
 |a_n-\lambda\theta^n|
 =\left|\sum_{j\ge0}\theta^{-j-1}d_{n+j}\right|
 <\frac1{2(\theta-1)}<\frac12 .
\tag{2}
\]

À rapport fixé, un entier commun à deux suites, même à des rangs différents, détermine par (1) toute la queue commune. Le passé est unique à partir de deux entiers consécutifs \(b<c\), car tout prédécesseur appartient à l'intervalle d'extrémités \(b^2/(c+1/2)\) et \(b^2/(c-1/2)\), de longueur \(b^2/(c^2-1/4)<1\). En remontant, les entiers positifs descendent strictement. On atteint donc une unique suite de départ sans prédécesseur. À rapport fixé, les multiplicateurs canoniques de deux départs différents sont espacés d'au moins \(1-1/(\theta-1)\), par (2) et l'écart entier entre leurs termes initiaux. Pour un rapport entier \(m>2\), chaque départ \(a_0\) premier à \(m\) définit déjà une suite \(a_0m^n\) sans prédécesseur. La séparation des multiplicateurs est donc une propriété des départs indexés, même quand les classes à décalage près sont infinies.

Si deux rapports \(\theta,\theta'\ge2+\varepsilon\) ont un entier commun \(A\ge1/\varepsilon\), leurs quotients après la rencontre sont minorés par \(s=2+\varepsilon/2\), d'après (1). La série géométrique donne alors \(|q_n-\theta|\le 1/[2(s-1)a_n]\) et de même à l'autre rapport. Si les rapports diffèrent, les successeurs de \(A\) doivent différer d'au moins une unité, car la paire commune fixerait toute la suite. On en déduit
\[
 |\theta-\theta'|\ge\frac{1-1/(s-1)}{A}.
\tag{3}
\]

## Isolement autour du rapport de \(E(7,15)\) pour les départs au plus \(2^{24}\)

Écrivons \(u=E(7,15)\) et \(\theta_*=\lim u_{n+1}/u_n\). Le rapport initial \(15/7\) est supérieur à \(2\) et cette inégalité persiste en avant. En effet, si \(b>2a\), alors \(b^2/a\ge2b+b/a>2b+2\). La somme géométrique utilisée en (1) donne \(\theta_*>15/7-1/14>2\). La boîte testée est l'intervalle fermé
\[
 J=\left[\frac{u_{65}}{u_{64}}-2^{-53},\ \frac{u_{65}}{u_{64}}+2^{-53}\right],
 \qquad
 \frac{u_{65}}{u_{64}}=\frac{15204261421186919166431}{7141126085662672988139}.
\]
Par (1), \(|\theta_*-u_{65}/u_{64}|<1/(2u_{64})<2^{-54}\). La boîte est entièrement au-dessus de \(2\) et contient \([\theta_*-2^{-54},\theta_*+2^{-54}]\).

**Résultat certifié par calcul exact.** Parmi les suites de Boyd commençant par un entier \(A\) avec \(1\le A\le2^{24}\), celles dont le rapport appartient à \(J\) sont exactement les vingt décalages de \(E(7,15)\) commençant en \(u_0,\ldots,u_{19}\). Les vingt valeurs de départ sont
\[
\begin{gathered}
7,15,32,68,145,309,658,1401,2983,6351,13522,28790,61297,130508,\\
277866,591608,1259600,2681830,5709918,12157058.
\end{gathered}
\]
En particulier \(\theta_*\) est l'unique rapport réalisé dans toute la boîte testée pour cette borne sur \(A\). Parmi ces décalages, l'original \(E(7,15)\) est l'unique départ sans prédécesseur. En effet, pour la paire \((7,15)\) le prédécesseur devrait appartenir à l'intervalle d'extrémités \(98/31\) et \(98/29\), qui ne contient aucun entier. Tous les autres départs ont pour prédécesseur le terme précédent de l'original.

Le [programme de vérification](verifier_germes_meme_rapport.js) parcourt les \(16\,777\,216\) valeurs initiales. Si \(\theta'\in J=[J_-,J_+]\) est un rapport possible, le successeur de \(A\) appartient à \([R(J_-A),R(J_+A)]\) par (1). Dans le calcul, ces deux extrémités coïncident pour chaque départ. Le successeur ainsi fixé, la règle de Boyd construit les termes nécessaires aux 25 contraintes suivantes, aux rangs \(n=0,\ldots,24\). Pour chaque paire \((a_n,a_{n+1})\), on impose que \([J_-a_n,J_+a_n]\) rencontre \([a_{n+1}-1/2,a_{n+1}+1/2]\). Ces contraintes sont nécessaires individuellement pour tout rapport dans la boîte. Le programme exclut tous les départs sauf ceux qui sont déjà réalisés par l'original, ce qui donne aussi le sens réciproque. Les comparaisons se font par produits croisés exacts en `BigInt`, y compris aux extrémités. Le résultat porte sur les rapports des suites engendrées par la règle de Boyd dès les deux valeurs initiales testées.

```powershell
node verifier_germes_meme_rapport.js
```

## Une excursion uniforme en treize rangs sur la même boîte

Pour tout \(\beta\in J\) et tout réel \(\mu\) tel que \(1\le R(\mu)\le2^{24}\), le même certificat établit
\[
 \max_{0\le n\le12}\|\mu\beta^n\|_{\mathbb Z}>\frac1{20}.
\tag{4}
\]
Considérons un bloc avec \(\mu\beta^n=a_n+r_n\), \(|r_n|\le1/20\) et \(a_n=R(\mu\beta^n)\). Les \(a_n\) sont positifs et \(a_n\ge a_0=A\), puisque \(\mu>0\), \(\beta>1\) et que \(R\) est croissant. Le défaut \(d_n=a_{n+1}-\beta a_n=\beta r_n-r_{n+1}\) satisfait \(|d_n|\le(1+\beta)/20<1/2\), donc \(a_{n+1}=R(\beta a_n)\). Pour \(A\ge4\), l'identité
\[
 a_{n+2}-a_{n+1}^2/a_n=d_{n+1}-\beta d_n-d_n^2/a_n
\]
donne en outre un module au plus \((1+\beta)^2(1+1/80)/20<1/2\), puisque \(\beta<32/15\) sur \(J\). Les entiers du bloc suivent donc la règle de Boyd aux rangs où les trois termes sont présents et coïncident avec la trajectoire calculée depuis \((A,R(\beta A))\).

Pour chaque départ \(4\le A\le2^{24}\), le programme trouve un indice \(k\le14\) où la paire \((a_k,a_{k+1})\) de cette trajectoire satisfait l'une des deux inégalités exactes
\[
 (20a_{k+1}-1)D>(20a_k+1)U,
 \qquad
 (20a_k-1)L>(20a_{k+1}+1)D,
\]
avec \(J=[L/D,U/D]\). Chacune implique \(|a_{k+1}-\beta a_k|>(1+\beta)/20\) pour tout \(\beta\in J\), et borne donc la longueur du bloc à \(k+1\). Le rang maximal trouvé est \(14\), ce qui donne une première borne de quinze termes. Pour les vingt départs qui passent le test d'isolement précédent, les premiers témoins, dans l'ordre des départs, sont \(3,2,1,0,0,7,6,5,4,3,2,1,0,0,2,1,0,1,0,0\).

Pour \(A=1,2,3\), la règle \(a_{n+1}=R(\beta a_n)\) impose respectivement un début \((1,2,4)\), \((2,4)\) ou \((3,6)\) sur \(J\). Chacun contient une paire dont le défaut est au moins \(2\beta-4>(1+\beta)/20\), car \(\beta>17/8\).

[Lemme Lean qui assure la règle de Boyd à partir des deux écarts locaux](Pisot.lean#L2711)

**Longueur optimale.** Pour un départ dont le premier témoin est au rang \(k\ge8\), le programme teste sur la trajectoire de Boyd les contraintes supplémentaires sur \(\mu\), en allant au plus jusqu'à l'indice \(k\). Les départs où \(k<8\) donnent déjà une longueur au plus huit. À chaque indice \(i\), l'intervalle admissible pour \(\mu\) est contenu dans
\[
 \left[\frac{a_i-1/20}{J_+^i},\frac{a_i+1/20}{J_-^i}\right].
\]
L'intersection de ces intervalles extérieurs est vide pour tous les candidats à un bloc de treize termes. On obtient donc (4). Dans l'autre sens, le calcul intersecte les intervalles intérieurs
\[
 \left[\frac{a_i-1/20}{J_-^i},\frac{a_i+1/20}{J_+^i}\right],
\]
qui conviennent simultanément pour tout \(\beta\in J\). Il donne le témoin \(\mu=654552466521/65536\) pour les douze rangs \(0,\ldots,11\), avec les entiers
\[
\begin{gathered}
9987678,21264891,45275347,96396311,205238599,436976084,\\
930371280,1980865201,4217485029,8979500453,19118367423,40705156688.
\end{gathered}
\]
La longueur maximale est donc exactement douze pour chaque \(\beta\in J\), avec le même témoin dans toute la boîte. Pour un multiplicateur de module inférieur à \(1/2\), on peut prendre comme départ le premier rang \(n\) tel que \(|\mu|\beta^n\ge1/2\). L'amplitude y est inférieure à \(\beta/2\) et (4) s'applique à partir de ce rang. Les distances sont invariantes par changement du signe de \(\mu\).

### Un contrôle du PGCD à tout rang

Soient \(a_{n+i}=R(\mu\beta^{n+i})\) sur une fenêtre de treize rangs, avec \(\beta\in J\) et \(a_n>0\), et soit \(g\) leur PGCD. Si \(g\ge10\), les entiers \(a_{n+i}/g\) approchent l'orbite de multiplicateur \(\mu\beta^n/g\) à distance au plus \(1/(2g)\le1/20\). Le premier entier est positif et, par (4), il dépasse \(2^{24}\). Ainsi, à chaque rang,
\[
 g\le \max\left(9,\frac{a_n}{2^{24}+1}\right).
\]
La borne vaut aussi pour le PGCD d'une fenêtre plus longue, notamment de vingt-six rangs. Par (2), elle s'applique à tous les rangs de \(E(7,15)\) à son multiplicateur canonique.

**Pour les germes de Boyd, dès le diviseur \(2\).** Si une suite de Boyd de rapport \(\beta\in J\) a treize termes consécutifs tous divisibles par un même \(g\ge2\), son premier terme sur ce bloc est strictement supérieur à \(2^{24}g\). Un second certificat classe les triplets en testant ensuite chaque échelle entière admissible sur la suite originale. Il ramène treize à huit et montre que sept termes sont effectivement réalisables. [Classification des triplets et borne optimale](Diviseurs-des-triplets-en-hauteur-normalisee.md)

En effet, divisons les termes du bloc par \(g\). Pour chaque paire consécutive \((a,b)\) du bloc quotient, (1) donne \(|b-\beta a|<1/(2g)\le1/4\). Pour chaque triplet \((a,b,c)\), on a \(|c-b^2/a|\le1/(2g)\le1/4\), donc \(c=R(b^2/a)\). Le certificat teste ces deux conditions pour les \(2^{24}\) premiers termes normalisés. Le premier successeur est déterminé par la boîte \(J\). Si une paire au rang \(k\) échoue au test de l'intervalle fermé de rayon \(1/4\), le bloc a au plus \(k+1\) termes. Un échec du triplet à ce rang donne au plus \(k+2\) termes. La plus grande borne renvoyée par ce test est douze. Le départ normalisé \(4\,411\,190\) est le premier où le filtre renvoie douze. L'existence d'un germe de rapport dans \(J\) ayant un bloc divisible de cette longueur demanderait en outre de réaliser sa continuation infinie. [Programme de vérification](verifier_germes_meme_rapport.js)

Le même calcul s'applique aux congruences sur des suites filtrées. Supposons \(|a_j-\mu\beta^j|\le R_0\) sur les rangs utilisés et soit \(P\in\mathbb Z[X]\), avec \(S\) le décalage. Si \(b_{n+i}=(P(S)a)_{n+i}\) sont tous divisibles par un entier \(q\ge1\) pour \(0\le i\le12\), avec \(q\ge20R_0\sum_j|[X^j]P|\) et \(b_n\ne0\), alors \(|b_n|\ge(2^{24}+1)q\). En effet, après division par \(q\) et choix du signe qui rend le premier entier positif, l'erreur par rapport à l'orbite de multiplicateur \(\pm\mu P(\beta)\beta^n/q\) est au plus \(1/20\) sur la fenêtre.
