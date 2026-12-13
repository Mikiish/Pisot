# Ordonnées binaires et rang de Cauchy

Soient \(\theta>1\) transcendant, \(\chi\in\{-1,1\}\), \(x=\chi\theta\) et \(y=\pi\lambda\), où \(\lambda\ne0\) vérifie \(\|\lambda\theta^n\|_{\mathbb Z}\to0\). Écrivons \(\lambda\theta^n=a_n+r_n\) avec \(a_n\) entier le plus proche. Pour \(D\ge1\), considérons les \(2^D\) ordonnées

\[
 Y_D=y\left(1+\sum_{j=1}^D\varepsilon_j x^j\right),\qquad \varepsilon_j\in\{-1,1\}.
\]

On les compte uniformément en prenant les signes indépendants et équiprobables. Elles sont distinctes et non nulles par transcendance. Chacune donne un terme \(\sin(Y_D x^n)\) qui tend vers zéro lorsque \(n\to\infty\), puisque \(Y_Dx^n/\pi\) est une combinaison entière finie des \(\lambda\theta^{n+j}\). Les résultats ci-dessous sont des déductions sur papier.

## Loi de phase à rang mobile

Fixons une longueur \(L\ge1\). La loi des phases

\[
 \big(Y_Dx^{M+i}\bmod 2\pi\big)_{0\le i<L}
\]

tend vers la probabilité de Haar sur \((\mathbb R/2\pi\mathbb Z)^L\), uniformément pour \(0\le M\le m_D\), dans chacun des deux régimes suivants.

- Sans hypothèse de vitesse sur \(r_n\), on peut prendre \(m_D=O(\log\log D)\).
- Si \(r_n=O(n^{-1/2})\), on peut prendre tout \(m_D=o(D)\).

Pour un caractère \(k=(k_i)_{0\le i<L}\in\mathbb Z^L\setminus\{0\}\), posons \(A=y\sum_{i<L}k_i x^i\), non nul par transcendance. Son coefficient de Fourier vaut

\[
 e^{iAx^M}\prod_{j=1}^D\cos(Ax^{M+j}).
\]

Avec \(e_A(n)=\|(A/\pi)\theta^n\|_{\mathbb Z}\), on a \(\sin^2(\pi t)\ge4\|t\|_{\mathbb Z}^2\) et donc \(|\cos(\pi t)|\le\exp(-2\|t\|_{\mathbb Z}^2)\). Le module du coefficient est au plus

\[
 \exp\left(-2\sum_{M<n\le M+D}e_A(n)^2\right). \tag{1}
\]

La somme porte sur l'intervalle de rangs translaté. Le multiplicateur \(A/\pi\) est une combinaison entière finie des \(\lambda\theta^i\), avec des signes \(\chi^i\). En particulier \(e_A(n)\to0\) et, sous l'hypothèse critique sur \(r\), \(e_A(n)=O_A(n^{-1/2})\).

Sans hypothèse de vitesse, posons \(E_A(N)=\sum_{n<N}e_A(n)^2\). La minoration en double logarithme donne \(E_A(D+1)\ge c_A\log\log(D+1)\) à partir d'un certain rang. Puisque \(e_A(n)\to0\), on a \(E_A(N)=o(N)\). Uniformément pour \(M\le m_D=O(\log\log D)\), la somme dans (1) est donc au moins \(E_A(D+1)-E_A(M+1)\ge(c_A-o(1))\log\log D\). [Minoration de l'énergie](Energie-double-logarithme.md)

Au taux critique, il existe \(B_A>1\), \(\delta_A>0\) et un rang \(T_A\) tels que \(\sum_{t\le n<\lfloor B_A t\rfloor}e_A(n)^2\ge\delta_A\) pour chaque entier \(t\ge T_A\). À partir de \(t_0=\max(M+1,T_A)\), juxtaposons ces blocs en posant \(t_{i+1}=\lfloor B_A t_i\rfloor\). On peut agrandir \(T_A\) pour que les \(t_i\) croissent strictement. Comme \(t_j\le B_A^jt_0\), au moins \(\lfloor\log((M+D+1)/t_0)/\log B_A\rfloor\) de ces blocs sont entièrement contenus dans \(M<n\le M+D\) lorsque \(t_0\le M+D+1\). Ce nombre tend vers l'infini uniformément pour \(M\le m_D=o(D)\). [Localisation au taux critique, formule (4)](Energie-sur-chaque-queue.md#localisation-au-taux-critique-et-série-signée)

