# Seuil des excursions pour un filtre à signes aléatoires

**Théorème sur papier.** Soient \(\theta>1\) transcendante, \(\lambda\ne0\) et \(a_n\in\mathbb Z\). Supposons que les restes \(r_n=\lambda\theta^n-a_n\) vérifient \(|r_n|\le A/\sqrt n\) à partir d'un certain rang. Fixons \(\chi\in\{-1,1\}\), \(x=\chi\theta\) et \(y=\pi\lambda\). Pour des signes indépendants et uniformes \(\varepsilon_1,\ldots,\varepsilon_d\), posons
\[
 P_d(X)=1+\sum_{j=1}^d\varepsilon_j X^j,\qquad
 Z_d(M)=\sup_{n\ge M}\big|\sin\big(yP_d(x)x^n\big)\big|.
\]
Pour toute suite déterministe d'entiers \(M_d\ge0\), on a l'équivalence
\[
 \boxed{\quad Z_d(M_d)\xrightarrow[d\to\infty]{\mathbb P}0
 \quad\Longleftrightarrow\quad
 \frac{M_d}{d\log d}\longrightarrow+\infty .\quad}
\]
Plus précisément, pour tout \(K<\infty\), il existe \(\eta_K>0\) tel que sur toute sous-suite où \(M_d\le Kd\log d\), la probabilité de \(Z_d(M_d)\ge\eta_K\) tend vers un. L'excursion a lieu sur un intervalle déterministe dont les deux extrémités sont d'ordre \(d\log d\). Les lois à chaque degré suffisent, quel que soit le couplage des tirages entre degrés.

## Petites valeurs sur la queue

Les signes \(\xi_j=\chi^j\varepsilon_j\) sont encore indépendants et uniformes. En utilisant les entiers \(a_{n+j}\) et en prenant la valeur absolue, on obtient l'identité simultanée en \(n\)
\[
 \big|\sin\big(yP_d(x)x^n\big)\big|
  =\big|\sin\big(\pi(r_n+X_n)\big)\big|,\qquad
 X_n=\sum_{j=1}^d\xi_j r_{n+j}.
\]
Pour \(n\) assez grand, \(\sum_{j=1}^d r_{n+j}^2\le A^2d/n\). La borne de Hoeffding, puis une somme géométrique, donnent pour tout \(u>0\) fixé
\[
 \mathbb P\big(\sup_{n\ge M}|X_n|\ge u\big)
 \le 2\sum_{n\ge M}\exp\left(-\frac{u^2 n}{2A^2d}\right)
 =O_{u,A}\big(d\,e^{-u^2 M/(2A^2d)}\big).
\]
Si \(M_d/(d\log d)\to\infty\), ce majorant tend vers zéro. Comme \(\sup_{n\ge M_d}|r_n|\to0\), l'identité prouve le sens suffisant.

## Séparation des fenêtres de longueur \(d\)

