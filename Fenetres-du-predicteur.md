# Combien de termes faut-il au prédicteur après un décalage ?

Soient \(\theta>1\), \(\lambda\ne0\) et \(a_n=\lambda\theta^n-r_n\) avec \(r_n\to0\). Au départ \(s\), on note \(m_{s,N}\) le minimum sur les filtres \(b_0=1\) de longueur \(N\) de la somme des carrés de leurs coefficients et des \(N\) premiers coefficients de leur produit par \(A_s(z)=\sum_{j\ge0}a_{s+j}z^j\). Pour des \(a_n\) entiers, \(m_{s,N}\) est un rationnel croissant en \(N\). À \(s\) fixé, il est borné exactement lorsque \(\theta\) est de Pisot. [Définition, formule par déterminants et preuve par le théorème de Cantor](Predicteur-des-arrondis.md)

## Un seuil sur l'écart absolu au coût de deux termes

Posons \(a=a_s\), \(\varepsilon_s=\sup_{n\ge s}|r_n|\) et \(t_s=(1+\theta)\varepsilon_s/|a|\). Pour \(s\) assez grand, \(a\ne0\) et \(t=t_s\le1\). Deux termes donnent exactement
\[
m_{s,2}=1+a^2+\frac{a_{s+1}^2}{1+a^2}.
\]
Pour tout \(N\ge2\), on a la borne sur papier
\[
0\le m_{s,N}-m_{s,2}
\le \frac{(\theta+1)^2}{1+a^2}
 +\frac{(\theta+2)^2t}{2+t}\big((1+t)^{2(N-2)}-1\big). \tag{1}
\]
Elle vaut également pour \(t=0\). Elle contrôle un écart absolu alors que \(m_{s,2}\sim\lambda^2\theta^{2s}\).

**Preuve.** Écrivons \(d_j=a_{s+j}-\theta a_{s+j-1}\), pour \(j\ge1\). On a \(|d_j/a|\le t\). Le filtre formel
\[
B(z)=(1-\theta z)U(z),\qquad
U(z)=\left(1+\sum_{j\ge1}(d_j/a)z^j\right)^{-1}
\]
vérifie \(A_sB=a\). Sa troncature à \(N\) a donc pour sortie \((a,0,\ldots,0)\). L'identité de convolution donne \(u_0=1\) et, par récurrence, \(|u_j|\le t(1+t)^{j-1}\) pour \(j\ge1\). On a \(b_1=-a_{s+1}/a\). Aux deux premiers rangs, le coût de ce candidat dépasse \(m_{s,2}\) d'exactement \(a_{s+1}^2/[a^2(1+a^2)]\), d'où le premier terme de (1). À chaque rang \(j\ge2\),
\[
|b_j|\le(\theta+2)t(1+t)^{j-2}.
\]
La somme des carrés de ces bornes donne le second terme. La minoration par \(m_{s,2}\) découle de la troncature de tout filtre admissible.

Fixons \(\eta>0\) et écrivons \(T_s(\eta)\) pour la première taille \(N\ge2\) telle que \(m_{s,N}>m_{s,2}+\eta\), avec \(T_s(\eta)=+\infty\) si elle n'existe pas. Pour une hypothétique orbite transcendante à vrais arrondis, \(T_s(\eta)\) est fini pour chaque \(s\), et \(\varepsilon_s>0\). Puisque \(|a_s|\to\infty\) et \(t_s\to0\), (1) donne
\[
\liminf_{s\to\infty}\frac{2t_s T_s(\eta)}{\log(1/t_s)}\ \ge\ 1. \tag{2}
\]
En particulier \(T_s(\eta)/(s\theta^s)\to\infty\), car \(|a_s|\sim|\lambda|\theta^s\), \(\varepsilon_s\to0\) et \(\log(1/t_s)\ge s\log\theta+O(1)\). Une queue identiquement nulle imposerait \(\theta=a_{s+1}/a_s\) à tout rang assez grand.

