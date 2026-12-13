# Décimation des restes et critère de Pisot

Soient \(\theta>1\), \(\lambda\ne0\), \(a_n\in\mathbb Z\) et \(r_n=\lambda\theta^n-a_n\to0\). Fixons un entier \(k\ge2\). À la profondeur \(e\), les suites considérées sont les \(k^e\) progressions
\[
        r^{(e,j)}=(r_{k^e n+j})_{n\ge0},\qquad 0\le j<k^e .
\]
On identifie deux suites complexes lorsque la somme des carrés des modules de leur différence est finie. Le \(k\)-noyau est la famille des progressions ci-dessus à toutes les profondeurs. La définition usuelle d'une suite \(k\)-régulière sur \(\mathbb C\) demande que son \(k\)-noyau engendre un espace de dimension finie. Ici, la dimension est prise **après** passage au quotient par \(\ell^2\). [Heuberger et Krenn, définition de la régularité](https://pmc.ncbi.nlm.nih.gov/articles/PMC7004440/)

## Caractérisation dans une orbite qui tend vers les entiers

**Déduction sur papier.** Les trois conditions suivantes sont équivalentes.

1. \(\theta\) est de Pisot.
2. Le \(k\)-noyau de \(r\) engendre un espace de dimension finie sur \(\mathbb C\) modulo \(\ell^2\).
3. Le reste \(r\) appartient à \(\ell^2\).

La condition 2 pour **un seul** entier \(k\ge2\) suffit. Si \(\theta\) est transcendant, l'espace engendré sur \(\mathbb C\) par les profondeurs de \(0\) à \(e\) a dimension au moins \(e+1\).

