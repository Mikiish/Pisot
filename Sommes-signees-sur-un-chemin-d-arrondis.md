# Lire la convergence signée sur un chemin d'entiers

Soient \(x=\chi\theta\), \(\chi=\pm1\), \(\theta>1\). Posons
\[
 F_x(t)=\sum_{k\ge1}\sin(\pi t/x^k),\qquad t\in\mathbb R.
\]
Cette fonction est lipschitzienne de constante \(\pi/(\theta-1)\) et la série converge normalement sur les compacts. L'identité \(F_x(xt)-F_x(t)=\sin(\pi t)\) et son télescopage à tout rang \(n\) sont compilés sans admission. Les deux critères ci-dessous sont démontrés sur papier. [Identité à un pas](Pisot.lean#L1964) · [Somme des \(n\) premiers sinus](Pisot.lean#L1992)

## Un critère à chaque base transcendante fixée

Fixons \(0<\rho<1/[4(1+\theta)]\). À l'entier \(h\ne0\) associons les arrondis \(d_0=h,\ d_{j+1}=[\theta d_j]\), et la proportion \(R_L(h)\) définie par les intersections de deux ensembles d'arrondis à distance \(h\). Alors l'existence d'un \(y\ne0\) tel que \(\sum_n\sin(yx^n)\) converge équivaut aux conditions suivantes sur **un même** \(h\) :

1. Tous les \(R_L(h)\) sont positifs et \(\liminf_L R_L(h)/R_{L-1}(h)\ge1\).
2. La suite réelle \(\chi^L F_x(d_L)\) converge.

