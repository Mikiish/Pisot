# Retours de trois couleurs et puissance rationnelle

La preuve par les quotients ci-dessous donne le seuil \(\sqrt5-1\). La [preuve par les progressions monochromatiques, puis le théorème de Schmidt](Couverture-par-un-nombre-fini-de-multiplicateurs.md#la-borne-en-fonction-du-nombre-de-multiplicateurs) donne la même conclusion pour tout \(\alpha>1\), seuil optimal.

**Proposition (preuve sur papier).** Pour tout réel \(\beta>1\), tous \(\nu_1,\nu_2,\nu_3\in\mathbb R\setminus\{0\}\) et tout \(\alpha>\sqrt5-1\), si
\[
  \exists C>0\quad\exists N_0\in\mathbb N\quad\forall n\ge N_0,\qquad
  \min_{1\le i\le3}\|\nu_i\beta^n\|_{\mathbb Z}\le C\beta^{-\alpha n},
\]
alors \(\beta^h\in\mathbb Q\) pour au moins un \(h\in\{1,2,3\}\).

Choisissons pour chaque \(n\) une couleur \(c_n\) réalisant le minimum et un entier \(a_n\) le plus proche de \(\nu_{c_n}\beta^n\). Posons \(\tau=1+\alpha\). Les multiplicateurs étant en nombre fini et non nuls, \(|a_n|\asymp\beta^n\) sur une queue. Lorsque \(c_n=c_{n+h}\) pour \(1\le h\le3\), le quotient \(R_h(n)=a_{n+h}/a_n\) est finalement positif. Son dénominateur réduit et son erreur satisfont uniformément
\[
  \operatorname{den} R_h(n)\ll\beta^n,\qquad
  |R_h(n)-\beta^h|\ll\beta^{-\tau n}. \tag{1}
\]
En effet, \(|a_{n+h}-\beta^ha_n|\le C(\beta^{-\alpha h}+\beta^h)\beta^{-\alpha n}\). Nous utiliserons le fait que deux rationnels distincts de dénominateurs \(b,d>0\) sont distants d’au moins \(1/(bd)\).

## Les retours de pas 1 ou 2

Supposons \(\beta^3\notin\mathbb Q\). Soit \(T\) l’ensemble des \(n\) tels que \(c_n=c_{n+1}\) ou \(c_n=c_{n+2}\). Pour chaque \(\varepsilon>0\), tout intervalle \([N,(1+\varepsilon)N]\) rencontre \(T\) dès que \(N\) est assez grand.

En effet, sur un intervalle sans tel départ, chaque triple de couleurs consécutives est une permutation des trois couleurs, tant que les indices sont dans l’intervalle. Deux triples consécutifs donnent \(c_{m+3}=c_m\). Fixons \(0<\eta<\min(\varepsilon,\alpha-1)\). Sur la progression \(N,N+3,\ldots,N+3J\), avec \(J=\lfloor\eta N/3\rfloor\), tous les quotients successifs de pas 3 approchent \(\beta^3\). Deux quotients adjacents aux départs \(m,m+3\) diffèrent de \(O(\beta^{-\tau m})\) et le produit de leurs dénominateurs est \(O(\beta^{2m+3})\). Comme \(\tau>2\), ils sont tous égaux dès que \(N\) est assez grand. Écrivons leur valeur commune \(P/Q\) en termes premiers entre eux avec \(Q>0\). L’égalité \(a_{N+3J}=a_N(P/Q)^J\) donne \(Q^J\mid a_N\). Les dénominateurs \(Q\) seraient donc bornés uniformément sur une infinité d’intervalles vides, car \(|a_N|\ll\beta^N\) et \(J\asymp N\). Par (1), ces rationnels de dénominateur borné tendraient vers \(\beta^3\), qui serait rationnel.

Ainsi \(T\) est infini et ses éléments successifs \(t_j\) vérifient \(t_{j+1}/t_j\to1\). À chaque \(t_j\), choisissons un seul pas \(h_j\in\{1,2\}\) disponible et retenons la valeur \(R_{h_j}(t_j)\). Deux événements consécutifs de même pas ont la même valeur pour tout \(j\) assez grand. En effet, (1) majore leur différence par \(O(\beta^{-\tau t_j})\), alors que le produit de leurs dénominateurs est au plus \(O(\beta^{t_j+t_{j+1}})=\beta^{2t_j+o(t_j)}\).

## Preuve courte pour \(\alpha>\sqrt2\)

Si l’un des deux pas apparaît un nombre fini de fois, l’autre a finalement un quotient constant par le paragraphe précédent. Ce quotient tend vers la puissance correspondante de \(\beta\), qui est donc rationnelle. Supposons que les deux pas apparaissent infiniment souvent. Si la valeur du pas 2 se stabilise le long de ses occurrences, sa limite \(\beta^2\) est rationnelle.

Il reste le cas où le pas 2 change de valeur une infinité de fois. Prenons deux de ses occurrences successives \(u=t_j<v=t_k\), à valeurs distinctes, aussi tardives que nécessaire. Par (1) et la séparation des rationnels,
\[
  \beta^{-u-v}\ll |R_2(u)-R_2(v)|\ll\beta^{-\tau u},
  \qquad v\ge\alpha u-O(1). \tag{2}
\]
Puisque \(t_{j+1}/t_j\to1\) et \(\alpha>1\), il y a au moins un événement strictement entre \(u\) et \(v\). Tous ces événements portent le pas 1. Le premier a pour date \(u'=t_{j+1}=u+o(u)\) et le dernier \(v'=t_{k-1}=v+o(v)\). Leurs quotients ont tous la même valeur \(S\), par égalité entre événements consécutifs. La première date borne le dénominateur de \(S\), la dernière son erreur. Ainsi
\[
  \operatorname{den}S\ll\beta^{u'},\qquad
  |S^2-R_2(v)|\ll\beta^{-\tau v'}.
\]
Le produit des dénominateurs de \(S^2\) et de \(R_2(v)\) est au plus \(O(\beta^{2u'+v})\). D’après (2),
\[
  2u'+v\le (1+2/\alpha)v+o(v),
  \qquad \tau v'=(1+\alpha)v+o(v).
\]
L’inégalité stricte \(\alpha>\sqrt2\) impose \(R_2(v)=S^2\) pour tout changement assez tardif. À l’instant \(v\), les dernières valeurs retenues aux pas 1 et 2 sont donc \(S\) et \(S^2\).

## La compatibilité se conserve

Pour tout \(\alpha>1\), supposons qu’à une date \(v\) assez tardive les dernières valeurs observées aux pas 1 et 2 soient \(S\) et \(S^2\). Montrons que, pour tout événement ultérieur \(t_\ell\) de pas \(h\), sa valeur est \(S^h\). Supposons-le acquis jusqu’à l’événement précédent de date \(s=t_{\ell-1}\) (l’initialisation est \(s=v\)). Si son pas est \(g\), alors \(|S^g-\beta^g|\ll\beta^{-\tau s}\) par (1). Les fonctions \(z\mapsto z^{h/g}\) pour \(g,h\in\{1,2\}\) ont des dérivées bornées au voisinage des \(\beta^g>0\). On obtient donc
\[
  |R_h(t_\ell)-S^h|\ll\beta^{-\tau s}.
\]
Le rationnel \(S^h\) avait déjà été observé pour ce pas au plus tard en \(v\) et a donc un dénominateur \(O(\beta^v)\) par (1), y compris pour \(h=2\). Le produit avec le dénominateur de \(R_h(t_\ell)\) est \(O(\beta^{2t_\ell})\). Comme \(s/t_\ell\to1\) et \(\tau>2\), la séparation impose l’égalité. Les estimations sont uniformes au-delà d’un seuil fixe, que l’on peut prendre inférieur à \(v\). L’induction est donc valable sur toute la queue. Les occurrences infinies de pas 1 donnent \(S=\beta\), et \(S\) est rationnel.

## Les dates des changements donnent le seuil \(\sqrt5-1\)

Supposons que \(\beta,\beta^2,\beta^3\) soient toutes irrationnelles. D’après les résultats précédents, les deux pas apparaissent infiniment souvent, chacun change de valeur infiniment souvent et leurs dernières valeurs demeurent incompatibles à toute date assez tardive. Un **changement du pas** \(h\) est un événement dont la valeur diffère de celle observée à la dernière occurrence de \(h\).

Dans la suite des seuls changements, regroupons en une plage maximale les changements consécutifs de même pas. Les plages sont finies et alternent entre les deux pas. Notons \(B_j\) la date du premier changement de la plage \(j\) et \(Z_j\) celle du dernier. Nous conservons les dates \(t_k\) de tous les événements, y compris ceux où la valeur observée reste la même.

Fixons une plage \(j\ge3\) assez tardive, de pas \(h\). Le pas qui change en \(Z_{j-1}\) est l’autre pas, \(3-h\). Soit \(s\) la date du dernier événement strictement antérieur à \(Z_{j-1}\). Cet événement a nécessairement le pas \(h\) puisque deux événements consécutifs de même pas gardent leur quotient. De plus, \(s=Z_{j-1}+o(Z_{j-1})\). Soit maintenant \(u\) la dernière occurrence de \(h\) strictement avant \(B_j\). L’événement en \(s\) donne \(u\ge s\). La valeur de \(h\) observée en \(u\) est encore celle de \(Z_{j-2}\), date du dernier changement de \(h\) avant \(B_j\).

Le dénominateur de cette ancienne valeur est donc \(O(\beta^{Z_{j-2}})\), tandis que sa mesure en \(u\) lui donne une erreur \(O(\beta^{-\tau u})\) par (1). La nouvelle valeur en \(B_j\) a un dénominateur \(O(\beta^{B_j})\) et une erreur \(O(\beta^{-\tau B_j})\). Les valeurs étant distinctes et \(B_j>u\), leur séparation impose
\[
   \beta^{-Z_{j-2}-B_j}\ll |R_h(u)-R_h(B_j)|\ll\beta^{-\tau u}.
\]
Avec \(Z_j\ge B_j\) et \(u\ge s\), nous obtenons
\[
   Z_j\ge \tau Z_{j-1}-Z_{j-2}-o(Z_{j-1}). \tag{3}
\]

Considérons ensuite une plage \(j\) de pas 2. Le dernier événement strictement antérieur à \(Z_j\) a le pas 1 pour la même raison que précédemment. Sa date \(w\) vérifie \(w/Z_j\to1\). La valeur \(S=R_1(w)\) remonte au changement de pas 1 en \(Z_{j-1}\). On a donc \(\operatorname{den} S\ll\beta^{Z_{j-1}}\) et \(|S-\beta|\ll\beta^{-\tau w}\). La compatibilité se conserverait si \(S^2=R_2(Z_j)\), ce qui contredirait l’irrationalité de \(\beta\). L’inégalité entre ces deux rationnels donne
\[
   \beta^{-2Z_{j-1}-Z_j}\ll |S^2-R_2(Z_j)|\ll\beta^{-\tau w},
   \qquad \alpha Z_j\le 2Z_{j-1}+o(Z_j). \tag{4}
\]

Posons \(d=\liminf_{j\to\infty} Z_j/Z_{j-1}\). Comme les dates augmentent et que (4) vaut sur une infinité de plages, \(1\le d\le 2/\alpha\). En divisant (3) par \(Z_{j-1}\) et en prenant la limite inférieure, on obtient \(d\ge\tau-1/d\). Le polynôme \(X^2-\tau X+1\) est négatif en 1 puisque \(\tau>2\), et positif ou nul en \(d\). Ainsi \(d\) est au moins sa plus grande racine. Il en va donc de même de \(2/\alpha\), ce qui impose
\[
   (2/\alpha)^2-(1+\alpha)(2/\alpha)+1\ge0,
   \qquad \alpha^2+2\alpha-4\le0.
\]
On conclut \(\alpha\le\sqrt5-1\), en contradiction avec l’hypothèse de la proposition. Les inégalités obtenues autorisent l’égalité au seuil.

Dans l’application aux [trois facteurs d’une compensation par paires](Compensation-sur-deux-termes.md), \(\beta=x^2\). L’hypothèse ci-dessus porte sur le minimum à tout rang assez grand. La sommabilité du produit des trois facteurs autorise des taux plus lents. La question de l’existence d’une orbite transcendante à restes tendant vers zéro reste ouverte.

Le seuil \(1\) est optimal même pour les trois multiplicateurs précis de la série. Prenons \(x=\varphi=(1+\sqrt5)/2,\ \lambda=1,\ \beta=\varphi^2\). On a \(P_1(\varphi)=P_2(\varphi)=\varphi\) et \(P_3(\varphi)=-2\). L'autre conjugué est \(\varphi'=-1/\varphi\). La trace de chaque \(P_i(\varphi)\beta^n\) est entière, et le module du terme conjugué vaut \(|P_i(\varphi')|\beta^{-n}\), finalement inférieur à \(1/2\). Le minimum des distances est donc exactement \(\varphi^{-1}\beta^{-n}\) pour \(n\) assez grand. Aucune puissance positive de \(\beta\) n'est rationnelle, puisque sa conjuguée est son inverse.