Appliquons le théorème de la matrice locale aux restes décalés \(r_{n+1}\) de l'orbite \(\lambda\theta\cdot\theta^n\), avec \(c=1\) et \(\gamma=1/2\). Sa condition de diffusité vaut avec \(\alpha=1\) puisque \(\sum_{n\le j<n+L}r_{j+1}^2\le A^2 L/n\) pour tout \(1\le L\le n\) sur la queue. Il existe donc \(B>2\) et \(\delta>0\), indépendants de \(m\) et de \(d\), tels que pour tout entier \(m\) assez grand la matrice
\[
 H_m=(r_{n+1+i})_{m\le n<\lfloor Bm\rfloor,\ 0\le i<m}
\]
soit à distance de Frobenius au carré au moins \(\delta m\) de toute matrice de rang \(\le\lfloor m/2\rfloor\). [Matrice locale, formule (2)](Matrice-locale-des-restes.md#une-minoration-sur-une-fraction-du-spectre) · [Hypothèse de diffusité](Energie-locale-de-plusieurs-progressions.md)

Choisissons \(a>0\) avec \(Ba^2<\delta\). Pour tout multiple \(m\) de \(d\) considéré ci-dessus, posons
\[
 \mathcal I_m=[m,\lfloor(B+1)m\rfloor]\cap\mathbb Z,\qquad
 v_n=(r_{n+1},\ldots,r_{n+d}),\qquad \rho=a\sqrt{d/m}.
\]
Il existe dans \(\{v_n:n\in\mathcal I_m\}\) plus de \(\lfloor d/2\rfloor\) vecteurs dont les distances mutuelles en norme \(\ell^2\) sont supérieures à \(\rho\). En effet, une famille maximale pour cette séparation couvre l'ensemble par les boules fermées de rayon \(\rho\) centrées sur ses vecteurs. Si elle avait au plus \(\lfloor d/2\rfloor\) éléments, découpons \(H_m\) en \(m/d\) blocs de \(d\) colonnes. Les lignes du bloc d'indice \(h\) sont les fenêtres \(v_{n+hd}\), avec \(n+hd\in\mathcal I_m\). En remplaçant chaque ligne de chaque bloc par un centre qui la couvre, on obtient par concaténation une matrice de rang au plus \((m/d)\lfloor d/2\rfloor\le\lfloor m/2\rfloor\). Son erreur de Frobenius au carré est au plus \(Bm(m/d)\rho^2=Ba^2m\), ce qui contredit la minoration.

## Une excursion sans repliement du sinus

La minoration de Sudakov pour signes indépendants, due à Talagrand, s'applique à \(s\) vecteurs \(v\) dont les distances euclidiennes mutuelles valent au moins \(\rho\) et dont les normes \(\ell^\infty\) sont au plus \(b\). Elle donne \(\mathbb E\max_v\langle \xi,v\rangle\ge c_0\min\{\rho\sqrt{\log s},\rho^2/b\}\), avec une constante universelle \(c_0>0\). Ici \(b=A/\sqrt m\) et on peut retenir exactement \(\lfloor d/2\rfloor+1\) fenêtres. Le rapport de \(\rho^2/b\) à \(\rho\sqrt{\log s}\) tend vers l'infini comme \(\sqrt{d/\log d}\). Ainsi, pour \(d\) assez grand et tout \(m\) multiple de \(d\) comme ci-dessus,
\[
 W_m=\max_{n\in\mathcal I_m}X_n,\qquad
 \mathbb E W_m\ \ge\ c_1\sqrt{\frac{d\log d}{m}}
\]
avec \(c_1>0\) indépendant de \(d,m\). La corrélation des fenêtres est permise dans cette minoration. [Bednorz et Latała, *On the boundedness of Bernoulli processes*, théorème 2.7, p. 1176](https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n3-p08-p.pdf#page=10)

Fixons \(K\ge0\), puis \(C>\max\{K,128 A^2\}\) et \(m=d\lceil C\log d\rceil\). La moyenne de \(W_m\) est alors au moins \(c_1/(2\sqrt C)\) pour \(d\) assez grand. Posons \(h=\min\{1/16,c_1/(4\sqrt C)\}>0\). Modifier un signe \(\xi_j\) change \(W_m\) d'au plus \(2A/\sqrt m\). Par l'inégalité des différences bornées,
\[
 \mathbb P(W_m<h)\le \exp\left(-\frac{h^2m}{2A^2d}\right)\longrightarrow0.
\]
Sur le même intervalle, Hoeffding et l'union sur ses \(O_B(m)\) indices donnent
\[
 \mathbb P\left(\max_{n\in\mathcal I_m}|X_n|>1/8\right)
 \le 2|\mathcal I_m|\,e^{-m/(128A^2d)}\longrightarrow0.
\]
Le choix strict de \(C\) assure cette dernière limite malgré le facteur \(m=O_C(d\log d)\). Pour \(d\) assez grand, \(\sup_{n\in\mathcal I_m}|r_n|\le\min\{h/2,1/8\}\). Avec probabilité tendant vers un, tous les \(r_n+X_n\) de l'intervalle sont donc dans \([-1/4,1/4]\), et pour un rang où \(W_m\) est atteint, \(r_n+X_n\ge h/2\). Sur cet intervalle le module du sinus de \(\pi z\) croît avec \(|z|\). Il y a donc une excursion de taille au moins \(\eta_K=\sin(\pi h/2)>0\).

Dès que \(M_d\le Kd\log d\), tout \(\mathcal I_m\) est contenu dans la queue testée. Cela prouve le sens nécessaire et l'assertion de probabilité sur chaque sous-suite. Le résultat suppose une orbite transcendante au taux critique. L'existence d'une telle orbite et la convergence de sa série de sinus signée à l'ordonnée initiale restent ouvertes.
