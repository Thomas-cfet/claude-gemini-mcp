# Coûts et paiement

> Les tarifs Gemini changent souvent (plusieurs hausses programmées fin 2026 et début 2027). Les informations ci-dessous sont **indicatives au 15 décembre 2026**. Vérifiez toujours la page officielle : **[ai.google.dev/gemini-api/docs/pricing](https://ai.google.dev/gemini-api/docs/pricing)**.

## Qui paie quoi ?

| Service | Facturation |
|---|---|
| **Claude Desktop** | Votre abonnement Claude habituel. Le serveur MCP n'ajoute aucun coût côté Anthropic. |
| **Serveur MCP** (`mnthe/gemini-mcp-server`) | Gratuit et open source, il tourne sur votre ordinateur. |
| **API Gemini** | Facturée par **Google**, à l'usage, sur le projet lié à votre clé API. |

## Palier gratuit vs palier payant (API Gemini)

| | Gratuit (*Free tier*) | Payant (*Paid tier*) |
|---|---|---|
| Prix | 0 € | À l'usage (par million de *tokens*, par image, par seconde de vidéo…) |
| Limites | Débits faibles (requêtes par minute et par jour) | Limites plus élevées |
| Modèles | Accès **limité** : certains modèles de génération (images récentes, vidéo) ne sont **pas disponibles** | Accès aux modèles les plus avancés |
| Vos données | **Peuvent être utilisées** par Google pour améliorer ses produits | Non utilisées pour améliorer les produits |
| Activation | Par défaut avec une clé AI Studio | En liant un **compte de facturation Google Cloud** au projet |

Le texte simple (`query`, résumés de vidéos) reste en général peu coûteux. La **génération d'images** se paie par image, et la **vidéo** (Veo, Omni) est de loin le poste le plus cher.

## Activer le paiement
1. Sur [aistudio.google.com](https://aistudio.google.com), ouvrir la page des clés API ou des projets.
2. Choisir le projet de votre clé, puis **Set up billing** / **Configurer la facturation**.
3. Créer ou lier un **compte de facturation Google Cloud** (carte bancaire). Google peut proposer un crédit d'essai.
4. Le projet passe en *Paid tier*. Les limites augmentent et les modèles payants deviennent accessibles.

## Garder le contrôle des dépenses
- **Budget et alertes** : dans Google Cloud Console → *Billing* → *Budgets & alerts*, créer un budget mensuel (par exemple 5 €) avec alertes à 50 %, 90 % et 100 %. Une alerte **ne bloque pas** les dépenses, elle prévient.
- **Une clé par usage** : un projet séparé pour ce serveur permet de suivre son coût précisément.
- **Tester avant de produire** : faire valider le script ou le prompt par Claude **avant** de lancer une génération audio ou vidéo.
- **Surveiller l'usage** dans AI Studio (onglet *Usage*) les premiers jours.
- **Clé compromise = facture** : une clé publiée (chat, capture d'écran, dépôt GitHub) peut être utilisée par d'autres à vos frais. Révoquez-la immédiatement.

## Données personnelles
En palier gratuit, Google peut utiliser vos contenus pour améliorer ses produits. N'envoyez pas de documents confidentiels, de copies d'examens ou de données personnelles en mode gratuit.
