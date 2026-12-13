# Limite du premier écart pour un filtre contractant

Il existe des coefficients \(c_h\ge0\), \(h\ge1\), de somme \(1\), et une suite réelle \(s\in c_0(\mathbb N)\) tels que, pour le décalage en avant \((Ss)_n=s_{n+1}\) et \(f(z)=\sum_{h\ge1}c_hz^h\),
\[
 (1-f(S))s\in\ell^2(\mathbb N),\qquad (1-S)s\notin\ell^2(\mathbb N).
\]
On peut prendre \(c_1,c_2>0\). Ce sont des phases libres. Le contre-modèle porte sur l'implication analytique entre les deux résidus.

## Des fréquences où le filtre amortit le premier écart

Prenons \(w_1=1/16\). Choisissons récursivement des entiers strictement croissants \(H_j>2\) et des poids \(w_{j+1}>0\) tels que
\[
 H_j\ge 2^j\left(1+\sum_{i<j} w_iH_i^2
           +\frac{(2+\sum_{i<j} w_iH_i)^2}{w_j}\right),
 \qquad
 w_{j+1}\le\min\!\left(\frac{w_j}{2},\frac{2^{-j}}{H_j^2}\right).
\]
Posons \(c_{H_j}=w_j\), \(c_2=1/4\) et \(c_1=3/4-\sum_jw_j>0\), avec tous les autres coefficients nuls. Écrivons \(P=1-f\) et \(Q(z)=1-z\). Posons
\[
 \mu_j=c_1+2c_2+\sum_{i<j}w_iH_i,
 \qquad t_j=\frac{2\pi}{H_j+\mu_j/w_j}.
\]
On a \(t_j\asymp H_j^{-1}\), et \(H_jt_j=2\pi-\mu_j t_j/w_j\). Dans \(P(e^{it_j})=\sum_h c_h(1-e^{iht_j})\), la partie d'indice \(h<H_j\) vaut \(-i\mu_jt_j\) à une erreur de module au plus \(\tfrac12 t_j^2\sum_{h<H_j}c_hh^2\) près. Le terme d'indice \(H_j\) vaut \(i\mu_jt_j\) à une erreur de module au plus \(\tfrac12\mu_j^2t_j^2/w_j\) près. Les linéaires se compensent. La queue a un module au plus \(2\sum_{i>j}w_i\). Les choix récursifs donnent donc
\[
 \frac{|P(e^{it_j})|}{t_j}
 \le \frac{t_j}{2}\left(\sum_{h<H_j}c_hh^2+\frac{\mu_j^2}{w_j}\right)
       +\frac{2}{t_j}\sum_{i>j}w_i
 =O(2^{-j}).
\]
En particulier \(|P(e^{it_j})|/|Q(e^{it_j})|\to0\). Comme \(\Re P(e^{it})\ge c_1(1-\cos t)>0\) pour \(0<t<2\pi\), ceci rend aussi le quotient \(Q/P\) non borné dans le disque.

## Des paquets disjoints dans \(c_0\)

Après extraction, supposons \(|P(e^{it_j})|\le 2^{-j-2}\beta_j\), où \(\beta_j=|Q(e^{it_j})|>0\). Travaillons provisoirement sur \(\mathbb Z\). Pour un paquet normalisé \(v_n=L^{-1/2}e^{it_j n}\mathbf1_{[N,N+L)}(n)\), on a \(\|v\|_2=1\) et, pour \(h\ge1\),
\[
 \|S^h v-e^{iht_j}v\|_2^2=2\min(h,L)/L.
\]
Ainsi \(\|P(S)v-P(e^{it_j})v\|_2\to0\) lorsque \(L\to\infty\), par domination dans la somme pondérée par les \(c_h\). La même limite vaut pour \(Q\). Pour chaque \(j\), prenons \(L_j\) assez grand pour que le paquet \(s^{(j)}=v/\beta_j\) vérifie
\[
 \|s^{(j)}\|_\infty\le2^{-j},\qquad
 \|P(S)s^{(j)}\|_2\le2^{-j},\qquad
 \|Q(S)s^{(j)}\|_2\ge\tfrac12.
\]
Ces inégalités sont indépendantes du départ \(N\). Plaçons les paquets assez loin les uns des autres dans \(\mathbb N\) pour que les supports de leurs premiers écarts restent disjoints. Leur somme complexe \(s\) appartient à \(c_0\). La série des \(P(S)s^{(j)}\) converge en norme \(\ell^2\), et la continuité de \(P(S)\) en norme uniforme identifie sa somme à \(P(S)s\). Les carrés des normes des premiers écarts s'additionnent sur leurs supports disjoints, donc \(Q(S)s\notin\ell^2\). Ces propriétés subsistent sur \(\mathbb N\), puisque le décalage agit en avant et que les supports des premiers écarts sont dans \(\mathbb N\). Enfin, \(P\) et \(Q\) ont des coefficients réels. L'une des parties réelle et imaginaire de \(s\) fournit le contre-modèle réel.
