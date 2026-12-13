# Parités prescrites et compensation sur une queue d'orbite de Pisot

**Théorème sur papier.** Pour chaque entier \(L\ge4\), soit \(\theta=\theta_L\) la racine réelle \(>4\) de
\[
     X^{L+1}-4X^L-1.
\]
Fixons un entier \(b\ge2\) et des résidus arbitraires \(c_0,\ldots,c_L\) modulo \(b\). Il existe des entiers \(N\) arbitrairement grands et des \(\lambda_N>0\), avec \(\lambda_N\to1\) pour \(L,b\) fixés, ayant les propriétés suivantes. Écrivons \(\lambda_N\theta^n=a_n+r_n\) avec \(a_n\) entier le plus proche, et \(s_n^\chi=\sin(\pi\lambda_N(\chi\theta)^n)\) pour \(\chi=\pm1\). On a simultanément
\[
\begin{aligned}
 a_{N+i}&\equiv c_i\pmod b &&(0\le i\le L),\\
 \sum_{i=0}^{L-1}|s_{N+i}^\chi|^2
     &=\frac{\pi^2}{16}+O(L^{-1}),\\
 \sup_{M\ge K\ge N}\left|\sum_{n=K}^{M}s_n^\chi\right|
     &\ll \frac{\log(2L)}{\sqrt L} &&(\chi=\pm1).
\end{aligned} \tag{1}
\]
Les constantes sont absolues. Pour chaque orbite construite, les deux séries convergent absolument. Les bases restent dans \((4,5)\) et tendent vers \(4\). Ainsi une énergie de bloc minorée et une petite oscillation de Cauchy sur **toute la queue** sont compatibles avec un mot arbitraire de parités, même pour les deux signes de l'abscisse. La base et le multiplicateur peuvent changer avec \(L\).

## Les traces et le contrôle de la queue

Posons \(T=L+1\). Sur le cercle unité, \(4X^L\) domine \(X^{L+1}-1\). Le théorème de Rouché donne \(L\) racines dans le disque ouvert, et la dernière racine \(\theta\) est dans \((4,5)\) par changement de signe. Le polynôme est irréductible sur \(\mathbb Q\), car tout facteur unitaire entier ne contenant pas \(\theta\) aurait un terme constant entier non nul de module \(<1\). C'est donc le polynôme minimal d'une unité de Pisot. On a \(\theta-4=\theta^{-L}\).

Dans \(F=\mathbb Q(\theta)\), choisissons momentanément \(\alpha\) dans le dual de \(\mathbb Z[\theta]\) pour la trace, de sorte que \(A_j=\operatorname{Tr}(\alpha\theta^j)\in\mathbb Z\) pour tout \(j\ge0\). La suite \(u_j=\alpha\theta^j-A_j\), somme des contributions opposées des \(L\) autres plongements, tend exponentiellement vers zéro. Le quotient du polynôme minimal par \(X-\theta\) est
\[
      X^L+\sum_{q=1}^L\theta^{-q}X^{q-1}.
\]
Ainsi, pour tout \(j\ge L\),
\[
       u_j=-\sum_{q=1}^L\theta^{-q} u_{j-T+q}. \tag{2}
\]
La somme des modules des coefficients est inférieure à \(1/(\theta-1)<1\), donc \(\sup_{j\ge0}|u_j|\le\max_{i<L}|u_i|\). Sur les traces, la récurrence entière donne \(A_{j+T}\equiv A_j\bmod 2\). Le masque \(p_j=(-1)^{A_j}\) est ainsi \(T\)-périodique. Si \(b\) est impair, complétons librement les résidus demandés par un choix de parités. Dans les deux cas, fixons des classes compatibles modulo \(B=\operatorname{ppcm}(2,b)\) pour les \(A_i,\ 0\le i<T\). Elles déterminent \(p\) à tout indice, et on le prolonge périodiquement aux entiers négatifs.

## Choisir les signes des \(L\) premiers restes

