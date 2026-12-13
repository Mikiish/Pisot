# Prédire le prochain quotient partiel par une sortie de l’orbite rationnelle

Soient \(\theta>1\) et un multiplicateur **fixé** \(\lambda\ne0\). Supposons qu’il existe des entiers \(a_n\) tels que \(r_n=\lambda\theta^n-a_n\to0\). À partir d’une approximation \(x\) de \(\theta\), le premier rang où \(\lambda x^n\) s’écarte des entiers d’un seuil fixe prédit le côté et la taille de l’erreur \(\theta-x\). Pour une réduite rationnelle et un multiplicateur rationnel, le test utilise uniquement de l’arithmétique exacte. Il ne demande aucune vitesse de convergence de \(r_n\). Les résultats ci-dessous sont démontrés sur papier.

## Le premier rang de sortie

Fixons \(B>\theta\), \(0<\delta<1/(16B)\), puis **un seul** \(N\ge2\) tel que \(|r_n|<\delta/4\) pour tout \(n\ge N\). Pour \(x>1\), posons
\[
 T(x)=\min\{n\ge N:\|\lambda x^n\|_{\mathbb Z}>\delta\},\qquad
 e(x)=\lambda x^{T(x)}-\lfloor\lambda x^{T(x)}+1/2\rfloor
\]
lorsque le minimum existe. Pour **tout** \(x\ne\theta\) suffisamment proche de \(\theta\), il existe. Lorsque \(x\to\theta\) dans ce voisinage ponctué,
\[
 T(x)\longrightarrow\infty,\qquad
 \boxed{\displaystyle
 \theta-x=-\frac{e(x)}{\lambda T(x)x^{T(x)-1}}\,(1+o(1)).} \tag{1}
\]
Le choix de \(N\) peut dépendre de l’orbite. Il reste le même pour toutes les approximations testées.

**Preuve.** Restreignons \(x\) à un segment \([A,B]\) avec \(1<A<\theta\) et posons \(D_n=|\lambda|\,|\theta^n-x^n|\). Pour \(x\ne\theta\), \(D_n\) croît vers l’infini. L’identité
\[
 D_n=|\lambda|\,|\theta-x|\,n\int_0^1(x+t(\theta-x))^{n-1}\,dt
\]
donne \(D_n/D_{n-1}\le Bn/(n-1)\) pour \(n\ge2\). Le premier rang \(n_*\) tel que \(D_{n_*}>2\delta\) tend vers l’infini lorsque \(x\to\theta\). Il vérifie alors \(2\delta<D_{n_*}\le4B\delta<1/4\). L’entier \(a_{n_*}\) est encore le plus proche de \(\lambda x^{n_*}\), et sa distance dépasse \(\delta\). Ainsi \(T=T(x)\le n_*\). Sur tout segment fini d’indices \([N,J]\), la continuité et la marge \(|r_n|<\delta/4\) empêchent toute sortie dès que \(x\) est assez proche. Cela donne \(T\to\infty\).

Au rang \(T\), la définition de la sortie et la croissance des \(D_n\) donnent
\[
 3\delta/4<D_T\le4B\delta.
\]
Comme \(D_T+|r_T|<1/2\), l’entier lu en arrondissant \(\lambda x^T\) vaut exactement \(a_T\). Par la formule intégrale, \(T|\theta-x|\le D_T/(|\lambda| A^{T-1})\to0\). On peut donc remplacer uniformément \((x+t(\theta-x))^{T-1}\) par \(x^{T-1}(1+o(1))\) dans l’intégrale. Enfin \(e(x)=r_T-\lambda(\theta^T-x^T)\), avec \(r_T=o(1)\) et \(|e(x)|>\delta\). Cela démontre (1).

## Test sur les réduites successives

Supposons \(\theta\) irrationnel, de fraction continue \([c_0;c_1,c_2,\ldots]\). Notons \(x_j=p_j/q_j=[c_0;\ldots,c_j]\) et \(z_{j+1}=[c_{j+1};c_{j+2},\ldots]\). Avec \(T_j=T(x_j)\) et \(e_j=e(x_j)\), formons
\[
 W_j=\frac{|\lambda|T_jx_j^{T_j-1}}{q_j^2|e_j|}
       -\frac{q_{j-1}}{q_j}.
\]
Pour tout \(j\) assez grand, le signe et la prédiction du quotient complet vérifient
\[
 \operatorname{sgn}(e_j)=(-1)^{j+1}\operatorname{sgn}(\lambda),
 \qquad \frac{W_j}{z_{j+1}}\longrightarrow1. \tag{2}
\]
En effet, l’identité exacte
\[
 \theta-x_j=\frac{(-1)^j}{q_j(q_j z_{j+1}+q_{j-1})}
\]
et (1) donnent (2), puisque \(0\le q_{j-1}/q_j\le1\le z_{j+1}\). Si \(c_{j+1}\to\infty\) sur une sous-suite, on obtient sur celle-ci
\[
 q_{j+1}=(1+o(1))
          \frac{|\lambda|T_jx_j^{T_j-1}}{q_j|e_j|}.
\]
Si tous les quotients partiels sont bornés, alors \(\lfloor W_j\rfloor=c_{j+1}\) pour tout \(j\) assez grand. En effet, \(z_{j+1}\) reste borné et sa partie fractionnaire \(1/z_{j+2}\) reste à distance positive de \(0\) et de \(1\), d’où \(|W_j-z_{j+1}|\to0\) avec une marge suffisante.

