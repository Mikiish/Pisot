# Les écarts \(2u_n\) aux grands rangs de \(E(7,15)\)

Soient \(u=E(7,15)\), \(\beta=\lim u_{n+1}/u_n\) et \(T(h)=\lfloor\beta h+1/2\rfloor\). Pour \(g\ge2\), \(S_g\) désigne les hauteurs normalisées \(a_0/g\) des germes de rapport exactement \(\beta\) divisibles par \(g\) à **tous** les rangs. Les ensembles \(S_g\) sont décroissants en \(g\), car la division d'un germe par un diviseur commun réduit ses innovations dans la même proportion. Un germe primitif de contenu exactement \(g\) fournit en particulier un élément de \(S_g\). [Définitions et contraintes sur les écarts](Ecarts-entre-hauteurs-normalisees.md)

**Critère démontré sur papier.** Pour que l'orbite canonique de \(E(7,15)\) tende vers les entiers, il est nécessaire et suffisant qu'à des contenus \(g\) arbitrairement grands corresponde **un seul indice** \(n=n(g)\) avec \(2u_n\in S_g-S_g\). On peut de manière équivalente demander deux germes primitifs de contenu exact \(g=2^j\) pour des indices \(j\) non bornés. Une fois l'écart réalisé, la règle de Boyd le propage sur toute la queue. [Preuve et seuil du contenu](#un-seul-écart-réalisé-par-niveau-suffit-pour-une-suite-de-boyd)

**Résultat certifié.** Aux \(65024\) rangs \(512\le n<65536\), aucun écart \(2u_n\) n'appartient à \(S_2-S_2\). Cela exclut à chacun de ces rangs une réalisation par deux hauteurs normalisées de même contenu \(g\), pour **tout** \(g\ge2\), à des hauteurs initiales arbitraires. À \(g=2\), les deux premiers défauts du premier ordre ne fournissent aucune exclusion. Seize tests successifs du second ordre suffisent pour toute la plage.

| \(g\) | Départs exclus par les deux premiers défauts de premier ordre | Départs exclus par les courbures | Dernier indice de courbure nécessaire, depuis \(k=0\) | Dernier départ atteignant cet indice |
|---:|---:|---:|---:|---:|
| 2 | 0 | 65024 | 15 | 53297 |
| 4 | 46752 | 65024 | 8 | 12841 |
| 8 | 60371 | 65024 | 6 | 9000 |

Le calcul séparé sur \(0\le n<512\) exclut également les 512 départs, dès \(g=2\) et au plus tard par la courbure d'indice 8. Ainsi \(2u_n\notin S_g-S_g\) pour tous les \(0\le n<65536\) et tous les \(g\ge2\).

## Les tests sur les descendants

Si \(h\in S_g-S_g\), la différence \(z_k\) des termes des deux suites normalisées est déterminée par \(z_0=h\) et \(z_{k+1}=T(z_k)\). En effet, le défaut de chaque suite est strictement inférieur à \(1/(2g)\) en module. Posons \(f_k=z_{k+1}-\beta z_k\). Les deux tests du tableau sont
\[
 |f_k|<1/g \quad(k=0,1),\qquad
 |f_{k+1}-\beta f_k|\le \frac1g+\frac1{4g^2\,2^k}\quad(k\ge0).
\]
Pour la seconde inégalité, une suite normalisée \(v\) satisfait
\[
 ((S-\beta)^2v)_k=v_{k+2}-v_{k+1}^2/v_k+(v_{k+1}-\beta v_k)^2/v_k .
\]
L'innovation est de module \(\le1/(2g)\). Les corrections quadratiques des deux suites appartiennent toutes deux à \([0,1/(4g^2\,2^k)]\), puisque chaque terme normalisé est \(\ge2^k\). Leur différence reste donc bornée par cette même quantité.