Pour des vecteurs \(v_0,\ldots,v_{L-1}\in[-1,1]^D\), il existe des signes \(\epsilon_i\) tels que toute somme de préfixe \(\sum_{i<t}\epsilon_i v_i\) a norme infinie au plus \(2D\). Pour le voir, introduisons les vecteurs dans l'ordre avec un coefficient initial nul. En conservant la somme vectorielle nulle, déplaçons les coefficients strictement compris entre \(-1\) et \(1\) le long d'une relation de dépendance de leurs vecteurs, jusqu'à atteindre une extrémité. Un coefficient à une extrémité est dès lors fixé. À chaque étape on peut ainsi garder au plus \(D\) coefficients libres. À la fin, arrondissons les derniers coefficients en signes. À la date d'un préfixe sa somme était nulle, et au plus \(D\) de ses coefficients ont changé par la suite, chacun d'au plus \(2\). Une somme sur un intervalle quelconque a donc norme au plus \(4D\).

Prenons \(H=\lceil\log_2 L\rceil\), \(D=2(H+1)\), et les vecteurs, indexés par \(0\le i<L\), de coordonnées
\[
       \chi^i p_{i-S},\qquad \chi\in\{-1,1\},\quad 0\le S\le H .
\]
Choisissons les signes \(\epsilon_i\) par le lemme. Posons \(\delta=1/(4\sqrt L)\). Prolongeons d'abord les valeurs idéales \(u_i^*=\delta\epsilon_i,\ 0\le i<L\), par la récurrence (2).

Un chemin issu de \(i\in[0,L-1]\) et de pas \(q_1,\ldots,q_t\in[1,L]\) aboutit au rang
\[
   j=i+tT-S,\qquad S=q_1+\cdots+q_t,
\]
avec le poids \((-1)^t\theta^{-S}\). Pour \(t\ge1\), le premier rang après \(i\) doit être au moins \(L\). Cette condition équivaut à \(i\ge q_1-1\). Tous les pas \(T-q\) sont strictement positifs, donc aucune autre condition de franchissement n'est requise. En développant (2) jusqu'aux valeurs initiales on obtient exactement ces chemins, en incluant le chemin vide \(t=S=0\). Pour un intervalle fixé de rangs finaux \(j\), les rangs initiaux admissibles forment, chemin fixé, un seul intervalle. Sur ce dernier, \(\chi^jp_j=\chi^{tT-S}\chi^i p_{i-S}\).

Il y a au plus \(2^{S-1}\) suites de pas de somme \(S\ge1\), nombre des compositions de \(S\). Pour \(S\le H\), le choix des signes majore la somme de chaque chemin sur ses rangs initiaux par \(4D\delta\theta^{-S}\). Au-delà, la majoration triviale est \(L\delta\theta^{-S}\) par chemin. Comme \(\theta>4\), pour tout intervalle entier fini \(J\subset[0,\infty)\) et pour les deux \(\chi\),
\[
 \left|\sum_{j\in J}\chi^j p_j u_j^*\right|
 \le 4D\delta\left(1+\sum_{S\ge1}2^{S-1}\theta^{-S}\right)
       +L\delta\sum_{S>H}2^{S-1}\theta^{-S}
 \ll \frac{\log(2L)}{\sqrt L}. \tag{3}
\]
Le même développement en valeurs absolues donne, pour **toute** solution de (2),
\[
 \sum_{j\ge0}|u_j|
 \le \left(1+\sum_{S\ge1}2^{S-1}\theta^{-S}\right)
       \sum_{i<L}|u_i|
 \le \tfrac32\sum_{i<L}|u_i|. \tag{4}
\]
Cette borne contrôle également l'effet d'une perturbation des valeurs initiales.

## Réaliser les valeurs initiales par un même multiplicateur

