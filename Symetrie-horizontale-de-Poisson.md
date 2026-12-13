# Reconnaître une orbite par la symétrie des profils de Poisson

On utilise le profil de Fourier \(U_\delta(v)\) de la série à \(x=\chi\theta\), où \(\theta>1,\ \chi=\pm1,\ v=\log|y|,\ y\ne0\). Posons \(T_N=e^v\theta^N\), \(f_n=\chi^n\sin(e^v\theta^n)\) pour \(n\ge0\), prolongé par zéro pour \(n<0\). Le signe global de \(y\) n'affecte aucun des critères. Les résultats de cette note sont démontrés sur papier. [Définition et estimation uniforme de Mellin](Dualite-de-Mellin.md#le-critère-radial)

## Profils limites sur un intervalle horizontal

Fixons \(s\in[1,\theta]\) et \(\delta=\arctan(s/T_N)\). À toute extraction où \(s\to s_0\) (si \(s\) varie) et où \(z_{N,m}=\chi^{N+m}\exp(iT_N\theta^m)\to z_m\) pour chaque \(m\in\mathbb Z\), on a, uniformément sur tout compact réel en \(b\),
\[
 U_\delta(v+b/T_N)-U_\delta(v)\ \longrightarrow\
 G_{s_0,z}(b)=\sum_{m\in\mathbb Z} e^{-s_0\theta^m}
       \Im\!\left[z_m(e^{ib\theta^m}-1)\right]. \tag{1}
\]
En effet, l'amortissement exact au point décalé est \(e^{-s\theta^m e^{b/T_N}}\) et sa phase géométrique est \(T_N\theta^m e^{b/T_N}\). Pour \(b\) borné, remplacer le premier par \(e^{-s\theta^m}\) et la phase par \(T_N\theta^m+b\theta^m\) coûte en tout \(O(T_N^{-1}\sum_m\theta^m e^{-\theta^m/2})\). Le passage du noyau amorti à \(U_\delta\) ajoute \(O_\theta(T_N^{-1/2})\). Enfin les termes réécrits dans (1) sont dominés en \(m<0\) par \(C|b|\theta^m\). La compacité du produit des cercles assure les extractions.

La dérivée en \(b\) de \(G_{s,z}\) est la transformée de Fourier, de convention \(e^{ibt}\), de la mesure finie
\[
 \frac12\sum_m\theta^m e^{-s\theta^m}
      \bigl(z_m\delta_{\theta^m}+\overline{z_m}\delta_{-\theta^m}\bigr).
\]
Elle se prolonge holomorphiquement à \(|\Im b|<s\). Par unicité de Fourier et par séparation des fréquences, la dérivée détermine \(s\) et tous les \(z_m\). De plus \(G_{s,z}\) est impaire sur un voisinage de zéro si et seulement si tous les \(z_m\) sont réels. En effet, la dérivée doit alors être paire, ce qui impose \(z_m=\overline{z_m}\) à chaque fréquence positive.

Ainsi \(\|(y/\pi)\theta^n\|_{\mathbb Z}\to0\) **si et seulement si tous les profils limites à \(s=1\) sont impairs**. Le sens réciproque utilise l'indice \(m=0\) pour chaque extraction. Dans ce cas les coefficients \(z_m\) sont exactement les limites des mots bilatéraux de signes \(\chi^{N+m}(-1)^{a_{N+m}}\), où \(a_n\) arrondit \((|y|/\pi)\theta^n\). La convergence signée impose en outre l'existence de la limite radiale de \(U_\delta(v)\).

Aucun des \(G_{s,z}\) ne s'annule identiquement sur un intervalle contenant zéro, car les masses ci-dessus ont des modules strictement positifs. Pour tout \(a>0\), leur norme uniforme sur \([-a,a]\) a donc un minimum strictement positif sur le compact des \((s,z)\) avec \(1\le s\le\theta,\ |z_m|=1\). La continuité en \(s,z\) suit de la domination uniforme dans (1). Pour chaque \(\delta\) assez petit, il existe \(N\) tel que \(s=T_N\tan\delta\in[1,\theta]\). L'oscillation horizontale sur tout cône fixe reste donc minorée quand \(\delta\downarrow0\), y compris aux points de convergence absolue. La symétrie des profils permet de distinguer les orbites malgré cette oscillation commune.

