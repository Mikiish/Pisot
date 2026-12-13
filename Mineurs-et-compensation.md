# Compensation à l'ordonnée initiale et parité des déterminants de Hankel

Soient \(x=\chi\theta\), \(\theta>1\), \(\chi\in\{-1,1\}\), \(y=\pi\lambda\ne0\) et \(s_n=\sin(yx^n)\). Écrivons \(\lambda\theta^n=a_n+r_n\), avec \(a_n\) entier le plus proche. Alors \(s_n\to0\) équivaut à \(r_n\to0\). Pour \(d\ge1\) et \(n\ge d-1\), posons
\[
 H_d(n)=\det(a_{n-d+1+i+j})_{0\le i,j<d}.
\]
L'indice \(n\) est le **centre** du bloc. Ainsi \(H_1(n)=a_n\) et \(H_2(n)=a_{n-1}a_{n+1}-a_n^2\). Les sommes sur les mineurs commencent au premier indice défini.

## Un critère à l'ordonnée initiale

**Théorème sur papier.** Fixons \(\eta=1\) ou \(-1\). La convergence absolue de \(\sum_n s_n\) équivaut aux conditions suivantes prises ensemble :

1. \(s_n\to0\).
2. \(\sum_n |s_{n+1}-\eta s_n|^2<\infty\).
3. Pour au moins un ordre fixe \(d\ge1\), \(\sum_{H_d(n)\ {\rm impair}}|s_n|^2<\infty\).