Pour tout mot de \(T\) classes modulo \(B\), on peut choisir \(\alpha_0\) dans le dual pour la trace réalisant ce mot sur les \(T\) valeurs \(\operatorname{Tr}(\alpha_0\theta^i)\). Il suffit d'utiliser la base duale de \(1,\theta,\ldots,\theta^{T-1}\). Les éléments de \(\alpha_0+B\mathbb Z[\theta]\) conservent ces congruences.

La projection de ce coset sur les \(L\) plongements autres que le plongement réel dominant est dense dans l'espace réel des coordonnées compatibles avec la conjugaison complexe. En effet, pour tout \(m\), les projections de \(B\theta^m,\ldots,B\theta^{m+L-1}\) y forment une base réelle, par le déterminant de Vandermonde et la non-nullité des conjugués. Toutes leurs normes tendent vers zéro avec \(m\). Arrondir les coordonnées dans cette base approche tout vecteur cible par une combinaison entière à une erreur au plus égale à la moitié de la somme des normes. Enfin, la transformation des coordonnées conjuguées en \(u_0,\ldots,u_{L-1}\) est encore inversible par Vandermonde. On peut donc imposer en même temps les congruences et toute précision strictement positive sur les \(L\) restes initiaux.

On peut placer la fenêtre à **tout rang \(N\) suffisamment grand**, en particulier exactement en \(N=2^j\) pour tout \(j\) assez grand. En effet, dans l'anneau fini \(\mathbb Z[\theta]/B\mathbb Z[\theta]\), prenons un représentant \(b_c\in\mathbb Z[\theta]\) de chaque classe \(c\) visitée par les \(\theta^N\). Pour chacune de ces classes, choisissons par la construction précédente un \(\alpha_c\) tel que les traces de \((\alpha_c+b_c)\theta^i\) aient les classes prescrites, et que les restes de \(\alpha_c\) aux \(L\) premiers indices diffèrent des mêmes cibles \(u_i^*\) de moins de \(L^{-2}/2\). En notant \(c(N)\) la classe de \(\theta^N\), posons
\[
        \alpha_N=\alpha_{c(N)}+\theta^N,\qquad
        \lambda_N=\alpha_N\theta^{-N}=1+\alpha_{c(N)}\theta^{-N}.
\]
Les congruences pour les traces de \(\alpha_N\) sont celles de \(\alpha_{c(N)}+b_{c(N)}\) aux \(T\) premiers indices. La famille des \(\alpha_c\) est finie pour les données fixées, d'où \(\lambda_N\to1\). Les coordonnées conjuguées de \(\theta^N\) tendent vers zéro, donc pour tout \(N\) assez grand, les restes \(u_i\) de \(\alpha_N\) vérifient \(|u_i-u_i^*|\le L^{-2}\) pour \(0\le i<L\). On a \(\lambda_N\theta^{N+j}=\alpha_N\theta^j\), et (2) assure \(\sup_j|u_j|\le\delta+L^{-2}<1/2\). Ainsi les traces sont les véritables arrondis \(a_{N+j}\) à tous les rangs \(j\ge0\). Lorsque \(N=2^j>L\), les \(L+1\) lettres prescrites appartiennent au bloc dyadique absolu \([2^j,2^{j+1})\).

Par (4), l'erreur due à la perturbation des valeurs initiales dans (3) est \(O(L^{-1})\) pour toute somme d'intervalle. De plus
\[
  \sum_{j\ge0}|\sin(\pi u_j)-\pi u_j|
       \ll \big(\sup_j|u_j|\big)^2\sum_{j\ge0}|u_j|
       \ll L(\delta+L^{-2})^3=O(L^{-1/2}).
\]
Or \(s_{N+j}^\chi=\chi^N\chi^j p_j\sin(\pi u_j)\). Cela donne la troisième assertion de (1) et la convergence absolue par (4). Sur le premier bloc, \(|u_i|=\delta+O(L^{-2})\), donc \(\sum_{i<L}\sin^2(\pi u_i)=L\pi^2\delta^2+O(L^{-1})\), comme annoncé.

