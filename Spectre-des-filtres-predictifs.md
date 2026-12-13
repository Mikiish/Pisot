# Spectre des filtres prédictifs

Soient \(\theta>1\), \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\), où \(a_n\in\mathbb Z\). Notons \(S u_n=u_{n+1}\). Pour une série analytique \(f(z)=\sum_{h\ge1}c_hz^h\), écrivons \(\|f\|_A=\sum_h|c_h|\). Les résultats ci-dessous concernent la prédiction par le filtre futur \(f(S)\). Ils sont démontrés sur papier. [Prédicteurs contractants](Predicteurs-contractants-et-sinus.md) · [Prédiction sur les blocs](Prediction-par-tous-les-decalages.md)

## Des puissances bornées dans l'algèbre de Wiener

Supposons que \(f(0)=0\), que \(\sup_{m\ge1}\|f^m\|_A<\infty\) et qu'il existe un polynôme \(Q\) de terme constant \(1\) tel que
\[
 |Q(z)|\le C|1-f(z)|\qquad (|z|=1).
\]
Alors \((1-f(S))r\in\ell^2\) implique que \(\theta\) est un nombre de Pisot. Aucune borne dyadique sur \(r\) et aucun moment des coefficients de \(f\) ne sont nécessaires.

En effet, la borne des puissances implique \(|f|\le1\) sur le cercle. Les séries \(G_m=Q\sum_{j=0}^{m-1}f^j\) ont des coefficients absolument sommables et leur norme uniforme sur le cercle est au plus \(2C\), puisque \(G_m=Q(1-f^m)/(1-f)\) aux points où \(f\ne1\) et \(Q=0\) aux autres. Par Parseval, \(G_m(S)\) a une norme au plus \(2C\) sur \(\ell^2(\mathbb N)\). Comme les retards de \(f^m\) sont au moins \(m\), on a \(\|f(S)^m r\|_\infty\le\|f^m\|_A\sup_{n\ge m}|r_n|\to0\). Si \(e=(1-f(S))r\in\ell^2\), l'identité
\[
 G_m(S)e=Q(S)r-Q(S)f(S)^m r
\]
et le lemme de Fatou donnent \(Q(S)r\in\ell^2\). Si \(\theta\) était transcendant, la preuve par le déterminant des premières fenêtres indépendantes exclurait ce filtre polynomial, même à coefficients complexes. Le cas algébrique suit de la classification publiée puisque les restes du multiplicateur initial tendent vers zéro. [Déterminant pour les filtres finis](Prediction-par-tous-les-decalages.md#prédiction-par-un-filtre-fixe-sur-la-demi-droite) · [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

**Exemple de budget supérieur à un.** Fixons \(0<\varepsilon<1/8\) et posons \(p(z)=(1+z)/2-\varepsilon(1-z)^2\). On a \(\|p\|_A=1+2\varepsilon\). Sur le cercle, \(1-|(1+z)/2|\ge |1-z|^2/8\), donc
\[
 |p(z)|\le 1-(1/8-\varepsilon)|1-z|^2.
\]
Les puissances de \(p\) sont bornées dans \(A\). Pour le voir, posons \(D=z\,d/dz\) et \(\mu=p'(1)=1/2\). La décroissance \(|p(e^{it})|\le e^{-c t^2}\) sur \([-\pi,\pi]\) donne \(\|p^m\|_{L^2}=O(m^{-1/4})\). Comme \(Dp-\mu p=0\) en \(1\),
\[
 \|(D-m\mu)p^m\|_{L^2}=m\|p^{m-1}(Dp-\mu p)\|_{L^2}=O(m^{1/4}).
\]
Par Cauchy–Schwarz sur les coefficients, avec les poids \(1+(j-m\mu)^2/m\), on obtient
\[
 \|p^m\|_A\le
 \left(\sum_{j\ge0}\frac1{1+(j-m\mu)^2/m}\right)^{1/2}
 \left(\|p^m\|_{L^2}^2+m^{-1}\|(D-m\mu)p^m\|_{L^2}^2\right)^{1/2}=O(1).
\]

Prenons \(g(z)=1/2+\sum_{j\ge1}2^{-j-1}z^{2^{4j}}\) et \(f(z)=z p(z)g(z)\). Les copies de \(zp\) dans \(f\) ont des supports disjoints, donc \(\|f\|_A=\|p\|_A>1\), et \(\|f^m\|_A\le\|p^m\|_A\) puisque \(\|g^m\|_A=1\). L'inégalité \(1-|f(z)|\ge1-|p(z)|\) permet de prendre \(Q=(1-z)^2\). Enfin, pour \(T(k)=\sum_{h\ge k}|c_h|\), on a \(T(k)\ge2^{-j-1}\|p\|_A\) pour \(1\le k\le2^{4j}\). Ainsi \(\sum_kT(k)^2=\infty\). Le critère ci-dessus s'applique à ce filtre même dans le cas où l'énergie dyadique des restes serait non bornée.

## Régularité locale pour un filtre arbitraire

Supposons désormais seulement \(\|f\|_A<\infty\) et \(e=(1-f(S))r\in\ell^2(\mathbb N)\). Posons \(P=1-f\) et \(Z=\{z\in\mathbb T:P(z)=0\}\). Avec la convention \(T(z)=\sum_{n\ge0}r_n z^{-n}\) au sens des distributions, **\(T\) est localement \(L^2\) sur \(\mathbb T\setminus Z\)**. Si \(\theta\) est transcendant, l'ensemble des singularités \(L^2\) est donc non vide et contenu dans \(Z\). De plus, pour la mesure de Haar normalisée \(\sigma\) et le module de continuité \(\omega_P(t)=\sup_{|z-w|\le t}|P(z)-P(w)|\) sur le cercle,
\[
 \sigma\{z:\operatorname{dist}(z,Z)\le t\}\,\log(1/\omega_P(t))\longrightarrow0
 \qquad(t\downarrow0).
\]
Si \(P\) est höldérien d'un ordre strictement positif, on a même \(\int_{\mathbb T}\log^+(1/\operatorname{dist}(z,Z)),d\sigma(z)<\infty\).

Pour la preuve locale, prenons \(\psi\in C^\infty(\mathbb T)\) à support dans \(\mathbb T\setminus Z\) et définissons \(g=\psi/P\) sur ce support, prolongé par zéro. Cette fonction est dans l'algèbre de Wiener bilatérale. En effet, sur des arcs assez petits autour des points du support, on remplace \(P\) par \(P(z_0)+\rho(P-P(z_0))\), avec \(\rho\) lisse, entre zéro et un, et égale à un près de la portion considérée. Le dénominateur modifié est partout à distance positive de zéro puisque \(|P-P(z_0)|<|P(z_0)|/2\) sur le support de \(\rho\). Le théorème de Wiener donne son inverse dans l'algèbre. Une partition de l'unité traite \(g\). [Newman, théorème de Wiener](https://www.math.u-bordeaux.fr/~pjaming/M1/exposes/Analyse2.pdf)

Les coefficients négatifs \(g_{-j}\) décroissent plus vite que toute puissance de \(j\). Pour un entier \(m\), prolongeons \(\psi\) vers l'intérieur du disque, en coordonnées \(z=e^{it-y}\), par \(\sum_{l=0}^m(iy)^l\psi^{(l)}(t)/l!\) avec une coupure lisse en \(y\), égale à un près du bord. Le prolongement est supporté dans un anneau mince sur les angles du support de \(\psi\), où \(|P|\) est minoré. En le divisant par \(P\), on obtient \(\tilde g\) à valeur au bord \(g\) et \(\partial_{\bar z}\tilde g=O((1-|z|)^m)\) près du cercle, grâce à l'annulation des termes successifs de \((\partial_t+i\partial_y)\) sur le développement. La formule de Cauchy–Green donne alors
\[
 |g_{-j}|
 =\left|\frac1{2\pi i}\int_{|z|=1}g(z)z^{j-1}\,dz\right|
 \le C_m\int_0^1 r^{j-1}(1-r)^m\,dr=O_m(j^{-m-1}).
\]
On peut appliquer la formule sur des cercles intérieurs et passer au cercle unité par continuité et domination.

Prolongeons \(r\) par zéro aux indices négatifs, en une suite \(x\) sur \(\mathbb Z\). Alors \(P(S)x\) est bornée et sa partie sur les indices positifs ou nuls appartient à \(\ell^2\). L'égalité \(g(S)P(S)x=\psi(S)x\) est valable par convergence absolue. Pour \(n\ge0\), la partie provenant des indices négatifs de \(P(S)x\) est majorée par \(\|P(S)x\|_\infty\sum_{h<-n}|g_h|\). Elle est dans \(\ell^2\) par la décroissance précédente. La partie provenant des indices positifs ou nuls est aussi dans \(\ell^2\) par convolution avec les coefficients de \(g\). Pour \(n<0\), les termes de \(\psi(S)x\) n'utilisent que les coefficients \(\widehat\psi(h)\) avec \(h\ge -n\), dont la queue décroît rapidement. Ainsi \(\psi(S)x\in\ell^2(\mathbb Z)\). Ses coefficients sont précisément ceux de \(\psi T\), ce qui donne la régularité locale par Parseval.

Enfin, Jensen et \(P(0)=1\) donnent \(\int\log^-|P|\,d\sigma\le\log\|P\|_\infty<\infty\), en appliquant d'abord la formule sur les cercles intérieurs puis Fatou. Cela donne \(\sigma(Z)=0\). Sur le voisinage de rayon \(t\) de \(Z\), on a \(|P|\le\omega_P(t)\) et l'intégrale de \(\log^-|P|\) sur ce voisinage tend vers zéro. Si \(P\) est höldérien d'ordre \(\alpha>0\), l'estimation ponctuelle \(|P(z)|\le C\operatorname{dist}(z,Z)^\alpha\) donne l'assertion logarithmique par intégration. L'inclusion des singularités dans \(Z\) laisse ouverte l'existence d'un annulateur quadratique dans l'algèbre de Wiener sans condition supplémentaire sur le filtre ou sur l'orbite.

## Un quotient analytique borné

Supposons que \(Z\) soit dénombrable et qu'il existe \(Q(z)=\sum_{j\ge0}q_jz^j\) dans l'algèbre de Wiener analytique, de terme constant \(q_0=1\), tel que \(g=Q/P\) se prolonge en une fonction bornée et holomorphe dans le disque. Si \(e=P(S)r\in\ell^2(\mathbb N)\), alors \(Q(S)r\in\ell^2(\mathbb N)\). Pour une orbite de base transcendante, cela exclut en particulier le cas où \(\sum_{k\ge1}(\sum_{j\ge k}|q_j|)^2<\infty\), par le critère du filtre fixe. Quand \(Q\) est polynomial, cette condition sur ses queues est automatique et \(Z\) est même fini, puisque \(Q/P\) borné impose \(Z\subset\{Q=0\}\) par continuité radiale. [Critère du filtre fixe](Prediction-par-tous-les-decalages.md#prédiction-par-un-filtre-fixe-sur-la-demi-droite)

Décomposons \(PT=E+Y\) suivant le signe des fréquences, avec \(E(z)=\sum_{n\ge0}e_nz^{-n}\in L^2(\sigma)\) et \(Y(z)=\sum_{j\ge1}y_jz^j\), où \(y_j=\sum_{n\ge0}p_{n+j}r_n\) si \(p_h=[z^h]P\). Cette décomposition est valable coefficient par coefficient par convolution d'une suite absolument sommable avec une suite bornée. Les \(y_j\) sont bornés. Notons \(V\) la distribution frontière du produit analytique \(gY\), définie par les coefficients \(v_j=\sum_{k=1}^j g_{j-k}y_k=O(j)\) aux seules fréquences strictement positives. Le produit \(gE\) désigne le produit dans \(L^2\) avec la valeur frontière bornée de \(g\).

Pour une fonction lisse \(\psi\) supportée hors de \(Z\), on a \(\psi g=Q(\psi/P)\) dans l'algèbre de Wiener bilatérale, par l'inversion locale utilisée ci-dessus. L'identité \(\psi Q T=(\psi g)(E+Y)\) suit par associativité de la convolution absolument sommable. Pour la partie \(Y\), on a pour tout indice \(m\in\mathbb Z\)
\[
 \widehat{\psi V}(m)
  =\sum_{j\ge1}\widehat\psi(m-j)\sum_{k=1}^jg_{j-k}y_k
  =\sum_{k\ge1}y_k\sum_{l\ge0}g_l\widehat\psi(m-k-l)
  =\widehat{(\psi g)Y}(m).
\]
L'échange est absolu puisque \(g_l,y_k\) sont bornés et \(\widehat\psi\) décroît rapidement. Il s'ensuit que la distribution \(D=QT-gE-V\) est supportée dans \(Z\). De plus, \(\widehat D(-n)\to0\) lorsque \(n\to\infty\). En effet, \(Q(S)r\in c_0\) par sommabilité des coefficients de \(Q\), les coefficients de \(gE\in L^2\) tendent vers zéro et \(V\) ne contribue pas aux fréquences non positives.

Une distribution à support dénombrable compact et dont les coefficients tendent vers zéro dans ce seul sens doit être nulle. En effet, cette propriété des coefficients est conservée après multiplication par une coupure lisse \(\xi\). Dans \(\widehat{\xi D}(-n)=\sum_k\widehat\xi(k)\widehat D(-n-k)\), les indices \(k\ge-n/2\) utilisent uniformément la queue qui tend vers zéro. Pour \(k<-n/2\), la décroissance rapide de \(\widehat\xi(k)\) domine la croissance polynomiale de \(\widehat D(-n-k)\). Si le support était non vide, il contiendrait un point isolé par le théorème de Baire. Une coupure égale à un près de ce point et isolant celui-ci dans le support donnerait une distribution non nulle supportée en un point. Une telle distribution est une combinaison finie de dérivées de la masse de Dirac, dont les coefficients ne peuvent tendre vers zéro dans un sens. Cette contradiction donne \(D=0\).

Dans l'identité \(QT=gE+V\), les coefficients non positifs de \(V\) sont nuls et ceux de \(gE\) sont de carré sommable. On obtient donc \(Q(S)r\in\ell^2\), comme annoncé.