**Une même profondeur, coefficients rationnels.** Supposons \(\theta\) transcendant et posons \(p=k^e\). Une relation modulo \(\ell^2\) à coefficients rationnels donne, après multiplication par un dénominateur, un polynôme \(P=\sum_{j<p}c_jX^j\in\mathbb Z[X]\) avec
\[
   \sum_{j<p}c_jr_{pn+j}
   =\lambda P(\theta)(\theta^p)^n-\sum_{j<p}c_ja_{pn+j}\in\ell^2
\]
au sens des suites en \(n\). Si \(P\ne0\), le multiplicateur est non nul. Le théorème quadratique de Pisot impose que \(\theta^p\) soit un nombre de Pisot, ce qui contredit sa transcendance. Les \(p\) classes sont donc indépendantes sur \(\mathbb Q\). Ce raisonnement de profondeur fixée reste valable pour n'importe quel pas entier \(p\ge1\) et même sans l'hypothèse \(r_n\to0\). [Pisot, chapitre IV](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

**Pourquoi des coefficients complexes ne suffisent pas à obtenir une description finie.** L'application \(D_i u=(u_{kn+i})_n\) préserve \(\ell^2\). Sur l'espace engendré par le noyau au quotient, chaque \(D_i\) est donc une application linéaire et laisse cet espace invariant. Si la dimension est \(d<\infty\), prenons une base contenant la classe de \(r\) (déjà non nulle par la liberté rationnelle). Les \(k\) matrices des \(D_i\) utilisent au plus \(M=kd^2\) scalaires complexes. Pour une branche de profondeur \(e\), chaque coordonnée est un polynôme à coefficients entiers, homogène de degré \(e\), en ces mêmes scalaires. En effet, elle se lit dans un produit de \(e\) matrices. Même si les matrices ne commutent pas, leurs entrées sont des scalaires commutatifs. Les vecteurs de coordonnées de toutes les branches de cette couche engendrent donc sur \(\mathbb Q\) un espace de dimension au plus
\[
                 d\,\binom{e+M-1}{M-1}.
\]
À \(d\) fixé, cette borne est polynomiale en \(e\). La liberté rationnelle de \(k^e\) branches la contredit. Enfin, si les espaces de deux profondeurs cumulées successives coïncidaient, le premier serait stable par tous les \(D_i\) et contiendrait toutes les profondeurs. Leurs dimensions augmentent donc strictement.

Pour revenir à la caractérisation, si \(\theta\) est algébrique, l'hypothèse \(\|\lambda\theta^n\|_{\mathbb Z}\to0\) impose qu'elle soit de Pisot. Dans ce cas les restes du multiplicateur admissible décroissent géométriquement, donc 1 implique 3. La condition 3 donne la condition 2 avec dimension zéro. Le raisonnement précédent exclut toute base transcendante sous la condition 2. [Kwapisz, théorèmes 1 et 2](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/dynamical-proof-of-pisots-theorem/998C0AE288FD5D69639F71880991BAC5)

## Indépendance simultanée à plusieurs pas

**Déduction sur papier.** Si \(\theta\) est transcendant, toutes les suites \((r_{pn+j})_{n\ge0}\), avec \(p\ge1\) et \(j\ge0\), sont simultanément libres sur \(\mathbb Q\) modulo \(\ell^2\). Les décalages \(j\) peuvent dépasser le pas. Plus précisément, fixons une famille finie d'entiers \(c_{p,j}\), non tous nuls, et posons
\[
 e_n=\sum_{p,j} c_{p,j}r_{pn+j},\qquad
 S=\{p:\exists j,\ c_{p,j}\ne0\}.
\]
Alors, pour \(I_J=[2^J,2^{J+1})\cap\mathbb N\),
\[
 \limsup_{J\to\infty}\sum_{n\in I_J}|e_n|^2
 \ \ge\ \frac{1}{3}\theta^{-4\sum_{p\in S}p}. \tag{1}
\]
La borne ne dépend ni des décalages ni de la taille des coefficients entiers. Pour une relation rationnelle, on chasse d'abord les dénominateurs. En particulier, la liberté subsiste dans le quotient par l'espace des suites dont l'énergie sur \(I_J\) tend vers zéro.

**Preuve.** Écrivons \(P_p(X)=\sum_j c_{p,j}X^j\) et \(b_n=\sum_{p,j}c_{p,j}a_{pn+j}\in\mathbb Z\). On a
\[
 b_n=\sum_{p\in S}\lambda P_p(\theta)(\theta^p)^n-e_n.
\]
Les \(\beta_p=\theta^p\) sont distincts et les coefficients \(\lambda P_p(\theta)\) non nuls. La série génératrice des \(b_n\) se prolonge au disque unité en une fonction méromorphe ayant exactement les pôles \(1/\beta_p\), car \(e_n\to0\). Un tel pôle est transcendant. La série n'appartient donc pas à \(\mathbb Q(z)\). Par le critère de Kronecker sur \(\mathbb Q\), il existe une infinité de tailles \(m\) pour lesquelles la matrice entière \(H_m=(b_{u+v})_{0\le u,v<m}\) a un déterminant non nul. [Critère de Kronecker, théorème 1](https://people.math.ethz.ch/~airibar/Polya_Carlson.pdf#page=2)

Notons \(t=|S|\), \(R_m=(e_{u+v})_{u,v<m}\), et ordonnons les bases \(\beta_1>\cdots>\beta_t>1\). Pour \(m>t\), orthonormalisons successivement les colonnes \((\beta_l^u)_{u<m}\) et complétons en une base de \(\mathbb R^m\). Dans les nouvelles coordonnées des lignes de \(H_m\), la ligne \(l\le t\) annule les contributions des modes précédents. Sa norme est \(O(\beta_l^{2m})\) puisque \(\|R_m\|_F=O(m)\). Les \(m-t\) autres lignes proviennent entièrement de \(R_m\), et la somme de leurs normes au carré est au plus \(\|R_m\|_F^2\). Hadamard et l'inégalité arithmético-géométrique donnent aux tailles non singulières
\[
 1\le C\left(\prod_{l=1}^t\beta_l\right)^{2m}
       \left(\frac{\|R_m\|_F^2}{m-t}\right)^{(m-t)/2}.
\]
Après extraction de la puissance \(2/(m-t)\), la limite inférieure de \(\|R_m\|_F^2/m\) à ces tailles est au moins \(\prod_l\beta_l^{-4}\). Le poids de \(|e_n|^2\) dans \(\|R_m\|_F^2\) est \(\max(0,\min(n+1,2m-1-n))\). Pour \(K\le m<2K\), \(K\) puissance de deux, la somme des maxima de ce poids sur les blocs dyadiques sous \(K\) est au plus \(2K\), le maximum sur \([K,2K)\) est au plus \(m\), et celui sur \([2K,4K)\) au plus \(2m-2K\). Leur somme est au plus \(3m\). Chaque terme fixé a un poids \(O(1)\). Cela donne (1). [Argument à un seul pôle](Recherche.md#question-ouverte-du-projet)

**Application aux sinus.** Soient \(x=\chi\theta\), \(\chi=\pm1\), \(y=\pi\lambda\) et \(v_n=\sin(2yx^n)\). Pour deux couples distincts \((p,i),(q,j)\), \(p,q\ge1\), \(i,j\ge0\), et tout \(\varepsilon=\pm1\),
\[
 \limsup_{J\to\infty}\sum_{n\in I_J}|v_{pn+i}-\varepsilon v_{qn+j}|^2
 \ \ge\ \frac{4\pi^2}{3}\,\theta^{-4\sum_{s\in\{p,q\}}s}. \tag{2}
\]
Dans la somme de l'exposant, un même pas est compté une seule fois. Pour vérifier le signe lorsque \(x<0\), écrivons \(r'_m=\chi^m r_m\) et \(a'_m=\chi^m a_m\in\mathbb Z\). Alors \(r'_m=\lambda x^m-a'_m\) et \(v_m=\sin(2\pi r'_m)\). La différence \(v_{pn+i}-\varepsilon v_{qn+j}\) est \((2\pi+o(1))(r'_{pn+i}-\varepsilon r'_{qn+j})\) par imparité et par le théorème des accroissements finis, y compris si les deux restes sont presque égaux. La preuve de (1) s'applique à ces restes signés avec les bases \(x^p,x^q\), ordonnées par module. Pour \(p=q\), le coefficient unique est \(\lambda(x^i-\varepsilon x^j)\ne0\).