Un test concret consiste à imposer modulo \(2\) un mot nul sauf une lettre \(1\) à l'indice \(d-1\), pour \(2d-2\le L\). Le Hankel d'ordre \(d\) à partir de \(N\) est alors inversible modulo \(2\), avec les mêmes bornes (1). À l'autre extrême on peut imposer le mot nul et obtenir un Hankel de rang zéro au même endroit. Pour distinguer une éventuelle orbite transcendante au moyen des parités et de la convergence signée, il reste à relier les fenêtres successives d'un **même** couple \((\theta,\lambda)\). [Critères sur les mineurs impairs et les sommes adjacentes](Mineurs-et-compensation.md)

## Énergie croissante et harmoniques entières

**Une énergie arbitrairement grande sur le bloc.** Remplaçons l'amplitude des cibles par \(\delta=\tfrac14L^{-2/5}\), en conservant la précision \(L^{-2}\) sur les restes initiaux. La preuve de (3), avec \(2^{-H}L\le1\), donne \(O(\delta\log(2L))\) pour la partie linéaire idéale. La perturbation initiale coûte \(O(L^{-1})\) par (4) et la somme des erreurs cubiques est \(O(L(\delta+L^{-2})^3)=O(L^{-1/5})\). Pour chaque signe de la base, on obtient donc
\[
 \sup_{M\ge K\ge N}\left|\sum_{n=K}^M s_n^\chi\right|
     \ll L^{-1/5}+L^{-2/5}\log(2L)\longrightarrow0 .
\]
En revanche, \(\sin^2(\pi u_i)=\pi^2\delta^2+O(\delta L^{-2}+L^{-4}+\delta^4)\) aux \(L\) rangs initiaux. Par conséquent
\[
   \sum_{i<L}|s_{N+i}^\chi|^2
       =\frac{\pi^2}{16}L^{1/5}+O(L^{-3/5}).
\]
Avec \(N=2^j>L\), cette formule minore aussi l'énergie du **bloc dyadique entier** commençant en \(N\). La place occupée par les \(L\) rangs dans ce bloc peut être arbitrairement petite.

**Plusieurs harmoniques simultanées.** Pour \(k\in\mathbb Z\), posons \(s_n^{\chi,k}=\sin(\pi k\lambda_N(\chi\theta)^n)\). Pour toute borne entière fixée \(K_0\ge1\), on peut réaliser le même mot d'arrondis et les mêmes estimations de Cauchy, simultanément pour \(\chi=\pm1\) et \(|k|\le K_0\), avec une constante dépendant seulement de \(K_0\). En effet, le masque issu des traces est \(p_j^k\), donc \(p_j\) pour \(k\) impair et \(1\) pour \(k\) pair. Aux \(2(H+1)\) coordonnées \(\chi^i p_{i-S}\) de l'équilibrage ajoutons simplement les deux coordonnées \(\chi^i\) pour \(\chi=\pm1\). Les mêmes signes \(\epsilon_i\) donnent (3) pour les deux masques, la dimension augmentant de deux. Le signe extérieur \(\chi^N\) est constant sur la somme en \(j\), et
\[
  s_{N+j}^{\chi,k}=\chi^N\chi^j p_j^k\sin(\pi k u_j),\qquad
  \sum_{j\ge0}|\sin(\pi k u_j)-\pi k u_j|
        \ll |k|^3 L(\delta+L^{-2})^3.
\]
Pour \(\delta=\tfrac14L^{-2/5}\) et tout \(0<|k|\le K_0\), l'énergie initiale vaut \((\pi^2 k^2/16)L^{1/5}+O_{K_0}(L^{-3/5})\) et l'oscillation de Cauchy sur la queue entière est \(O_{K_0}(L^{-1/5}+L^{-2/5}\log(2L))\). Le choix des signes et du multiplicateur est même indépendant de \(K_0\) ; seule la majoration de l'erreur dépend des harmoniques retenues.
