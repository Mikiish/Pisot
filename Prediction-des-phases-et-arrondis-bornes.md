# Prédire les phases complexes et les arrondis à écart borné

Soient \(x=\pm\theta\), \(\theta>1\), \(\lambda\in\mathbb R\setminus\{0\}\) et \(z_n=\exp(2\pi i\lambda x^n)\). Écrivons \(Su_n=u_{n+1}\). Un prédicteur est ici **un seul** filtre \(f(S)=\sum_{j\ge1}c_jS^j\) avec \(\sum_j|c_j|\le1\) et des coefficients complexes indépendants de \(n\). Le résultat suivant est une déduction sur papier.

\[
 \exists f:\ (1-f(S))z\in\ell^2
 \quad\Longleftrightarrow\quad
 \theta\text{ est un nombre de Pisot et }\lambda\in\mathbb Q(\theta).
 \tag{1}
\]

On n'impose aucune limite aux \(z_n\). Dans le cas affirmatif, \(z_n\) approche exponentiellement une suite périodique de racines de l'unité, donc un décalage unique \(f=S^h\) convient. Pour la série initiale, prendre \(\lambda=y/(2\pi)\) rend \(\sin(yx^n)=\operatorname{Im}z_n\). La condition dans (1) porte sur les phases complexes.

## Différence seconde d'une suite bornée

Soit \(u\) une suite complexe bornée. Supposons \(e=(1-f(S))u\in\ell^2\). Si \(\sum|c_j|<1\), l'inverse géométrique de \(1-f\) converge en norme de Wiener et donne \(u\in\ell^2\). Pour un seul coefficient \(c_a\) de module un, \(Q=1-c_a X^a\) donne directement \(Q(S)^2u\in\ell^2\).

Sinon choisissons deux coefficients non nuls d'indices \(a<b\). Écrivons \(d=b-a,\ \eta=(c_b/|c_b|)/(c_a/|c_a|),\ Q=1-\eta X^d,\ p=2\min(|c_a|,|c_b|)\). Avec la norme de Wiener \(\|\sum d_j X^j\|_A=\sum|d_j|\), on peut décomposer \(f=pB+(1-p)g\), où \(B=(c_a/|c_a|)X^a(1+\eta X^d)/2\) et \(\|g\|_A\le1\). Si \(p=1\), prendre \(f=B\). L'unimodalité des coefficients binomiaux donne
\[
 \|QB^j\|_A=2^{1-j}\binom{j}{\lfloor j/2\rfloor}\le C(j+1)^{-1/2}.
\]
En développant \(f^m\) et en prenant les normes, on obtient \(\|Q f^m\|_A\le C\,\mathbb E[(1+J_m)^{-1/2}]\to0\) avec \(J_m\) de loi binomiale \((m,p)\). Ceci permet de traiter **toute suite bornée**, puisque \(\|Q^2 f(S)^m u\|_\infty\le 2\|Qf^m\|_A\|u\|_\infty\).

Sur \(|w|=1\), la même paire donne \(1-|f(w)|\ge(p/8)|Q(w)|^2\). Les multiplicateurs \(Q^2\sum_{j=0}^{m-1}f^j\) sont donc uniformément bornés sur le cercle. Par Parseval, les opérateurs correspondants sur \(\ell^2(\mathbb N)\) ont une norme uniforme, en prolongeant par zéro puis en restreignant la convolution bilatérale. Appliqués à \(e\), ils convergent coordonnée par coordonnée vers \(Q(S)^2u\). Le lemme de Fatou donne \(Q(S)^2u\in\ell^2\). [Inégalité sur le cercle et preuve pour les suites tendant vers zéro](Predicteurs-contractants-et-sinus.md)

