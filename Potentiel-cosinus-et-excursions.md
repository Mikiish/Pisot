# Lire les excursions dans les accroissements d'un potentiel

Soient \(x=\chi\theta\), où \(\theta>1\) et \(\chi=\pm1\), et \(z_n=\lambda x^n\). Posons
\[
 q(t)=1-\cos(2\pi t)=2\sin^2(\pi t),\quad
 C(t)=\sum_{j\ge1}q(t/x^j),\quad F(t)=\sum_{j\ge1}\sin(\pi t/x^j).
\]
La fonction \(C\) est paire et lipschitzienne de constante \(2\pi/(\theta-1)\). On dispose de \(C(xt)-C(t)=q(t)\) et \(F(xt)-F(t)=\sin(\pi t)\). La sommabilité définissant \(C\), son identité à un pas et son télescopage sont compilés dans Lean. Les critères asymptotiques ci-dessous sont démontrés sur papier. [Trois déclarations sur le cosinus](Pisot.lean#L2007) · [Potentiel du sinus](Sommes-signees-sur-un-chemin-d-arrondis.md)

## Un test unilatéral sur chaque germe

Prenons \(a_0=h\in\mathbb Z\), \(a_{n+1}\) un plus proche entier de \(xa_n\), \(b_n=a_{n+1}-xa_n\). Le germe détermine
\[
 \lambda_h=\lim_n a_n/x^n,\qquad
 r_n=\lambda_hx^n-a_n=\sum_{j\ge0}b_{n+j}x^{-j-1},\qquad
 |r_n|\le M=\frac1{2(\theta-1)} .
\]
Pour \(\lambda=\lambda_h\), notons \(B_n=C(a_{n+1})-C(a_n)\). À toute base et pour ce germe précis,
\[
 \|\lambda_h x^n\|_{\mathbb Z}\longrightarrow0
 \quad\Longleftrightarrow\quad
 \limsup_n B_n\le0
 \quad\Longleftrightarrow\quad B_n\longrightarrow0. \tag{1}
\]
Lorsque (1) est vraie, \(\chi^nr_n\to m\) pour un entier \(|m|\le M\), et
\[
 m_n=\operatorname{arrondi}\!\left(\chi^{n+1}b_n/(\theta-1)\right)=m
 \quad\text{finalement}.
\]
La convergence ordinaire de la série à **l'ordonnée \(\pi\lambda_h\)** équivaut aux deux conditions \(\limsup B_n\le0\) et convergence de \(F(a_n+\chi^n m_n)\). En effet, le terme général de la série impose (1), puis l'argument de \(F\) diffère de \(z_n\) de \(o(1)\). Par télescopage, les sommes partielles sont exactement \(F(z_n)-F(z_0)\). Pour \(\theta>3/2\), \(m=0\). Dans une recherche d'ordonnée non nulle, on peut se limiter à \(|h|>M\). Toute orbite à restes tendant vers zéro fournit, en partant assez tard, un tel germe, puisque ses entiers voisins vérifient alors la règle d'arrondi.

**Preuve du sens unilatéral.** L'argument suivant vaut pour tous les entiers \(a_n\) tels que \(|z_n-a_n|\le M\). La suite \(D_n=C(z_n)-C(a_n)\) est bornée et vérifie
\[
 D_{n+1}-D_n=q(r_n)-B_n. \tag{2}
\]
Supposons \(\limsup B_n\le0\). Si \(D\) oscille, prenons un niveau \(c\) strictement entre ses limites inférieure et supérieure, hors de l'ensemble fini \(\{-C(m):m\in\mathbb Z,\ |m|\le M\}\). Après des passages arbitrairement tardifs au-dessus de \(c+\delta\), pour un \(\delta>0\) fixé, suivons chaque fois la première descente sous \(c\). Notons \(k\) le dernier indice avant ce passage. Les baisses de \(D\) ont amplitude au plus \(\varepsilon=\sup (B_n)_+\) sur la queue considérée, qui tend vers zéro. La descente dure au moins \(\delta/\varepsilon\) pas. Pour chaque \(j\ge0\) fixé, \(c\le D_{k-j}\le c+(j+1)\varepsilon\) et \(D_{k+1}\ge c-\varepsilon\). Par (2), \(q(r_{k-j})\to0\). Après extraction \(r_k\to m\in\mathbb Z\) avec \(|m|\le M\).

Dans \(D_k\), chaque terme de rang \(j\) est \(q(z_k/x^j)-q(z_k/x^j-r_k/x^j)\). Pour \(j\) fixé et \(k\ge j\), \(z_k/x^j=z_{k-j}\) approche les entiers. Ce terme tend donc vers \(-q(m/x^j)\). Sa valeur absolue est au plus \(2\pi M\theta^{-j}\), d'où \(c=-C(m)\), contradiction. Ainsi \(D\) converge. Par (2) et \(q\ge0\), \(q(r_n)\to0\).

**Réciproque.** Si \(q(r_n)\to0\), écrivons \(\chi^nr_n=l_n+o(1)\) avec des entiers bornés. L'identité \(\chi^{n+1}b_n=\theta\chi^nr_n-\chi^{n+1}r_{n+1}\) donne \(|l_{n+1}-\theta l_n|\le1/2+o(1)<1\). Sur une queue, un entier positif ne peut donc que croître au sens large, un entier négatif ne peut que décroître, et zéro est suivi de zéro. Ainsi \(l_n=m\) finalement. Le même passage à la limite terme à terme dans \(D_n\) donne \(D_n\to-C(m)\), y compris pour \(x<0\) par parité. L'identité (2) donne \(B_n\to0\), et celle pour \(b_n\) justifie la formule de \(m_n\).

**Énergie totale.** Pour tout chemin entier à écart borné de \(z_n\),
\[
 C(a_N)=C(z_0)+2\sum_{n<N}\sin^2(\pi z_n)+O_{\theta,M}(1).
\]
Ainsi \(C(a_N)\) reste borné exactement pour une énergie quadratique finie, et tend vers \(+\infty\) dans l'autre cas. Par le théorème quadratique de Pisot et la classification des multiplicateurs, pour une base transcendante et \(\lambda_h\ne0\) la divergence vers \(+\infty\) est acquise. Une orbite transcendante recherchée donnerait donc une suite \(C(a_n)\to+\infty\) dont les accroissements tendent vers zéro. Son existence reste ouverte, de même que la convergence des valeurs corrigées de \(F\) sur un tel germe. [Pisot, théorème quadratique](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, classification aux bases algébriques](https://doi.org/10.4153/CMB-2006-010-9)

## Amplitude des accroissements aux plus proches entiers

Plus généralement, soient \(d_n\in\mathbb Z\) tels que \(|e_n|=|z_n-d_n|\le1-\delta\) sur une queue, où \(0<\delta\le1/2\). Les plus proches entiers conviennent avec \(\delta=1/2\). Posons \(U=\limsup_n q(z_n)\) et \(V=\limsup_n(C(d_{n+1})-C(d_n))_+\). Il existe des constantes positives ne dépendant que de \(\theta,\delta\) pour lesquelles
\[
 c_{\theta,\delta} U\le V\le C_{\theta,\delta} U. \tag{3}
\]
Ainsi une excursion récurrente de taille \(\eta\) impose des accroissements positifs de taille au moins \(c'_{\theta,\delta}\eta^2\) à des rangs arbitrairement grands.

On obtient en fait une estimation locale. Prolongeons \(z_n=\lambda x^n\) aux entiers relatifs et prenons pour \(d_n\) le plus proche entier aux indices précédant la queue étudiée. Ainsi \(|e_n|\le 1-\delta\) partout. Posons \(D_n=C(z_n)-C(d_n)\), \(q_n=q(z_n)\) et \(B_n=C(d_{n+1})-C(d_n)\). Comme \(q(t)\ge8\|t\|_{\mathbb Z}^2\), on a \(|e_n|\le K_\delta\sqrt{q_n}\). La formule de Taylor donne
\[
 |q(v)-q(v-u)|\le 4\pi^2\|v\|_{\mathbb Z}|u|+2\pi^2|u|^2 .
\]
En prenant \(v=z_{n-j}\), \(u=e_n/x^j\) et en utilisant \(2\sqrt{q_nq_{n-j}}\le q_n+q_{n-j}\), on en déduit pour tout \(n\)
\[
 |D_n|\le K\left(q_n+\sum_{j\ge1}\theta^{-j}q_{n-j}\right),\qquad K=K_{\theta,\delta}. \tag{4}
\]
Pour \(1<s<\theta\), écrivons \(w_i=s^{-|i|}\) et \(*\) pour la convolution sur \(\mathbb Z\). La relation \(q_n-B_n=D_{n+1}-D_n\), une sommation par parties et \(w_{i+1}\le s w_i\), \(|w_{i+1}-w_i|\le(s-1)w_i\), donnent
\[
 |(w*(q-B))_n|
 \le(s-1)(w*|D|)_n
 \le(s-1)\,K\left(1+\sum_{j\ge1}(s/\theta)^j\right)(w*q)_n .
\]
Les séries sont absolument convergentes, toutes les suites considérées ici étant bornées. Choisir \(s>1\) assez proche de \(1\) rend le dernier coefficient inférieur à \(1/2\). En particulier,
\[
 \tfrac12(w*q)_n\le(w*B)_n\le\tfrac32(w*q)_n,\qquad
 q_n\le 2(w*B_+)_n. \tag{5}
\]
En sens inverse, \(|B_n|\le q_n+|D_n|+|D_{n+1}|\le C_{\theta,\delta}(w*q)_n\) par (4). Prendre les limites supérieures dans ces deux majorations, en utilisant la sommabilité de \(w\), donne (3). La convolution par \(w\) préserve chaque \(\ell^p\), \(p>0\), par l'inégalité de Young pour \(p\ge1\) et par \((\sum c_i)^p\le\sum c_i^p\) pour \(0<p<1\) et \(c_i\ge0\). Les indices précédant la queue ne contribuent que \(O(s^{-n})\) aux convolutions sur la queue. On a donc aussi
\[
 \sum_{n\ge0}\|\lambda x^n\|_{\mathbb Z}^{2p}<\infty
 \quad\Longleftrightarrow\quad
 \sum_{n\ge0}(B_n)_+^p<\infty,\qquad p>0 . \tag{6}
\]
Enfin, \(\sup_n|B_n|\) est borné en fonction de \(\theta,\delta\) par (4). Si \(q_n\ge\eta>0\), la contribution des \(|i-n|>L\) dans \(2(w*B_+)_n\) est \(O_{\theta,\delta}(s^{-L})\). Avec \(L=O_{\theta,\delta}(1+\log^+(1/\eta))\), (5) impose donc \(B_i\ge c_{\theta,\delta}\eta\) à un rang \(|i-n|\le L\).

Pour appliquer (3) à un chemin brut \(a_n\) de borne d'erreur \(M\), il suffit de choisir une fois pour toutes un entier \(p\) tel que \(M\theta^{-p}\le1/4\) et de poser \(d_n=\operatorname{arrondi}(a_{n+p}/x^p)\). On obtient \(|z_n-d_n|\le3/4\) et donc \(\delta=1/4\). À ce même germe, (3) donne alors une estimation bilatérale quantitative sans connaître \(\lambda_h\). Lorsque \(V=0\), \(z_n-d_n\to0\) et la convergence de la série à \(\pi\lambda_h\) se lit directement sur \(F(d_n)\).

On peut aussi ramener le test signé à la convergence d'une seule suite réelle utilisant deux arrondis consécutifs. Pour ces \(d_n\), posons \(g_n=d_{n+1}-xd_n\), fixons \(K>\pi/(\theta-1)\) et prenons
\[
 T_n=F(d_n)+(-1)^nK|g_{n-1}|\qquad(n\ge1).
\]
Alors \(T_n\) converge exactement quand \(\sum_n\sin(\pi\lambda_h x^n)\) converge. En effet, \(F(xd_n)=F(d_n)\) et la constante de Lipschitz de \(F\) est \(L_F=\pi/(\theta-1)\). Par conséquent
\[
 (-1)^{n+1}(T_{n+1}-T_n)
 \ \ge\ (K-L_F)|g_n|+K|g_{n-1}|.
\]
Si \(T_n\) converge, \(g_n\to0\) et le reste borné \(e_n=z_n-d_n\) vérifie \(e_n=\sum_{j\ge0}g_{n+j}x^{-j-1}\to0\). Il en résulte \(T_n-F(z_n)\to0\), puis la convergence de la série par télescopage. Réciproquement, la convergence impose \(\|z_n\|_{\mathbb Z}\to0\), puis \(e_n\to0\) grâce à la marge \(|e_n|\le 1-\delta\). Il s'ensuit \(g_n\to0\), et la même comparaison donne la limite de \(T_n\).

## Une suite algébrique positive pour le germe de Boyd

Soient \(u_0=7,\ u_1=15,\ u_{n+2}=\operatorname{arrondi}(u_{n+1}^2/u_n)\). À partir des seuls entiers, formons pour \(n\ge1\)
\[
 V_n=\sum_{j=1}^{2n}
 \left(1-\cos\!\left(2\pi u_n (u_{2n}/u_{2n+1})^j\right)\right).
\]
Tous les termes de cette suite sont des réels algébriques positifs ou nuls. Soient \(\theta=\lim u_{n+1}/u_n\) et \(\lambda=\lim u_n/\theta^n\). On a \(V_n=C(u_n)+O(\theta^{-n})\). En effet, sur un voisinage compact de \(\theta>1\), l'erreur cumulée en remplaçant \(\theta\) par \(u_{2n+1}/u_{2n}\) est au plus \(O_\theta(u_n/u_{2n})\) par la dérivée de chaque terme. La queue après \(2n\) coûte \(O_\theta(u_n\theta^{-2n})\). Les estimations sur les rapports et \(|u_n-\lambda\theta^n|\le1/2\) sont celles du calcul du germe. [Bornes sur les rapports et l'ordonnée](Sommes-signees-sur-un-chemin-d-arrondis.md#un-test-à-valeurs-algébriques-pour-le-germe-de-boyd)

Boyd a montré que ce rapport \(\theta\) est hors de l'ensemble de Pisot. Le critère quadratique de Pisot et l'identité d'énergie entraînent **inconditionnellement** \(V_n\to+\infty\). Par (3),
\[
 \limsup_n (V_{n+1}-V_n)_+
 \asymp_\theta\limsup_n\|\lambda\theta^n\|_{\mathbb Z}^2 .
\]
Ainsi une divergence de \(V_n\) à accroissements tendant vers zéro sur ce germe donnerait une orbite transcendante à restes tendant vers zéro. Une limite supérieure strictement positive exclurait son multiplicateur canonique. Pour la convergence de la série à \(\pi\lambda\), les valeurs du potentiel de sinus, avec le signe de \(x\) choisi, interviennent encore. [Boyd, §7](https://doi.org/10.2307/2006349) · [Critère signé à cette ordonnée](Sommes-signees-sur-un-chemin-d-arrondis.md#un-test-à-valeurs-algébriques-pour-le-germe-de-boyd)