**Calcul entier.** Le programme utilise \(G=2^{112}\). Pour \(e_i=u_{i+1}-\beta u_i\) et \(D_i=u_i u_{i+2}-u_{i+1}^2\), l'identité
\[
                e_i=(u_i e_{i+1}-D_i)/u_{i+1}
\]
permet de descendre à partir de \(|e_b|<1/2\), avec \(b=65536+48+112+2\). À chaque pas on arrondit vers l'extérieur les deux bornes de \(G e_i\). Un second intervalle dyadique pour \(\beta\) vient de \(|\beta-u_{141}/u_{140}|<1/(2u_{140})\). Pour \(h=2u_n\), écrivons \(z_k=2u_{n+k}+c_k\). Alors \(c_0=0\) et
\[
                 c_{k+1}=R(\beta c_k-2e_{n+k}).
\]
On vérifie que les deux bornes donnent le même arrondi à chaque pas. Les défauts \(f_k=c_{k+1}-\beta c_k+2e_{n+k}\) sont ensuite encadrés sur la même grille, puis les courbures sur la grille de dénominateur \(G^2\). Le programme ne rejette un départ que lorsque la borne inférieure du module dépasse le seuil prescrit pour la courbure. Pour chacun des trois derniers départs du tableau, un second calcul applique l'encadrement rationnel \((2u_{b+1}\pm1)/(2u_b)\) directement aux entiers \(z_k\) et confirme le premier rang de rejet. [Programme du certificat](verifier_ecarts_doubles_aux_grands_rangs.js)

```powershell
node verifier_ecarts_doubles_aux_grands_rangs.js 512 65536 48
node verifier_ecarts_doubles_aux_grands_rangs.js 0 512 48
```

## Un seul écart réalisé par niveau suffit pour une suite de Boyd

