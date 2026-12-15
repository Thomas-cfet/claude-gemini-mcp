# Guide d'installation (Windows)

Durée : 20 à 30 minutes. Mode utilisé : **Google AI Studio** (clé API seule, pas besoin de projet Google Cloud).

## 0. Ce qu'il faut
- **Claude Desktop** : [claude.ai/download](https://claude.ai/download). Le site web claude.ai ne suffit pas : les serveurs MCP locaux ne fonctionnent que dans l'application.
- **Node.js 18 ou plus** (version LTS) : [nodejs.org](https://nodejs.org)
- **Git** : [git-scm.com/download/win](https://git-scm.com/download/win). `npx` télécharge le serveur depuis GitHub.
- **Une clé API Gemini** (étape 2).

## 1. Installer Node.js et Git
1. Installer Node.js (bouton **LTS**, options par défaut).
2. Installer Git (options par défaut, « Next » partout).
3. **Fermer et rouvrir** le terminal, sinon le `PATH` n'est pas mis à jour. Si besoin, redémarrer l'ordinateur.
4. Vérifier avec [`../03-scripts/verifier-prerequis.ps1`](../03-scripts/verifier-prerequis.ps1), ou à la main :

```powershell
node -v      # doit afficher v18 ou plus
git --version
```

> Si PowerShell refuse `npx` (« l'exécution de scripts est désactivée »), utilisez `npx.cmd` à la place, ou l'Invite de commandes (`cmd`). Voir l'[erreur n°2](../04-erreurs/README.md#2-npx-refusé-dans-powershell).

## 2. Créer et tester la clé API
1. Aller sur [aistudio.google.com/apikey](https://aistudio.google.com/apikey) → **Create API key**.
2. Vérifier que la clé **commence par `AIza`**. Une clé `AQ.` (type Google Cloud) a été refusée dans nos tests.
3. **Tester la clé avant de toucher à Claude** avec [`../03-scripts/tester-cle-api.ps1`](../03-scripts/tester-cle-api.ps1). Si le test échoue, inutile d'aller plus loin : le problème vient de la clé.
4. Si besoin, activer la facturation : voir [`paiement.md`](paiement.md).

## 3. Préparer les dossiers de sortie
Créer `Documents\Gemini` avec les sous-dossiers `images`, `audio`, `musique` et `videos`. Le script de prérequis peut le faire pour vous.

## 4. Modifier la configuration de Claude Desktop
1. **Quitter complètement Claude Desktop** : flèche `^` près de l'horloge → clic droit sur Claude → **Quitter**. Vérifier dans le Gestionnaire des tâches (`Ctrl+Maj+Échap`) qu'aucun processus « Claude » ne reste, sinon **Fin de tâche**. En dernier recours, redémarrer l'ordinateur.
2. Ouvrir le fichier **avec le Bloc-notes** (`Windows + R`) :

```
notepad %APPDATA%\Claude\claude_desktop_config.json
```

> Le bouton *Edit config* de Claude Desktop ouvre le fichier avec l'application par défaut des `.json`. Si c'est un éditeur comme Antigravity déjà ouvert, il peut afficher sa propre fenêtre au lieu du fichier : passez par le Bloc-notes.

3. **Fusionner**, ne pas coller à la suite. Le fichier contient déjà des réglages (`preferences`…). Il ne doit contenir **qu'un seul objet JSON** :

```jsonc
{
  "preferences": { ... vos réglages existants, ne rien supprimer ... },   // ← virgule ici
  "mcpServers": {
    "gemini": { ... bloc de 03-scripts/claude_desktop_config.example.json ... }
  }
}
```

4. Remplacer `COLLEZ_VOTRE_CLE_ICI` par votre clé et `VOTRE_NOM` par votre nom d'utilisateur Windows (dossier `C:\Users\...`). Dans le JSON, les `\` des chemins s'écrivent `\\`.
5. Enregistrer (`Ctrl+S`).

## 5. Relancer et vérifier
1. Relancer Claude Desktop.
2. *Settings → Desktop app → Extensions* : `gemini` doit apparaître.
   - **Starting** : normal au premier lancement, `npx` télécharge le serveur (1 à 2 min).
   - **Running** : c'est bon.
   - Erreur, ou « No servers added » : voir [`../04-erreurs/`](../04-erreurs/README.md).
3. Ouvrir une **nouvelle conversation**. Une conversation ouverte avant le redémarrage garde l'ancien serveur.

## 6. Premiers tests (du moins cher au plus cher)
1. « Utilise Gemini pour me dire bonjour. »
2. « Utilise Gemini pour résumer cette vidéo YouTube avec les timestamps : [lien] »
3. « Génère une image d'un chat astronaute avec Gemini. » → vérifier `Documents\Gemini\images`.
4. « Écris un dialogue de 1 minute entre deux voix sur [sujet], puis génère l'audio avec Gemini. »

Éviter la génération vidéo tant que les coûts ne sont pas maîtrisés.

## Changer de clé plus tard
Quitter Claude complètement → modifier `GEMINI_API_KEY` dans le fichier → relancer → **nouvelle conversation**.
