# Pisot et la convergence des séries de sinus

**La série suivante peut-elle converger sans converger absolument ?**

$$
\sum_{n=0}^{\infty}\sin(yx^n), \qquad (x,y)\in\mathbb R^2.
$$

On étudie les sommes partielles dans l'ordre naturel. On note $D$ le domaine de convergence et $D_{\mathrm{abs}}$ celui de convergence absolue.

**État de la recherche.** On connaît entièrement $D_{\mathrm{abs}}$. Pour toute abscisse algébrique, les deux domaines coïncident. L'égalité $D=D_{\mathrm{abs}}$ reste ouverte dans le cas général. Un contre-exemple devrait avoir $|x|>1$ transcendant et $y\ne 0$.

[Recherche.md](notes/Recherche.md) sert de point d’entrée aux [notes de recherche](notes/). On y trouve les énoncés détaillés, les références bibliographiques et les liens vers les démonstrations.

Le dossier [src/](src/) regroupe les preuves Lean et les programmes de vérification en Python et JavaScript. Les commandes du README et des notes se lancent depuis la racine du dépôt.

## Les cas résolus

- Si $y=0$, tous les termes sont nuls.
- Si $|x|<1$, la série converge absolument pour tout $y$, car $`|\sin(yx^n)|\le |y|\,|x|^n`$.
- Si $x=\pm1$, la série converge exactement pour $y\in\pi\mathbb Z$. Tous ses termes sont alors nuls.

Pour $|x|>1$ et $y\ne0$, posons $\theta=|x|$ et $\lambda=y/\pi$. Un **nombre de Pisot** est un entier algébrique réel strictement supérieur à $1$ dont tous les autres conjugués ont un module strictement inférieur à $1$.

D'après les [résultats publiés sur les nombres de Pisot](notes/Recherche.md#théorèmes-publiés), la série converge absolument si et seulement si $\theta$ est un nombre de Pisot et $\lambda$ appartient à l'ensemble suivant, où $P$ désigne le polynôme minimal unitaire de $\theta$.

