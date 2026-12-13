# Un prédécesseur parasite à une échelle finie

Notons \(R(x)=\lfloor x+1/2\rfloor\) et \(I_n=u_{n+2}-u_{n+1}^2/u_n\). Une suite d'entiers positifs suit la règle de Boyd au rang \(n\) lorsque \(-1/2<I_n\le1/2\). Le dilaté \(mu\), pour un entier \(m\ge1\), a pour innovations \(mI_n\). S'il a au moins un échec et seulement un nombre fini d'échecs, soit \(j\) le dernier. Sa première queue valide commence en \(mu_{j+1}\). Un prédécesseur parasite est un entier positif \(x\ne mu_j\) tel que \(R((mu_{j+1})^2/x)=mu_{j+2}\).

**Résultat.** Il existe une base de Pisot \(\theta\in(2{,}1816,2{,}1817)\) de degré \(14\) telle que, pour tout entier \(m\ge10\), on puisse choisir un multiplicateur \(\lambda>0\) avec \(u_n=R(\lambda\theta^n)\) à tous les rangs, et tel que \(u\) suive la règle de Boyd partout. Le dilaté \(mu\) échoue au rang \(0\), commence sa première queue valide au rang \(1\), et admet le prédécesseur parasite \(mu_0-1\). Pour tout germe fixé de rapport de Pisot non entier \(\theta>2\), le nombre d'échelles présentant un tel prédécesseur après un dernier échec est fini.

## Le mode stable certifié

Le polynôme \(P\) a pour coefficients, par puissances décroissantes,
\[
 (1,-2,0,-1,0,1,-1,1,-1,0,0,-1,0,-1,1).
\]
Le [certificat rationnel](verifier_predecesseur_de_boyd.py) isole ses quatorze racines dans des disques disjoints de rayon \(\delta=10^{-8}\). Le centre du disque réel extérieur est \(21816285443/10^{10}\). Son unique racine, notée \(\theta\), est réelle par conjugaison. Tous les autres disques sont dans \(|z|<\rho=399/400\). Le certificat vérifie pour chaque centre \(c\) que le terme linéaire de Taylor de \(P\) domine la somme des autres termes sur le bord du disque, comme dans le théorème de Rouché. L'unique racine extérieure et le terme constant \(1\) donnent l'irréductibilité de \(P\). En effet, tout facteur entier unitaire de degré positif qui ne contient pas \(\theta\) aurait un terme constant entier non nul de module strictement inférieur à un.

Pour chaque paire complexe, on prend la racine \(\gamma\) de partie imaginaire positive. La ligne réelle représente une seule racine. Les deux premières colonnes sont les coordonnées du centre multipliées par \(10^{10}\) et les deux dernières, les poids multipliés par \(10^5\) dans le mode réel \(A\operatorname{Re}\gamma^n+B\operatorname{Im}\gamma^n\).

| Partie réelle | Partie imaginaire | Poids réel | Poids imaginaire |
| ---: | ---: | ---: | ---: |
| −9700661534 | 1649231349 | 20371 | −11503 |
| −5794022535 | 7146404243 | 85268 | −33819 |
| −3636609553 | 9245155553 | 9625 | 2398 |
| 539031220 | 9872739820 | 28330 | −10507 |
| 5150669510 | 7875956706 | 48245 | −36278 |
| 6585261716 | 0 | 237353 | 0 |
| 9240819312 | 3742125030 | 8877 | −17163 |

La somme \(f_n\) des sept lignes vérifie
\[
 f_0=\frac{438069}{100000},\qquad |f_0-\theta^2|<\frac25,\qquad
 \sup_{n\ge1}|f_n|<\frac{492}{1000}.
\tag{1}
\]
Pour les rangs \(1\) à \(1000\), le programme vérifie exactement la borne \(491/1000\) pour la somme calculée aux centres. La différence avec le mode aux vraies racines est majorée par \(\delta/(1-\rho)\) fois la somme des valeurs absolues des poids, puisque \(|\gamma^n-c^n|\le n\delta\rho^{n-1}\le\delta/(1-\rho)\). Cette erreur est inférieure à \(1/10000\). Au-delà du rang \(1000\), le majorant géométrique est \((549737/100000)\rho^{1001}<491/1000\). Le certificat vérifie ces bornes en fractions et contrôle aussi \(|f_0-\theta^2|\) aux deux extrémités de l'encadrement de \(\theta\).