Soit \(a\) un **germe de Boyd** de rapport \(\beta>2\), et \(\lambda=\lim a_n/\beta^n\). Définissons \(\eta=\sup_n|a_{n+1}-\beta a_n|\). On a \(\eta<1/2\). En effet, les quotients \(q_n=a_{n+1}/a_n\) sont tous \(>2\), et \(|q_{j+1}-q_j|\le1/(2a_{j+1})\) par la règle de Boyd. En sommant, on obtient \(|a_{n+1}-\beta a_n|\le\frac12\sum_{k\ge1}a_n/a_{n+k}<1/2\). Pour \(j\ge n\), cela donne à son tour \(q_j>\beta-1/(2a_n)\). Une seconde majoration géométrique donne alors \(|a_{n+1}-\beta a_n|\le1/[2(\beta-1-1/(2a_n))]\) dès que le dénominateur est positif et \(\beta-1/(2a_n)>1\). La limite supérieure est donc au plus \(1/[2(\beta-1)]<1/2\), et le maximum du préfixe restant est aussi strictement inférieur à \(1/2\). [Bornes du premier défaut](Piles-de-germes-de-Boyd.md#propagation-des-piles-de-doubles)

Supposons que \(2a_n\in S_g-S_g\) à **un seul** rang \(n\) avec \(2\eta+1/g<1\). La suite différence \(z\) satisfait \(z_0=2a_n\) et \(|z_{k+1}-\beta z_k|<1/g\). Dès que \(z_k=2a_{n+k}\), l'entier \(z_{k+1}-2a_{n+k+1}\) a un module \(<1/g+2\eta<1\). Il est nul. Ainsi
\[
 z_k=2a_{n+k},\qquad 2a_{n+k}\in S_g-S_g,\qquad
 \sup_{j\ge n}|a_{j+1}-\beta a_j|\le\frac1{2g}.
\]
Le principe de propagation et la borne sur le défaut de la queue sont vérifiés dans Lean, sous les hypothèses explicites sur les deux défauts. [Lemme compilé](Pisot.lean#L2997)

En particulier, si des niveaux \(g\) non bornés sont réalisés, chacun à une date qui peut dépendre de \(g\), le défaut tend vers zéro. Par sommation géométrique, \(a_n-\lambda\beta^n\to0\).

**Réciproque élémentaire pour \(S_g\), à toute base \(\beta>2\).** Si \(a_n-\lambda\beta^n\to0\), les défauts \(a_{n+1}-\beta a_n\) et les innovations \(I_n=a_{n+2}-a_{n+1}^2/a_n\) tendent vers zéro. Pour tout entier \(g\ge2\) fixé, sur toute queue assez tardive, \(|3gI_n|<1/2\). Les deux suites \(ga\) et \(3ga\) y suivent la règle de Boyd, puisque leurs innovations sont exactement \(gI_n\) et \(3gI_n\). Elles ont le même rapport \(\beta\) et des hauteurs normalisées \(a_n\) et \(3a_n\). Ainsi \(2a_n\in S_g-S_g\) à tout rang assez grand. Pour tout vrai germe de Boyd de rapport \(\beta>2\), cette construction et l'implication précédente donnent
\[
 a_n-\lambda\beta^n\longrightarrow0
 \quad\Longleftrightarrow\quad
 \sup\{g\ge2:\ \exists n\ge0,\ 2a_n\in S_g-S_g\}=+\infty .
\]
En base transcendante, une construction supplémentaire fournit deux germes **primitifs de contenu exactement \(2^j\)**, pour chaque \(j\). La version à contenus exacts de l'équivalence s'applique aussi à \(E(7,15)\) car, si son orbite canonique est homocline, le théorème de Pisot et l'exclusion de Pisot par Boyd imposent une base transcendante. [Construction des deux germes primitifs de contenu exact](Crible-pour-un-contenu-prescrit.md#un-critère-dans-les-deux-sens-pour-une-suite-candidate)

**Seuil explicite pour \(E(7,15)\).** Pour tout terme initial \(A\ge128\) d'un germe du même rapport, l'estimation \(|a_1-\beta A|\le1/[2(\beta-1-1/(2A))]\) et \(\beta>2129/1000\) donnent une borne uniforme \(\rho<4/9\). Les quatre premières paires de \(u\), dont les premiers termes \(7,15,32,68\) sont inférieurs à 128, satisfont déjà cette borne \(4/9\) avec marge, d'après \(2129/1000<\beta<213/100\). Chaque terme original d'un germe donnant un élément de \(S_g\), \(g\ge2\), dépasse \(2^{24}\) par le certificat des triplets. Le défaut de chacun des deux germes normalisés est donc strictement inférieur à \(4/(9g)\). Pour \(g\ge8\), dès que \(z_k=2u_{n+k}\), le prochain écart entier a un module strictement inférieur à
\[
                       \frac89+\frac{8}{9g}\le1 .
\]
À chaque \(g\ge8\), l'ensemble des indices \(n\) tels que \(2u_n\in S_g-S_g\) est donc vide ou forme une queue entière. Le rejet certifié à \(n=65535\) exclut par propagation **tous les départs \(0\le n<65536\)** à ces niveaux. Le premier rang éventuel d'une telle queue reste inconnu. [Certificat des triplets](Diviseurs-des-triplets-en-hauteur-normalisee.md)

### Un rejet peut être suivi d'une réalisation trois rangs plus tard

Posons \(\beta=1+\sqrt2\), \(\gamma=1-\sqrt2\) et \(a_n=\beta^{n+4}+\gamma^{n+4}\). Les premiers termes sont \(34,82,198,478\) et \(a_{n+2}=2a_{n+1}+a_n\). Le déterminant initial \(34\cdot198-82^2=8\) change de signe à chaque rang par la récurrence. Ainsi \(I_n=8(-1)^n/a_n\), et \(|I_n|\le8/34<1/2\). Cette suite est le germe \(E(34,82)\) de rapport \(\beta\).

Au niveau fixe \(g=8\), l'écart \(2a_0=68\) échoue au premier défaut. En effet, \(1/8<68\sqrt2-96<1/2\), donc \(\|68\beta\|_{\mathbb Z}>1/8\), alors que tout élément de \(S_8-S_8\) doit avoir un défaut \(<1/8\). Dès le rang \(3\), \(a_n\ge478>48\cdot8\). Les deux suites \(8a\) et \(24a\) y ont des innovations de module \(<1/2\), si bien que \(2a_n\in S_8-S_8\) pour tout \(n\ge3\).

Le même germe donne un tel changement à des rangs arbitrairement tardifs, en choisissant le niveau \(g_n=\lceil a_n/4\rceil\). En effet, \(e_n=a_{n+1}-\beta a_n=(\gamma-\beta)\gamma^{n+4}\). On a \(2|e_n|\le4\sqrt2\,|\gamma|^4<1/2\), donc \(\|2a_n\beta\|_{\mathbb Z}=2|e_n|\). Comme \(\beta|\gamma|=1\),
\[
 2g_n|e_n|\ \ge\ \sqrt2\,a_n|\gamma|^{n+4}
            \ \ge\ \sqrt2(1-|\gamma|^8)>1 .
\]
Ainsi \(2a_n\notin S_{g_n}-S_{g_n}\). Or \(q_0=82/34\in[12/5,5/2]\), intervalle préservé par \(q\mapsto2+1/q\). Donc \(a_{n+3}=5a_{n+1}+2a_n\ge14a_n>48g_n\) puisque \(a_n\ge34\). Les innovations des deux multiples \(g_na,3g_na\) sont de module \(<1/2\) à tout rang \(k\ge n+3\). Par conséquent \(2a_k\in S_{g_n}-S_{g_n}\) pour tous ces \(k\). Ce témoin concerne les hauteurs divisibles dans \(S_g\) et la propagation des rejets.

## Une obstruction à la série canonique sur les plages d'innovations d'un signe

Soient \(a\) un germe de Boyd de rapport \(\beta>2\), \(\lambda=\lim a_n/\beta^n\), \(r_n=\lambda\beta^n-a_n\) et \(I_n=a_{n+2}-a_{n+1}^2/a_n\). Si la série \(\sum_n\sin(2\pi\lambda\beta^n)\) converge, alors
\[
 \lim_{A\to\infty}
 \ \sup_{\substack{B\ge A\\ I_A,\ldots,I_B\ \text{de même signe au sens large}}}
             \sum_{n=A}^{B}|I_n|=0 .
\]
En particulier, pour \(E(7,15)\) à l'abscisse positive, il suffirait de trouver un \(\epsilon>0\) et des plages de signe constant arbitrairement tardives, de masse au moins \(\epsilon\), pour exclure la convergence à l'ordonnée \(2\pi\lambda\).

**Preuve.** Le premier défaut \(e_n=a_{n+1}-\beta a_n\) vérifie \(\sup|e_n|<1/2\). Par sommation des différences de \(a_n/\beta^n\), \(\sup|r_n|\le 1/[2(\beta-1)]<1/2\). La convergence de la série impose \(\sin(2\pi r_n)\to0\), donc \(r_n\to0\), puis \(I_n\to0\). Notons \(R_A=\sup_{j\ge A}|r_j|\), \(J_A=\sup_{j\ge A}|I_j|\), et \(\omega_A=\sup_{B\ge A}|\sum_{n=A}^B\sin(2\pi r_n)|\).

On a \((S-\beta)^2r_n=-I_n-e_n^2/a_n\) avec \(e_n^2/a_n=O(\beta^{-n})\). Sommons sur \([A,B]\). Le remplacement de la somme des termes décalés de \(r\) par celle de \(r\) coûte seulement \(O_\beta(R_A)\) aux deux bords. Ainsi, uniformément en \(B\),
\[
 \sum_{n=A}^B I_n=-(\beta-1)^2\sum_{n=A}^B r_n+O_\beta(R_A)+O_a(\beta^{-A}).
\]
L'inverse de \((S-\beta)^2\) sur les suites bornées a pour coefficients \(w_j=(j+1)\beta^{-j-2}\), \(j\ge0\). Dans la somme sur \([A,B]\) de la convolution, les innovations d'indices \(\le B\) sont comptées avec un poids total \(\le\sum w_j\), et celles au-delà de \(B\) contribuent au plus \(J_A\sum j w_j\). Les deux séries de poids convergent. Il vient
\[
 \sum_{n=A}^B|r_n|\ll_\beta \sum_{n=A}^B|I_n|+J_A+O_a(\beta^{-A}).
\]
Enfin, \(\sin(2\pi r_n)=2\pi r_n+O(R_A^2|r_n|)\). Sur une plage d'innovations d'un signe, écrivons \(M=\sum|I_n|=|\sum I_n|\). Les deux estimations donnent
\[
 M\le C_{a,\beta}\bigl(\omega_A+R_A+\beta^{-A}
                               +R_A^2(M+J_A)\bigr).
\]
Comme \(R_A\to0\), le terme en \(M\) du membre droit s'absorbe. Les autres termes tendent vers zéro, indépendamment de \(B\). Cette condition porte sur la convergence signée de la série à \(x=\beta,\ y=2\pi\lambda\). L'homoclinie seule ne fournit pas le module de Cauchy \(\omega_A\).