**Un départ calculable pour le test.** On peut remplacer le départ fixe inconnu dans \(T_j\) par
\[
 B=c_0+2,\qquad \delta=1/(32B),\qquad
 N_j=\max(2,\lfloor\log_B q_j\rfloor).
\]
En effet, \(N_j\to\infty\) et \(|\theta-x_j|<1/q_j^2\) donnent
\[
 D_{N_j}\le |\lambda|\,N_j B^{N_j-1}/q_j^2\longrightarrow0.
\]
Le premier franchissement de \(2\delta\) par \(D_n\) est donc postérieur à \(N_j\). La suite des restes est uniformément de module inférieur à \(\delta/4\) après \(N_j\) pour tout \(j\) assez grand. La preuve précédente s’applique et \(T_j\ge N_j\to\infty\). Le critère (2) et ses deux conséquences restent valables avec ce seul choix, sans connaître le rang où les restes deviennent petits. Un écart relatif à \(z_{j+1}\) qui reste séparé de zéro sur une sous-suite exclut le multiplicateur testé.

Une infinité de signes erronés donne même \(\limsup_n\|\lambda\theta^n\|_{\mathbb Z}\ge\delta\). En effet, si cette limite supérieure était strictement inférieure à \(\delta\), les vrais restes seraient de module \(<\delta\) sur une queue. Au premier franchissement de \(2\delta\) par \(D_n\), la distance de \(\lambda x_j^n\) aux entiers dépasserait toujours \(\delta\), car \(D_n+|r_n|\le4B\delta+\delta<1/2\). Au premier rang de sortie \(T_j\), le même entier serait donc le plus proche des deux puissances, et \(e_j=r_{T_j}-\lambda(\theta^{T_j}-x_j^{T_j})\). Puisque \(|e_j|>\delta>|r_{T_j}|\), le signe annoncé est forcé. La seule taille d’un grand quotient partiel ne donne aucune contradiction. Le critère complète les bornes sur le nombre de restes dépassant un seuil dépendant du dénominateur dans une plage de comparaison. [Comparaison avec une base rationnelle](Approximations-rationnelles.md#longueur-et-nombre-des-plages-de-divisibilité)

## Vérification exacte sur le nombre d’or

Prenons \(\theta=(1+\sqrt5)/2\), \(\lambda=1\), \(B=2\), \(\delta=1/40\) et \(N=11\). Les traces de \(\theta^n\) sont entières et le module du reste vaut \(\theta^{-n}<1/160\) dès ce rang. Les deux colonnes entières de droite donnent des encadrements de largeur \(10^{-5}\).

| \(x_j\) | \(q_{j-1}\) | \(T_j\) | \(\lfloor10^5e_j\rfloor\) | \(\lfloor10^5W_j\rfloor\) |
|---|---:|---:|---:|---:|
| \(610/377\) | 233 | 15 | 4052 | 157760 |
| \(987/610\) | 377 | 16 | −2669 | 158005 |
| \(10946/6765\) | 4181 | 25 | 2533 | 161750 |
| \(17711/10946\) | 6765 | 27 | −2736 | 161822 |

Ces lignes ont été calculées en fractions rationnelles. Pour les reproduire, initialiser \(z=x_j^{11}\), calculer \(e=z-\lfloor z+1/2\rfloor\) et remplacer \(z\) par \(x_jz\) tant que \(40|e|\le1\), en recalculant \(e\) après chaque multiplication. Au premier dépassement, reporter l’exposant et substituer \(e\) dans \(W_j\). Le quotient partiel suivant vaut \(1\) dans les quatre cas, comme le prédit la partie entière de \(W_j\). Le calcul illustre le critère sur une orbite de Pisot. Son application à une base transcendante reste conditionnelle à l’existence de l’orbite initiale.
