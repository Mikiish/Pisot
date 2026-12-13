---
name: pisot-eprouver
description: Éprouver un lemme de Pisot sur papier, par un cas limite ou par un crible numérique, et déterminer exactement ce que le témoin établit.
---

# Éprouver un lemme

Reconstituer les quantificateurs. Par exemple, une limite pour chaque pas fixé ne fournit aucune uniformité lorsque le pas grandit avec le rang. Chercher la première ligne où la preuve utilise une hypothèse plus forte que l’énoncé.

Pour un contre-exemple, vérifier chaque prémisse avant d’évaluer la conclusion. Une suite abstraite de petits restes peut réfuter un lemme sur les suites. Pour réfuter un énoncé sur les orbites, il faut en plus réaliser ces restes avec un même couple `(θ, λ)` à tous les rangs concernés.

Pour un calcul, partir du crible pertinent parmi `src/crible_energie.py`, `src/cribler_degre.py` et `src/cribler_pas.py`. Donner paramètres, plage, commande et arithmétique employée. Si une recherche flottante suggère un témoin, tenter une vérification exacte ou par intervalles. Pour un certificat, expliciter l’argument qui étend le calcul à tout le domaine annoncé. Conclure par l’énoncé qui subsiste, le témoin vérifié ou l’étape encore ouverte.
