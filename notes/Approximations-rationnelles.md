# Quand la base est très proche d'un rationnel

Fixons $\theta>1$, $\lambda\ne0$ et $a_n$ entier le plus proche de $\lambda\theta^n$. Posons $`r_n=\lambda\theta^n-a_n`$. Les résultats ci-dessous sont des déductions sur papier. Pour une base exactement rationnelle, Dubickas a établi des bornes sur les points limites de la distance aux entiers. Nous utilisons ici la durée pendant laquelle une base irrationnelle peut être comparée à une réduite de sa fraction continue. [Dubickas, *On the distance from a rational power to the nearest integer*](https://doi.org/10.1016/j.jnt.2005.07.004)

## Longueur et nombre des plages de divisibilité

Soient $p/q>1$ réduit, $q\ge2$, et $0<\eta<1$. Écrivons $v=\log\theta$. Choisissons $n_0$ et $b\ge0$ tels que $a_n\ne0$ et $\log|a_n|\le v(n+b)$ pour $n\ge n_0$. Ces constantes dépendent seulement de $\theta,\lambda$. Soient $`n_0\le m<N`$ tels que $`|\lambda|\,|q\theta-p|\,\theta^{N-1}\le\eta`$. Posons

$$
d=1+\frac v{\log q},\qquad G=\frac{\log q}{v},\qquad
\tau=\frac{1-\eta}{p+q}.
$$

**Proposition.** Dans $[m,N]\cap\mathbb Z$, le nombre d'indices tels que $|r_n|\ge\tau$ est au moins

$$
\frac12\left(\frac{\log((N+b+G)/(m+b+G))}{\log d}-1\right).
$$

En outre, dès que $`N>d(m+b)-b`$, il existe au moins un tel indice.

**Preuve.** Sur chaque arête de rang $`m\le n<N`$, l'entier

$$
q a_{n+1}-p a_n=\lambda(q\theta-p)\theta^n+p r_n-q r_{n+1}
$$

est nul si $|r_n|<\tau$ et $|r_{n+1}|<\tau$. Sur une plage de $\ell$ arêtes nulles successives à partir de $t$, on a $`q^\ell a_{t+\ell}=p^\ell a_t`$. Ainsi $q^\ell$ divise $a_t$, entier non nul, et $\ell\le v(t+b)/\log q$. La plage se termine en $t+\ell\le d(t+b)-b$.

Si l'arête suivante est non nulle, la nouvelle plage commence en $t'=t+\ell+1$. Comme $(d-1)G=1$, on a $t'+b+G\le d(t+b+G)$. Avec $B$ arêtes non nulles dans l'intervalle, l'itération sur les $B+1$ plages, éventuellement vides, donne $N+b+G\le d^{B+1}(m+b+G)$. Chaque arête non nulle touche un indice où $|r_n|\ge\tau$, et chaque indice touche au plus deux arêtes. La seconde assertion découle de la borne de longueur sur une seule plage.

**Conséquence pour les sommes signées.** Pour chaque $`\chi\in\{-1,1\}`$, l'oscillation de Cauchy sur $[m,N]$ de la série $\sum_n\sin(\pi\lambda(\chi\theta)^n)$ est au moins $\sin(\pi\tau)$ si $`N>d(m+b)-b`$. Il suffit de prendre le sous-intervalle réduit à l'indice fourni par la proposition. Lorsque $N$ est grand, on peut prendre $m=\lceil(N+b)/d-b\rceil-1$ si $m\ge n_0$, ce qui place l'écart vers la fin de la plage de comparaison. Le seuil $\tau$ dépend du dénominateur. Sa décroissance laisse ouverte la convergence ordinaire en l'absence d'une hypothèse de vitesse.

## Une condition sommée sur les réduites

**Corollaire.** Soit $\theta$ irrationnel et soient $`p_k/q_k`$ ses réduites, avec $q_k$ croissant à partir d'un certain rang. Pour tout $s>0$, si $`\sum_n\|\lambda\theta^n\|_{\mathbb Z}^s<\infty`$ pour un $\lambda\ne0$, alors, en omettant les premiers termes,

$$
\sum_k\frac{\log q_k}{q_k^s}\log\log q_{k+1}<\infty.
$$

**Preuve.** Pour chaque $k$ suffisamment grand, prenons

$$
m_k=1+\left\lfloor\frac{\log q_k}{2v}\right\rfloor,\qquad
N_k=\left\lfloor\frac{\log q_{k+1}}{2v}\right\rfloor.
$$

Les intervalles de sommation $`[m_k,N_k]`$ sont disjoints. L'inégalité $`|q_k\theta-p_k|<1/q_{k+1}`$ permet d'utiliser $\eta=1/2$ dès que $|\lambda|/\sqrt{q_{k+1}}<1/2$. De plus $\tau\ge c/q_k$ avec $c=1/(2(\theta+2))$ pour tout $k$ assez grand. On a $`m_k+b+G\le C_1\log q_k`$, $`N_k+b+G\ge C_2\log q_{k+1}`$ et $\log d\le v/\log q_k$. La proposition donne, pour une constante fixe $C_3>1$ assez grande,

$$
\sum_{m_k\le n\le N_k}|r_n|^s\ \ge\thinspace
\left(\frac c{q_k}\right)^s
\left(\frac{\log q_k}{2v}
\log^+\negthinspace\frac{\log q_{k+1}}{C_3\log q_k}-\frac12\right),
$$

où $\log^+(t)=\max(0,\log t)$. Si $`N_k\le m_k`$, le rapport des deux logarithmes est borné par une constante et $C_3$ peut être pris assez grand pour que la borne soit triviale. En sommant, les corrections $`\sum_k q_k^{-s}(1+\log q_k(1+\log\log q_k))`$ sont finies car les dénominateurs croissent au moins comme la suite de Fibonacci. Cela donne la condition annoncée. Le même résultat s'applique à $\sum|\sin(\pi\lambda(\chi\theta)^n)|^s$ car $`|\sin(\pi t)|\ge 2\|t\|_{\mathbb Z}`$.

## Une base transcendante explicite

Prenons $`\theta=[2;c_1,c_2,\ldots]`$, $c_1=2$, et construisons successivement les quotients partiels par

$$
c_{k+1}=2^{\thinspace2^{\thinspace2^{q_k}}}\qquad(k\ge1),
$$

où $q_k$ est le dénominateur de $`[2;c_1,\ldots,c_k]`$. Comme $`q_{k+1}\ge c_{k+1}q_k`$, l'inégalité $`|\theta-p_k/q_k|<1/(q_kq_{k+1})`$ fait de $\theta$ un nombre de Liouville, donc un transcendant. D'autre part, $`\log\log q_{k+1}\ge(\log 2)2^{q_k}+\log\log 2`$. Pour chaque $s>0$ les termes de la condition sommée ne tendent même pas vers zéro.

Pour cette base explicite et **tout** $\lambda\ne0$, les erreurs sont donc hors de $\ell^s$ pour **tout exposant fini** $s>0$. Cela vaut aussi pour les différences et les combinaisons finies non nulles à coefficients entiers. En effet, pour $`P\in\mathbb Z[X]\setminus\{0\}`$, on a $`\|\lambda P(\theta)\theta^n\|_{\mathbb Z}\le|(P(S)r)_n|`$, et $\lambda P(\theta)\ne0$. Pour l'orbite signée $x=\chi\theta$, les valeurs absolues des différences des restes signés correspondent à $P(X)=\chi X-1$. Les hypothèses du critère cubique de changement d'ordonnée sont ainsi exclues, même dans sa version portant seulement sur les accroissements. L'existence d'une orbite dont les erreurs tendent vers zéro à cette base, ainsi que la convergence d'une série signée avec des erreurs hors de tous ces espaces, ne sont pas tranchées par ce calcul. [Critère cubique à l'ordonnée décalée](../Recherche.md#résultats-vérifiés-par-lean)

L'exclusion des $\ell^s$ s'étend à chaque base $\beta>1$ de $\mathbb Q(\theta)\setminus\mathbb Q$. Écrivons $\beta=f(\theta)$ pour une fraction rationnelle non constante. Le transcendant $\theta$ n'est ni pôle ni zéro de $f'$, et $f$ est lipschitzienne près de $\theta$. Les nombres réduits $`P_k/Q_k=f(p_k/q_k)`$ ont, pour des constantes fixes $C,D$, $`Q_k\le C q_k^D`$ et $`|\beta-P_k/Q_k|\le C/(q_kq_{k+1})`$. Comme $\beta$ est irrationnel, les $Q_k$ tendent vers l'infini. Pour $k$ grand, l'erreur est $<1/(2Q_k^2)$, donc $`P_k/Q_k`$ est une réduite de $\beta$. Le dénominateur suivant $Q_k'$ vérifie $`Q_k'>1/|Q_k\beta-P_k|-Q_k`$ par les inégalités des fractions continues. On a donc $`\log\log Q_k'\ge(\log 2)2^{q_k}-O(1)`$, ce qui fait diverger les termes de la condition nécessaire à chaque exposant $s$.

## Approximations algébriques de degré borné

Pour $`P(X)=p_d\prod_{j=1}^d(X-\alpha_j)=\sum_{i=0}^d p_iX^i`$, notons $`L(P)=\sum_i|p_i|`$ et $`M(P)=|p_d|\prod_{j=1}^d\max(1,|\alpha_j|)`$ sa mesure de Mahler. On a $M(P)\le L(P)\le 2^d M(P)$ par la formule de Jensen sur le cercle et le produit des normes des facteurs. [Définition de la mesure de Mahler, Borwein–Dobrowolski–Mossinghoff, (1.1)](https://www.cecm.sfu.ca/~pborwein/PAPERS/P184.pdf)

**Lemme de plage exacte.** Prenons $P\in\mathbb Z[X]$ primitif, irréductible sur $\mathbb Q$, $d\ge1$ et $p_0\ne0$. Supposons que $P(S)a_n=0$ pour $`t\le n<t+\ell`$ avec $t\ge n_0$ et $\ell\ge d$. En posant $h=\ell-d+1$, on a

$$
M(P)^h\le C_{d,\theta,\lambda}\thinspace\theta^{t+h}.
$$

**Preuve.** Prolongeons le bloc par la récurrence rationnelle $P(S)a=0$ à partir du vecteur colonne $`v=(a_t,\ldots,a_{t+d-1})^\top`$. La matrice compagnon $C$ envoie chaque vecteur de $d$ termes consécutifs sur le suivant. Le prolongement coïncide avec les termes connus jusqu'au rang $t+\ell+d-1$. Pour $`H=(a_{t+i+j})_{0\le i,j<d}`$, les colonnes sont $v,Cv,\ldots,C^{d-1}v$. Comme $v\ne0$, une dépendance rationnelle donnerait $Q(C)v=0$ avec $0\ne Q$ de degré $`<d`$. Or $P(C)=0$ et $\gcd(P,Q)=1$, ce qui contredirait Bézout. Ainsi $D=\det H$ est un entier non nul.

Considérons la matrice $(C+YI)^h H$, à indéterminée $Y$. Ses entrées sont $(S+Y)^h a_{t+i+j}$ et appartiennent à $\mathbb Z[Y]$ puisque le dernier rang utilisé est $t+h+2d-2=t+\ell+d-1$. Son déterminant est $D((-1)^dP(-Y)/p_d)^h$. Le lemme de Gauss donne que $P(-Y)^h$ est primitif. Donc $p_d^h$ divise $D$.

Pour $|z|=1$ considérons ensuite $B(z)=(C^h-zI)H$. Son déterminant vaut $`D\prod_j(\alpha_j^h-z)`$. Sa moyenne géométrique sur le cercle est donc $`|D|\prod_j\max(1,|\alpha_j|)^h`$. Mais les entrées de $B(z)$ sont $`a_{t+h+i+j}-za_{t+i+j}`$, donc la matrice est la somme de $`\lambda\theta^t(\theta^h-z)(\theta^{i+j})_{i,j<d}`$, de rang un au plus, et d'une matrice dont chaque entrée a module au plus $1$. Par multilinéarité du déterminant en les colonnes et Hadamard, $|\det B(z)|\le C_{d,\theta,\lambda}\theta^{t+h}$. En effet, seuls les termes comportant au plus une colonne de la matrice géométrique peuvent contribuer. On peut prendre $C_{d,\theta,\lambda}=d^{d/2}(1+2d|\lambda|\theta^{2d-2})$. La moyenne géométrique et la divisibilité précédente donnent le lemme.

**Corollaire.** Si $r\in\ell^s$ pour $s>0$ et si $P$ parcourt des polynômes primitifs irréductibles de degré borné, de longueur $L=L(P)\to\infty$ avec $0<|P(\theta)|\to0$, alors

$$
\log L\ \log\log\frac1{|P(\theta)|}=o(L^s).
$$

Pour le voir, fixons une borne $`d_*`$ sur les degrés et posons $`u=\log(M(P)/\theta)=\log L+O_{d_*,\theta}(1)>0`$ pour $L$ grand. Jusqu'au rang $`N=\lfloor\log(1/(2|\lambda|\,|P(\theta)|))/\log\theta\rfloor`$, le terme $\lambda P(\theta)\theta^n$ a module au plus $1/2$. Une valeur non nulle de l'entier $P(S)a_n$ nécessite donc $|r_{n+i}|\ge1/(2L)$ pour au moins un $0\le i\le d$. Dans $[n_0,N)$, le nombre $B$ de ces valeurs non nulles est au plus $`(d_*+1)\#\{n:|r_n|\ge1/(2L)\}=o(L^s)`$. La dernière estimation vient de la sommabilité de $|r_n|^s$ en retirant d'abord un préfixe fini.

Le lemme majore la longueur d'une plage nulle à partir de $t$ par $`d_*-1+(vt+\log C_*)/u`$, avec $v=\log\theta$ et $`C_*=\max_{d\le d_*}C_{d,\theta,\lambda}`$. Cela couvre aussi les plages de longueur $`<d`$. En ajoutant un indice pour la coupure suivante, la position $t$ augmente jusqu'à $t'$ avec $t'+A\le(1+v/u)(t+A)$ pour $`A=(d_*u+\log C_*)/v`$. D'où $N+A\le(n_0+A)(1+v/u)^{B+1}$. En prenant le logarithme et en multipliant par $u$, on obtient $u\log(N+2)=O(u\log(u+2))+O(B+1)=o(L^s)$. Cela prouve le corollaire. La dépendance en degré est essentielle dans cet argument.

## Un exemple que l'approximation rationnelle seule ne détecte pas

Soit $`w=[2;c_1,c_2,\ldots]`$ la base explicite construite ci-dessus, avec $`c_{k+1}=2^{2^{2^{q_k}}}`$. La base $\beta=w+\sqrt2$ est transcendante. Ses approximants quadratiques $`\alpha_k=p_k/q_k+\sqrt2`$ sont racines des polynômes primitifs irréductibles $`P_k(X)=(q_kX-p_k)^2-2q_k^2`$. Leur longueur est de l'ordre de $q_k^2$ et $`0<|P_k(\beta)|\ll q_k/q_{k+1}`$ puisque $`\beta-\alpha_k=w-p_k/q_k`$. La croissance prescrite des $q_{k+1}$ viole le corollaire polynomial à tout exposant fini $s>0$. Ainsi aucune $\lambda\ne0$ ne donne d'erreurs dans $\ell^s$ pour cette base.

En revanche $\beta$ a un exposant d'approximation rationnelle fini. Pour chaque entier $n$ assez grand, choisissons $k$ tel que $`q_k^{1/3}\le n<q_{k+1}^{1/3}`$. Pour $m/n$ à distance au plus $1$ de $\beta$, l'entier $n^2P_k(m/n)$ est non nul et la distance de $m/n$ à l'autre racine de $P_k$ est bornée uniformément. Ainsi $`|\alpha_k-m/n|\ge c/(q_k^2 n^2)`$ avec $c>0$ fixe. L'erreur $`|\beta-\alpha_k|<1/(q_k q_{k+1})`$ est négligeable devant ce minorant car $`q_kn^2/q_{k+1}\le q_k/q_{k+1}^{1/3}\to0`$. Par conséquent $|\beta-m/n|\ge c' n^{-8}$ pour tout $n$ assez grand. En particulier, pour les dénominateurs $Q$ de ses réduites, le dénominateur suivant est $O(Q^7)$. La condition nécessaire de la section sur les seules réduites est donc satisfaite à tout exposant $s>0$, alors que le test de degré deux exclut chacun de ces exposants.

## Une base de Liouville qui exclut toute orbite tendant vers les entiers

**Déduction sur papier.** Dans tout intervalle ouvert de $(1,\infty)$ on peut construire un nombre de Liouville calculable $\vartheta$, des rationnels $\rho,\delta>0$ et des entiers $N_j\to\infty$ tels que, simultanément pour tout $j$ et tout $t\in[1,\vartheta]$,

$$
\\#\lbrace0\le n<N_j:\Vert t\vartheta^n\Vert_{\mathbb Z}>\rho\rbrace>\delta N_j. \tag{A}
$$

En particulier, pour **tout** $\lambda\ne0$, l'ensemble des $n$ tels que $`\|\lambda\vartheta^n\|_{\mathbb Z}>\rho`$ a densité supérieure au moins $\delta$. Pour $x=\pm\vartheta$ et tout $y\ne0$, on a $|\sin(yx^n)|>2\rho$ sur un ensemble de même densité supérieure minimale. La série diverge donc par son terme général. La construction détermine une nouvelle base, distincte dans sa définition des exemples à quotients partiels prescrits plus haut.

**Le recouvrement à un rang donné.** Fixons un segment rationnel $[A,B]$ de longueur positive dans l'intervalle donné. Nous travaillerons même avec $t\in[1,B]$. Pour $\vartheta\in[A,B]$ posons $K_n=\lfloor t\vartheta^n+1/2\rfloor$ et $`e_n=t\vartheta^n-K_n`$. Ainsi $K_n\ge1$, $|e_n|\le1/2$, $K_n\ge t\vartheta^n/2$ et $`K_{n+1}/K_n\le2B+1`$. Pour $`\max_{j=0,1,2}|e_{n+j}|\le u`$, l'identité

$$
K_{n+2}-\frac{K_{n+1}^2}{K_n}=(K_{n+2}-\vartheta K_{n+1})+\frac{K_{n+1}}{K_n}(\vartheta K_n-K_{n+1})
$$

majore le défaut en valeur absolue par $2(B+1)^2u$. Avec $u=1/2$, il y a au plus $M=\lceil 2(B+1)^2\rceil+2$ choix pour l'entier suivant à partir de ses deux prédécesseurs. Avec $\rho=1/[8(B+1)^2]$, trois erreurs de module au plus $\rho$ le déterminent par arrondi unique, le défaut étant au plus $1/4$.

Choisissons $k\ge2$ assez grand pour que

$$
\delta=k^{-2},\qquad \sigma=A^{-1}(1+1/k)(kM^3)^\delta<1.
$$

La recherche de $k$ est effective en élevant l'inégalité à la puissance $k^2$. Pour $N\ge3$, énumérons les ensembles $`J\subset\{0,\ldots,N-1\}`$ de cardinal au plus $\delta N$. Leur nombre est au plus $\big((1+1/k)k^\delta\big)^N$, par le développement de $(1+1/k)^N$ et la minoration $k^{-|J|}\ge k^{-\delta N}$. On peut commencer avec au plus $C_0=(\lceil B^2\rceil+2)^2$ couples $`(K_0,K_1)`$ d'entiers positifs. Quand $`\{n,n+1,n+2\}`$ rencontre $J$, énumérons les entiers positifs à distance au plus $(B+1)^2$ de $`K_{n+1}^2/K_n`$. Aux autres pas, gardons seulement son arrondi. Il y a au plus $3|J|$ pas à choix multiples, donc au plus $C_0M^{3\delta N}$ mots pour ce $J$.

Pour chaque mot de longueur $N$, prenons l'intervalle ouvert de centre $`K_{N-1}/K_{N-2}`$ et de rayon $2(B+1)A^{2-N}$. Leur réunion $C_N$ est effectivement calculable en rationnels. Si un $\vartheta\in[A,B]$ admet un $t\in[1,B]$ avec au plus $\delta N$ indices $|e_n|>\rho$, les mots énumérés comprennent le sien pour $`J=\{n<N:|e_n|>\rho\}`$. Or $`|\vartheta-K_{N-1}/K_{N-2}|\le (B+1)/(2K_{N-2})\le (B+1)A^{2-N}`$. Ce $\vartheta$ appartient à $C_N$ et

$$
|\overline{C_N}|=|C_N|\le 4(B+1)A^2 C_0\thinspace\sigma^N. \tag{B}
$$

Ici $|\cdot|$ désigne la mesure de Lebesgue. Des mots supplémentaires dans l'énumération préservent la validité du recouvrement. C'est l'argument de comptage d'Erdős–Kahane. Shmerkin donne sa formulation métrique uniforme en $t$ et sa conséquence pour la décroissance en puissance de la transformée de Fourier, y compris pour les lois de Bernoulli biaisées. [Shmerkin, propositions 2.2 et 2.3](https://arxiv.org/pdf/1303.3992#page=9)

**Construire la base.** Partons de $[A,B]$. À l'étape $j\ge2$, choisissons à l'intérieur du segment précédent un rationnel réduit $`p_j/q_j`$ avec $`q_j>\max(q_{j-1},j)`$, sans la condition sur $q_{j-1}$ à la première étape. À sa droite choisissons un segment rationnel $J_j$ de longueur positive, dans l'intérieur du segment précédent et dans $`(p_j/q_j,p_j/q_j+q_j^{-j})`$, de longueur au plus $2^{-j}$. Prenons $`N_j>N_{j-1}`$ assez grand pour que le majorant (B) soit inférieur à $|J_j|/2$. On peut remplacer $\sigma$ dans (B) par un rationnel de $(\sigma,1)$. La différence $`J_j\setminus\overline{C_{N_j}}`$ contient un segment rationnel fermé de longueur positive. Gardons l'un de ces segments pour l'étape suivante. Toutes les sélections peuvent se faire en prenant le premier élément convenable d'une énumération fixée.

Le point commun $\vartheta$ est calculable grâce aux longueurs $2^{-j}$. Il vérifie $`0<\vartheta-p_j/q_j<q_j^{-j}`$ pour chaque $j$. Ces inégalités excluent d'abord un rationnel de dénominateur fixe, puis tout irrationnel algébrique par le théorème de Liouville. Elles restent valables si les rayons $q_j^{-j}$ sont remplacés par des rayons rationnels positifs calculables encore plus petits. Par construction, $`\vartheta\notin C_{N_j}`$ pour chaque $j$, d'où (A). Pour $\lambda\ne0$, écrivons $|\lambda|=t\vartheta^h$ avec $1\le t<\vartheta$ et $h\in\mathbb Z$. La translation des indices change le comptage entre les deux fenêtres d'au plus $2|h|$. L'application aux sinus utilise $\lambda=y/\pi$ et $`|\sin(\pi u)|\ge2\|u\|_{\mathbb Z}`$.

**Une variante à toutes les longueurs.** Si la condition de Liouville est supprimée, on peut construire un transcendant calculable satisfaisant (A) pour **tout** $N$ assez grand à la place des $N_j$. Choisissons $N_0$ tel que la somme des majorants (B) pour $N\ge N_0$ soit inférieure à $(B-A)/4$. Énumérons les réels algébriques et recouvrons le $i$-ième, en commençant à $i=1$, par un intervalle ouvert rationnel de longueur au plus $(B-A)2^{-i}/4$, à l'aide d'une approximation rationnelle certifiée. Retirons ces ouverts et les $C_N$ pour $N\ge N_0$ du segment initial. Le fermé $F$ restant a mesure au moins $(B-A)/2$. Pour tout segment rationnel $J$, $|F\cap J|$ est calculable : les suppressions finies se calculent exactement et les deux queues ont des majorants géométriques effectifs. À chaque bissection d'un segment de mesure d'intersection positive, on peut ainsi certifier qu'au moins une moitié a encore une intersection de mesure positive, en raffinant simultanément les approximations pour les deux moitiés. Les segments fermés emboîtés déterminent un point calculable de $F$. Ce point fournit une borne de **densité inférieure** uniforme après normalisation de tous les multiplicateurs.

## Un corps réel clos sur lequel le domaine de convergence est classé

**Déduction sur papier.** On peut choisir le nombre de Liouville calculable $\vartheta$ dans tout intervalle ouvert de $(1,\infty)$ de sorte que la propriété suivante vaille sur tout le corps

$$
K=\lbrace\beta\in\mathbb R:\beta\text{ est algébrique sur }\mathbb Q(\vartheta)\rbrace.
$$

Il existe une même suite calculable $N_j\to\infty$ telle que, pour chaque $\beta>1$ transcendant sur $\mathbb Q$ dans $K$, il existe $`\rho_\beta,\delta_\beta>0`$ et $j_\beta$ vérifiant

$$
\min_{1\le t\le\beta}\frac1{N_j}\\#\lbrace0\le n<N_j:\Vert t\beta^n\Vert_{\mathbb Z}>\rho_\beta\rbrace>\delta_\beta
\qquad(j\ge j_\beta).
$$

**Cartes pour les bases algébriquement dépendantes.** Énumérons les polynômes $P\in\mathbb Z[X,Y]$ et les rectangles rationnels compacts $D\times H$, avec $H=[a,b]\subset(1,\infty)$. Retenons les cartes sur lesquelles $P_X$ et $P_Y$ ont chacun un signe strict et $P(s,a),P(s,b)$ ont des signes stricts opposés pour tout $s\in D$. Ces conditions se certifient par subdivisions rationnelles et arithmétique d'intervalles. En menant les essais en parallèle on énumère toutes les cartes aux inégalités strictes. Pour chacune, l'équation $P(s,f(s))=0$ définit une unique fonction $f:D\to H$. Elle est monotone et $`|f'|=|P_X/P_Y|\ge\eta_f>0`$, avec $\eta_f$ rationnel calculable. Pour une réunion finie d'intervalles $C$, on a donc $|D\cap f^{-1}(C)|\le |C|/\eta_f$.

**Choix simultané des préfixes.** À l'étape $j$ de la construction de Liouville, retenons les $j$ premières cartes. Après avoir choisi le petit segment rationnel $J_j$ à droite de $`p_j/q_j`$, réduisons-le à un segment de longueur positive évitant les extrémités de leurs domaines. Chaque carte rencontre alors tout le segment ou lui est disjointe. Pour les cartes actives, formons les recouvrements $C_{N,f}$ de (B) sur leur propre intervalle $H_f$. Leurs paramètres $`\rho_f,\delta_f`$ sont fixés une fois pour toutes par $H_f$. Choisissons un seul $`N_j>N_{j-1}`$ assez grand pour que

$$
\sum_{f\ {\rm active}}\frac{4(b_f+1)a_f^2C_{0,f}}{\eta_f}\thinspace\sigma_f^{N_j}< |J_j|/2.
$$

Les préimages des $`\overline{C_{N_j,f}}`$ sont fermées et leur réunion laisse donc dans $J_j$ un segment rationnel de longueur positive. On le trouve en énumérant des sous-segments rationnels et en menant en parallèle les certifications pour ces candidats. Pour chacun des deux bouts, les valeurs de chaque branche sont encadrées par dichotomie. La monotonie permet de vérifier que tout l'intervalle image reste à distance positive du recouvrement. Poursuivre avec ce segment préserve les approximations $`0<\vartheta-p_j/q_j<q_j^{-j}`$ et le contrôle de précision $2^{-j}$. On peut inclure la carte identité du segment initial dès la première étape pour conserver aussi (A) à tous les stades.

**Pourquoi chaque $\beta$ visé apparaît.** Le couple $(\vartheta,\beta)$ annule un polynôme irréductible $P\in\mathbb Q[X,Y]$ dépendant des deux variables. On peut le prendre entier primitif. Ni $P_X$ ni $P_Y$ ne s'annule en ce point. En effet, $P$ est premier à chacune de ces dérivées et leur résultant respectif en $Y$ donne un polynôme non nul en $X$ qui ne peut s'annuler en $\vartheta$ transcendant. Le théorème des fonctions implicites et ces inégalités strictes fournissent un rectangle rationnel de l'énumération contenant le point dans son intérieur. Sa branche envoie $\vartheta$ sur $\beta$. Dès que la carte est retenue elle est active, puisque tous les segments conservés contiennent $\vartheta$ et évitent les extrémités des domaines traités. L'exclusion de $`C_{N_j,f}`$ donne l'inégalité annoncée, pour toutes ces étapes et tous les multiplicateurs normalisés.

Pour tout $\lambda\ne0$, le changement d'indice de (A) conserve la minoration de densité supérieure. Ainsi, pour les abscisses transcendantes $x\in K$ avec $|x|>1$, chaque $y\ne0$ donne une série divergente par son terme général. Pour les abscisses algébriques, le théorème de Pisot et la classification des multiplicateurs s'appliquent. Avec les cas $|x|\le1$ et $y=0$, ceci établit $D\cap(K\times\mathbb R)=D_{\rm abs}\cap(K\times\mathbb R)$. La construction choisit le générateur $\vartheta$ ; elle ne traite pas un générateur transcendant arbitrairement prescrit. [Classification pour les abscisses algébriques](https://doi.org/10.4153/CMB-2006-010-9)

**Constantes pour $2<|x|<3$.** Dans le choix de $k$, prenons systématiquement le premier entier convenable à partir de $2$. Pour $A=2$, $B=3$, on trouve $\rho=1/128$, $M=34$, et $k=5$ convient, car $`(3/5)^{25}\,5\cdot34^3<1`$. Pour toute carte d'intervalle image $H\subset[2,3]$, le même $k$ convient, de sorte que $\delta_f\ge1/25$ et $\rho_f\ge1/128$. Chaque base transcendante $\beta\in K\cap(2,3)$ admet une telle carte. Pour $x=\pm\beta$ et tout $y\ne0$, on obtient donc

$$
\liminf_{j\to\infty}\frac{1}{N_j}\\#\lbrace0\le n<N_j:|\sin(y x^n)|>1/64\rbrace\ \ge\ \frac1{25}.
$$

Les longueurs $N_j$ sont communes. Pour chaque $y$ fixé, la normalisation de $|y|/\pi$ ne déplace que d'une constante les extrémités des préfixes. La formule porte sur les préfixes sélectionnés et laisse libre la densité inférieure sur toutes les longueurs.

### Des blocs presque entiers dans la même orbite

On peut imposer en plus à la même construction des blocs de la **même** orbite, avec multiplicateur $1$, sur lesquels tous les pas d'arrondi intérieurs réussissent. Plus précisément il existe $m_j\to\infty$ et $L_j\to\infty$ tels que $`L_j\ge \log m_j/\log\log m_j`$ et

$$
\sum_{0\le h\le L_j}|\sin(\pi\vartheta^{m_j+h})|\longrightarrow0.
$$

**Preuve sur papier.** Fixons un entier $`B_*> \max(2,B)`$. À l'étape de Liouville, partons du rationnel $v=p/q$ choisi dans l'intérieur du segment précédent. Pour $L$ grand posons $`m=(2qB_*^6)^L`$ et prenons $s$ le plus petit multiple de $q^L$ strictement supérieur à $v^m$. Écrivons $z=s^{1/m}$. Alors $`0<s-v^m\le q^L`$ et

$$
0<z-v\le \frac{q^L}{m v^{m-1}}.
$$

En particulier $s\le2v^m$, $`z<B_*`$ et, pour $L$ assez grand, $z$ est dans le segment précédent, à droite de $v$, à distance $`<q^{-j}`$ de $v$. Pour $0\le h\le L$, l'entier $s v^h$ vérifie

$$
|z^{m+h}-s v^h|=s|z^h-v^h|
\le 2q^L L B_\ast^L/m < B_\ast^{-3L}.
$$

Le cas $h=0$ donne une égalité exacte. À ce stade $q$ est fixé, donc $`\log m=L\log(2qB_*^6)`$ et l'on a $L\ge\log m/\log\log m$ pour tout $L$ assez grand. Prenons aussi $`L>j`$ et $m$ au-delà des précédents blocs. Par continuité, un segment rationnel $J_j$ de longueur positive autour de $z$, inclus dans les contraintes de l'étape de Liouville, conserve les inégalités $`|\xi^{m+h}-s v^h|<B_*^{-3L}`$ pour tout $\xi\in J_j$. Il se trouve effectivement par encadrements rationnels des racines et des puissances. On exécute ensuite dans $J_j$ les exclusions par les cartes ci-dessus. Le point final $\vartheta$ conserve ainsi tous ces blocs.

Sur chaque bloc, les arrondis des $\vartheta^{m+h}$ sont exactement $s v^h$ : ce sont des entiers en progression géométrique de rapport rationnel $v$. Pour tout $i,k$ avec $`0\le i<i+2k\le L`$, ils satisfont même $`a_{m+i}a_{m+i+2k}=a_{m+i+k}^2`$ sans erreur. La somme affichée est au plus $`\pi(L+1)B_*^{-3L}`$. Ces blocs arbitrairement longs coexistent avec la proportion positive de termes loin des entiers aux préfixes $N_j$. Le rapport rationnel du bloc peut changer avec $j$.