```powershell
python -B -X utf8 verifier_predecesseur_de_boyd.py
```

## Construction des arrondis et du prédécesseur

Écrivons \(f_n=\sum_{\gamma\ne\theta}w_\gamma\gamma^n\). Sur une paire, les coefficients sont \((A-iB)/2\) et \((A+iB)/2\). Sur la racine réelle, le coefficient vaut \(A\). On a \(\sum_{\gamma\ne\theta}|w_\gamma|<11/2\).

Fixons \(m\ge10\) et choisissons un entier \(N\ge0\) tel que \(m\rho^N\le10^{-8}\). Il existe des coefficients réels \(c_0,\ldots,c_{12}\) tels que
\[
 \sum_{k=0}^{12}c_k\gamma^{N+k}=
 \frac{w_\gamma}{m(\gamma-\theta)^2}
 \qquad(\gamma\ne\theta).
\]
En effet, le système complexe est inversible par Vandermonde, puisque les treize racines stables sont distinctes et non nulles. Son unique solution est réelle par conjugaison des équations. Posons \(\lambda_0=\sum_{k=0}^{12}R(c_k)\theta^{N+k}\). Prenons le premier entier \(M\ge N\) tel que \(\theta^M\ge 10^6 m+|\lambda_0|\), et posons \(\lambda=\lambda_0+\theta^M\). Ainsi \(\lambda\ge10^6m\), \(\lambda\in\mathbb Z[\theta]\), et pour chaque plongement stable
\[
 \left|\sigma_\gamma(\lambda)-\frac{w_\gamma}{m(\gamma-\theta)^2}\right|
 \le\frac{15}{2}\rho^N .
\tag{2}
\]
Les treize arrondis contribuent au plus \((13/2)\rho^N\), et \(\gamma^M\) au plus \(\rho^N\).

La trace \(u_n=\operatorname{Tr}_{\mathbb Q(\theta)/\mathbb Q}(\lambda\theta^n)\) est entière. Pour \(r_n=u_n-\lambda\theta^n\), la borne \(\theta-\rho>7/6\) et (2) donnent à tout rang
\[
 |r_n|\le\sum_{\gamma\ne\theta}|\sigma_\gamma(\lambda)|
 \le\frac{11/2}{m(7/6)^2}+\frac{195}{2}\rho^N
 <\frac{5}{12}<\frac12 .
\tag{3}
\]
Ainsi \(u_n=R(\lambda\theta^n)\) partout, et la suite est strictement positive et croissante. En particulier \(u_n\ge10^6m-1\) et \(|u_{n+1}-\theta u_n|<(\theta+1)5/12<2\).

En développant le carré dans l'innovation, avec \(S\) le décalage,
\[
 I_n=((S-\theta)^2r)_n-\frac{(u_{n+1}-\theta u_n)^2}{u_n}.
\]
Par (2), le premier terme multiplié par \(m\) diffère de \(f_n\) d'au plus \((195/2)(\theta+\rho)^2m\rho^N<16\cdot10^{-6}\). Le deuxième terme multiplié par \(m\) est inférieur à \(4m/(10^6m-1)<10^{-5}\). On obtient \(|m I_n-f_n|<1/1000\) uniformément. Comme \(m\ge10\), (1) entraîne \(|I_n|<1/2\) à tous les rangs. Le dilaté échoue au rang zéro puisque \(mI_0>1/2\), et le reste de sa queue est valide puisque \(|mI_n|<493/1000\) pour \(n\ge1\).

Écrivons \(a=u_0,b=u_1,c=u_2\), et \(q=b/a\). L'entier \(x=ma-1>0\) vérifie
\[
 mc-\frac{(mb)^2}{x}=m I_0-q^2\frac{ma}{ma-1}.
\]
On a \(|q-\theta|<2/a\), \(q<3\), et donc \(|q^2ma/(ma-1)-\theta^2|\le14/a+9/(ma-1)<1/1000\). Avec (1), le module de l'innovation au prédécesseur \(x\) est inférieur à \(2/5+2/1000<1/2\). On a bien \(R((mb)^2/x)=mc\).