Ainsi, sous la seule hypothèse \(\sin(yx^n)\to0\), établir pour **une seule paire** de progressions distinctes que l'énergie de la différence ou de la somme des sinus à \(2y\) tend vers zéro sur les blocs dyadiques suffit pour conclure que \(\theta\) est de Pisot. La classification des multiplicateurs donne alors la convergence absolue à \(y\). La convergence ordinaire des sommes partielles à \(y\) ne fournit pas à ce jour une telle paire. [Kwapisz, théorèmes 1 et 2](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/dynamical-proof-of-pisots-theorem/998C0AE288FD5D69639F71880991BAC5)

**Coefficients réels lorsque l'énergie dyadique est bornée.** Supposons de plus \(\sup_J\sum_{n\in I_J}r_n^2<\infty\). Alors la même famille de restes est libre sur \(\mathbb R\) modulo les suites d'énergie dyadique tendant vers zéro. Il en va de même de la famille des sinus \(v_{pn+j}\). Cela exclut, par exemple, une relation linéaire asymptotique à coefficients réels quelconques entre un nombre fini de progressions du sinus à \(2y\), si son erreur a une énergie dyadique tendant vers zéro.

En effet, fixons \(d\) progressions distinctes \(f_l(n)=r_{p_l n+j_l}\). Chacune a une énergie dyadique bornée puisque ses indices dans un bloc \(I_J\) appartiennent à un intervalle recouvert par un nombre borné de blocs dyadiques. La fonction
\[
 \nu(c)=\limsup_J\Bigl(\sum_{n\in I_J}\bigl|\textstyle\sum_{l=1}^d c_l f_l(n)\bigr|^2\Bigr)^{1/2}
\]
est donc une semi-norme continue sur \(\mathbb R^d\). Par (1), pour tout \(k\in\mathbb Z^d\setminus\{0\}\), on a \(\nu(k)\ge\theta^{-2\sum_{p\in S}p}/\sqrt{3}\), où \(S=\{p_1,\ldots,p_d\}\) est indépendant de \(k\). Si \(\nu(c)=0\) pour un vecteur non nul, normalisons l'une de ses coordonnées à \(1\). L'approximation simultanée de Dirichlet sur les autres coordonnées donne des entiers \(q\ge1\) et des vecteurs \(k\in\mathbb Z^d\setminus\{0\}\) avec \(\|qc-k\|_\infty\) arbitrairement petite. Alors \(\nu(k)\le\nu(k-qc)\) contredit cette minoration. Le même raisonnement vaut pour \(r'_n=\chi^n r_n\), avec la preuve de (1) à bases signées. Enfin \(|v_n-2\pi r'_n|=O(|r'_n|^3)\) a une énergie dyadique tendant vers zéro puisque \(r'_n\to0\) et que ses énergies dyadiques sont bornées.

Pour le cas d'un pas unique et de décalages multiples, la note spectrale donne également des bornes au moyen de polynômes en l'opérateur de décalage. Le raisonnement ci-dessus autorise simultanément des pas distincts. [Énergie après application d'un polynôme de décalage](Spectre-des-restes.md#énergie-après-application-dun-polynôme-de-décalage)

**Vérifié en Lean 4.34.1.** Pour deux suites \(u_n,v_n\to0\), `Pisot.eventually_abs_sub_le_two_mul_abs_sin_sub_sin` établit que \(|u_n-v_n|\le2|\sin u_n-\sin v_n|\) à partir d'un certain rang. Cela suffit pour le transfert d'une énergie qui tend vers zéro. Le coefficient asymptotique de (2), l'estimation de Hankel et l'extension aux coefficients réels sont des preuves sur papier. [Lemmes locaux](Pisot.lean)

## Un modèle de convergence signée avec indépendance à tous les pas

L'indépendance ci-dessus peut coexister avec une série de sinus conditionnellement convergente pour des phases libres. Fixons \(\alpha\in\mathbb R\setminus\mathbb Q\) et posons
\[
 g_n=\frac{\cos(2\pi\alpha n^2)}{\sqrt{n+1}},\qquad t_n=\pi(g_{n+1}-g_n).
\]
La série \(\sum_n\sin(t_n)\) converge. En effet, \(\sum_{n<N}t_n=\pi(g_N-g_0)\to-\pi g_0\) et \(\sin(t_n)-t_n=O((n+1)^{-3/2})\).

Pour toute famille finie de réels \(c_{p,j}\) avec \(p\ge1,\ j\ge0\), posons \(d_{p,j}=c_{p,j-1}-c_{p,j}\), en prolongeant les coefficients par zéro. Alors
\[
 \lim_{N\to\infty}\ \sum_{N\le n<2N}
 \left|\sum_{p,j} c_{p,j}t_{pn+j}\right|^2
 =\frac{\pi^2\log 2}{2}\sum_{p,j}\frac{d_{p,j}^2}{p}. \tag{3}
\]
En effet, la combinaison à gauche vaut \(\pi\sum_{p,j}d_{p,j}g_{pn+j}\). À \(p,j\) fixés, on peut remplacer \(1/\sqrt{pn+j+1}\) par \(1/\sqrt{pn}\) avec une erreur \(O(n^{-3/2})\). Les produits de cosinus pour deux couples distincts ont une moyenne de Cesàro nulle. Dans la formule produit-somme, la somme des deux phases a un coefficient quadratique irrationnel. Leur différence a un coefficient quadratique irrationnel lorsque les pas diffèrent, et un coefficient linéaire irrationnel lorsque les pas sont égaux et les décalages différents. Le théorème de Weyl s'applique dans chaque cas. Pour un même couple, la moyenne de \(\cos^2\) vaut \(1/2\). Une sommation par parties sur \([N,2N)\) avec le poids \(1/n\) multiplie ces moyennes par \(\log 2\) à la limite. [Théorème d'équirépartition de Weyl pour les polynômes](https://www.epfl.ch/labs/pde/wp-content/uploads/2020/03/Lecture2.1.pdf)

Le membre de droite de (3) est strictement positif dès qu'un \(c_{p,j}\) est non nul, car une suite finie et constante des coefficients prolongés par zéro est nulle. La même limite vaut pour les \(\sin(t_{pn+j})\), et elle est multipliée par quatre pour les \(\sin(2t_{pn+j})\). En particulier \(\sum_n\sin^2(t_n)\) diverge, donc la convergence établie plus haut est conditionnelle. Pour des coefficients entiers, \(\sum_j d_{p,j}^2\ge2\) à chaque pas actif, puisque ces différences entières ont somme nulle et ne sont pas toutes nulles.

Plus généralement, pour chaque \(b\in\mathbb R\setminus\{0\}\) fixé, \(\sum_n\sin(bt_n)\) converge conditionnellement, avec la limite d'énergie (3) multipliée par \(b^2\). Les phases normalisées \(Lt_n/\pi\) peuvent même reproduire toutes les minorations numériques (1) d'une base \(\theta>1\) prescrite. Il suffit de choisir un entier \(L\ge1\) tel que \(L^2\log 2\ge \sup_{p\ge1}p\theta^{-4p}/3\), en utilisant un pas actif et \(\sum_j d_{p,j}^2\ge2\).

**Exclusion explicite de toute orbite géométrique sur trois rangs.** Prenons \(\alpha=\arccos(e^{-1})/(2\pi)\). Il est irrationnel, puisque le cosinus d'un multiple rationnel de \(2\pi\) est algébrique et que \(e^{-1}\) est transcendant. Soient \(T_j\) les polynômes de Tchebychev. Pour \(u=e^{-1}\), on a \(t_m/\pi=F_m(u)\), où
\[
 F_m(X)=\frac{T_{(m+1)^2}(X)}{\sqrt{m+2}}-
        \frac{T_{m^2}(X)}{\sqrt{m+1}}\in\overline{\mathbb Q}[X],
 \qquad \deg F_m=(m+1)^2 .
\]
Si \(\sin(yx^m)=\sin(t_m)\) à trois rangs \(m=N,N+1,N+2\), il existe des \(k_m\in\mathbb Z\) et des \(\varepsilon_m=\pm1\) tels que \(yx^m/\pi=k_m+\varepsilon_m F_m(u)\). Les trois termes de gauche vérifient l'identité de progression géométrique. En posant \(L_m=k_m+\varepsilon_m F_m\), on obtient donc
\[
 (L_NL_{N+2}-L_{N+1}^2)(u)=0 .
\]
Or le produit extrême a degré \((N+1)^2+(N+3)^2=2(N+2)^2+2\), strictement supérieur à celui du carré médian. C'est une équation polynomiale non nulle à coefficients algébriques pour \(u\), contradiction. L'argument subsiste si tous les \(t_n\) sont multipliés par un même entier \(L\ge1\).

On peut en outre imposer que toutes les phases normalisées appartiennent à un même anneau de type fini sur \(\mathbb Z\), comme les restes d'une vraie orbite. Remplaçons le poids \(1/\sqrt{n+1}\) dans \(g_n\) par \(w_n=2^{-n}\lceil 2^n/\sqrt{n+1}\rceil>0\). L'erreur sur \(g_n\) est au plus \(2^{-n}\), donc le télescopage et les limites d'énergie subsistent. Les nouveaux polynômes sont \(F_m=w_{m+1}T_{(m+1)^2}-w_m T_{m^2}\). Leurs degrés sont inchangés et leurs coefficients sont dyadiques. Ainsi tous les \(t_m/\pi\) appartiennent exactement à \(\mathbb Z[1/2,e^{-1}]\), et la contradiction sur trois rangs consécutifs vaut encore. L'appartenance ici concerne les phases normalisées. Le [critère des deux ordonnées](Deux-ordonnees-et-unites.md) porte sur les sinus eux-mêmes.

## Exclusion par les signes, même avec des erreurs de codage

Écrivons \(u_n=|r_n|\). Supposons qu'il existe une suite \(k\)-automatique de signes \(\tau_n\in\{-1,1\}\) telle que
\[
 \sum_n (u_{n+1}-u_n)^2<\infty,\qquad
 \sum_{\{n:r_n\ne\tau_n u_n\}}u_n^2<\infty .
\]
Alors \(\theta\) est de Pisot. En particulier, avec des distances finalement décroissantes, aucun codage automatique exact des signes des restes ne donne une orbite transcendante. La décroissance implique ici la variation totale finie de \(u\), donc la première hypothèse.

En effet, le \(k\)-noyau de \(\tau\) est fini. Pour \(p=k^e\) plus grand que son cardinal, deux colonnes \(i<j<p\) satisfont \(\tau_{pn+i}=\tau_{pn+j}\) pour tout \(n\). Les erreurs \(r_m-\tau_m u_m\) sont de carré sommable. Les intervalles \([pn+i,pn+j)\) étant disjoints, Cauchy–Schwarz donne
\[
 \sum_n |u_{pn+j}-u_{pn+i}|^2\le(j-i)\sum_m|u_{m+1}-u_m|^2 .
\]
Ainsi \(r_{pn+j}-r_{pn+i}\in\ell^2\). Le polynôme \(X^j-X^i\) ne s'annule en aucun réel \(>1\), et le théorème quadratique appliqué au pas \(p\) donne l'algébricité de \(\theta\). Le même raisonnement fonctionne lorsque les deux colonnes sont opposées, avec \(X^j+X^i\). [Allouche et Shallit, critère du noyau fini](https://www.cambridge.org/core/books/abs/automatic-sequences/kregular-sequences/474383BEAD7CF7CFFC5C406CDE05D1FF)

Par exemple, les signes de Thue–Morse vérifient \(\tau_{2n+1}=-\tau_{2n}\). Avec des distances décroissantes et ces signes, \(r_{2n+1}+r_{2n}\) est déjà absolument sommable par télescopage des modules sur les paires. C'est l'erreur de l'orbite de base \(\theta^2\) et de multiplicateur \(\lambda(1+\theta)\). L'hypothèse sur les signes concerne \(r_n\). Pour la série initiale le signe du sinus inclut aussi \(\operatorname{sgn}(x)^n(-1)^{a_n}\), aux indices où le terme est non nul.

**Mesure des écarts.** Pour une base transcendante, fixons \(0\le i<j<p\) et \(\eta=\pm1\), et écrivons \(r_m=\sigma_m u_m\) avec un signe arbitraire aux zéros. On a
\[
 (r_{pn+j}-\eta r_{pn+i})^2
 =(u_{pn+j}-u_{pn+i})^2+
 4u_{pn+i}u_{pn+j}\mathbf1_{\sigma_{pn+j}\ne\eta\sigma_{pn+i}}.
\]
Le membre de gauche est le carré du reste pour \((\theta^p,\lambda(\theta^j-\eta\theta^i))\). Avec \(V(L)=\sum_{m<L}(u_{m+1}-u_m)^2\), la borne en double logarithme déjà démontrée sur papier dans le projet donne
\[
 \liminf_{N\to\infty}
 \frac{(j-i)V(pN)+4\sum_{n<N}u_{pn+i}u_{pn+j}\mathbf1_{\sigma_{pn+j}\ne\eta\sigma_{pn+i}}}
      {\log\log N}\ \ge\ \frac{1}{\theta^{4p}\log25}.
\]
Cette version sépare le coût des oscillations des modules de celui des erreurs de signe. La caractérisation par le noyau fini et son application qualitative aux signes utilisent uniquement le théorème quadratique et la classification publiée du cas algébrique. [Minoration quantitative du projet](Energie-double-logarithme.md#spectre-lorsque-lénergie-est-de-lordre-du-double-logarithme)

## Un critère exprimé avec les sinus

Soient \(x=\chi\theta\) avec \(\chi=\pm1\), \(y=\pi\lambda\) et \(\sin(yx^n)\to0\). Prenons \(a_n\) entier le plus proche de \(\lambda\theta^n\). Si la suite \(v_n=\sin(2yx^n)\) est exactement \(k\)-régulière sur \(\mathbb C\), alors \(\theta\) est de Pisot et la série initiale converge absolument. Ici la condition numérique porte sur le double de l'ordonnée, et la conclusion sur \(y\).

**Décroissance des suites régulières tendant vers zéro.** Soit \(v\) une telle suite. Prenons, sur \(n\ge1\), l'espace de dimension finie engendré par ses branches, muni de la norme uniforme. Il est stable par les décimations, et tous ses éléments tendent vers zéro. Pour chaque vecteur de base \(f\), on a
\[
 \max_{0\le j<k^e}\,\sup_{n\ge1}|f(k^e n+j)|
 \le\sup_{m\ge k^e}|f(m)|\longrightarrow0 .
\]
Par équivalence des normes sur cet espace, toutes les compositions de \(e_0\) décimations ont donc norme d'opérateur au plus \(1/2\) pour une même profondeur \(e_0\) assez grande. En retirant les chiffres de \(n\) par blocs de \(e_0\) et en gardant un entier de départ entre \(1\) et \(k^{e_0}\), on obtient \(v_n=O(n^{-\delta})\) pour un \(\delta>0\). Le cas où l'espace restreint est nul est immédiat.

**Retour aux restes.** Sur la queue, \(2\pi r_n=\arcsin(\chi^n v_n)\) avec la branche usuelle, puisque \(r_n\to0\). La suite périodique \(\chi^n\) est automatique. Les produits et sommes de suites régulières sont réguliers, car une base pour leurs décimations s'obtient en prenant les produits ou l'union des familles génératrices. Grâce à la décroissance précédente, un polynôme de Taylor de degré fixé assez grand remplace l'arcsinus avec une erreur de carré sommable. Ainsi \(r\) a un noyau de dimension finie modulo \(\ell^2\), et la caractérisation s'applique.

À l'ordonnée initiale, la même conclusion vaut si \(\sin(yx^n)\) est exactement \(k\)-régulière **et** \((-1)^{a_n}\) est \(k\)-automatique. Cette fois l'argument de l'arcsinus est \(\chi^n(-1)^{a_n}\sin(yx^n)\) et le facteur de normalisation vaut \(\pi\).
