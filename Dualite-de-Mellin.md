# Une représentation de Fourier de la série à l'ordonnée initiale

Soient \(\theta>1,\ \chi\in\{1,-1\},\ x=\chi\theta,\ y\ne0\). Posons \(L=\log\theta,\ v=\log|y|,\ T_n=e^v\theta^n\). Par imparité on traite \(y>0\). Ajouter les indices \(n<0\) à \(\sum_n\chi^n\sin T_n\) ajoute une série absolument convergente.

Hardy et Littlewood donnent en 1916, p. 584, formule (2.1), une transformation de la somme des exponentielles amorties sur une progression géométrique en une série à coefficients Gamma. Le cas critique a fait l'objet d'une correction au §5 de leur article de 1917, notamment au sujet de la bornitude. Les déductions ci-dessous concernent la projection réelle et les deux signes de la base. Elles sont établies sur papier. [Hardy et Littlewood, 1916](https://doi.org/10.1073/pnas.2.10.583) · [Correction, 1917, p. 87](https://doi.org/10.1073/pnas.3.2.84)

## Le critère radial

Prenons \(\alpha=0\) pour \(\chi=1\), \(\alpha=1/2\) pour \(\chi=-1\), et \(\Lambda=(2\pi/L)(\mathbb Z+\alpha)\). Définissons
\[
 c(t)=\frac{\Gamma(-it)}{iL}\sinh(\pi t/2)\quad(t\ne0),\qquad
 c(0)=\frac{\pi}{2L},\qquad
 U_\delta(v)=\sum_{t\in\Lambda}e^{-\delta |t|}c(t)e^{itv}.
\]
Le mode nul intervient seulement lorsque \(\chi=1\). Les fréquences opposées sont conjuguées. La série d'origine converge à \(y\) si et seulement si \(U_\delta(v)\) a une limite finie quand \(\delta\downarrow0\). Dans ce cas cette limite est la somme bilatérale pour \(|y|\).

**Calcul du multiplicateur.** La fonction
\[
 F_\epsilon(v)=\sum_{n\in\mathbb Z}\chi^n e^{-\epsilon T_n}\sin T_n,\qquad \epsilon>0,
\]
vérifie \(F_\epsilon(v+L)=\chi F_\epsilon(v)\). Son coefficient en \(t\in\Lambda\) s'obtient en dépliant l'intégrale sur une période de longueur \(L\) avec le facteur \(e^{-itv}\), puis en posant \(u=e^v\). Il vaut \(L^{-1}\int_0^\infty e^{-\epsilon u}\sin(u)\,u^{-it-1}\,du\). On évalue d'abord la transformée en \(s\) pour \(\Re s>0\) par différence des deux intégrales Gamma aux paramètres \(\epsilon\mp i\). La différence analytique se prolonge à \(\Re s>-1\). En \(s=-it\), avec \(\delta=\arctan\epsilon,\ \rho=\sqrt{1+\epsilon^2}\), on trouve
\[
 c_\epsilon(t)=\rho^{it}\frac{\Gamma(-it)}{iL}\sinh((\pi/2-\delta)t),
 \qquad c_\epsilon(0)=(\pi/2-\delta)/L .
\]
La formule de réflexion donne \(|c(t)|^2=\pi\tanh(\pi|t|/2)/(2L^2|t|)\). Pour \(s=|t|>0\), le rapport des sinus hyperboliques vaut
\[
 e^{-\delta s}\frac{1-e^{-(\pi-2\delta)s}}{1-e^{-\pi s}}.
\]
Remplacer la fraction par \(1\) coûte \(O_\theta(\delta)\) après sommation, par la décroissance exponentielle du numérateur de l'erreur et l'espacement des fréquences. Remplacer \(\rho^{it}\) par \(1\) coûte \(O_\theta(\delta^2\sum_{t\ne0}|t|^{1/2}e^{-\delta|t|})=O_\theta(\sqrt\delta)\). Par conséquent, uniformément en \(v\),
\[
 |F_{\tan\delta}(v)-U_\delta(v)|=O_\theta(\sqrt\delta). \tag{1}
\]

**Passage aux sommes ordinaires.** Le théorème des grands indices de Hardy et Littlewood s'applique puisque le rapport des exposants successifs est \(\theta>1\). Voici une preuve directe de ce cas à coefficients bornés. [Hardy et Littlewood, 1926](https://doi.org/10.1112/plms/s2-25.1.219) · [Énoncé rappelé par Rudin, p. 434](https://artefacts-discovery.researcher.life/full_text/DA-2/e6/e6950e9b6a273f07a9686bc7aefc6222/full_text/4bcb6de0ee2650abf61e55d060629e43.pdf#page=1)

Soit \((d_n)_{n\ge0}\) une suite complexe bornée. Écrivons \(A(s)=\sum_{n\ge0}d_ne^{-s\theta^n}\). Supposons que \(A\) admette une limite finie en \(0^+\). De toute suite \(N_j\to\infty\) on extrait une sous-suite telle que \(d_{N_j+k}\to D_k\) pour chaque entier \(k\). Pour \(s,t>0\), la différence \(A(s\theta^{-N_j})-A(t\theta^{-N_j})\) tend vers zéro. Les différences des poids sont dominées par une suite bilatérale sommable, en \(O(\theta^k)\) à gauche et à décroissance doublement exponentielle à droite. Il vient
\[
 \sum_{k\in\mathbb Z}D_k(e^{-s\theta^k}-e^{-t\theta^k})=0.
\]
La dérivation locale uniforme en \(s>0\) donne \(\sum_k D_k\theta^k e^{-s\theta^k}=0\). Pour \(s=1+j,\ j\in\mathbb N\), il s'agit des moments de la mesure finie \(\sum_k D_k\theta^k e^{-\theta^k}\delta_{\exp(-\theta^k)}\) sur \([0,1]\). La densité des polynômes entraîne sa nullité. Les atomes sont distincts, donc \(D_k=0\), en particulier \(d_n\to0\).

Pour \(1\le t\le\theta\), les suites \(e^{-t\theta^k}-{\bf1}_{k\le0}\) ont un majorant commun dans \(\ell^1(\mathbb Z)\). Dès que \(d_n\to0\), on a donc
\[
 \sup_{1\le t\le\theta}\left|A(t\theta^{-N})-\sum_{n=0}^N d_n\right|\longrightarrow0 .
\]
Cela achève l'implication et donne directement sa réciproque. On l'applique à \(d_n=\chi^n\sin T_n\), avec la queue \(n<0\) traitée par convergence dominée, puis on utilise (1).

## Les coupures ordinaires

Les coupures symétriques \(S_K(v)=\sum_{|t|\le K}c(t)e^{itv}\) ont un comportement différent selon leur position relativement à \(T_n\). On peut voir directement ce que contient une bande complète. Posons
\[
 B_n(v)=S_{T_n\sqrt\theta}(v)-S_{T_n/\sqrt\theta}(v).
\]
Pour \(\theta\) fixé, quand \(T=T_n\to\infty\),
\[
 B_n(v)=\chi^n\sin T_n+O_\theta(T_n^{-1/10}). \tag{2}
\]
Ainsi \(\sum_{n\ge0}B_n(v)\) converge exactement aux points de convergence ordinaire de la série initiale, et \(\sum_{n\ge0}|B_n(v)|\) exactement aux points de convergence absolue.

**Preuve de (2).** Pour \(t>0\), Stirling donne
\[
 c(t)e^{itv}=\frac{\sqrt{2\pi}}{2L\sqrt t}
       e^{i(t(1+v-\log t)-\pi/4)}(1+O(1/t)).
\]
L'erreur sur la bande est \(O_\theta(T^{-1/2})\). Sur le réseau \(t\in\Lambda\), on peut ajouter \(nLt\) à la phase et faire apparaître le facteur \(\chi^n\). La phase corrigée \(\phi(t)=t(1+\log(T/t))\) a pour dérivée \(\log(T/t)\). Au centre \(t=T+z\sqrt T\), \(|z|\le A=T^{1/10}\), elle vaut \(T-z^2/2+O(|z|^3/\sqrt T)\). Le pas en \(z\) vaut \(2\pi/(L\sqrt T)\). Le remplacement de la somme centrale par son intégrale de Riemann, de \(t^{-1/2}\) par \(T^{-1/2}\), et de la phase par son développement coûte au total \(O_\theta((1+A^4)/\sqrt T)\). Par exemple, la variation de \(e^{-iz^2/2}\) sur \([-A,A]\) est au plus \(A^2\). Les deux queues de l'intégrale de Fresnel coûtent \(O(1/A)\) par intégration par parties.

De chaque côté du centre et hors de cette fenêtre, les accroissements successifs de \(\phi\) sont monotones et à distance \(\gg_\theta A/\sqrt T\) de \(2\pi\mathbb Z\). En effet, sur toute la bande \(|(2\pi/L)\phi'|\le\pi\). Les sommes exponentielles non pondérées sur tout sous-intervalle de chacune des ailes sont \(O_\theta(\sqrt T/A)\). Cette borne suit en télescopant à l'aide de \(1/(e^{i\Delta\phi}-1)\), dont la variation est \(O_\theta(\sqrt T/A)\) sur une aile monotone. Une sommation par parties avec \(t^{-1/2}\) donne \(O_\theta(1/A)\). Finalement les deux fréquences opposées donnent
\[
 \frac{\chi^n}{\sqrt{2\pi}}\Re\!\left[
 e^{i(T-\pi/4)}\int_{\mathbb R}e^{-iz^2/2}\,dz\right]=\chi^n\sin T .
\]
Ici l'intégrale oscillante vaut \(\sqrt{2\pi}\,e^{-i\pi/4}\), par régularisation gaussienne. [Stirling, DLMF §5.11](https://dlmf.nist.gov/5.11#E3)

Une coupure qui s'arrête à l'intérieur de cette fenêtre conserve une intégrale de Fresnel incomplète. Les coupures ordinaires prises toutes ensemble divergent en chaque \(v\), y compris quand tous les termes d'indices positifs de la série initiale sont nuls. Les coupures \(T_n\sqrt\theta\) retrouvent, elles, la somme bilatérale jusqu'au rang \(n\), à une erreur tendant vers zéro. [Preuve de l'identité aux coupures intermédiaires et profil local](Profils-de-Fresnel.md)

Les valeurs de Poisson sur une grille radiale géométrique générique suffisent déjà à détecter convergence et énergie quadratique. Une grille exceptionnelle peut cacher la divergence de la vraie série \(x=3,\ y=\pi/2\). [Critère et exemple](Grilles-de-Poisson.md)