Si l'on souhaite partir d'une suite primitive, c'est-à-dire sans prédécesseur positif, on peut d'abord prolonger \(u\) vers l'arrière par les prédécesseurs valides. À chaque étape, il y a au plus un choix et l'entier décroît strictement. La remontée termine et conserve la dernière défaillance du dilaté au rang correspondant à l'ancien rang zéro. Le rapport est toujours \(\theta>2\), et le germe prolongé est encore une suite de vrais arrondis par le critère tous rangs. [Unicité du prédécesseur et critère tous rangs](Germes-de-meme-rapport.md#une-dynamique-à-un-seul-entier-quand-le-rapport-dépasse-deux)

## Finitude pour chaque germe fixé

Fixons maintenant un germe \(u\) de rapport de Pisot non entier \(\theta>2\). S'il existe des échelles \(m\) non bornées où une queue est valide, alors \(I_n\to0\), puisque chacune de ces échelles impose \(\limsup_n|I_n|\le1/(2m)\). L'inverse de \((S-\theta)^2\) sur les suites bornées donne \(u_n-\lambda\theta^n\to0\). Si \(P\) est le polynôme minimal de \(\theta\), la suite entière \(P(S)u_n\) tend vers zéro et s'annule finalement. La décomposition en puissances des racines simples donne le terme \(\lambda\theta^n\) et tous les autres modes conjugués, de coefficients non nuls par conjugaison et unicité de la décomposition. Les innovations ne s'annulent pas toutes sur une queue, car une suite entière positive finalement géométrique a un rapport entier. Le dernier rang d'échec \(j\) tend donc vers l'infini avec \(m\). [L'identité des innovations et l'inversion](Germes-et-decalages.md#deux-identités-de-différences)

Seuls deux conjugués complexes l'un de l'autre peuvent avoir le même module. En effet, si \(z\bar z=w\bar w\ne0\) pour deux paires disjointes, l'image de ce produit par tout automorphisme du corps de décomposition a un module inférieur à un. L'un des deux produits qui la représentent évite nécessairement l'unique racine extérieure. Cela contredit l'intégralité de la norme du produit. [Smyth, solution du problème 5931, p. 86](https://doi.org/10.2307/2319148)

Soit \(\rho\) le plus grand module stable. Le terme quadratique dans \(I_n\) vaut \(O((\rho^2/\theta)^n)\). Les termes dominants des innovations proviennent donc d'une racine réelle ou de deux racines conjuguées de module \(\rho\). Dans le premier cas \(|I_j|/\sup_{n>j}|I_n|\le1/\rho+o(1)\le\theta+o(1)\) par la norme de \(\theta\). Dans le second cas, pour la racine \(\gamma\), on a
\[
 \rho^2 I_j=2\operatorname{Re}(\gamma)I_{j+1}-I_{j+2}+o(\rho^j).
\]
La norme des deux valeurs dominantes suivantes, divisée par \(\rho^j\), est uniformément minorée. Le passage de l'amplitude et de la phase aux deux valeurs successives est représenté par une matrice réelle inversible puisque \(\operatorname{Im}(\gamma)\ne0\). Par conséquent \(|I_j|/\sup_{n>j}|I_n|\le2/\rho+1/\rho^2+o(1)\le2\sqrt\theta+\theta+o(1)\), car \(\rho^{\deg P-1}\ge1/\theta\) et \(\deg P\ge3\).

Enfin, si \(x\ne ma\) est un prédécesseur parasite, avec \((a,b,c)=(u_j,u_{j+1},u_{j+2})\), posons \(e=mc-(mb)^2/x\). On a \(|e|\le1/2\) et
\[
 1\le |x-ma|=\frac{ma|e-mI_j|}{mc-e}.
\]
Donc \(m|I_j|\ge c/a-1/2-1/(2ma)\). Comme la queue qui suit est valide, \(m\sup_{n>j}|I_n|\le1/2\). Le rapport \(|I_j|/\sup_{n>j}|I_n|\) doit donc atteindre \(2\theta^2-1-o(1)\). Les deux bornes spectrales l'excluent pour \(\theta>2\). Ainsi un germe fixé admet au plus un nombre fini d'échelles à prédécesseur parasite, tandis que le témoin précédent montre que le seuil dépend du germe, même à base fixée.