## Deux secondes différences à une même hauteur

À \(s=1\) définissons
\[
 E_N(b)=U_{\delta_N}(v+b/T_N)+U_{\delta_N}(v-b/T_N)-2U_{\delta_N}(v),
 \qquad \delta_N=\arctan(1/T_N).
\]
Fixons une ouverture \(a>0\) et choisissons arbitrairement \(b\in(0,a)\). Hors d'un ensemble **fini** de choix \(c\in(0,a)\), les trois équivalences suivantes valent simultanément à tout \(y\ne0\) pour cette base.

| Propriété de la série | Mesures du profil de Poisson |
|---|---|
| \(\|(y/\pi)\theta^n\|_{\mathbb Z}\to0\) | \(E_N(b)\to0\) et \(E_N(c)\to0\) |
| \(\sum_n\sin(yx^n)\) converge | Les deux séries \(\sum_N E_N(b)\) et \(\sum_N E_N(c)\) convergent |
| \(\sum_n|\sin(yx^n)|\) converge | \(\sum_N(|E_N(b)|^2+|E_N(c)|^2)<\infty\) |

**Preuve.** Pour \(d=b,c\), le calcul de (1) avec les deux décalages opposés donne
\[
 E_N(d)=\sum_{m\in\mathbb Z} k_d(m) f_{N+m}+O_{\theta,y,d}(T_N^{-1/2}),
 \qquad k_d(m)=2e^{-\theta^m}(\cos(d\theta^m)-1).
\]
La contribution des indices \(m<-N\) supprimés par le prolongement de \(f\) est \(O_d(\theta^{-2N})\). Le symbole \(K_d(z)=\sum_m k_d(m)z^m\) est holomorphe dans un anneau contenant le cercle unité. Comme \(K_b(1)<0\), il a un nombre fini de zéros \(z_j\) sur ce cercle. Pour chacun, \(d\mapsto K_d(z_j)\) est holomorphe sur \(|\Im d|<1\). Deux dérivations d'une éventuelle identité nulle et l'unicité de Fourier annuleraient la mesure finie de masses \(z_j^m\theta^{2m}e^{-\theta^m}\) en \(\pm\theta^m\), ce qui est impossible. Il n'y a donc qu'un nombre fini de \(c\in[0,a]\) à exclure.

Écrivons \(K^*(z)=\overline{K(1/\bar z)}\). Sur le cercle, \(H=K_b K_b^*+K_c K_c^*>0\). Il en résulte une identité \(A_bK_b+A_cK_c=1\) avec \(A_d=K_d^*/H\) holomorphe sur un anneau autour du cercle. Les coefficients directs et inverses décroissent donc exponentiellement. On retrouve exactement \(f\) à partir des deux convolutions sur \(\mathbb Z\). Leur queue d'indices \(N<0\) est sommable avec décroissance exponentielle. L'erreur dans \(E_N\) est aussi à décroissance exponentielle pour \(N\ge0\).

Ces filtres préservent \(c_0\) et \(\ell^2\). Ils préservent également la convergence des séries sur la demi-droite pour les suites qui tendent vers zéro aux deux extrémités et dont la queue gauche est sommable. En effet, translater l'intervalle de sommation à droite d'un entier fixé \(m\) n'ajoute qu'un bord convergent, de module au plus \(2|m|\|f\|_\infty\). On passe à la limite car tout filtre a un premier moment absolu fini. Partant de deux séries de secondes différences convergentes, l'inversion donne d'abord \(f_n\to0\), puis la convergence de sa série par ce même argument. Enfin \(\sum f_n^2<\infty\) équivaut à la convergence absolue pour cette famille avec \(y\ne0\) par l'encadrement du sinus et le critère quadratique de Pisot. [Kwapisz, théorèmes 1 et 2](https://math.montana.edu/jarek/documents/papers/pisotthm.pdf)

Une orbite transcendante à restes tendant vers zéro correspondrait donc à deux suites de secondes différences qui tendent vers zéro avec une énergie totale infinie. Une convergence conditionnelle à l'ordonnée considérée exigerait en plus la convergence des deux séries de secondes différences. L'existence d'un profil réalisant ces conditions reste ouverte.
