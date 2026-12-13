# Phases lacunaires pour un masque de parité multiplicatif

Soient \(\theta>1\) transcendante, \(x=\chi\theta\) avec \(\chi\in\{-1,1\}\), et \(\lambda\ne0\). Écrivons \(\lambda\theta^n=a_n+r_n\), avec \(a_n\) entier le plus proche, et posons \(p_n=\chi^n(-1)^{a_n}\). On suppose \(r_n\to0\) et la convergence de la série linéarisée

\[
 L=\sum_{n\ge0}p_n r_n .
\]

Cette hypothèse découle par exemple de la convergence de \(\sum_n\sin(\pi\lambda x^n)\) et de \(r\in\ell^3\), car \(\sin(\pi\lambda x^n)=\pi p_n r_n+O(|r_n|^3)\). Elle découle aussi de la convergence des sinus sous variation totale finie de \(r_n^2\), par sommation d'Abel. Notons \(\omega_K\) le supremum des modules des sommes de \(\sum p_n r_n\) sur les intervalles finis contenus dans \([K,\infty)\). Alors \(\omega_K\to0\). [Inversion d'Abel et linéarisation](Equilibre-des-innovations.md#inversion-dabel-sur-un-intervalle)

## Les quatre phases

Fixons un entier \(k\ge2\) et supposons que le masque signé vérifie

\[
 p_{kn+j}=p_n\varepsilon_j
 \qquad(n\ge0,\ 0\le j<k),
 \qquad \varepsilon_j\in\{-1,1\},\quad \varepsilon_0=1 .
\]

Cette condition est compatible avec des masques apériodiques. Posons

\[
 P(X)=\sum_{j=0}^{k-1}\varepsilon_jX^j,\qquad
 \sigma=\varepsilon_{k-1},\qquad R(w)=\sigma w^{k-1}P(1/w),
 \qquad
 T(w)=\prod_{\ell\ge0}R(w^{k^\ell})=\sum_{u\ge0}t_u w^u .
\]

Le produit converge sur le disque ouvert, uniformément sur tout disque compact, car \(R(0)=1\) et \(\sum_\ell |w|^{k^\ell}\) y converge uniformément. Chaque coefficient \(t_u\) est le produit des coefficients de \(R\) lus sur les chiffres de \(u\) en base \(k\). Tous valent donc \(1\) ou \(-1\), et \(t_0=1\). Aucun facteur du produit \(T(1/\theta)\) ne s'annule, par transcendance de \(\theta\), et ce produit est non nul. Écrivons

\[
 \rho=\frac{\lambda}{\theta}T(1/\theta),\qquad K=k^m,\qquad Y=\theta^K,\qquad
 \tau_m=p_0\sigma^m .
\]

**Déduction sur papier.** Pour tout \(m\) assez grand et tout entier \(u\ge1\),

\[
 \left\|\rho\theta^{u k^m}-t_u\rho-t_{u-1}\tau_m L\right\|_{\mathbb Z}
 \le u\,\omega_{k^m}+C\theta^{-k^m},
 \tag{1}
\]

avec \(C\) indépendant de \(m\) et \(u\). Pour chaque \(u\) fixé, si \(\sigma=1\), la phase \(\rho\theta^{u k^m}\) converge modulo \(1\) vers \(t_u\rho+t_{u-1}p_0L\). Si \(\sigma=-1\), les deux parités de \(m\) donnent respectivement \(t_u\rho+t_{u-1}p_0L\) et \(t_u\rho-t_{u-1}p_0L\). Toutes ces phases limites appartiennent à l'ensemble \(\{\pm\rho\pm L\}\) modulo \(1\), qui peut avoir moins de quatre éléments. L'estimation est uniforme pour \(1\le u\le U_m\) dès que \(U_m\omega_{k^m}\to0\), ce qui autorise \(U_m\to\infty\).

**Sommes exactes des mots.** Posons \(e_j=p_j/p_0\) pour tout \(j\ge0\). La lecture des chiffres donne \(p_{jK+t}=e_j p_t\) pour \(0\le t<K\). Par la factorisation du premier bloc,

\[
 \sum_{n<K}p_n\theta^n
 =p_0\prod_{\ell<m}P(\theta^{k^\ell})
 =\tau_m\theta^{K-1}\frac{T(1/\theta)}{T(1/Y)} .
\]

On obtient donc pour chaque bloc d'indice \(h\ge1\) l'identité réelle

\[
 \lambda\sum_{(h-1)K\le n<hK}p_n\theta^n
 =\tau_m e_{h-1}\frac{\rho Y^h}{T(1/Y)} .
\]

Posons \(A_h=\rho Y^h/T(1/Y)\) pour \(h\ge0\) et \(V_h=\sum_{(h-1)K\le n<hK}p_n r_n\) pour \(h\ge1\). La somme correspondante des arrondis \(p_n a_n\) est entière, d'où \(A_h\equiv\tau_m e_{h-1}V_h\pmod1\). C'est le passage arithmétique qui utilise les blocs pondérés exacts.

**Convolution des phases et sommation d'Abel.** La série de \(T\) donne l'identité

\[
 \rho Y^u-\sum_{v=0}^{u}t_v A_{u-v}
 =\frac{\rho Y^u}{T(1/Y)}\sum_{v>u}t_vY^{-v}.
\]

Le membre de droite est \(O(Y^{-1})\) uniformément en \(u\), puisque \(|t_v|=1\). De plus \(A_0=\rho+O(Y^{-1})\). Retirons \(L\) au premier bloc en posant \(\widetilde V_h=V_h-L\mathbf1_{\{h=1\}}\). Chaque \(\widetilde V_h\) est de module au plus \(\omega_K\), et ses sommes préfixes le sont aussi, car

\[
 \sum_{h=1}^{j}\widetilde V_h=-\sum_{n\ge jK}p_n r_n .
\]

Après la substitution des congruences pour \(A_h\), l'écart de (1) est donc majoré par \(C/Y\) plus le module de \(\sum_{h=1}^u w_{u,h}\widetilde V_h\), où \(w_{u,h}=t_{u-h}e_{h-1}\in\{-1,1\}\). La borne terme à terme donne (1). Abel remplace aussi le facteur \(u\) par \(1+\sum_{h<u}|w_{u,h+1}-w_{u,h}|\). En particulier, pour \(u=k^e\), le complément des chiffres de \(h-1\) dans \(k^e-1\) donne \(t_{u-h}e_{h-1}=\sigma^e\). Le facteur devant \(\omega_K\) peut alors être ramené à \(1\).

La même preuve s'applique si le masque réel \(p_n\) admet un prédicteur \(k\)-multiplicatif \(\widetilde p_n\in\{-1,1\}\) tel que \(\sum_n|(\widetilde p_n-p_n)r_n|<\infty\). On utilise alors les chiffres du prédicteur, la somme \(\widetilde L=\sum_n\widetilde p_n r_n\) et son propre module de Cauchy. Le passage modulo \(1\) reste exact, puisque les sommes d'arrondis pondérées par \(\widetilde p_n\) sont entières.

## Portée de la condition sur les phases

Les quatre phases, prises seules, peuvent être réalisées pour toute base transcendante \(\theta>1\) fixée, avec \(L\) fixé arbitrairement et \(\rho=\lambda T(1/\theta)/\theta\). Considérons les exposants

\[
 \mathcal E=\{u k^m : m\ge1,\ k\nmid u,\ 1\le u\le e^{m^2}\}.
\]

Un exposant \(q\) de cet ensemble a une représentation unique \(q=u k^m\) sous cette forme. Comme \(\log q\le m^2+m\log k\), les exposants consécutifs de \(\mathcal E\) à partir de \(q\) ont un écart au moins \(\exp(c\sqrt{\log q})\) pour une constante \(c>0\). En effet, ils sont tous multiples de la même puissance de \(k\), d'exposant \(\gg\sqrt{\log q}\). Les fréquences positives \(F_q=\theta^q-t_u\) ont donc des rapports consécutifs qui tendent vers l'infini. Fixons la cible \(t_{u-1}p_0\sigma^m L\) modulo \(1\) pour \(F_q\rho\).

Pour une suite de fréquences positives \(F_i\) de rapports consécutifs tendant vers l'infini et des cibles \(b_i\) quelconques, on peut prescrire
\(\|F_i\rho-b_i\|_{\mathbb Z}\le \varepsilon_i=(F_{i+1}/F_i)^{-1/2}\)
sur la queue. On emboîte des intervalles de rayon \(\varepsilon_i/F_i\) centrés en \((b_i+\ell)/F_i\) pour \(\ell\in\mathbb Z\). En partant d'un intervalle ouvert prescrit qui évite \(0\), on choisit chaque intervalle suivant dans le précédent, car la maille \(1/F_{i+1}\) et le nouveau rayon sont négligeables devant \(\varepsilon_i/F_i\).

L'erreur obtenue pour \(q\in\mathcal E\) est au plus \(\exp(-c_1\exp(c_2\sqrt{\log q}))\) avec \(c_1,c_2>0\). Les écritures avec \(k\mid u\) ne changent ni la fréquence ni la cible, car \(t_{ku}=t_u\) et \(t_{ku-1}=\sigma t_{u-1}\). Pour \(u\le e^{m^2}\), on en déduit une erreur au plus \(e^{-m^2}\) pour \(m\) grand. Pour \(u>e^{m^2}\), la distance à l'entier est déjà au plus \(u e^{-m^2}\). Ainsi la condition de phase seule est compatible, pour tout \(u\ge1\), avec le majorant \(u e^{-m^2}\).

On peut en outre intercaler entre deux exposants consécutifs \(q,q'\) le rang \(n=\lfloor(q+q')/2\rfloor\) et la fréquence \(|\theta/T(1/\theta)|\theta^n\), avec cible \(1/2\). Les rapports restent assez grands pour la même construction. En posant \(\lambda=\rho\theta/T(1/\theta)\), on impose alors \(\limsup_n\|\lambda\theta^n\|_{\mathbb Z}=1/2\) tout en conservant les phases précédentes. Le témoin réalise les contraintes de phase et le lien entre \(\rho\) et \(\lambda\). La construction fixe le mot de signes indépendamment de la parité réelle des arrondis et produit une orbite dont les distances à l'entier ne tendent pas vers zéro.