$$
M_\theta
=\bigcup_{N\ge0}\frac{\theta^{-N}}{P'(\theta)}\thinspace\mathbb Z[\theta].
$$

Par exemple, pour $x=2$, on retrouve les ordonnées $y=\pi m/2^N$ avec $m\in\mathbb Z$ et $N\ge0$. À partir du rang $N$, chaque terme est nul.

## Deux questions distinctes

Écrivons $`\lambda\theta^n=a_n+r_n`$, où $a_n$ est un entier le plus proche de $\lambda\theta^n$. Notons $\chi$ le signe de $x$. On a alors

$$
s_n=\sin(yx^n)=\chi^n(-1)^{a_n}\sin(\pi r_n).
$$

1. **Existe-t-il une orbite transcendante à restes tendant vers zéro ?** Pour que $s_n$ tende vers zéro, il faut et il suffit que $r_n\to0$. Selon la conjecture de Pisot–Vijayaraghavan, cette limite est impossible pour $\theta>1$ transcendant et $\lambda\ne0$.
2. **Les signes permettent-ils la convergence à l'ordonnée initiale ?** Même si une telle orbite existe, il reste à établir que les sommes partielles de $s_n$ convergent à $y=\pi\lambda$. Passer de $x=\theta$ à $x=-\theta$ ajoute le facteur $(-1)^n$.

Une convergence conditionnelle réfuterait donc la conjecture. La réciproque reste ouverte.

Le [critère quadratique de Pisot](notes/Recherche.md#théorèmes-publiés) explique pourquoi on étudie les carrés des termes. Si $`\sum_n s_n^2`$ est finie, alors $`\sum_n r_n^2`$ l'est aussi, car $`2|r_n|\le |s_n|`$. La base est alors de Pisot et les restes décroissent géométriquement. Pour établir $D=D_{\mathrm{abs}}$, il suffit donc de déduire la sommabilité des carrés de la convergence des sommes signées.

## Avancées du projet

Les résultats suivants sont démontrés **sur papier** dans les notes du dépôt.

### Énergie et changements de signe

Si $\theta$ est transcendant et $s_n\to0$, la [borne d'énergie sur les blocs dyadiques](notes/Energie-dyadique-ponderee.md) donne

$$
\limsup_{j\to\infty} \sum_{2^j \le n < 2^{j+1}} s_n^2
\ge \frac{2000\pi^2}{5387\theta^4}.
$$

Si la série converge, le critère de Cauchy impose que la somme sur chaque intervalle de signe constant devienne petite. Pour conserver autant d'énergie, le nombre de [changements de signe par bloc](notes/Recherche.md#énergie-sur-les-blocs-dyadiques-et-changements-de-signe) doit donc être non borné.

### Une sous-série qui détecte la convergence absolue

On construit un [ensemble calculable d'indices](notes/Test-par-sous-serie.md) de densité nulle, commun à tous les couples $(x,y)$. Dès que $s_n\to0$, la série complète converge absolument si et seulement si les sommes partielles sur ces seuls indices sont bornées.

### Construire d'autres ordonnées

Si une orbite transcendante vérifiait $r_n=O(n^{-1/2})$, on obtiendrait [une infinité d'ordonnées](notes/Hauteurs-et-modules-de-Cauchy.md) donnant une convergence conditionnelle simultanément en $x=\theta$ et $x=-\theta$. L'existence d'une telle orbite reste ouverte.

## Un test concret sur les suites de Boyd

Lorsque $r_n\to0$, deux arrondis consécutifs finissent par déterminer tous les suivants. On étudie donc les suites entières données par

$$
u_{n+2}=\left\lfloor\frac{u_{n+1}^2}{u_n}+\frac12\right\rfloor,
\qquad I_n=u_{n+2}-\frac{u_{n+1}^2}{u_n}.
$$

Pour la suite $E(7,15)$ issue de $u_0=7$ et $u_1=15$, [la note sur les décalages](notes/Germes-et-decalages.md) montre qu'il suffirait de trouver un pas fixe $t\ge1$ tel que $`I_{n+t}-I_n\to0`$ pour obtenir une orbite transcendante à restes tendant vers zéro.

**Calcul exact sur une plage finie.** Pour chacun des pas de $1$ à $32$, toute fenêtre de $16$ départs consécutifs dans $512\le n<16384$ contient au moins un indice tel que $`|I_{n+t}-I_n|>1/4`$. Ce calcul ne tranche pas la question de la limite. On peut le reproduire à la racine du dépôt avec le [script Python](src/verifier_decalages_innovations_boyd.py).

~~~sh
python3 src/verifier_decalages_innovations_boyd.py
~~~

## Vérification dans Lean

[Pisot.lean](src/Pisot.lean) formalise notamment la convergence absolue pour $|x|<1$, la convergence vers zéro de l'erreur d'arrondi $I_n$ pour une orbite à restes tendant vers zéro et un [critère de convergence à une autre ordonnée](notes/Recherche.md#construction-à-une-autre-ordonnée). La [liste des résultats formalisés](notes/Recherche.md#résultats-vérifiés-par-lean) précise quelles étapes des démonstrations sont vérifiées dans Lean.

Sous Linux x86_64, lancer [Installer-Lean.sh](Installer-Lean.sh) depuis la racine du dépôt avec Bash, Git, curl, tar et zstd disponibles.

~~~sh
./Installer-Lean.sh
~~~

Le script vérifie l’empreinte SHA-256 de l’archive de Lean, installe Lean et Lake dans `.lean/`, récupère les dépendances dans `.lake/` et compile `src/Pisot.lean`. Les versions sont fixées par [lean-toolchain](lean-toolchain) et [lake-manifest.json](lake-manifest.json). Les deux dossiers locaux sont ignorés par Git.

Pour recompiler ensuite depuis la racine, sans modifier le `PATH` du terminal, lancer la commande suivante.

~~~sh
.lean/bin/lake build Pisot
~~~

Si Lake est déjà dans le `PATH` avec la version requise, la commande équivalente est `lake build Pisot`.
