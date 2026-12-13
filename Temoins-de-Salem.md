# Témoins de Salem pour les tests d'arrondi et les sommes signées

Fixons la racine $\theta>1$ de $X^4-X^3-X^2-X+1$. Pour tout $H\ge1$, on peut choisir une orbite dont les entiers les plus proches réussissent définitivement aux pas $1,\ldots,H$, mais échouent au pas $H+1$ sur une proportion strictement positive des indices. Mieux, pour cette même base, pour toute tolérance $\varepsilon>0$ et tout $H$, un ensemble dense d'ordonnées donne deux séries divergentes, aux abscisses $\theta$ et $-\theta$, dont **toutes** les sommes sur des intervalles suffisamment tardifs sont de module inférieur à $\varepsilon$. Ces orbites réussissent aussi à tous les pas jusqu'à $H$. Dans ce second énoncé, le pas où l'on observe des échecs peut dépendre de $\varepsilon$.

La dernière partie traite des limites de couples lorsque les bases de Salem varient. Une limite transcendante impose des indices tardifs où la distance aux entiers est minorée, même si les amplitudes asymptotiques des orbites approchantes tendent vers zéro.

Ces conclusions sont démontrées sur papier. Les ingrédients publiés sont la description des suites d'arrondi par les conjugués d'un nombre de Salem et la classification des bases algébriques pour lesquelles une orbite non triviale tend vers les entiers. Le lien entre les tests à tous les pas fixes et la convergence des restes est démontré dans la note du projet. [Boyd, lemme 1 et §4](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf) · [Kwapisz, théorème 1](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf) · [Test d'arrondi à plusieurs pas](Pas-diagonal.md)

## Une formule pour la densité des échecs

Posons $t=(1+\sqrt{13})/2$ et $\eta=(1-\sqrt{13})/2$. Après division du polynôme quartique par $X^2$, la variable $X+X^{-1}$ vérifie $T^2-T-3=0$. Les quatre racines sont donc $\theta,\theta^{-1},\zeta,\bar\zeta$, où $\theta+\theta^{-1}=t$ et $\zeta+\bar\zeta=\eta$ avec $|\zeta|=1$. Le discriminant $t^2-4=t-1$ a un conjugué négatif, donc il ne peut être un carré dans $\mathbb Q(\sqrt{13})$. Ainsi le quartique est irréductible, $\theta$ est de Salem et $\zeta$ est d'ordre infini.

Pour $U=a+bt>0$, $a,b\in\mathbb Z$, soit $V=a+b\eta$ son conjugué. Pour $m\in\mathbb Z$, posons $\lambda=U\theta^m$. Comme $\theta$ est une unité algébrique, les entiers

$$
A_n=\mathrm{Tr}_{\mathbb Q(\theta)/\mathbb Q}(U\theta^{n+m})
    =\lambda\theta^n+d_n,\qquad
d_n=U\theta^{-(n+m)}+2V\mathrm{Re}(\zeta^{n+m})
$$

sont définis même si $m<0$. Pour $0<|V|<1/4$, les $A_n$ sont finalement les entiers les plus proches. L'équidistribution de $\zeta^n$ donne $`\limsup_n\|\lambda\theta^n\|_{\mathbb Z}=2|V|>0`$.

Écrivons $`S d_n=d_{n+1}`$ et $D_h=|\theta^h-\zeta^h|^2$. L'écart du test a l'expression exacte, lorsque $A_n\ne0$,

$$
e_{n,h}=A_{n+2h}-\frac{A_{n+h}^2}{A_n}
=(S^h-\theta^h)^2 d_n-\frac{((S^h-\theta^h)d_n)^2}{A_n}.
$$

Pour $h$ fixé le dernier terme tend vers zéro, de même que la contribution de $\theta^{-(n+m)}$ au premier. Donc

$$
e_{n,h}=2V\mathrm{Re}\negthinspace\left[(\zeta^h-\theta^h)^2\zeta^{n+m}\right]+o(1).
$$

Si $`M_h=2|V|D_h<1/2`$, le test réussit à tous les rangs assez grands. Si $M_h>1/2$, la densité naturelle de ses échecs stricts est

$$
\frac{2}{\pi}\arccos\negthinspace\left(\frac{1}{2M_h}\right).
$$

En effet, la frontière de l'ensemble d'angles où $|M_h\cos s|>1/2$ est finie. L'erreur $o(1)$ laisse donc la densité inchangée. Au seuil $M_h=1/2$, la densité d'échecs est nulle par le même argument. L'éventuelle finitude des échecs au seuil ne sera pas utilisée.

Les $D_h$ croissent strictement pour $h\ge1$. D'abord $1.72<\theta<1.73$ et $-1.303<\eta<-1.30$ donnent $D_1=\theta^2-\eta\theta+1<6.3$ et $D_2=\theta^4-(\eta^2-2)\theta^2+1>10$. Pour $h\ge2$, $\theta^h(\theta-1)>2$ entraîne $(\theta^{h+1}-1)^2>(\theta^h+1)^2$, donc $`D_{h+1}>D_h`$.

La densité des multiples de $\eta$ modulo $1$ permet de choisir $V=a+b\eta$ dans l'intervalle

$$
\frac{1}{4D_{H+1}}<V<\frac{1}{4D_H}
$$

avec $b>0$ arbitrairement grand et donc $U=V+b(t-\eta)>0$. Ce choix assure $2V<1/2$. Le premier pas présentant des échecs à densité positive est exactement $H+1$. En commençant la suite après les rangs exceptionnels des $H$ premiers pas, on obtient un germe de la récurrence d'arrondi pour lequel ces $H$ tests réussissent dès l'origine.

## Un germe explicite

Avec $U=13+10t$ et $m=11$, la suite $A_n$ est exactement $E(14231,24507)$. En effet, si $T_j=\mathrm{Tr}(\theta^j)$, alors $`T_0,T_1,T_2,T_3=4,1,3,7`$ et $`T_{j+4}=T_{j+3}+T_{j+2}+T_{j+1}-T_j`$. On obtient $`T_{10},\ldots,T_{13}=228,397,679,1171`$. Les deux premiers $A_n$ résultent de $`13T_j+10(T_{j-1}+T_{j+1})`$ pour $j=11,12$.

Pour contrôler l'arrondi à **tous** les rangs, on a $`36<U<37`$, $0.027<|V|<0.028$, $R=37/(1.72)^{11}<0.095$ et $\Delta=1.73-1/1.73<1.152$. Ainsi $|d_n|\le R+0.056<1/2$ et $A_n>100$ pour tout $n\ge0$. L'identité exacte au pas $1$ donne

$$
|e_{n,1}|
\le 0.056(1.73^2+1.303\cdot1.73+1)
      +R\Delta^2
      +\frac{(0.056(1.73+1)+R\Delta)^2}{100}<0.48.
$$

Le germe engendre donc indéfiniment les traces indiquées. Au pas $2$, l'amplitude $M_2$ dépasse $0.054(1.72^4+0.29\cdot1.72^2+1)>0.57$. Les échecs comme les succès ont une densité strictement positive. Les encadrements décimaux de cette preuve sont des inégalités rationnelles strictes.

## Une tolérance de Cauchy fixée pour les deux signes

Pour $`\chi\in\{-1,1\}`$, mesurons l'oscillation de queue de la vraie série par

$$
\Omega_\chi(\lambda)=\lim_{N\to\infty}
\sup_{q\ge p\ge N}
\left|\sum_{n=p}^q\sin(\pi\lambda(\chi\theta)^n)\right|.
$$

Prenons maintenant $a,b$ pairs. Les $A_n$ sont pairs et les termes valent $-\chi^n\sin(\pi d_n)$. Le remplacement de $d_n$ par $2V\mathrm{Re}(\zeta^{n+m})$ dans la somme de $p$ à $q$ fait une erreur d'au plus $\pi U\theta^{-(p+m)}/(1-\theta^{-1})$, uniformément en $q$.

Pour $j\ne0$, $1-\chi\zeta^j$ est un entier algébrique non nul. Sa norme donne

$$
|1-\chi\zeta^j|^{-1}
\le \sqrt{|1-\chi\theta^j|\thinspace|1-\chi\theta^{-j}|}
\le 2\theta^{|j|/2}.
$$

La somme géométrique $\sum_{n=p}^q\chi^n\zeta^{j(n+m)}$ a donc module au plus $4\theta^{|j|/2}$. Pour $\ell$ impair, le développement de $(\mathrm{Re}\zeta^{n+m})^\ell$ comporte uniquement des fréquences $j$ avec $1\le|j|\le\ell$, et ses coefficients binomiaux normalisés ont pour somme $1$. En sommant les bornes dans la série entière du sinus, on obtient pour $0<|V|<1/4$

$$
0<\sin(2\pi |V|)\ \le\ \Omega_\chi(\lambda)
\ \le\ 4\sinh(2\pi\sqrt{\theta}\thinspace|V|).
$$

La minoration vient des intervalles réduits à un indice et de l'équidistribution de $\zeta^n$. La majoration porte sur toutes les sommes d'intervalle, indépendamment de leur longueur.

Soit $u=1+t=(3+\sqrt{13})/2$, unité quadratique de conjugué $-u^{-1}$. Le choix $U=2u^k$, $k\in\mathbb N$, donne $|V|=2u^{-k}$. Pour tous $H\ge1$ et $\varepsilon>0$, choisissons $K$ tel que $2u^{-K}<1/(4D_H)$ et $`4\sinh(4\pi\sqrt{\theta}\,u^{-K})<\varepsilon`$. Pour chaque $k\ge K$ et chaque $m\in\mathbb Z$, les deux séries de paramètre $\lambda=2u^k\theta^m$ divergent. Il existe pourtant un rang $N$, commun aux deux signes, à partir duquel toutes leurs sommes d'intervalle ont module $<\varepsilon$ et tous les pas $h\le H$ réussissent. Un pas fixe supérieur à $H$ présente une densité positive d'échecs, car $D_h\to\infty$.

Le quotient $\log u/\log\theta$ est irrationnel. Une relation $u^i=\theta^j$ avec $i,j>0$ serait envoyée sur $u^i=\theta^{-j}$ par l'automorphisme de $\mathbb Q(\theta)$ qui fixe $t$ et échange $\theta$ avec $\theta^{-1}$. Par densité d'une rotation irrationnelle, les $2u^k\theta^m$ avec $k\ge K$, $m\in\mathbb Z$, sont denses dans $\mathbb R_{>0}$. Après multiplication par $\pi$ et changement de signe, les ordonnées annoncées sont denses dans $\mathbb R$.

Dans la construction qui fixe le premier défaut à $H+1$, on impose $|V|>1/(4D_{H+1})$. La minoration de $\Omega_\chi$ par les termes eux-mêmes empêche alors de rendre l'oscillation arbitrairement petite à $H$ fixé. Dans la construction dense, $k$ peut croître avec la précision demandée et le premier défaut se déplace vers des pas de plus en plus grands. Chaque orbite conserve une oscillation strictement positive. La question transcendante requiert une seule orbite qui satisfasse simultanément toutes les tolérances et tous les pas.

## Limites de couples de Salem et passage d'un grand terme à la limite

**Proposition sur papier.** Soient $\theta_j$ des nombres de Salem, $`\theta_j\to\theta_*>1`$, et $\lambda_j$ des réels, $`\lambda_j\to\lambda_*\ne0`$. Supposons

$$
b_j=\limsup_{n\to\infty}\Vert\lambda_j\theta_j^n\Vert_{\mathbb Z}\ \longrightarrow\ 0.
$$

Alors $`\lambda_j\in\mathbb Q(\theta_j)`$ pour tout $j$ assez grand. À ces indices, écrivons $\tau_j$ pour l'image de $\lambda_j$ sous le plongement qui envoie $\theta_j$ sur $\theta_j^{-1}$. Si la suite des $\tau_j$ possède une sous-suite bornée, alors $`\theta_*`$ est une unité de Pisot quadratique de norme $+1$. Sinon $|\tau_j|\to\infty$ et il existe des $n_j\to\infty$ tels que

$$
\Vert\lambda_j\theta_j^{n_j}\Vert_{\mathbb Z}\ \ge\ \frac1{1+\theta_j}-b_j .
$$

La seconde conclusion s'applique en particulier à toute limite transcendante $`\theta_*`$. Le degré des $\theta_j$ et les dénominateurs des $\lambda_j$ peuvent varier.

**Réduction des multiplicateurs réels.** Notons $L(F)$ la somme des valeurs absolues des coefficients de $F$. Pour le polynôme minimal $P$ d'un nombre de Salem $\theta$, la longueur réduite $\ell(\theta)$ est l'infimum de $L(PG)$ sur les $G\in\mathbb R[X]$ dont le coefficient dominant ou le coefficient constant vaut $1$. Le théorème publié de Dubickas donne, pour $\lambda\notin\mathbb Q(\theta)$, la borne $`\limsup_n\|\lambda\theta^n\|_{\mathbb Z}\ge1/(2\ell(\theta))`$. Il s'agit ici de la distance à l'entier le plus proche. [Dubickas, *J. Number Theory* 117 (2006), théorème 1](https://doi.org/10.1016/j.jnt.2005.07.004) · [Schleischitz, §4.3, formule (13)](https://pcwww.liv.ac.uk/~karpenk/JournalUDT/vol12/no1/05schlei.pdf#page=20)

On a $\ell(\theta)\le2(1+\theta)$, uniformément en degré. En effet, pour les $d-2$ conjugués unitaires $\omega$ de $\theta$, choisissons des entiers $N\to\infty$ avec $\omega^N\to1$ simultanément. Le polynôme d'interpolation $E_N$ de degré $`<d-2`$ vérifiant $E_N(\omega)=\omega^N-1$ a des coefficients réels, par conjugaison, et $L(E_N)\to0$ puisque les nœuds sont fixes. Pour $`N>d`$, $`C_N=X^N-1-E_N`$ est donc unitaire, s'annule en ces conjugués et vérifie $L(C_N)\le2+o(1)$. Le polynôme unitaire $(X-\theta)(X^k-\theta^{-k})C_N$ est divisible par $P$ dans $\mathbb R[X]$ et a pour longueur au plus $(1+\theta)(1+\theta^{-k})(2+o(1))$. Faire tendre $N$, puis $k$, vers l'infini donne la borne.

Ainsi, en écrivant $`b=\limsup_n\|\lambda\theta^n\|_{\mathbb Z}`$, le seuil $b<1/(4(1+\theta))$ implique $\lambda\in\mathbb Q(\theta)$. C'est une spécialisation du critère publié de longueur réduite. Dans la proposition, les $\theta_j$ restent bornés, donc $b_j\to0$ fait franchir le seuil pour tout $j$ assez grand.

**Traces sur tous les indices entiers.** Fixons momentanément un nombre de Salem $\theta$ et $\lambda\in\mathbb Q(\theta)$. Écrivons $\tau$ pour le conjugué associé à $\theta^{-1}$. Choisissons un élément $\omega_\ell$ de chaque paire de conjugués complexes et soit $\mu_\ell$ l'image correspondante de $\lambda$. Sur $\mathbb Z$, posons

$$
t_n=\mathrm{Tr}(\lambda\theta^n),\qquad
A=2\sum_\ell|\mu_\ell|,\qquad c=\max_{n\in\mathbb Z}\Vert t_n\Vert_{\mathbb Z}.
$$

Les traces modulo $1$ sont périodiques sur $\mathbb Z$. En effet, pour un entier $q>0$ rendant $q\lambda$ entier algébrique, l'image de l'unité $\theta$ dans l'anneau fini $`\mathcal O_{\mathbb Q(\theta)}/q\mathcal O_{\mathbb Q(\theta)}`$ est inversible. Une puissance positive de $\theta$ y est égale à $1$ et fournit une période.

Les $\omega_\ell$ sont multiplicativement indépendants modulo les racines de l'unité. Si un produit $`\prod_\ell\omega_\ell^{k_\ell}`$ est de torsion, on envoie successivement chaque $\omega_\ell$ sur $\theta$ par un automorphisme du corps de décomposition. Son inverse est envoyé sur $\theta^{-1}$, donc tous les autres facteurs du produit restent de module $1$. On obtient $\theta^{k_\ell}=1$ pour chaque $\ell$. Par le théorème de Kronecker, sur chaque classe d'une période des traces, les valeurs d'adhérence de $`2\mathrm{Re}\sum_\ell\mu_\ell\omega_\ell^n`$ remplissent donc l'intervalle $[-A,A]$. [Boyd, §4, formules (4.5) à (4.8)](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=6)

Sur une classe où $t_n\equiv s\bmod1$, la contribution $\tau\theta^{-n}$ s'annule à la limite et les distances maximales sur $[s-A,s+A]$ valent $`\min(1/2,\|s\|_{\mathbb Z}+A)`$. Il en résulte

$$
b:=\limsup_{n\to\infty}\Vert\lambda\theta^n\Vert_{\mathbb Z}
  =\min(1/2,c+A).
$$

Dès que $b<1/2$, l'identité de trace et la majoration du terme angulaire donnent alors l'inégalité **bilatérale en temps**

$$
\Vert\lambda\theta^n+\tau\theta^{-n}\Vert_{\mathbb Z}\le c+A=b
\qquad(n\in\mathbb Z).
$$

**Cas d'une sous-suite bornée.** Extrayons $`\tau_j\to\tau_*`$. Pour chaque $n\in\mathbb Z$ fixé, l'inégalité précédente et la fermeture de $\mathbb Z$ donnent

$$
a_n=\lambda_\ast\theta_\ast^n+\tau_\ast\theta_\ast^{-n}\in\mathbb Z.
$$

Si $`\tau_*=0`$, ces entiers non nuls tendraient vers zéro lorsque $n\to-\infty$. Ainsi $`\tau_*\ne0`$. Les $a_n$ vérifient $`a_{n+2}+a_n=T a_{n+1}`$ avec $`T=\theta_*+\theta_*^{-1}>2`$. Comme certains $a_{n+1}$ sont non nuls, $T$ est rationnel. Si $T=p/q$ en termes réduits, la récurrence donne $q\mid a_n$ pour tout $n\in\mathbb Z$. La suite entière $a_n/q$ vérifie la même récurrence. Par itération, $q^k$ divise chaque $a_n$ pour tout $k$, donc $q=1$. Par conséquent $T$ est un entier au moins égal à $3$, et $`\theta_*`$ est la grande racine de $X^2-TX+1$. Une racine rationnelle de ce polynôme unitaire devrait valoir $\pm1$ puisque son terme constant est $1$. Le polynôme est donc irréductible, et son autre racine est $`\theta_*^{-1}<1`$. Les égalités aux indices $0$ et $1$ montrent aussi que $`\lambda_*=(a_1-\theta_*^{-1}a_0)/(\theta_*-\theta_*^{-1})`$ et $`\tau_*`$ sont conjugués dans ce corps quadratique.

**Cas d'une suite qui s'échappe.** Si $|\tau_j|\to\infty$, prenons pour $n_j$ le premier entier naturel tel que $`|\tau_j|\theta_j^{-n_j}\le\theta_j/(1+\theta_j)`$. Comme $\theta_j$ reste borné et que $|\tau_j|\to\infty$, $n_j\to\infty$. Pour $j$ assez grand la valeur franchit le seuil à un indice positif. Elle appartient donc à l'intervalle $`[1/(1+\theta_j),\theta_j/(1+\theta_j)]`$. Sa distance à $\mathbb Z$ y est au moins $1/(1+\theta_j)$. L'inégalité bilatérale appliquée à $n_j$ donne la minoration annoncée.

**Vitesse suffisante pour une limite transcendante.** Posons $`T_j=\max(\theta_j,\theta_*)`$. Si les paramètres approchent leur limite assez vite pour satisfaire

$$
|\lambda_j-\lambda_\ast|\thinspace T_j^{n_j}
+n_j|\theta_j-\theta_\ast|\thinspace T_j^{n_j}\ \longrightarrow\ 0
$$

aux indices définis ci-dessus, alors $`|\lambda_j\theta_j^{n_j}-\lambda_*\theta_*^{n_j}|\to0`$. En effet, $`|\theta_j^{n_j}-\theta_*^{n_j}|\le n_j|\theta_j-\theta_*|T_j^{n_j-1}`$. La distance aux entiers est $1$-lipschitzienne, d'où

$$
\limsup_{n\to\infty}\Vert\lambda_\ast\theta_\ast^n\Vert_{\mathbb Z}
\ \ge\ \frac1{1+\theta_\ast}.
$$

À l'ordonnée $`\pi\lambda_*`$, pour les deux signes de la base, la limite supérieure du module des sinus est donc au moins $`\sin(\pi/(1+\theta_*))`$. La convergence ordinaire comme la seule annulation du terme général sont alors exclues. Pour une approximation sans contrôle aux indices $n_j$, les paramètres peuvent converger à chaque indice fixé sans transmettre ces grands termes à la limite.
