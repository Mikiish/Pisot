# Groupe des multiplicateurs et arrondis presque géométriques

Pour une suite réelle \(u=(u_n)\), posons
\[
 G=\tau_u(\mathbb R)=\{x\in\mathbb R:\|xu_n\|_{\mathbb Z}\longrightarrow0\}.
\]
Si \(u\) est entière, \(G\) contient \(\mathbb Z\) et le sous-groupe caractérisé du cercle est \(t_u(\mathbb T)=G/\mathbb Z\). Le rang désigne la dimension sur \(\mathbb Q\) après tensorisation par \(\mathbb Q\). Pour \(G\subset\mathbb R\), c'est la dimension de son enveloppe \(\mathbb Q\)-linéaire.

## Résultats publiés sur le rang

**Eggleston.** Soit \(u_n\) une suite strictement croissante d'entiers positifs. Si \(u_{n+1}/u_n\) est borné, \(t_u(\mathbb T)\), et donc \(G\), est dénombrable. Si \(u_{n+1}/u_n\to+\infty\), le groupe a la puissance du continu et la dimension de Hausdorff 1. Weber rapporte aussi la dénombrabilité pour les suites réelles positives \(u_n\to+\infty\) à quotients bornés. Le texte intégral d'Eggleston était inaccessible lors de la consultation. La numérotation et les hypothèses ont été vérifiées dans les textes de Ghosh–Das et de Weber. [Eggleston, *Proc. London Math. Soc.* (2) 54 (1952), 42–93, théorèmes 16 et 17](https://doi.org/10.1112/plms/s2-54.1.42) · [Ghosh–Das, §4](https://arxiv.org/pdf/2506.15257#page=7) · [Weber, *Ricerche Mat.* 70 (2021), 353–370, §2](https://doi.org/10.1007/s11587-019-00470-y)

**Barbieri–Dikranjan–Milan–Weber.** Soit \(u\) une suite entière non éventuellement nulle qui satisfait une récurrence linéaire unitaire d'ordre \(k\) à coefficients entiers bornés, éventuellement variables. Alors \(\operatorname{rg}G\le k\) et \(\operatorname{rg}t_u(\mathbb T)\le k-1\). La condition peut porter sur la queue, par décalage. Pour \(x\in G\), les arrondis de \(xu_n\) satisfont la même récurrence à partir d'un rang dépendant de \(x\), car leur défaut de récurrence est entier et tend vers zéro. Le théorème 3.11 montre de plus que si le dernier coefficient vaut toujours \(\pm1\), alors \(t_u(\mathbb T)\cong\mathbb Z^r\oplus\mathbb Z/d\mathbb Z\), avec \(r<k\) et \(d=\gcd(u_1,\ldots,u_k)\) pour les indices initiaux de la récurrence. [*Math. Nachr.* 281 (2008), 930–950, théorèmes 3.7 et 3.11](https://doi.org/10.1002/mana.200510650)

## Une marge additive divergente permet le rang infini

**Déduction sur papier.** Fixons \(\theta>1\) et une suite \(w_n\to+\infty\) telle que \(w_n=o(\theta^n)\). Il existe une suite entière \(u_n\in[\theta^n,\theta^n+w_n]\) pour tout \(n\) assez grand, dont \(G\) est de rang dénombrablement infini. En particulier, \(u_{n+1}/u_n\to\theta\).

Choisissons \(1,\alpha_1,\alpha_2,\ldots\) linéairement indépendants sur \(\mathbb Q\). Pour chaque \(k\ge1\), le théorème de Kronecker donne une rotation minimale de \(\mathbb T^k\) par \(\boldsymbol\alpha=(\alpha_1,\ldots,\alpha_k)\). Les translatés \(U-j\boldsymbol\alpha\), \(j\ge0\), de \(U=\{z:\max_{i\le k}\|z_i\|_{\mathbb Z}<1/k\}\) couvrent \(\mathbb T^k\). Par compacité, ceux d'indices au plus \(L_k\) suffisent pour un entier \(L_k\). Ainsi tout intervalle de \(L_k+1\) entiers consécutifs contient un \(m\) tel que \(\max_{i\le k}\|m\alpha_i\|_{\mathbb Z}<1/k\). Choisissons \(k(n)\to\infty\) assez lentement pour que \(w_n\ge L_{k(n)}+1\) et prenons \(u_n\) parmi ces retours, en commençant l'intervalle d'entiers à \(\lceil\theta^n\rceil\). Alors \(\alpha_i\in G\) pour chaque \(i\). La suite choisie est finalement croissante et de quotients bornés. Eggleston donne la dénombrabilité annoncée. [Kronecker, théorème d'approximation](https://encyclopediaofmath.org/wiki/Kronecker_theorem)

## Deux éléments indépendants imposent une erreur additive qui tend vers zéro

**Proposition sur papier.** Soit \(u_n\in\mathbb Z\) non nul sur la queue, avec \(u_{n+1}/u_n\to\theta>1\) et \(\theta\) irrationnel. Supposons borné le défaut \(d_n=u_{n+1}-\theta u_n\). Alors les conditions suivantes sont équivalentes.

- \(G\cap\theta^{-1}G=\{x\in G:\theta x\in G\}\) contient deux réels linéairement indépendants sur \(\mathbb Q\).
- \(\theta,\theta^2\in G\).
- \(d_n\to0\).
- Il existe \(\lambda\ne0\) tel que \(u_n=\lambda\theta^n+o(1)\).

Pour tout \(x\in G\cap\theta^{-1}G\), on a
\[
 \|xd_n\|_{\mathbb Z}
 \le \|xu_{n+1}\|_{\mathbb Z}+\|\theta x u_n\|_{\mathbb Z}\longrightarrow0 .
\]
Si \(d\) est une valeur d'adhérence de \(d_n\), alors \(dx\in\mathbb Z\). Une valeur \(d\ne0\) enferme donc toute l'intersection dans le groupe cyclique \(d^{-1}\mathbb Z\). Avec deux éléments indépendants, la compacité donne \(d_n\to0\). Cette implication vaut même si \(\theta\) est rationnel.

La série des \(\theta^{-n-1}d_n\) converge et \(\theta^{-n}u_n\to\lambda\). En télescopant, on obtient
\[
 u_n-\lambda\theta^n=-\sum_{k\ge0}\theta^{-k-1}d_{n+k}.
\]
Le membre de droite tend vers zéro si \(d_n\to0\). Comme le quotient tend vers \(\theta>1\) et que les termes sont non nuls sur la queue, \(|u_n|\to\infty\), d'où \(\lambda\ne0\). Réciproquement, l'approximation additive \(o(1)\) donne immédiatement \(d_n\to0\).

Enfin, si \(u_n=\lambda\theta^n+o(1)\), alors pour tout entier \(j\), \(\theta^j u_n-u_{n+j}\to0\) sur la queue. Ainsi \(\theta^j\in G\) pour tout \(j\in\mathbb Z\), en particulier \(\theta^2\in G\). Inversement, \(\theta,\theta^2\in G\) donnent \(1,\theta\in G\cap\theta^{-1}G\). Ils sont indépendants puisque \(\theta\) est irrationnel. Dans ce dernier test, l'appartenance de \(\theta\) seule à \(G\) donne \(\|d_n\|_{\mathbb Z}\to0\). Elle suffit aussi à conclure \(d_n\to0\) sous l'hypothèse supplémentaire \(\limsup|d_n|<1\).

## Application au groupe des multiplicateurs

Pour \(\theta>1\), posons \(M_\theta=\{t\in\mathbb R:\|t\theta^n\|_{\mathbb Z}\to0\}\). Pour les arrondis \(u_n=\lambda\theta^n+o(1)\) d'un multiplicateur \(\lambda\ne0\), la comparaison des phases donne l'identité \(M_\theta=\lambda G\). Le groupe \(M_\theta\) est stable par multiplication par \(\theta\) et \(\theta^{-1}\). Si \(\theta\) est transcendant et \(\lambda\ne0\) appartient à \(M_\theta\), les \(\lambda\theta^j\), \(j\ge0\), sont donc linéairement indépendants sur \(\mathbb Q\). Une borne de rang fini pour \(M_\theta\) équivaudrait, pour une telle base, à exclure l'existence d'un multiplicateur non nul.

Pour \(\theta\) algébrique, le théorème de Pisot–Vijayaraghavan donne \(M_\theta=\{0\}\) sauf pour une base de Pisot. Dans ce dernier cas, avec \(p\) son polynôme minimal unitaire, il donne
\[
 M_\theta=\bigcup_{N\ge0}\theta^{-N}\frac{1}{p'(\theta)}\mathbb Z[\theta],
 \qquad \operatorname{rg}M_\theta=[\mathbb Q(\theta):\mathbb Q].
\]

Le critère à deux éléments indépendants reconnaît l'existence d'une orbite à restes tendant vers zéro à partir d'une suite d'entiers. Il laisse ouverte l'existence d'une telle orbite pour une base transcendante et la convergence de la série signée à l'ordonnée correspondante. La construction avec marge divergente et ce critère sont des preuves sur papier. [Kwapisz, *A Dynamical Proof of Pisot's Theorem*, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9) · [Cadre de la recherche](Recherche.md)
