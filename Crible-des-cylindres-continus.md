# Un crible des prochains quotients partiels, uniforme en l’ordonnée

Fixons des rationnels \(1<a<b\). Soit \(p/q\) la dernière réduite d’un préfixe de fraction continue et \(p'/q'\) la précédente, avec \(q\ge1\), \(0\le q'\le q\) et \(|pq'-p'q|=1\). Pour un entier \(H\ge1\), on cherche parmi les \(H\) prochains quotients partiels possibles \(H,H+1,\ldots,2H-1\). Un seul calcul fournit une liste de chiffres à conserver, commune à **tous** les multiplicateurs de \([1,b]\). Le crible utilise des opérations rationnelles. La preuve générale est sur papier.

## Liste de chiffres et certificat d’exclusion

Posons \(x=p/q\) et \(\rho=1/[16(b+1)^2]\). Choisissons un rang de départ \(J\ge1\) tel que
\[
 (b+1)\rho+
 \frac{b^{J+1}+\rho}{q(Hq+q')}<\frac12 . \tag{1}
\]
Pour \(q\) assez grand en fonction de \(b\), la condition \(b^J\le q\) suffit dans toutes les tranches. Prenons pour \(K\) le premier entier \(k\ge J+1\) tel que
\[
 a^k-\rho>4(b+1)\rho(2H+1)^2q^2. \tag{2}
\]
Il existe une liste calculable \(\mathcal L\subset[H,2H)\cap\mathbb Z\) de cardinal au plus \(2(\lfloor b^{J+1}+\rho\rfloor+1)\) ayant la propriété suivante. Pour tout chiffre \(c\) de la tranche extérieur à la liste, pour **toute** base \(\theta\in[a,b]\) qui prolonge le préfixe par \(c\), et pour **tout** \(t\in[1,b]\),
\[
                 \max_{J\le n\le K+1}\|t\theta^n\|_{\mathbb Z}>\rho. \tag{3}
\]
Ainsi le certificat pour un chiffre éliminé demeure valable quels que soient les chiffres ultérieurs.

**Initialisation.** Si toutes les distances sont \(\le\rho\), écrivons \(t\theta^n=u_n+e_n\), avec \(u_n\in\mathbb Z\) et \(|e_n|\le\rho\). Énumérons les entiers \(u=u_J\) dans \([a^J-\rho,b^{J+1}+\rho]\). Le cylindre fermé du chiffre \(c\) est l’image de \([c,c+1]\) par
\[
 y(z)=\frac{pz+p'}{qz+q'} .
\]
Par conséquent \(|\theta-x|\le1/[q(Hq+q')]\). Comme \(|u_{J+1}-\theta u_J|\le(b+1)\rho\), (1) impose que l’unique candidat pour \(v=u_{J+1}\) soit l’entier le plus proche de \(xu\). On peut rejeter immédiatement si
\[
             |v-xu|>(b+1)\rho+u/[q(Hq+q')].
\]
Si \(xu\) est un demi-entier, l’inégalité stricte (1) impose le rejet des deux choix.

**Propagation.** Aux rangs suivants, calculons
\[
 u_{n+2}=\left\lfloor u_{n+1}^2/u_n+1/2\right\rfloor
                  \qquad(J\le n<K).
\]
À chaque rang \(n\), y compris \(J+1\) et \(K+1\), rejetons tout entier obtenu hors de \([a^n-\rho,b^{n+1}+\rho]\). Les entiers conservés sont positifs. Pour un mot réalisable, \(|u_{n+1}-\theta u_n|\le(b+1)\rho\) et \(u_n\ge1-\rho\) donnent
\[
 \left|u_{n+2}-\frac{u_{n+1}^2}{u_n}\right|
 \le (b+1)\rho\left(1+\frac{u_{n+1}}{u_n}\right)
 \le \frac{(b+1)^2\rho}{1-\rho}<\frac12 .
\]
La règle ne perd donc aucun mot réalisable. On peut aussi rejeter un demi-entier exact dans ce calcul, puisque sa distance à tout entier est \(1/2\).

**Lecture du dernier couple.** Pour chaque mot conservé, toute base possible se trouve dans l’intervalle fermé
\[
 I=\left[\frac{u_{K+1}-(b+1)\rho}{u_K},
          \frac{u_{K+1}+(b+1)\rho}{u_K}\right].
\]
Par (2), sa longueur est strictement inférieure à \(1/[(2H+1)^2q^2]\). Un cylindre de la tranche a longueur
\[
 \frac1{(cq+q')((c+1)q+q')}
 \ \ge\ \frac1{(2H+1)^2q^2}.
\]
Les cylindres fermés sont ordonnés et ont leurs intérieurs disjoints. Un intervalle strictement plus court que chacun en rencontre donc au plus deux, extrémités comprises. Conservons les chiffres ainsi rencontrés. L’union des listes sur les valeurs initiales de \(u\) donne la cardinalité annoncée et (3).

## Coût et portée sur une base

Il est inutile de parcourir les \(H\) chiffres. On intersecte \(I\) avec \([a,b]\) et avec \(y([H,2H])\). En cas d’intersection non vide, l’inverse \(z=(p'-q'y)/(qy-p)\) envoie ses extrémités sur deux rationnels, que l’on ordonne en \(z_-\le z_+\). Le dénominateur est non nul sur \(y([H,2H])\). Les chiffres à conserver sont les entiers de \([\lceil z_--1\rceil,\lfloor z_+\rfloor]\cap[H,2H)\). Ceci traite aussi une intersection réduite à une extrémité.

Pour \(a,b\) fixés et \(p/q\in[a,b]\), on a \(K=O_{a,b}(J+\log(2qH))\). Le crible emploie \(O_{a,b}(b^J(J+\log(2qH)))\) opérations entières sur des nombres de \(O_{a,b}(J+\log(2qH))\) bits, y compris si l’on trie les chiffres pour enlever les répétitions. Les puissances rationnelles des deux bornes se préparent par multiplications successives. Le rejet à chaque rang borne la taille du carré à calculer au rang suivant. En particulier, pour toute fonction entière calculable \(g(q)\to\infty\), on peut faire tendre \(J\) vers l’infini avec \(b^J\le\min(g(q),q)\) sur la queue. Il reste alors \(O_b(g(q))\) chiffres dans chaque tranche, avec un coût logarithmique en \(H\) à \(q,J\) fixés.

Supposons que, le long d’une fraction continue de base \(\theta\in(a,b)\), le chiffre réel soit éliminé pour une infinité de préfixes, avec \(J\to\infty\). Alors
\[
        \forall\lambda\in\mathbb R\setminus\{0\},\qquad
        \limsup_{n\to\infty}\|\lambda\theta^n\|_{\mathbb Z}\ge\rho.
\]
En effet, pour chaque \(t\in[1,\theta)\) fixé, (3) fournit des témoins à des rangs tendant vers l’infini. Pour \(\lambda\ne0\), écrivons \(|\lambda|=t\theta^h\) avec \(h\in\mathbb Z\) et \(t\in[1,\theta)\subset[1,b]\). La translation de \(h\) indices conserve la limite supérieure, de même que le changement du signe de \(\lambda\). Les rangs témoins peuvent dépendre du multiplicateur. Pour \(y=\pi\lambda\), la valeur absolue du terme de sinus a donc une limite supérieure au moins \(\sin(\pi\rho)\) aux deux bases \(\pm\theta\).

Le [recouvrement d’Erdős–Kahane utilisé dans le projet](Approximations-rationnelles.md#une-base-de-liouville-qui-exclut-toute-orbite-tendant-vers-les-entiers) autorise des erreurs à une proportion des rangs et donne une conclusion de densité. Ici la même unicité de l’arrondi est appliquée après un préfixe de fraction continue **prescrit** et fournit directement une liste finie de ses prochains chiffres. Le [prédicteur par première sortie](Prediction-par-les-reduites.md) donne, pour un multiplicateur fixé, le signe et la taille de l’erreur d’une réduite. Le présent crible élimine simultanément l’intervalle de multiplicateurs par l’énumération des valeurs de \(u_J\).

## Un certificat rationnel à trois rangs

Prenons \([a,b]=[3/2,2]\), le préfixe \([1;1,1,1,1]=8/5\), sa réduite précédente \(5/3\), puis \(J=2\) et \(\rho=1/144\). **Tous** les chiffres \(10\le c<20\) sont exclus, avec un témoin parmi les trois rangs \(2,3,4\). Le même certificat vaut en fait pour \(c\ge10\).

En effet \(|\theta-8/5|\le1/265\). Si les trois distances sont \(\le1/144\), l’entier \(u_2\) appartient à \(\{3,4,5,6,7,8\}\) et
\[
 |u_3-(8/5)u_2|\le 3/144+8/265<1/5 .
\]
À ce dénominateur la distance non nulle à un entier vaut au moins \(1/5\). Il reste donc \(u_2=5\) et \(u_3=8\). Le même calcul au rang suivant impose \(|u_4-64/5|<1/5\), alors que \(\|64/5\|_{\mathbb Z}=1/5\). Ce certificat fini porte sur tous les prolongements de la tranche et tout \(1\le t\le2\). L’exclusion d’une orbite à l’infini requiert la répétition de certificats à des rangs de départ non bornés.
