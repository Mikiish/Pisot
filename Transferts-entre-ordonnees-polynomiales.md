# Transferts entre ordonnées polynomiales

Soient \(\theta>1\), \(\lambda\ne0\) et \(\lambda\theta^n=a_n+r_n\), avec \(a_n\in\mathbb Z\) et \(r_n\to0\). Notons \(S\) le décalage vers l'avant. Pour \(P\in\mathbb Z[X]\), \(k\in\mathbb Z\) et \(\chi\in\{-1,1\}\), on a
\[
 \sin\big(2\pi k\lambda P(\theta)(\chi\theta)^n\big)
 =\chi^n\sin\big(2\pi k(P(S)r)_n\big). \tag{1}
\]
En effet, \(\lambda P(\theta)\theta^n\) diffère de \((P(S)r)_n\) de l'entier \((P(S)a)_n\). Dans (1), le polynôme est évalué en \(\theta\), y compris pour la base négative. Changer le signe de \(k\lambda P(\theta)\) change le signe de tous les termes. Lorsque \(\theta\) est transcendant et \(kP\ne0\), toutes les ordonnées obtenues sont non nulles. Les résultats ci-dessous sont sur papier.

## Des blocs presque symétriques dans le temps

Soit \(0=b_0<b_1<\cdots\) une suite d'entiers tendant vers l'infini. Posons \(B_j=[b_j,b_{j+1})\cap\mathbb N\), \(L_j=b_{j+1}-b_j\), et \(J_j(n)=b_j+b_{j+1}-1-n\), la réflexion de \(B_j\). Écrivons
\[
 \varepsilon_j=\sup_{n\ge b_j}|r_n|,
 \qquad D_j=\sum_{n\in B_j}|r_n-r_{J_j(n)}|.
\]
Supposons que
\[
 \sum_j\varepsilon_j^3<\infty,\qquad
 L_j\varepsilon_j^3\longrightarrow0,\qquad
 \sum_j\varepsilon_j^2D_j<\infty. \tag{2}
\]
Soit \(P\) un polynôme réel antiréciproque de degré \(d\), c'est-à-dire \(X^dP(1/X)=-P(X)\). Alors \(\sum_n\sin(t(P(S)r)_n)\) converge pour tout réel \(t\). Si \(d\) est pair et tous les \(L_j\) sont impairs, \(\sum_n(-1)^n\sin(t(P(S)r)_n)\) converge aussi. En particulier, pour un tel \(P\) à coefficients entiers, (1) donne la convergence à la même ordonnée \(2\pi k\lambda P(\theta)\) aux deux bases. On peut notamment prendre \(P=X^{2h}-1\), \(h\ge1\).

Pour la preuve, posons \(v_n=(P(S)r)_n\) et \(F_t(v)=\sin(tv)-tv\). Le terme linéaire a une série convergente dès que \(P(\chi)=0\). En effet, dans la somme de \(\chi^n v_n\) jusqu'à \(N\), on ramène chaque somme décalée de \(\chi^n r_n\) au même intervalle. Son coefficient est \(P(\chi)\), le bord gauche est fixe et le bord droit tend vers zéro. L'antiréciprocité impose \(P(1)=0\), ainsi que \(P(-1)=0\) si \(d\) est pair.