Ainsi chaque coefficient non trivial tend uniformément vers zéro. L'approximation uniforme des fonctions continues par les polynômes trigonométriques donne la convergence annoncée. Elle donne aussi la convergence des probabilités des ensembles dont le bord a mesure de Haar nulle, par encadrement avec des fonctions continues. Pour un rang \(M\) fixe, la divergence de l'énergie dans (1) suit déjà du théorème quadratique de Pisot. [Pisot, chap. IV, pp. 237–238](https://www.numdam.org/article/ASNSP_1938_2_7_3-4_205_0.pdf#page=35)

## Proportion d'ordonnées qui passent un test de queue

Pour \(M\ge0\), définissons

\[
\begin{aligned}
 T_D(M)&=\sup_{n\ge M}|\sin(Y_Dx^n)|,\\
 \Omega_D(M)&=\sup_{M\le u<v}\left|\sum_{u\le n<v}\sin(Y_Dx^n)\right|.
\end{aligned}
\]

Dans chacun des régimes pour \(m_D\) ci-dessus, pour chaque \(0<\rho<1\) et chaque \(H\ge0\) fini,

\[
 \sup_{0\le M\le m_D}\Pr(T_D(M)\le\rho)\longrightarrow0,\qquad
 \sup_{0\le M\le m_D}\Pr(\Omega_D(M)\le H)\longrightarrow0. \tag{2}
\]

En effet, le test sur \(T_D(M)\) impose la même borne aux \(L\) termes à partir de \(M\). La limite supérieure de sa probabilité est donc au plus \((2\arcsin(\rho)/\pi)^L\) par la loi de phase. Pour \(\Omega_D(M)\), retenons la seule somme sur \([M,M+L)\). Sa loi limite est celle d'une somme de \(L\) sinus de phases indépendantes uniformes. Cette loi est sans atomes. Chaque sinus a moyenne nulle et variance \(1/2\). Par le théorème central limite, la probabilité que leur somme reste dans \([-H,H]\) tend vers zéro lorsque \(L\to\infty\). On fait tendre \(D\) vers l'infini avec \(L\) fixé, puis \(L\) vers l'infini dans les deux arguments.

## Une borne opposée pour les termes à des rangs plus élevés

Supposons \(|r_n|\le C/\sqrt n\) sur la queue, avec \(C>0\). Pour \(0<\rho<1\) fixé, posons \(c=\rho^2/(8\pi^2 C^2)\). Pour tout \(D\ge1\) et tout \(M\) assez grand en fonction de l'orbite et de \(\rho\),

\[
 \Pr(T_D(M)>\rho)\le 2(1+D/c)e^{-cM/D}. \tag{3}
\]

En particulier, si \(M/(D\log D)\to\infty\), la proportion des ordonnées vérifiant \(T_D(M)\le\rho\) tend vers un. La borne donne la même conclusion pour \(M\ge K D\log D\) avec \(K>1/c\). Pour un même tirage des signes et une suite de rangs \(M_D/(D\log D)\to\infty\), les bornes (3) sont même sommables en \(D\) à \(\rho\) fixé. Le lemme de Borel–Cantelli, appliqué à une suite de seuils \(\rho\downarrow0\), donne \(T_D(M_D)\to0\) presque sûrement.

En effet, les parties entières ne changent que le signe du sinus. On a

\[
 |\sin(Y_Dx^n)|\le\pi\left|r_n+\sum_{j=1}^D\varepsilon_j\chi^j r_{n+j}\right|.
\]

Prenons \(M\) tel que \(|r_n|\le\rho/(2\pi)\) pour \(n\ge M\). La somme aléatoire centrée à droite a somme des carrés des coefficients au plus \(C^2D/n\). L'inégalité de Hoeffding donne une probabilité au plus \(2e^{-cn/D}\) de dépasser \(\rho/(2\pi)\) en module. La somme de ces bornes sur tous \(n\ge M\) est \(2e^{-cM/D}/(1-e^{-c/D})\), qui donne (3) puisque \(1-e^{-t}\ge t/(1+t)\) pour \(t>0\).

La minoration du maximum bernoullien sur les fenêtres de restes donne la réciproque. Si \(T_D(M_D)\to0\) en probabilité, alors \(M_D/(D\log D)\to\infty\). Ainsi, sous l'hypothèse critique, la même condition sur les rangs déterministes caractérise la convergence en probabilité et la convergence presque sûre de \(T_D(M_D)\) vers zéro pour le tirage par préfixes. [Seuil des excursions aléatoires](Seuil-des-excursions-aleatoires.md)

## Un même tirage et des visites répétées

Prenons une seule suite de signes indépendants équiprobables \((\varepsilon_j)_{j\ge1}\) et formons \(Y_D\) par ses préfixes. Avec probabilité un, pour tout couple \((\theta,\lambda)\) répondant aux hypothèses, pour les deux choix de \(\chi\), pour tout bloc fini \([M,M+L)\) et toute boîte ouverte non vide de phases sur ce bloc, il existe une infinité de degrés \(D\) où le vecteur des phases de \(Y_D\) appartient à cette boîte.

Pour un couple, un signe, un bloc et une boîte fixés, choisissons une fonction continue \(f\) à valeurs dans \([0,1]\), supportée dans la boîte et d'intégrale de Haar \(p>0\). Conditionnellement aux signes jusqu'au degré \(d\), le futur vecteur au degré \(D>d\) est une translation du vecteur formé avec les seuls signes d'indices \(d<j\le D\). Pour chaque caractère non trivial, son coefficient de Fourier est le produit correspondant avec \(d<j\le D\) dans (1). À \(d\) fixé, ce produit tend vers zéro quand \(D\to\infty\) par le critère quadratique. L'intégrale de \(f\) contre la loi de l'incrément tend vers \(p\) uniformément en toute translation. En effet, pour un polynôme trigonométrique qui approche uniformément \(f\), la translation ne change que les phases des coefficients non constants. On peut ainsi choisir des degrés déterministes \(d_1<d_2<\cdots\) pour lesquels la probabilité conditionnelle d'une visite au degré \(d_{j+1}\) sachant les signes jusqu'à \(d_j\) est au moins \(p/2\). En itérant cette estimation, la probabilité d'éviter la boîte sur \(q\) degrés successifs ainsi choisis est au plus \((1-p/2)^q\). Il y a donc des visites après chaque rang de degré presque sûrement.

Le même argument fonctionne pour une suite de rangs \(M_D\) fixée d'avance et vérifiant l'un des régimes de la loi de phase à rang mobile. En effet, pour chaque \(d\) fixé, retirer les \(d\) premiers termes de la somme d'énergie dans (1) retranche au plus \(d/4\). Le coefficient de l'incrément tend encore vers zéro pour le bloc \([M_D,M_D+L)\).

Pour passer à tous les couples, rappelons pourquoi ils forment un ensemble dénombrable. L'identité

\[
 a_{n+1}^2-a_na_{n+2}
 =\lambda\theta^n(r_{n+2}-2\theta r_{n+1}+\theta^2r_n)
  +r_{n+1}^2-r_nr_{n+2}
\]

et \(a_n/(\lambda\theta^n)\to1\) donnent \(a_{n+1}^2/a_n-a_{n+2}\to0\). À partir d'un rang \(N\), chaque \(a_{n+2}\) est l'entier le plus proche de \(a_{n+1}^2/a_n\). Le triplet entier \((N,a_N,a_{N+1})\) fixe alors la queue. Les limites \(a_{n+1}/a_n\to\theta\) et \(a_n/\theta^n\to\lambda\) identifient le couple. On intersecte les événements de probabilité un sur ces couples, les deux signes, les blocs finis et une base dénombrable de boîtes du tore.

Par exemple, pour tout rang \(M\) et tout \(H>0\), prenons \(L>2H\) et une boîte où les \(L\) sinus dépassent \(1/2\). Presque sûrement, des préfixes de degrés arbitrairement grands donnent une somme sur \([M,M+L)\) supérieure à \(H\). La boîte où tous les sinus sont inférieurs à \(-1/2\) donne les excursions négatives.

## Portée et lien avec les sous-séries

La méthode de Fourier par produit de facteurs indépendants, la loi de phase pour des sommes vectorielles de restes et le mélange conditionnel figurent déjà dans le test par sous-série. Ici on les applique à des variations polynomiales de l'ordonnée, en gardant tous les termes de la série à chaque ordonnée obtenue. Les bornes d'énergie sur des intervalles translatés permettent de déplacer le départ du test avec le degré. [Test par sous-série, section sur le tirage indépendant](Test-par-sous-serie.md#un-tirage-indépendant-sur-toutes-les-progressions)

Dans (2) et dans les visites répétées, l'ordonnée varie avec le degré. Pour chaque degré fixé, les termes tendent vers zéro. La convergence en ordre naturel de la série à \(y\), ou à l'une de ces ordonnées, reste ouverte dans le cas transcendant hypothétique. La borne (3) porte seulement sur les termes.
