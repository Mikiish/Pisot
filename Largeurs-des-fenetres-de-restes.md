# Largeurs euclidiennes des fenêtres de restes

Soient \(\theta>1\) transcendant, \(\lambda\ne0\) et \(r_n=\lambda\theta^n-a_n\to0\) avec \(a_n\in\mathbb Z\). Pour chaque entier \(M\ge2\), posons
\[
 v_s=(r_{s+i})_{0\le i<M},\qquad
 A_M=\sup_{s\ge M}\|v_s\|_2,\qquad R_M=\sup_{n\ge M}|r_n|.
\]
On considère un sous-espace réel \(E\subset\mathbb R^M\) de dimension \(k\le M-1\), éventuellement choisi de nouveau à chaque \(M\), et le rayon \(\varepsilon=\sup_{s\ge M}\operatorname{dist}(v_s,E)\). La largeur euclidienne d'ordre \(k\) est l'infimum de ce rayon sur les sous-espaces de dimension \(k\).

**Borne sur papier.** Écrivons \(b=M-1\), \(C_\theta=(1-\theta^{-2})^{-1/2}\), \(U=\theta A_M+C_\theta R_M\) et \(V=\theta\varepsilon+C_\theta R_M\). Pour une constante \(C\ge1\) indépendante de \(M,k,E\), on a, pour tout \(M\) assez grand,
\[
 1\le C\theta^{2M}
       \left(\frac{b U^2}{k}\right)^{k/2}
       \left(\frac{b V^2}{b-k}\right)^{(b-k)/2}. \tag{1}
\]
Un facteur d'exposant zéro est omis. En particulier, pour \(0<V<1\) et \(\rho=k/b\),
\[
 (1-\rho)\log(1/V)
 \le \frac{\log C+2M\log\theta}{b}+\rho\log^+U+\frac{\log 2}{2}. \tag{2}
\]

## Des lignes entières aux innovations

Prenons \(W_n=(a_{M+n+i})_{0\le i<M}\), \(n\ge0\). Ces vecteurs engendrent \(\mathbb R^M\). Sinon, les équations d'orthogonalité, à coefficients entiers, auraient une solution rationnelle non nulle \(x\). En divisant \(x\cdot W_n=0\) par \(\lambda\theta^{M+n}\) et en passant à la limite, on obtiendrait \(\sum_i x_i\theta^i=0\). Pour \(M\) assez grand \(W_0\ne0\). Choisissons \(n_0=0<n_1<\cdots<n_b\) en prenant chaque fois le premier rang qui augmente l'espace engendré. Les vecteurs retenus constituent les lignes d'une matrice de déterminant entier non nul.

Pour chaque \(j\ge1\), le vecteur \(W_{n_j-1}\) appartient à l'espace engendré par les \(W_{n_i}\), \(i<j\). Remplacer simultanément les lignes \(W_{n_j}\) par \(W_{n_j}-\theta W_{n_j-1}\) représente donc une opération triangulaire de diagonale un dans la base des lignes retenues. Elle conserve le déterminant. Appliquons également à chaque vecteur la transformation des colonnes
\[
 (Tx)_i=\sum_{l=0}^{M-1-i}\theta^{-l}x_{i+l},
\]
dont le déterminant est un. La composante géométrique de \(TW_0\) vaut \(((M-i)\lambda\theta^{M+i})_{i<M}\). Sa norme est \(O_{\theta,\lambda}(\theta^{2M})\) par somme géométrique, et celle de sa composante d'erreur est \(O_\theta(\sqrt M R_M)\). On obtient \(\|TW_0\|_2\le C\theta^{2M}\).

Pour \(s=M+n_j-1\), on a \((W_{n_j}-\theta W_{n_j-1})_i=\theta r_{s+i}-r_{s+i+1}\). Le télescopage dans \(T\) donne donc exactement
\[
 T(W_{n_j}-\theta W_{n_j-1})=\theta v_s-r_{s+M}w,
 \qquad w_i=\theta^{-(M-1-i)}.
\]
La norme de \(w\) est au plus \(C_\theta\). Chacune des \(b\) lignes d'innovation a donc norme au plus \(U\) et distance à \(E\) au plus \(V\). [Transformation des colonnes](Energie-sur-chaque-queue.md#une-transformation-des-colonnes)

## Valeurs singulières et dimension nécessaire

Soit \(B\) la matrice des \(b\) lignes d'innovation et soient \(\sigma_1\ge\cdots\ge\sigma_b\) ses valeurs singulières. On a \(\sum_{j=1}^b\sigma_j^2=\|B\|_F^2\le bU^2\). Si \(\Pi_E\) est la projection orthogonale sur \(E\), la matrice \(B\Pi_E\) est de rang au plus \(k\), donc
\[
 \sum_{j=k+1}^b\sigma_j^2\le\|B(I-\Pi_E)\|_F^2\le bV^2.
\]
La première inégalité résulte du fait que \(\operatorname{tr}(\Pi_E B^{\mathsf T}B)\) est au plus la somme des \(k\) plus grandes valeurs propres de \(B^{\mathsf T}B\). Elle s'obtient en diagonalisant \(B^{\mathsf T}B\), puisque les coefficients diagonaux de la projection sont entre zéro et un et de somme \(k\).

Le volume engendré par les lignes de \(B\) vaut \(\prod_{j=1}^b\sigma_j\). En adjoignant \(TW_0\), le volume augmente d'un facteur au plus \(\|TW_0\|_2\). Les inégalités arithmético-géométriques appliquées aux \(k\) premières valeurs singulières puis aux \(b-k\) suivantes donnent (1), car le déterminant transformé a toujours un module au moins un. Pour (2), on prend les logarithmes, avec \(0\log0=0\), puis on utilise \(-\rho\log\rho-(1-\rho)\log(1-\rho)\le\log2\). En ajoutant la direction \(w\) à \(E\), on peut aussi prendre \(V=\theta\varepsilon\) dans (1) et (2), avec la dimension de \(E+\mathbb Rw\) au lieu de \(k\), si celle-ci est au plus \(b\).

Si \(\varepsilon_M\to0\) le long d'une suite de largeurs \(M\to\infty\), alors \(V_M\to0\). Comme \(A_M\le\sqrt M R_M\), on a \(\log^+U_M\le\tfrac12\log M+O(1)\). Ainsi (2) exclut \(k_M=o(M/\log M)\) pour tout sous-espace qui approche uniformément les fenêtres de départ \(s\ge M\) à distance \(\varepsilon_M\).

Si les énergies dyadiques sont bornées, \(A_M=O(1)\), car \([s,s+M)\subset[s,2s)\) pour \(s\ge M\), et \([s,2s)\) rencontre au plus deux blocs dyadiques. Le membre de droite de (2) reste alors borné. Tout sous-espace \(E_M\) qui approche uniformément ces fenêtres à une distance \(\varepsilon_M\to0\) vérifie donc
\[
 \frac{\dim E_M}{M}\longrightarrow1.
\]
Pour \(\dim E_M\le M-1\) et \(V_M\) assez petit, (2) donne même \(M-\dim E_M\le 1+O(M/\log(1/V_M))\). Cette condition concerne toutes les fenêtres de la queue et autorise des sous-espaces mobiles sans restriction sur leur orientation. L'existence d'une orbite transcendante reste ouverte.