Pour une base de Pisot avec \(r_n\to0\), on a au contraire \(\sup_{N\ge2}(m_{s,N}-m_{s,2})\to0\). En effet, l'essai \(b=(1,-\theta,0,\ldots)\) majore \(m_{s,N}\) par \(1+\theta^2+a_s^2+\sum_{j\ge1}d_j^2\). La série des carrés des restes converge et l'énergie de la queue tend vers zéro. Le rapport \(a_{s+1}^2/(1+a_s^2)\) tend vers \(\theta^2\). [Décroissance géométrique par les conjugués, Kwapisz, formule (3)](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf#page=2)

## Optimalité de la constante pour des suites réelles

La constante de (2) peut être atteinte, même avec convergence de toutes les séries \(\sum_n\sin(c r_n)\), si l'on permet aux \(a_n\) d'être réels. Fixons \(\theta>1\), \(\lambda=1\), et prenons des débuts de blocs pairs \(s_k\). Sur le bloc \(s_k\le n<s_{k+1}\) posons \(r_n=(-1)^n\varepsilon_k\), \(\varepsilon_k=1/k\) pour \(k\ge3\), et \(a_n=\theta^n-r_n\). Le premier bloc peut commencer en \(s_3=0\). Les amplitudes décroissent vers zéro, donc pour chaque \(c\) la série des sinus converge par alternance, une fois \(|c|\varepsilon_k<\pi/2\).

Au début de chaque bloc assez tardif, \(a=\theta^{s_k}-\varepsilon_k>0\), \(t=(1+\theta)\varepsilon_k/a\) et \(a\sqrt t\to\infty\). Tant que la fenêtre reste dans le bloc, \(d_j/a=-t(-1)^j\). La série formelle \(a/A_s\) coïncide sur le préfixe avec
\[
h(z)=\frac{(1-\theta z)(1+z)}{1+(1+t)z},\qquad
h_j=(1+\theta+t)t\, (-(1+t))^{j-2}\quad(j\ge2).
\]
Pour \(u\in\mathbb R\) fixé, prenons \(N=\lfloor(\log(1/t)+u)/(2\log(1+t))\rfloor\). On peut choisir les débuts de blocs de sorte que toutes ces fenêtres soient contenues dans le bloc pour \(k\) assez grand, par exemple en prenant sa longueur paire supérieure à \(2+\log(1/t)/\log(1+t)\) dès que \(0<t<1\). Les éventuels premiers blocs sont libres.

À ces tailles, la somme \(S_N=\sum_{2\le j<N}|h_j|^2\) tend vers \((1+\theta)^2 e^u/2\) par la formule géométrique exacte. L'essai \(B=[h]_{<N}\) donne un surcoût au plus \(S_N+O_\theta(a^{-2})\). Pour un minimiseur de sortie \(Q\), on a donc \(\|Q-a\|_2=O_{\theta,u}(1)\), car \(Q(0)=a\) et \(m_{s,2}-a^2\) est borné. D'autre part \(B=[h\,Q/a]_{<N}\). Par convolution,
\[
\|B-[h]_{<N}\|_2\le
 a^{-1}\|[h]_{<N}\|_1\|Q-a\|_2
 =O_{\theta,u}\bigl(1/(a\sqrt t)\bigr)=o(1).
\]
Ici \(\|[h]_{<N}\|_1=O_\theta((1+t)^N)\) et \((1+t)^N=O_u(t^{-1/2})\). Puisque la norme euclidienne de la troncature de \(h\) reste bornée et que \(\|Q\|_2^2\ge a^2\), il vient
\[
m_{s_k,N}-m_{s_k,2}\ \longrightarrow\ \frac{(1+\theta)^2}{2}\,e^u. \tag{3}
\]
Choisir deux valeurs fixes de \(u\) encadrant le seuil \(\eta\) dans (3) donne \(2t_{s_k}T_{s_k}(\eta)/\log(1/t_{s_k})\to1\).

L'intégralité écarte ce mécanisme exact dès trois rangs consécutifs d'un plateau assez tardif. En effet, \(r_{n+2}+r_{n+1}=r_{n+1}+r_n=0\) y donne
\[
\theta=\frac{a_{n+2}+a_{n+1}}{a_{n+1}+a_n}.
\]
Pour des arrondis entiers, le quotient serait rationnel. Le modèle établit ainsi la limite d'une estimation fondée sur la seule taille des restes. La possibilité d'en améliorer l'ordre au moyen de l'intégralité pour une orbite transcendante reste ouverte. La convergence des séries en \(r_n\) dans ce modèle porte sur des coefficients librement construits.