De plus \(Q(S)u\in\ell^4\). Sur chaque classe \(n=r+jd\), posons \(v_j=\eta^ju_{r+jd}\). La suite \(v\) est bornée, sa différence seconde appartient à \(\ell^2\), et \(|v_{j+1}-v_j|=|Q(S)u_{r+jd}|\). La sommation par parties des cubes des premiers écarts, appliquée séparément aux parties réelle et imaginaire de \(v\), prouve l'affirmation. La preuve utilise la bornitude de \(v\) pour les termes de bord et fonctionne même si \(v\) n'a pas de limite. [Estimation par sommation par parties](Predicteurs-contractants-et-sinus.md#retrouver-les-restes-à-partir-des-sinus)

## Caractère multiplicatif des phases

Pour \(|a|=|w|=1\), l'identité
\[
 w^2(ac-b^2)=a(a-2wb+w^2c)-(a-wb)^2
\]
donne \(|ac-b^2|\le |a-2wb+w^2c|+|a-wb|^2\). Cette inégalité est compilée dans [Pisot.norm_hankel_minor_le_weighted_difference](Pisot.lean#L1947). Appliquons-la aux trois phases \(a=z_n,\ b=z_{n+d},\ c=z_{n+2d}\) avec \(w=\eta\). Le membre de droite est de carré sommable d'après les deux estimations précédentes. Comme \(|b|=1\),
\[
 |ac-b^2|=\left|\exp\!\big(2\pi i\lambda(x^d-1)^2x^n\big)-1\right|.
\]
Le cas \(\|f\|_A<1\) aurait donné \(z\in\ell^2\), impossible pour des phases de module un. Dans tous les autres cas, \(|e^{2\pi i t}-1|\ge4\|t\|_{\mathbb Z}\) donne un multiplicateur non nul \(\mu=\lambda(x^d-1)^2\) avec \(\sum\|\mu\theta^n\|_{\mathbb Z}^2<\infty\). Le théorème quadratique de Pisot impose que \(\theta\) soit un nombre de Pisot. La classification des multiplicateurs donne \(\mu\in\mathbb Q(\theta)\), puis \(\lambda\in\mathbb Q(\theta)\). [Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Inversement, prenons un entier \(q\ge1\) tel que \(q\lambda\in\mathbb Z[\theta]\). Les traces \(T_n=\operatorname{Tr}(q\lambda x^n)\) sont entières et vérifient la récurrence unitaire de \(x\). Leurs classes modulo \(q\) sont donc finalement périodiques. Les conjugués autres que \(x\) sont de module inférieur à un, d'où \(|q\lambda x^n-T_n|=O(\rho^n)\) pour un \(\rho<1\). Les \(z_n\) approchent ainsi exponentiellement \(\exp(2\pi i T_n/q)\), ce qui termine (1).

Si l'on suppose des prédictions séparées de carré sommable pour \(\sin(2\pi\lambda x^n)\) et pour \(\cos(2\pi\lambda x^n)\), avec un filtre contractant propre à chaque suite, la même classification vaut. Pour une suite réelle, on prend les parties réelles des coefficients. Alors \(\eta=\pm1\), donc la différence seconde à tout pas multiple de \(2d\) est de carré sommable. Prendre un pas commun pour les deux suites, puis appliquer l'identité sur les phases avec \(w=1\). La convergence de la seule série des sinus laisse ouverte l'existence de ces prédictions.

## Un filtre commun à tous les rangs

Pour une base transcendante fixée \(\theta>1\) et presque tout \(\lambda\) pour la mesure de Lebesgue, on a pourtant, pour chaque \(N\ge1\),
\[
 \inf_{h\ge1}\sum_{n<N}|z_{n+h}-z_n|^2=0.
\]
En effet, les blocs \((\lambda x^{h+j}\bmod 1)_{0\le j<N}\), \(h=1,2,\ldots\), sont équirépartis dans le tore. Pour le vérifier, tout caractère entier non trivial donne une fréquence \(\beta=P(x)\ne0\), où \(P\) est un polynôme entier non nul. Sur chaque intervalle borné de multiplicateurs, la moyenne quadratique intégrée de \(H^{-1}\sum_{h\le H}\exp(2\pi i\lambda\beta x^h)\) est \(O(1/H)\). En effet, pour \(l<h\) les intégrales croisées sont \(O_\beta(1/|x^h-x^l|)\) et leur somme est bornée par \(C_{\beta,\theta}\sum h\theta^{-h}\). Sur \(H=j^2\), l'intégrabilité de la somme des carrés entraîne la convergence presque partout vers zéro. Les intervalles entre carrés ont une longueur \(o(j^2)\). Le critère de Weyl et une intersection dénombrable donnent l'équirépartition pour chaque \(N\). Les blocs visitent ainsi tout voisinage du premier bloc. L'exemple montre pourquoi la compacité employée dans le cas des restes \(r_n\to0\) ne se transmet pas à des phases arbitraires. [Critère sur les préfixes quand les restes tendent vers zéro](Predicteurs-contractants-et-sinus.md)

## Entiers prescrits à distance bornée

Soient maintenant \(a_n\in\mathbb Z,\ r_n=\lambda x^n-a_n\) une suite bornée, sans autre hypothèse. Il existe un prédicteur fixe avec \((1-f(S))r\in\ell^2\) exactement lorsque \(r_n\) approche exponentiellement un profil périodique. Dans ce cas \(\theta\) est de Pisot, \(\lambda\in\mathbb Q(\theta)\), et \(a_n-\operatorname{Tr}(\lambda x^n)\) est finalement rationnel et périodique.

En effet le cas réel donne \((1-S^h)^2r\in\ell^2\) pour un entier \(h\ge1\), y compris si \(r\in\ell^2\). Il s'agit des erreurs d'un multiplicateur \(\mu=\lambda(1-x^h)^2\ne0\). Pisot et Kwapisz s'appliquent comme ci-dessus. De plus, \(\mu\) appartient au module dual localisé de Kwapisz, donc \(\operatorname{Tr}(\mu x^n)\) est entier sur la queue et \(\mu x^n-\operatorname{Tr}(\mu x^n)\to0\) exponentiellement. Par unicité de l'entier le plus proche, \((1-S^h)^2a_n=\operatorname{Tr}(\mu x^n)\) finalement. Sur chaque classe modulo \(h\), la différence bornée \(a_n-\operatorname{Tr}(\lambda x^n)\) a donc ses différences secondes finalement nulles. Elle y est finalement constante. Le profil de \(r\) et la réciproque par \(f=S^h\) s'ensuivent. En particulier, le choix libre \(a_n=\lfloor\operatorname{Tr}(\lambda x^n)\rfloor\) donne toujours un exemple pour \(\lambda\in\mathbb Q(\theta)\) et \(\theta\) de Pisot.

**Classification pour l'entier le plus proche.** Fixons \(a_n=\lfloor\lambda x^n+1/2\rfloor\), et supposons \(\theta\) de Pisot, \(\lambda\in\mathbb Q(\theta)\setminus\{0\}\). Si \(\theta\) est entier, \(r_n\) est finalement périodique. Sinon, écrivons \(t_n=\operatorname{Tr}(\lambda x^n)\). Les \(t_n\bmod1\) sont finalement périodiques, d'après la récurrence des traces après multiplication par un dénominateur commun. Le prédicteur existe si et seulement si l'une des deux conditions suivantes est satisfaite :

- \(t_n\notin\tfrac12+\mathbb Z\) sur toute la queue.
- Parmi les conjugués de \(\theta\) autres que \(\theta\), celui de plus grand module est réel.

En effet, hors des classes de demi-entiers, une marge fixe sépare la trace des points de changement d'arrondi. Sur une classe de demi-entiers, le côté de l'arrondi est déterminé par le signe de \(t_n-\lambda x^n\). Deux conjugués distincts d'un nombre de Pisot de même module forment une paire complexe conjuguée. Si le conjugué dominant intérieur est réel, son terme est non nul et domine les autres, donc le signe sur la queue dépend au plus de la parité de \(n\). Dans les deux cas, \(r\) possède le profil périodique voulu. [Propriété publiée des modules, *On the spectra of Pisot numbers*, lemme 4](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/9CC1EACF2B0EAEC813D9F53CD4B6EAA6/S0017089511000462a.pdf#page=3)

Si les deux conjugués dominants sont \(\alpha,\bar\alpha\) non réels, leur quotient n'est pas une racine de l'unité. En effet, un automorphisme de la clôture normale envoyant \(\alpha\) sur \(\theta\) enverrait ce quotient sur le quotient de \(\theta\) par une autre racine, de module strictement supérieur à un. Sur toute progression arithmétique, l'argument de \(\alpha^n\) visite donc infiniment souvent tout arc ouvert. Les deux termes conjugués dans \(t_n-\lambda x^n\) ont une somme oscillante de taille comparable à \(|\alpha|^n\) avec chacun des deux signes sur des sous-suites, y compris si \(x=-\theta\) en fixant la parité. Les autres termes sont \(o(|\alpha|^n)\). S'il existe une classe de demi-entiers sur la queue, cette classe comporte, même après passage à tout pas multiple de sa période, des restes de limites \(1/2\) et \(-1/2\). Ceci empêche un profil périodique.

Par exemple, pour la racine réelle de \(X^3-X-1\), \(x=\theta\) et \(\lambda=1/2\), la trace de \(\theta^{7n}\) est impaire. La réduction modulo deux de \(X^3-X-1\) est irréductible ; sa racine dans \(\mathbb F_8\) vérifie \(X^7=1\), donc la matrice compagnon à la puissance sept est l'identité modulo deux. Ses deux conjugués intérieurs sont non réels. Les restes arrondis aux plus proches ne possèdent donc aucun prédicteur contractant fixe de résidu dans \(\ell^2\), tandis que les phases complexes en possèdent un par (1).

**Application à une base de Boyd.** Pour le rapport limite \(\theta\) de la suite d'arrondi \(E(7,15)\), Boyd prouve explicitement que \(\theta\) est hors de l'ensemble de Pisot. L'équivalence (1) exclut tout prédicteur fixe de la forme étudiée pour toute phase d'amplitude non nulle à cette base. La même exclusion vaut pour n'importe quelle suite d'entiers prescrits à distance bornée de \(\lambda x^n\). L'existence d'un multiplicateur à erreurs tendant simplement vers zéro pour cette base reste ouverte ici. [Boyd, *Pisot and Salem numbers in intervals of the real line*, §7, p. 1258](https://doi.org/10.2307/2006349)
