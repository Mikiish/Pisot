---
name: pisot-formaliser
description: Traduire un lemme de Pisot en Lean 4 ou contrôler la portée mathématique d’une déclaration déjà présente dans src/Pisot.lean.
---

# Vérifier la traduction en Lean

Lire l’énoncé papier et retrouver ses définitions dans `src/Pisot.lean`. Pour une série signée, exprimer la convergence des sommes partielles dans l’ordre naturel. Sur les réels, `Summable` impose la convergence absolue et renforcerait la conclusion. Préciser aussi le domaine des indices, le rang à partir duquel une relation vaut et les dépendances des constantes.

Comparer les hypothèses et la conclusion au type Lean, y compris les implicites, par `#check` ou `#print` selon le besoin. Réutiliser les lemmes locaux et la révision de mathlib indiquée dans `lake-manifest.json`. Depuis la racine, lancer `.lean/bin/lake build Pisot` si l’installation locale existe, sinon `lake build Pisot`. Pour le théorème concerné, contrôler `#print axioms Pisot.nomDuTheoreme` dans le même environnement Lean et signaler toute admission ou hypothèse supplémentaire. Rendre le nom qualifié, l’énoncé effectivement établi et le résultat de compilation.