Le choix \(\eta=-1\) teste les compensations entre termes consécutifs. Pour un point de convergence conditionnelle avec \(\sum|s_{n+1}+s_n|^2<\infty\), **chacun des ordres \(d\)** doit donc porter une énergie infinie sur ses seuls centres de déterminant impair. Sous les hypothèses du critère de Leibniz (signes alternés et modules décroissant vers zéro), la condition 2 est automatique, puisque les valeurs absolues des sommes adjacentes télescopent. La seule convergence ordinaire laisse la condition 2 ouverte. [Compensations et exemple abstrait](Compensations.md#compensation-par-paires-et-parité)

La preuve qualitative utilise le théorème publié de Pisot sur les distances de carré sommable et la classification des multiplicateurs dans le cas algébrique. La minoration en double logarithme du projet intervient seulement dans la version quantitative plus bas. [Pisot, chap. IV, pp. 237–238](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35) · [Kwapisz, théorèmes 1 et 2](https://doi.org/10.4153/CMB-2006-010-9)

## Ce qu'impose une fenêtre de mineurs pairs

Soit \(b_n=a_n\bmod2\). Notons \(D_j(n)\) le déterminant centré de ses bits dans \(\mathbb F_2\), avec \(D_0=1\). Pour chaque \(d\), il existe un entier \(h=h_d\) tel que
\[
 b_n\ne b_{n+h}\quad\Longrightarrow\quad
       H_d(m)\ \text{est impair pour au moins un }m\in[n,n+h]. \tag{1}
\]
On peut prendre \(h_1=h_2=1\). Pour tout \(d\ge2\), un choix est le ppcm des entiers de \(1\) à \(2^{d-1}-1\).

En effet, supposons que \(D_d=0\) sur des centres consécutifs \([A,B]\), avec \(A\ge d-1\). Soit \(r<d\) le plus grand ordre pour lequel \(D_r(j)\ne0\) en au moins un centre de cet intervalle. Si \(r=0\), tous les bits de l'intervalle sont nuls. Sinon l'identité de Desnanot–Jacobi donne
\[
 D_r(j-1)D_r(j+1)=D_r(j)^2
 \qquad(A\le j\le B),
\]
car \(D_{r+1}(j)=0\). Une valeur non nulle se propage donc de proche en proche et \(D_r=1\) sur \([A-1,B+1]\). Au départ \(k\in[A-r,B-r]\), le système ayant pour matrice \((b_{k+i+j})_{i,j<r}\) exprime la dernière colonne du Hankel d'ordre \(r+1\) en fonction des \(r\) premières sur les \(r\) premières lignes. L'annulation de \(D_{r+1}(k+r)\) prolonge l'égalité à la dernière ligne. Les \(r\) lignes communes à deux systèmes successifs ont une matrice inversible, donc les coefficients de la récurrence sont indépendants de \(k\). Son coefficient constant est \(1\), puisque les deux Hankel d'ordre \(r\) issus de deux colonnes initiales successives sont inversibles. Ainsi le mot sur \([A-r,B+r]\) se prolonge par une récurrence réversible d'ordre \(r\). L'état de \(r\) bits est non nul et sa période est au plus \(2^r-1\). La période divise \(h_d\), d'où (1) avec \(A=n, B=n+h_d\). [Déterminants contigus et récurrences, Lunnon, §§ 2–3](https://cs.uwaterloo.ca/journals/JIS/VOL4/LUNNON/numbwall10.html)

À l'ordre deux, la vérification est directe. Si les deux bits centraux de \(a,b,c,d\) diffèrent, le bit central qui vaut \(1\) a un voisin nul. Le déterminant qui le prend pour centre vaut donc \(1\bmod2\). Dans les conclusions à l'ordre deux, on peut même restreindre le comptage aux centres où \(a_n\) **et** \(H_2(n)\) sont impairs.

## Passage des bits aux distances à l'entier

Posons \(e_n=s_{n+1}-\eta s_n\), \(t_n=\sin(\pi r_n)\) et \(h=h_d\). Par la formule \(s_n=\chi^n(-1)^{a_n}t_n\), on a
\[
 |t_{n+h}-(\chi\eta)^h t_n|
 \ \le\ \sum_{i=0}^{h-1}|e_{n+i}|+2\mathbf1_{\{b_n\ne b_{n+h}\}} |s_n| .
\]
À chaque désaccord, choisissons un témoin \(m\in[n,n+h]\) de (1). Le membre de gauche vaut alors \(|s_{n+h}+\eta^h s_n|\). On télescope jusqu'à \(m\), puis depuis \(m\) avec l'autre signe. Précisément, en posant \(k=m-n\),
\[
 s_{n+h}+\eta^h s_n=(s_{n+h}-\eta^{h-k}s_m)
          -\eta^{h-k}(s_m-\eta^k s_n)+2\eta^{h-k}s_m.
\]
Le majorant est donc \(\sum_{i<h}|e_{n+i}|+2|s_m|\), avec chaque écart compté une seule fois. Un centre \(m\) ne peut servir que \(h+1\) fois. Pour
\[
 F_N=\sum_{n<N}|e_n|^2,\qquad
 B_N=\sum_{\substack{d-1\le n<N\\H_d(n)\ {\rm impair}}}|s_n|^2,
\]
Minkowski donne ainsi
\[
 \left(\sum_{n<N}|t_{n+h}-(\chi\eta)^h t_n|^2\right)^{1/2}
 \le h\sqrt{F_N+O_h(1)}+
       2\sqrt{h+1}\sqrt{B_N+O_d(1)}. \tag{2}
\]
Les termes de bord sont bornés car \(|s_n|\le1\) et \(h,d\) sont fixés. Lorsque \(r_n\to0\), la différence de sinus à gauche est \((\pi+o(1))w_n\) avec
\[
 w_n=r_{n+h}-(\chi\eta)^h r_n
    =\lambda(\theta^h-(\chi\eta)^h)\theta^n
       -[a_{n+h}-(\chi\eta)^h a_n] .
\]
L'équivalence multiplicative résulte du théorème des accroissements finis et de l'imparité du sinus, y compris si les deux petites phases sont presque égales. Le multiplicateur est non nul puisque \(\theta>1\). Les conditions 2 et 3 imposent donc \(w\in\ell^2\). Le théorème quadratique de Pisot rend \(\theta\) de Pisot. Comme les restes du multiplicateur **initial** \(\lambda\) tendent vers zéro, la classification publiée donne leur décroissance géométrique et la convergence absolue à \(y\). Réciproquement, \(\sum |s_n|<\infty\) entraîne les trois conditions, pour tout \(d\).

## Masse imposée à chaque ordre

**Déduction sur papier.** Pour \(\theta\) transcendant et \(r_n\to0\), mettons \(c_\theta=1/(\theta^4\log25)\). La [borne en double logarithme](Energie-double-logarithme.md) appliquée au multiplicateur de \(w\) donne \(\liminf_N\sum_{n<N}w_n^2/\log\log N\ge c_\theta\). En combinant cette borne avec (2) et Cauchy–Schwarz, on obtient
\[
 \liminf_{N\to\infty}\frac{F_N+B_N}{\log\log N}
 \ \ge\ \frac{\pi^2c_\theta}{h^2+4(h+1)}.
\]
Si \(F_N=o(\log\log N)\), alors, pour **chaque** ordre fixé,
\[
 \liminf_{N\to\infty}\frac{B_N}{\log\log N}
 \ \ge\ \frac{\pi^2}{4(h_d+1)\theta^4\log25}. \tag{3}
\]
Ces conclusions s'appliquent aux progressions \(n=pk+i\) en prenant le déterminant des arrondis de **la progression**, la base \(\theta^p\), le multiplicateur \(\lambda\theta^i\), et le signe de comparaison \(\eta^p\). En effet, sur des blocs disjoints de \(p\) indices, \(\sum_{k<K}|s_{p(k+1)+i}-\eta^p s_{pk+i}|^2\le p F_{pK+i}\). Le facteur global \(\chi^i\) ne change aucune norme.

Il y a également une conséquence de comptage. Sous les hypothèses de (3), le nombre de centres impairs avant \(N\), divisé par \(\log\log N\), tend vers \(+\infty\). En effet, sur toute queue on peut majorer \(|s_n|^2\) par une constante arbitrairement petite. Si, de plus, \(C=\limsup_n\sqrt n\,|s_n|\) est fini et strictement positif, et si \(\sum_{n\in I_j}|e_n|^2\to0\) pour \(I_j=[2^j,2^{j+1})\cap\mathbb N\), alors
\[
 \limsup_j\frac{\#\{n\in I_j:H_d(n)\ {\rm impair}\}}{2^j}
       \ \ge\ \frac{\pi^2}{12(h_d+1)\theta^4 C^2}.
\]
En effet, (2) s'applique sur \(I_j\), avec des erreurs de bord \(o(1)\). La [borne de Hankel sur les blocs dyadiques](Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe) appliquée à \(w\) donne \(\limsup_j\sum_{I_j}w_n^2\ge 1/(3\theta^4)\). Sur \(I_j\) on a \(|s_n|^2\le(C+o(1))^2/2^j\). Ce résultat dyadique utilise uniquement la borne de Hankel sur un bloc et vaut indépendamment de l'hypothèse cumulative de (3).

## Lire le signe du reste sur un déterminant entier

**Déduction sur papier.** Prenons \(\lambda>0\). Supposons que \(u_n=|r_n|\) décroisse vers zéro et que les restes ne soient pas finalement nuls. Fixons \(h_0\ge1\) tel que \(\theta^{h_0}>1+\sqrt2\). Il existe un \(N\) tel que, simultanément pour tout \(n\ge N\) et tout \(h\ge h_0\),
\[
 \operatorname{sgn}(a_n a_{n+2h}-a_{n+h}^2)
 =-\operatorname{sgn}(r_n). \tag{4}
\]
En effet, \(u_n>0\) sur la queue. Pour \(t=\theta^h\) et \(Q_n=a_{n+h}/a_n\), l'identité \(a_n(Q_n-t)=t r_n-r_{n+h}\) donne
\[
 (t-1)u_n/a_n\le |Q_n-t|\le(t+1)u_n/a_n,\qquad
 \operatorname{sgn}(Q_n-t)=\operatorname{sgn} r_n.
\]
On a \(a_{n+h}/a_n=t(1+o(1))\), uniformément en \(h\ge1\), car \(a_j/(\lambda\theta^j)\to1\). Comme \(t_0=\theta^{h_0}>(t_0+1)/(t_0-1)\) et que cette dernière fonction de \(t_0\) est décroissante, on a finalement \(a_{n+h}/a_n>(t+1)/(t-1)\) pour tous les \(h\ge h_0\). La majoration au rang \(n+h\) implique alors \(|Q_{n+h}-t|<|Q_n-t|\). Le déterminant a le signe de \(Q_{n+h}-Q_n\), ce qui donne (4).

Sous cette hypothèse de décroissance, l'alternance stricte des sinus à l'ordonnée **initiale** équivaut donc à la constance finale du signe de
\[
              (-\chi)^n(-1)^{a_n}(a_n a_{n+2h}-a_{n+h}^2)
\]
pour un seul pas fixé au-dessus du seuil. Deux signes opposés au même rang pour des pas \(h,k\ge h_0\), à des rangs arbitrairement grands, excluraient déjà la décroissance des modules.

**Vérifié en Lean 4.34.1.** `Pisot.odd_hankel_minor_of_ne_mod_two` établit l'implication locale sur quatre entiers à l'ordre deux. `Pisot.hankel_minor_eq_of_step` donne l'identité \(ac-b^2=a(tv-w)-b(tu-v)\) sous \(b-ta=tu-v,\ c-tb=tv-w\). `Pisot.mul_hankel_minor_neg_of_ratio_gt` donne \(u(ac-b^2)<0\) si \(a,b>0,\ u\ne0,\ |v|,|w|\le|u|,\ t>1,\ b/a>(t+1)/(t-1)\) sous les mêmes relations. Le seuil uniforme en \(h\), le lemme à tout ordre et les critères de sommabilité sont démontrés sur papier. [Énoncés Lean](Pisot.lean)

Le **transfert de sommabilité quadratique à l'ordre deux** est lui-même compilé sous le nom `Pisot.summable_sq_parity_sign_add_of_hankel_minors`. Pour des entiers \(a_n\), des réels \(v_n\), un pas \(h\) et \(\eta=\pm1\), si \(v_{n+h}+\eta v_n\) est de carré sommable et si \(\sum v_{n+h}^2\) aux centres des mineurs impairs \(a_na_{n+2h}-a_{n+h}^2\) est finie, alors \((-1)^{a_{n+h}}v_{n+h}+\eta(-1)^{a_n}v_n\) est de carré sommable. En prenant \(h=1,\ v=s\), le signe \(\chi^n\) se traite par l'imparité du sinus. Le dernier recours au théorème arithmétique de Pisot et la classification des multiplicateurs sont sur papier. [Preuve Lean](Pisot.lean)

### Calcul exact sur le germe \(E(14,23)\)

Considérons les entiers de la récurrence d'arrondi issue de \(a_0=14,a_1=23\). Pour **tout** \(\theta\) dans l'intervalle rationnel \(J=[1{,}65275789,1{,}65275790]\) qui contient le rapport de ce germe et **tout** \(\lambda\in\mathbb R\), posons \(r_n=\lambda\theta^n-a_n\). Le calcul certifie \(6\,206\) rangs distincts dans \([512,32768)\) auxquels
\[
        \max(|r_{n+2}|,|r_{n+4}|,|r_{n+8}|)
        >\tfrac{23}{20}|r_n|. \tag{5}
\]
À **5 441** de ces rangs, le membre de gauche dépasse même \(\tfrac{23}{20}|r_n|+\tfrac1{100}\). Les entiers sont ceux du germe, sans hypothèse sur le choix du plus proche entier pour les paramètres arbitraires de cet énoncé. [Encadrement du rapport](Crible-energie-Pisot.md)

| Bloc de départ | Nombre certifié pour (5) | Dont avec marge \(1/100\) | Premier rang avec marge |
|---|---:|---:|---:|
| \([512,1024)\) | 87 | 81 | 517 |
| \([1024,2048)\) | 195 | 169 | 1033 |
| \([2048,4096)\) | 388 | 329 | 2054 |
| \([4096,8192)\) | 803 | 686 | 4098 |
| \([8192,16384)\) | 1 547 | 1 368 | 8195 |
| \([16384,32768)\) | 3 186 | 2 808 | 16407 |

**Justification du certificat.** Les deux mineurs \(D_{n,h}=a_na_{n+2h}-a_{n+h}^2\), \(h=2,4\), ont des signes strictement opposés à ces rangs. Si \(u=r_n\ne0\), choisissons celui de même signe que \(u\). Écrivons \(a=a_n,\ b=a_{n+h},\ c=a_{n+2h},\ v=r_{n+h},\ w=r_{n+2h},\ t=\theta^h,\ M=\max(|v|,|w|)\). L'identité \(D_{n,h}=a(tv-w)-b(tu-v)\) implique
\[
      0<|D_{n,h}|\le [a(t+1)+b]\,M-bt|u|.
\]
Les deux rapports \(a_{n+h}/a_n\) et les deux valeurs de \(t\) dépassent \(273/100\). La fonction \(tq/(t+q+1)\) étant croissante en \(t,q>0\), on obtient
\[
 M>\frac{(273/100)^2}{2(273/100)+1}|u|>\frac{23}{20}|u|.
\]
Si \(u=0\), l'annulation des trois restes suivants de (5) annulerait les deux mineurs, ce qui exclut ce cas d'égalité. Pour la marge additive, le crible vérifie en plus \(100|D_{n,2}|>4a_n+a_{n+2}\) et \(100|D_{n,4}|>9a_n+a_{n+4}\). Comme \(\theta<5/3\), on a \(\theta^2<3,\ \theta^4<8\). Chacune des deux fractions \(|D_{n,h}|/[a_n(t+1)+a_{n+h}]\) dépasse donc \(1/100\). On conserve ce terme dans l'inégalité pour \(M\), y compris pour \(u=0\) où l'on utilise directement l'identité. Le calcul utilise des entiers et des comparaisons rationnelles.

La persistance des remontées multiplicatives à des rangs arbitrairement grands exclurait la décroissance finale des modules. **La persistance de la marge additive** exclurait \(r_n\to0\) pour ces mêmes entiers, puisqu'un reste à un des trois rangs témoins dépasserait \(1/100\) en valeur absolue. La fréquence sur les six blocs calculés ne démontre ni l'une ni l'autre persistance.

Depuis le dossier Pisot, la commande `python3 cribler_remontees.py` reproduit le tableau. [Programme](cribler_remontees.py)

## Classification de l'alternance aux bases algébriques

Fixons un signe \(\chi\) et une base algébrique \(\theta>1\). La question dans ce paragraphe est l'existence de \(y\ne0\) tel que \(s_n\to0\) et que les signes alternent strictement sur une queue. Voici la classification sur papier :

- Si \(\theta\) n'est pas de Pisot, il n'y a pas d'ordonnée admissible. Si \(\theta\) est un entier, les termes d'une orbite admissible sont finalement nuls.
- Pour un nombre de Pisot de degré \(d\ge2\), il faut qu'un conjugué **réel** \(\gamma\ne\theta\) atteigne le module maximal \(\rho\) des conjugués autres que \(\theta\). Il est alors le seul à ce module. Pour le signe \(\chi\) prescrit, une ordonnée d'alternance existe exactement lorsque
\[
      \chi\,\operatorname{sgn}(\gamma)=-1
      \quad\text{ou}\quad
      (X+1)^2\mid P(X)\pmod 2 ,
\]
où \(P\) est le polynôme minimal de \(\theta\). Dans les cas d'alternance, les modules sont automatiquement finalement décroissants et \(|s_{n+1}|/|s_n|\to|\gamma|<1\).

**Preuve.** Pour un multiplicateur admissible \(\lambda\), les théorèmes publiés donnent \(\lambda\in\mathbb Q(\theta)\) et, sur une queue, \(a_n=\operatorname{Tr}(\lambda\theta^n)\in\mathbb Z\). Ainsi \(r_n=-\sum_{\zeta\ne\theta}\lambda_\zeta\zeta^n\), où \(\lambda_\zeta\ne0\) est l'image de \(\lambda\) par le plongement \(\theta\mapsto\zeta\). Les traces suivent la récurrence \(P\), donc leur parité est finalement périodique. Si les signes de \(s_n\) alternent, les restes ont un signe fixe sur une progression de pas pair \(q\) multiple de cette période. [Kwapisz, théorèmes 1 et 2 et formule de trace](https://doi.org/10.4153/CMB-2006-010-9) · [Dubickas, théorème 2, pour l'approche d'un seul côté](https://www.dml.cz/bitstream/handle/10338.dmlcz/107991/ArchMathRetro_042-2006-2_6.pdf#page=3)

Deux conjugués distincts n'ont jamais des puissances positives de même exposant égales. Sinon un automorphisme du corps de décomposition envoyant le premier sur \(\theta\) contredirait la stricte domination de \(\theta\) en module. Si tous les modes dominants du reste sont non réels, la suite \(r_{qk+j}/\rho^{qk+j}\) est, à \(o(1)\) près, une somme trigonométrique réelle \(T_k\) de fréquences \((\zeta/\rho)^q\) distinctes. Aucune n'est \(1\), car \(\zeta^q=\bar\zeta^q\) s'ensuivrait. Les moyennes géométriques donnent donc une moyenne de Cesàro nulle pour \(T_k\) et strictement positive pour \(|T_k|^2\). Le signe fixe du reste rendrait, après changement global de signe, la partie négative de \(T_k\) tendante vers zéro. Sa moyenne absolue, puis la moyenne de son carré par bornitude, tendraient vers zéro. Cette contradiction impose un conjugué réel \(\gamma\) au module \(\rho\). Un autre conjugué \(\zeta\) du même module donnerait \(\gamma^2=\zeta\bar\zeta\). Après un automorphisme envoyant \(\gamma\) sur \(\theta\), les deux facteurs de droite auraient un module strictement inférieur à \(\theta\), ce qui est impossible.

Ainsi \(r_n\sim-\lambda_\gamma\gamma^n\). À un facteur de signe constant près, le signe de \(s_n\) est \((\chi\,\operatorname{sgn}\gamma)^n(-1)^{a_n}\). Si \(\chi\,\operatorname{sgn}\gamma=-1\), prendre \(\lambda=2\) donne des traces paires. Sinon il faut une parité des traces de la forme \(n+c\bmod2\). Son annulation par \(P(S)\) équivaut à \(P(1)=P'(1)=0\bmod2\), puisque \(P(S)(n+c)=P(1)(n+c)+P'(1)\) dans \(\mathbb F_2\). Réciproquement, la non-dégénérescence de la forme trace permet de prescrire les \(d\) premiers entiers \(\operatorname{Tr}(\lambda\theta^j)=j\bmod2\), choisis dans \(\{0,1\}\), pour \(0\le j<d\). Cette prescription donne \(\lambda\ne0\). La récurrence conserve l'intégralité des traces et la parité demandée, et la décroissance des autres modes rend \(\lambda\) admissible.

Par exemple \(\theta=2+\sqrt3\), \(\gamma=2-\sqrt3\), \(x=\theta\) et \(\lambda=1/(2\sqrt3)\) donnent \(a_n=(\theta^n-\gamma^n)/(2\sqrt3)\equiv n\bmod2\) et \(r_n=\lambda\gamma^n>0\). Les sinus à \(\pi\lambda\) alternent. À \(2\pi\lambda\), tous les termes sont positifs.

## Fréquence des réussites sur des fenêtres finies

Fixons une base transcendante \(\theta>1\) et un signe \(\chi\). Pour presque tout multiplicateur réel \(\lambda\), une seule orbite réalise la propriété suivante simultanément pour chaque longueur \(L\ge1\), chaque mot de parités prescrit, chaque orientation initiale des signes et chaque \(0<\delta\le1/2\). Les rangs de départ \(n\) pour lesquels :

- les arrondis \(a_n,\ldots,a_{n+L-1}\) ont les parités prescrites,
- \(\delta>|r_n|>|r_{n+1}|>\cdots>|r_{n+L-1}|>0\),
- les sinus \(s_n,\ldots,s_{n+L-1}\) alternent avec l'orientation prescrite,

ont une densité naturelle égale à
\[
                    \frac{(\delta/2)^L}{L!}. \tag{6}
\]
La même densité relative vaut sur chaque progression des rangs de départ. Sur ces mêmes orbites, \(\limsup_n |r_n|=1/2\).

L'ingrédient publié assure l'équirépartition métrique de toute suite de fréquences réelles uniformément séparées. [Théorème de Weyl et démonstration, théorème 2.2](https://link.springer.com/article/10.1007/s40687-026-00647-6)

**Preuve.** Pour chaque caractère entier \(m=(m_j)_{j<L}\ne0\) et chaque progression \(n=a+qk\), les réels \(c_k=\theta^{a+qk}\sum_{j<L}m_j\theta^j/2\) sont uniformément séparés, puisque le coefficient polynomial est non nul. Le théorème métrique de Weyl rend \(\lambda c_k\) équiréparti modulo \(1\) pour presque tout \(\lambda\). Par intersection dénombrable et par le critère de Weyl, les vecteurs \((\lambda\theta^{n+j}\bmod2)_{j<L}\) sont équirépartis dans \((\mathbb R/2\mathbb Z)^L\) sur toutes les progressions. Une fois la parité de \(n\) fixée, le mot et l'orientation prescrivent le côté de chaque entier. Dans ces coordonnées, la condition sur les modules découpe le simplexe \(0<t_{L-1}<\cdots<t_0<\delta\), de volume \(\delta^L/L!\). La mesure de Haar le divise par \(2^L\), et sa frontière est de mesure nulle. Si nécessaire on réunit les deux parités de départ. Le cas \(L=1\) de l'équirépartition donne la limite supérieure \(1/2\). Ainsi des fenêtres de longueur arbitraire peuvent satisfaire toutes ces conditions au sein d'une même véritable progression géométrique alors que son terme sinusoïdal ne tend pas vers zéro. [Kuipers–Niederreiter, chap. 1, corollaire 4.3 et théorème 6.2](https://math.rice.edu/~michael/teaching/426_Spr14/Kuipers_Nied_UD.pdf)