En effet, la première condition équivaut, à ce \(h\), à l'existence d'un \(s\in(h-2\rho,h+2\rho)\) dont les restes \(s\theta^L-d_L\) tendent vers zéro et restent à chaque rang de module strictement inférieur à \(2\rho\). La preuve du test des rapports exclut une saturation, même à un rang initial. Le paramètre est unique et non nul. Par télescopage et imparité,
\[
 \sum_{j=0}^{L-1}\sin(\pi s x^j)
 = F_x(s x^L)-F_x(s)
 = \chi^L F_x(d_L)-F_x(s)+o(1).
\]
On obtient donc la convergence à \(y=\pi s\). Inversement, à partir de tout point de convergence \(y=\pi\lambda\ne0\), les distances aux entiers tendent vers zéro. Pour un \(n\) assez grand, prendre \(s=\lambda\theta^n\) et le plus proche entier \(h\). Tous les restes sur cette queue sont de module inférieur à \(\rho\). Changer ainsi de germe enlève un préfixe et peut changer le signe global de la série si \(\chi=-1\). Cela conserve son caractère de convergence et fournit les deux conditions. Toute convergence obtenue en base transcendante est conditionnelle par la classification publiée. [Preuve du test des rapports](Distribution-des-multiplicateurs-sur-une-base-fixee.md#un-critère-équivalent-avec-une-seule-tolérance) · [Théorème quadratique de Pisot](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

## Quand les seules valeurs de la fonction suffisent

Pour un entier initial \(h\ne0\), posons directement \(a_0=h,\ a_{n+1}=\lfloor xa_n+1/2\rfloor,\ b_n=a_{n+1}-xa_n\). Alors \(|b_n|\le1/2\) et
\[
 \lambda_h=\lim_n a_n/x^n=h+\sum_{j\ge0}b_jx^{-j-1},\qquad
 \lambda_h x^n-a_n=\sum_{j\ge0}b_{n+j}x^{-j-1}.
\]
En particulier \(b_n\to0\) entraîne \(\lambda_h x^n-a_n\to0\). Supposons
\[
 (\theta-1)\,\frac{\sin(\pi/(2\theta))}{\pi/(2\theta)}>1. \tag{1}
\]
Alors \(\theta>2\), \(|\lambda_h-h|\le1/[2(\theta-1)]<1/2\) et \(\lambda_h\ne0\). Pour ce germe, **la convergence de \(F_x(a_n)\) équivaut à celle de la série à \(y=\pi\lambda_h\)**.

Pour le voir, observons \(F_x(xa_n)=F_x(a_n)\), car \(a_n\) est entier. Dans \(F_x(xa_n+b_n)-F_x(xa_n)\), le terme de rang \(k=1\) vaut \((-1)^{a_n}\sin(\pi b_n/x)\) et la somme des termes de rang \(k\ge2\) a un module au plus \(\pi |b_n|/[\theta(\theta-1)]\). La décroissance de \(\sin(t)/t\) sur \([0,\pi/2]\) donne ainsi
\[
 |F_x(a_{n+1})-F_x(a_n)|
 \ge \frac{\pi |b_n|}{\theta}
    \left(\frac{\sin(\pi/(2\theta))}{\pi/(2\theta)}
           -\frac1{\theta-1}\right).
 \tag{2}
\]
Quand \(b_n\ne0\), le signe de l'accroissement est celui de \((-1)^{a_n}b_n/x\). Si \(F_x(a_n)\) converge, (2) impose \(b_n\to0\), d'où la conclusion par télescopage. Inversement, la convergence des sinus impose \(\|\lambda_h x^n\|_{\mathbb Z}\to0\), et la borne stricte \(1/[2(\theta-1)]<1/2\) identifie les \(a_n\) aux entiers les plus proches. La comparaison lipschitzienne s'applique donc dans ce sens aussi.

Pour chaque \(\theta>2\) la même preuve fonctionne pour les germes à \(|b_n|\le b_*\) sur toute la queue, dès que \(\sin(\pi b_*/\theta)/(\pi b_*/\theta)>1/(\theta-1)\). Un tel \(b_*>0\) existe toujours. On peut ainsi garder l'équivalence **existentielle** avec la série pour chaque \(\theta>2\) en cherchant parmi les germes qui respectent cette tolérance, car toute orbite à restes tendant vers zéro la respecte après changement de germe. En revanche, pour \(1<x<3/2\), le germe \(a_0=1\) reste constant et donne \(\lambda_h=0\).

## Un test à valeurs algébriques pour le germe de Boyd

Soit \(u=E(7,15)\), défini par \(u_{n+2}=\lfloor u_{n+1}^2/u_n+1/2\rfloor\). Boyd a certifié que son rapport limite \(\theta\) est hors de l'ensemble de Pisot et appartient à un intervalle contenu dans \(]17/8,+\infty[\). Pour son multiplicateur canonique \(\lambda=\lim u_n/\theta^n>0\), les \(u_n-\lambda\theta^n\) sont bornés et
\[
 \limsup_n |u_{n+1}-\theta u_n|\le\frac{1}{2(\theta-1)}<\tfrac12,\qquad
 \limsup_n |u_n-\lambda\theta^n|\le\frac{1}{2(\theta-1)^2}<\tfrac12.
\]
Les \(\chi^n u_n\) vérifient donc sur la queue la règle d'arrondi précédente pour \(x=\chi\theta\). L'inégalité (1) tient dès \(\theta\ge17/8\), par \(\sin t/t\ge1-t^2/6\) et \(\pi<22/7\). [Boyd, intervalle et exclusion de Pisot, §7, p. 1258](https://doi.org/10.2307/2006349) · [Boyd, bornes sur les erreurs, lemme 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4712.pdf#page=3)

Pour \(n\ge1\), formons à partir des seuls entiers \(u_j\)
\[
 W_n^{(\chi)}=\sum_{k=1}^{2n}\chi^{n-k}
       \sin\!\left(\pi u_n (u_{2n}/u_{2n+1})^k\right).
\]
Chaque valeur est algébrique, car les angles sont des multiples rationnels de \(\pi\). On a
\[
 W_n^{(\chi)}=\chi^n F_{\chi\theta}(u_n)+O(\theta^{-n}).
\]
En effet \(u_{2n+1}/u_{2n}=\theta+O(1/u_{2n})\). Sur un voisinage compact de \(\theta\) dans \(]1,\infty[\), le changement de rapport dans la somme, finie ou infinie, coûte au plus \(C_\theta u_n/u_{2n}\) par l'estimation des dérivées \(\pi u_n\sum k t^{-k-1}\). La queue au vrai rapport après \(2n\) coûte \(O_\theta(u_n\theta^{-2n})\). Les deux erreurs sont \(O(\theta^{-n})\).

Ainsi, pour chacun des deux signes \(\chi\), la convergence de la série à \((\chi\theta,\pi\lambda)\) équivaut exactement à celle de \(W_n^{(\chi)}\). Si elle avait lieu, le rapport de cet exemple explicite serait transcendant et la convergence serait conditionnelle. En effet, la base est hors de Pisot et les sinus tendraient vers zéro, ce qui exclut toute base algébrique par le théorème de Pisot–Vijayaraghavan. Indépendamment de la convergence, \(\sum_n|W_{n+1}^{(\chi)}-W_n^{(\chi)}|^2=+\infty\). Sinon (2) donnerait \((u_{n+1}-\theta u_n)\in\ell^2\), puis \((u_n-\lambda\theta^n)\in\ell^2\) par convolution avec la suite géométrique sommable, en contradiction avec le théorème quadratique de Pisot. Une suite convergente peut avoir une variation quadratique infinie ; le comportement limite de \(W_n^{(\chi)}\) reste à décider. [Classification aux bases algébriques](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

**Contrôle fini directement sur les sinus.** À l'ordonnée \(\pi\lambda\) de ce germe, le calcul en rationnels donne, indices extrêmes inclus,
\[
 4.2311164\le\sum_{n=883}^{947}\sin(\pi\lambda\theta^n)\le4.2311165,\qquad
 7.1759483\le\sum_{n=883}^{947}\sin(\pi\lambda(-\theta)^n)\le7.1759484.
\]
Pour reproduire le contrôle, lancer depuis Pisot la commande ci-dessous. Le choix du bloc et son oscillation finie n'imposent aucune conclusion sur les rangs arbitrairement grands.

~~~powershell
python -B certifier_bloc_signe_boyd.py
~~~

Écrivons \(v_n=u_{n+1}/u_n\). On a \(|v_{j+1}-v_j|\le1/(2u_{j+1})\) par l'arrondi. Avant une première chute sous \(2\), on aurait \(u_j\ge7\cdot2^j\), donc la variation cumulée jusqu'à la chute incluse serait \(\le1/14\). Puisque \(v_0=15/7\), ceci exclut toute chute et minore les rapports par \(29/14\). La somme sur la queue donne \(|v_n-\theta|\le1/(2u_n)\), puis \(|u_n-\lambda\theta^n|\le 1/2\) par sommation géométrique. Pour \(H=40,\ q=2^{-H}\), il en découle
\[
 \left|\frac{u_{n+H}^2}{u_{n+2H}}-\lambda\theta^n\right|\le q+q^2/2.
\]
En effet, en écrivant \(b=u_{n+H}/u_{n+2H}\), \(v=\theta^{-H}\), on a \(0<b,v\le q\), et le membre de gauche est au plus \((b+v)|u_{n+H}-\lambda\theta^{n+H}|+bv|u_{n+2H}-\lambda\theta^{n+2H}|\). Le script réduit ce quotient modulo l'entier \(u_n\), restaure son signe de parité et majore l'erreur de l'approximation de Taylor du sinus par \(10^{-10}\) par terme, arrondi des entrées compris. [Certificat reproductible](certifier_bloc_signe_boyd.py)
