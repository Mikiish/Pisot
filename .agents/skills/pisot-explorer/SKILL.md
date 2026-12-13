---
name: pisot-explorer
description: Distribuer et réunir des pistes de recherche dans Pisot lorsque des preuves, contre-exemples, calculs ou lectures de sources peuvent avancer indépendamment.
---

# Organiser une exploration

Écrire d’abord l’implication recherchée et repérer dans `notes/Recherche.md` la réduction déjà connue. Déléguer les questions dont la réponse peut changer la suite du raisonnement. Pour une simple vérification locale, travailler directement.

| Question confiée | Rôle | Réglage |
|---|---|---|
| Où trouve-t-on ce théorème et avec quelles hypothèses ? | `pisot_sources` | Sol medium |
| Cet encadrement rationnel ou ce lemme Lean se vérifie-t-il ? | `pisot_verification` | Sol high |
| Cette implication résiste-t-elle à une relecture ou à un contre-exemple ? | `pisot_relecture` | Sol xhigh |
| Quelle réduction nouvelle pourrait lever l’obstacle ? | `pisot_recherche` | Astra high |

Lancer le rôle nommé en contexte neuf. Si le client propose seulement `spawn_agent` avec des paramètres de modèle, lire la fiche correspondante dans `.codex/agents/`, transmettre ses instructions et choisir son `model`, son `reasoning_effort` et `fork_turns="none"`. Si le réglage est indisponible, poursuivre localement ou indiquer le modèle effectivement employé.

**Mandat.** Transmettre l’énoncé et ses hypothèses, les entrées précises, le résultat attendu, les pairs concernés, le niveau et le nombre de places accordées pour des feuilles. Indiquer « lecture seule » ou les fichiers confiés en écriture. Un seul auteur par fichier à la fois. La racine répartit les huit places de sous-agents entre les deux niveaux, dans la limite effective du client. Au niveau 1, réserver une place avant de déléguer une question bornée. Au niveau 2, travailler localement et rendre le résultat au parent.

**Échange direct.** Le parent communique à chaque agent l’adresse canonique renvoyée par le client pour son pair (par exemple `/root/preuve`). Avec `send_message`, adresser au pair actif l’énoncé concerné, l’hypothèse en doute et la réponse attendue. Le pair répond directement avec l’argument, le témoin ou la référence, puis avertit son parent si la conclusion change. L’accusé de livraison laisse la question ouverte jusqu’à la réponse mathématique. Si le pair a terminé, son parent peut le réactiver avec `followup_task`. Si le client restreint les messages, faire relayer question et réponse par le parent commun. Pendant l’attente, poursuivre les étapes indépendantes.

**Exemple.** Pour une relation entière entre les branches d’un reste décimé, confier la réduction à un agent et l’énoncé du critère quadratique de Pisot à un autre. Le premier demande directement au second si le multiplicateur doit être non nul. Il vérifie alors cette condition pour son multiplicateur précis avant de conclure. Une feuille peut contrôler séparément l’identité polynomiale. Le parent rapproche les trois réponses et conserve toute hypothèse encore ouverte.

Pour examiner une implication, utiliser [pisot-eprouver](../pisot-eprouver/SKILL.md). Pour passer du papier à Lean, utiliser [pisot-formaliser](../pisot-formaliser/SKILL.md). Intégrer le résultat à la note concernée si le mandat prévoit une rédaction. Si deux avis divergent, isoler la première implication contestée et la trancher avant de reprendre les conclusions qui en dépendent.