Pour \(n\in I_j=[b_j,b_{j+1}-d)\cap\mathbb N\), la fenêtre de \(v_n\) reste dans \(B_j\), et \(n'=J_j(n)-d\) définit une involution de \(I_j\). Si \(p_i\) sont les coefficients de \(P\), l'identité \(p_{d-i}=-p_i\) donne
\[
 v_n+v_{n'}=\sum_{i=0}^d p_i\bigl(r_{n+i}-r_{J_j(n+i)}\bigr),\qquad
 \sum_{n\in I_j}|v_n+v_{n'}|\le\|P\|_1D_j.
\]
On a \(\chi^{n'}=\chi^n\) dans les cas annoncés. Pour \(\chi=-1\), cela vient de la parité de \(n+n'=2b_j+L_j-1-d\). Les modules \(|v_n|\) et \(|v_{n'}|\) sont au plus \(\|P\|_1\varepsilon_j\). L'imparité de \(F_t\) et \(|F_t'(v)|\le |t|^3|v|^2/2\) donnent donc
\[
 \left|\sum_{n\in I_j}\chi^n F_t(v_n)\right|
 \le C_{t,P}\varepsilon_j^2D_j.
\]
Les au plus \(d\) rangs de \(B_j\setminus I_j\) contribuent pour \(O_{t,P}(\varepsilon_j^3)\), car \(|F_t(v)|\le |t v|^3/6\). Cela vaut aussi lorsque \(I_j\) est vide. La série des sommes par blocs du reste non linéaire converge absolument, et chaque préfixe d'un bloc tardif y contribue pour au plus \(C_{t,P}L_j\varepsilon_j^3\). Les trois hypothèses de (2) donnent ainsi la convergence dans l'ordre naturel.

À titre de témoin sur des suites libres, prenons pour \(j\ge1\) un bloc de longueur \(6j+1\) formé de \(j\) copies de \((1,2,4)\), d'un terme central égal à \(2\), puis du mot réfléchi, le tout multiplié par \(j^{-2/3}\). Ici \(D_j=0\), \(\varepsilon_j^3=64j^{-2}\) et \(L_j\varepsilon_j^3\to0\). La somme des cubes des modules et la variation totale de ces cubes divergent, car chacune reçoit une contribution d'ordre \(1/j\) par bloc. Ce modèle établit la portée du critère sur les suites. [Critères antérieurs de variation et d'alphabets finis](Compensations.md#variation-des-cubes-des-modules-et-changement-dordonnée)

## Relecture arithmétique du défaut de réflexion

Considérons toujours une orbite \(\lambda\theta^n=a_n+r_n\), avec \(\theta>1\), \(\lambda\ne0\), \(a_n\in\mathbb Z\) et \(r_n\to0\). Le défaut de réflexion d'un bloc impair admet un test rationnel sur ses arrondis. La transcendance intervient ensuite pour borner la précision possible d'une réflexion. Les preuves de cette section sont sur papier.

### Le défaut mesuré sur les entiers d'arrondi

Écrivons \(B=[b,M]\cap\mathbb N=[m-H,m+H]\cap\mathbb N\), \(E_b=\sup_{n\ge b}|r_n|\), \(s=\theta+\theta^{-1}>2\). Pour \(0\le h\le H\), posons
\[
 d_h=a_{m+h}-a_{m-h},\qquad e_h=r_{m+h}-r_{m-h},\qquad
 D_B=2\sum_{h=1}^H |e_h|.
\]
Pour \(H\ge1\) et \(b\) assez tardif pour que \(a_M\ne0\), définissons le coût rationnel
\[
 T_B=\sum_{h=1}^{H-1}
 \left\|\frac{(a_{M+1}+a_{M-1})\,d_h}{a_M}\right\|_{\mathbb Z},
\]
où \(\|\cdot\|_{\mathbb Z}\) désigne la distance à l'entier le plus proche. Pour \(H=0\), prenons \(T_B=0\).

Il existe \(C_\theta>0\) et un rang \(b_0\) tels que tout bloc impair de début \(b\ge b_0\) vérifie
\[
 T_B\le C_\theta(D_B+E_b),\qquad D_B\le C_\theta(T_B+E_b).
 \tag{3}
\]
En effet, \(d_h+e_h=\lambda\theta^m(\theta^h-\theta^{-h})\) satisfait la récurrence de polynôme \(X^2-sX+1\). Ainsi, pour \(1\le h<H\),
\[
 d_{h+1}+d_{h-1}-s d_h=s e_h-e_{h-1}-e_{h+1}.
\]
Le membre de droite est de module au plus \(2(s+2)E_b\), strictement inférieur à \(1/2\) pour tout \(b\) assez grand. Son module vaut alors \(\|s d_h\|_{\mathbb Z}\). Notons \(U_B\) la somme de ces distances. L'inégalité triangulaire donne \(U_B\le(s+2)D_B/2\). Dans l'autre sens, en isolant \(s e_h\), puis en sommant les majorations sur les indices intérieurs, on obtient
\[
 (s-2)\sum_{h=1}^{H-1}|e_h|\le U_B+|e_H|
\]
car \(e_0=0\). Comme \(|e_H|\le2E_b\), cela contrôle \(D_B\), y compris pour \(H=1\).

Pour remplacer \(s\) dans \(U_B\), prenons \(t_M=(a_{M+1}+a_{M-1})/a_M\). L'identité \((s-t_M)a_M=r_{M+1}+r_{M-1}-s r_M\) donne \(|s-t_M|\le(s+2)E_b/|a_M|\). Sur une queue, \(|\lambda|\theta^n/2\le |a_n|\le 2|\lambda|\theta^n\). La somme géométrique donne donc \(\sum_{1\le h<H}|d_h|\le\sum_{n=b}^M|a_n|\le C_\theta |a_M|\), uniformément en \(H\). La distance à \(\mathbb Z\) étant 1-lipschitzienne, \(|U_B-T_B|\le C'_\theta E_b\), ce qui prouve (3).

On peut aussi lire \(E_b\) à des facteurs constants près sur la suite entière des arrondis. Sur une queue où \(a_n\ne0\), posons
\[
 K_b=\sup_{n\ge b}\frac{|a_na_{n+2}-a_{n+1}^2|}{|a_n|}.
\]
Alors \(c_\theta E_b\le K_b\le C_\theta E_b\) pour tout \(b\) assez grand, avec \(c_\theta>0\). En effet, si \(S\) est le décalage, le développement du carré donne
\[
 -(S-\theta)^2r_n=
 \frac{a_na_{n+2}-a_{n+1}^2}{a_n}
 +\frac{\big((S-\theta)r_n\big)^2}{a_n}.
\]
Le dernier terme a sur la queue un supremum de son module au plus \((1+\theta)^2 E_b^2/\inf_{n\ge b}|a_n|\). Pour toute queue suffisamment tardive, cette quantité est au plus \((\theta-1)^2 E_b/2\). Sur les suites bornées de la queue, l'inverse de \(S-\theta\) est \(-\sum_{k\ge0}\theta^{-k-1}S^k\), de norme au plus \(1/(\theta-1)\). Il en résulte \((\theta-1)^2 E_b\le\sup_{n\ge b}|(S-\theta)^2 r_n|\le(1+\theta)^2 E_b\), d'où les deux comparaisons.

Par conséquent, pour **tout** découpage en blocs impairs \(B_j\), les trois hypothèses (2) sont conjointement équivalentes à
\[
 \sum_j K_{b_j}^3<\infty,\qquad
 L_jK_{b_j}^3\longrightarrow0,\qquad
 \sum_j K_{b_j}^2 T_{B_j}<\infty
 \tag{4}
\]
sur une queue. En effet, l'erreur additive de (3), pondérée par \(E_{b_j}^2\), est sommable grâce à la première condition. Le coût \(T_B\) se calcule exactement avec les arrondis jusqu'au rang \(M+1\). Le supremum dans \(K_b\) porte sur toute la queue. Sur une orbite transcendante candidate, un découpage vérifiant (4) établirait la convergence aux deux bases à l'ordonnée non nulle \(2\pi\lambda(\theta^2-1)\).

### Longueur et précision des palindromes

Si \(\theta\) est transcendant, il existe au plus une paire \(i<j\) avec \(r_i=r_j\). En effet, une telle paire donne \(A=a_j-a_i=\lambda(\theta^j-\theta^i)\ne0\). Une seconde paire fournirait \(A'\) et annulerait en \(\theta\) le polynôme \(A'(X^j-X^i)-A(X^{j'}-X^{i'})\), non nul dès que les deux paires sont distinctes. En particulier, tout bloc exactement palindrome a longueur au plus trois.

Pour les blocs approchés, **pour tous \(\delta,\eta>0\), il existe \(b_0\) tel que tout bloc impair de début \(b\ge b_0\) et de rayon \(H\ge\delta m\) vérifie**
\[
 D_B\ge \theta^{-(1+\eta)m},\qquad m=b+H.
 \tag{5}
\]
Pour le voir, observons que, pour \(1\le h\le H\), \(|d_h|\) est compris entre deux multiples strictement positifs de \(\theta^{m+h}\), uniformément sur les blocs tardifs. Cela découle de \(d_h+e_h=\lambda\theta^{m+h}(1-\theta^{-2h})\) et \(|e_h|\le2E_b\). Posons \(t_h=(d_{h+1}+d_{h-1})/d_h\) pour \(1\le h<H\). La récurrence ci-dessus donne \(|t_h-s|\,|d_h|\le(s+2)\max_{0\le i\le H}|e_i|\). En particulier \(t_1=d_2/d_1\to s\) quand \(m\to\infty\). Comme \(s\) est irrationnel (sinon \(\theta^2-s\theta+1=0\)), le dénominateur réduit \(q_m\) de \(t_1=p_m/q_m\) tend vers l'infini.

Si \(t_h=t_1\) pour tout \(1\le h<k\le H\), alors \(q_m^{k-1}\) divise \(d_1\). En effet, la récurrence de départ \(d_0=0\) donne \(d_k=d_1 v_{k-1}/q_m^{k-1}\), où \(v_0=1\), \(v_1=p_m\) et \(v_j=p_m v_{j-1}-q_m^2v_{j-2}\). On a \(v_j\equiv p_m^j\bmod q_m\). Or \(k_m=2+\lfloor\log|d_1|/\log q_m\rfloor=o(m)\) et \(q_m^{k_m-1}>|d_1|\). Pour \(H\ge\delta m\) et \(b\) assez grand, \(k_m\le H\), donc il existe \(1<h<k_m\) avec \(t_h\ne t_1\). L'entier non nul \(d_1d_h(t_h-t_1)\) satisfait
\[
 1\le |d_1d_h(t_h-t_1)|\le (s+2)(|d_1|+|d_h|)D_B/2.
\]
Ainsi \(D_B\ge c_{\theta,\lambda}\theta^{-m-k_m}\), ce qui donne (5).

La borne (5) exclut une précision meilleure que \(\theta^{-(1+\eta)m}\) sur des blocs dont le rayon est une proportion fixée du centre. Le critère de convergence porte sur le cumul des coûts dans (4). Pour exclure tous les découpages par cette voie, il reste à établir que, pour toute orbite transcendante candidate et tout découpage impair satisfaisant les deux premières conditions de (4), la série \(\sum_j K_{b_j}^2T_{B_j}\) diverge. La borne exponentielle permet à elle seule des coûts sommables. La question de l'existence de l'orbite reste ouverte.

## Une famille finie pour les polynômes dont le terme linéaire télescope

Supposons maintenant \(r\in\ell^5\). Fixons \(\chi\in\{-1,1\}\) et un degré maximal \(d\ge1\). Posons \(z_n=\chi^n r_n\) et \(u_n=z_{n+1}-z_n\). Le terme \(\chi^n\sin(t(P(S)r)_n)\) vaut \(\sin(t(P(\chi S)z)_n)\). Si \(P(\chi)=0\), écrivons
\[
 P(X)=(\chi X-1)Q(\chi X),\qquad \deg Q\le d-1.
\]
Le terme vaut alors \(\sin(t(Q(S)u)_n)\). La partie linéaire télescope et le reste d'ordre cinq est absolument sommable, puisque \(Q(S)u\in\ell^5\). Pour tout \(t\ne0\), la convergence équivaut donc à celle de \(\sum_n (Q(S)u)_n^3\). Pour une orbite, si \(P\in\mathbb Z[X]\), les tests à \(t=2\pi\) donnent des tests aux ordonnées de (1).

Pour \(0\le a\le b\le d-1\), considérons les sommes de \(u_nu_{n+a}u_{n+b}\). Le développement de chaque cube \((Q(S)u)_n^3\) se ramène à ces motifs. On ordonne les trois indices et on les décale de façon que le plus petit soit zéro. Les sommes partielles ne diffèrent alors que de termes de bord convergents, puisque \(u_n\to0\).

**Vérification Lean de l'étape analytique.** Pour toute suite réelle \(h\) avec \(\sum |h_n|^5<\infty\) et tout poids réel uniformément borné, Lean vérifie la sommabilité absolue du reste pondéré \(\sin(h_n)-h_n+h_n^3/6\) et l'équivalence de convergence dans l'ordre naturel, avec le décalage explicite de la limite. Appliquer ce résultat à \(h=tQ(S)u\) donne l'étape de Taylor ci-dessus. La réduction aux motifs et leur indépendance sont démontrées sur papier. [Théorème compilé](Pisot.lean#L2366)

Il suffit de tester les polynômes \(P(X)=(\chi X-1)Q(\chi X)\) avec les \(d(d+1)/2\) choix suivants de \(Q\).

- \(Q=1\) teste \(u_n^3\).
- Pour \(1\le b\le d-1\), les deux choix \(Q=1+X^b\) et \(Q=1-X^b\) isolent \(u_n^2u_{n+b}\) et \(u_nu_{n+b}^2\) en soustrayant les cubes purs. Les deux coefficients de chaque couple sont respectivement \((3,3)\) et \((-3,3)\).
- Pour \(1\le a<b\le d-1\), \(Q=1+X^a+X^b\) donne \(6u_nu_{n+a}u_{n+b}\) plus des cubes purs et des termes à deux indices déjà traités, dont les écarts sont \(a,b,b-a\).

Si toutes ces séries convergent, chaque motif a une série convergente. Il en est de même pour tous les polynômes satisfaisant \(\deg P\le d\) et \(P(\chi)=0\), et pour tout \(t\). Plus généralement, pour un polynôme cible, il suffit que son vecteur de coefficients des motifs appartienne à l'espace engendré par les vecteurs des polynômes testés. [Transfert antérieur entre harmoniques d'une même ordonnée](Harmoniques-et-valeurs-terminales.md#comment-obtenir-1-à-partir-de-quelques-ordonnées)

### Optimalité dans la classe des suites libres

Fixons le signe \(\chi\) et supposons que les polynômes des tests et de la cible ont tous un degré au plus \(d\) et s'annulent en \(\chi\). Si les vecteurs des tests n'engendrent pas celui de la cible, il existe un contre-modèle \(r_n=O((n+1)^{-1/3})\). On travaille d'abord avec \(\chi=1\), puis on remplace \(r_n\) par \((-1)^n r_n\) pour obtenir l'autre signe avec les polynômes transformés ci-dessus.

Les motifs cubiques de \(u=(S-1)r\) restent indépendants lorsqu'on les développe en motifs de \(r\) et qu'on réduit modulo translation commune des indices. Pour le voir, représentons le motif \(r_{n+i}r_{n+j}r_{n+k}\) par la moyenne des permutations du monôme \(x_1^i x_2^j x_3^k\), dans l'anneau des polynômes de Laurent soumis à \(x_1x_2x_3=1\). L'égalité de deux monômes dans cet anneau signifie que leurs triplets d'exposants diffèrent d'une translation commune. Deux motifs ordonnés et normalisés par leur plus petit indice ont donc des supports disjoints après symétrisation, sauf s'ils sont égaux. Le remplacement de chacun des trois facteurs par sa différence multiplie le symbole par \(\prod_{i=1}^3(x_i-1)\). Ce produit est non nul dans l'anneau intègre \(\mathbb R[x_1^{\pm1},x_2^{\pm1}]\) obtenu en éliminant \(x_3\). La multiplication est injective, ce qui donne l'indépendance voulue.

Si le vecteur cible échappe à l'espace engendré par les tests, il existe donc une forme linéaire \(\Lambda\) sur l'espace des motifs de \(r\) de diamètre au plus \(d\) qui annule les cubes des tests et pas le cube cible. Notons \(\Lambda_{a,b}\) ses valeurs sur \(r_n r_{n+a}r_{n+b}\). Construisons un profil périodique réel \(w\) dont les moyennes de \(w_n w_{n+a}w_{n+b}\) valent \(\Lambda_{a,b}\) pour \(0\le a\le b\le d\).

Pour un profil fini \(v\) soutenu sur \(\{0,\ldots,d\}\), prenons le vecteur de coordonnées \(\sum_{n\in\mathbb Z}v_nv_{n+a}v_{n+b}\). Ces vecteurs engendrent tout l'espace. Une relation linéaire qui s'annulerait sur tous les \(v\) serait une identité polynomiale en \(v_0,\ldots,v_d\), et chaque coordonnée contient le monôme \(v_0v_av_b\) à elle seule. Exprimons donc \((\Lambda_{a,b})\) comme une combinaison finie de vecteurs de profils, avec coefficients \(h_i\). Plaçons ces profils séparés par au moins \(d\) zéros dans une période de longueur \(M\), y compris au raccord des périodes. Multiplions chaque profil par la racine cubique réelle de \(Mh_i\). Aucun motif de diamètre au plus \(d\) ne rencontre deux supports. La moyenne sur la période est donc exactement le vecteur voulu.

Posons enfin \(r_n=(n+1)^{-1/3}w_n\). Pour chaque motif, remplacer les trois poids par le poids au rang \(n\) coûte \(O((n+1)^{-2})\), et le terme restant est \((n+1)^{-1}w_nw_{n+a}w_{n+b}\). Après soustraction de sa moyenne, le profil périodique a des sommes partielles bornées et se somme par Abel. Il en résulte
\[
 \sum_{n<N}r_n r_{n+a}r_{n+b}=\Lambda_{a,b}\log N+C_{a,b}+o(1).
\]
La même relation vaut pour chaque cube de polynôme, avec coefficient donné par \(\Lambda\) et une constante ajustée pour les bords. La partie linéaire télescope pour toutes les formes testées et pour la cible, et le reste d'ordre cinq est dans \(\ell^1\). Les tests convergent donc tandis que la cible a une dérive logarithmique non nulle pour tout \(t\ne0\). Comme les \(d(d+1)/2\) vecteurs de la famille explicite sont indépendants, il faut au moins ce nombre de tests pour une garantie valant sur toutes les suites libres de la classe.

L'exemple séparateur impose des moyennes cubiques, sans réaliser les identités \(a_n+r_n=\lambda\theta^n\) d'une orbite géométrique. L'optimalité démontrée porte sur le transfert analytique à partir des hypothèses indiquées. L'existence d'une première ordonnée de convergence pour une orbite transcendante reste ouverte ici. [Autre témoin au seuil cubique](Obstruction-cubique.md)
