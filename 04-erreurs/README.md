# Erreurs rencontrées et solutions

Journal des problèmes réellement rencontrés lors de l'installation (Windows 11, Claude Desktop, `mnthe/gemini-mcp-server`, mode AI Studio). Quand une cause est une hypothèse et non une certitude, c'est indiqué.

## Méthode de diagnostic (à lire en premier)

```
1. La clé marche-t-elle seule ?  → 03-scripts/tester-cle-api.ps1
        non → changer de clé (erreur 9). Ne pas toucher à la config.
        oui ↓
2. Le JSON est-il valide ?       → 03-scripts/verifier-prerequis.ps1
        non → erreur 5
        oui ↓
3. Claude voit-il "gemini" ?     → Settings > Desktop app > Extensions
        "No servers added" → erreur 6 (redémarrage incomplet)
        "Starting"/erreur  → View logs, puis 03-scripts/tester-serveur-mcp.ps1 (erreur 7)
        "Running" ↓
4. Tester dans une NOUVELLE conversation (erreur 10)
```

**Règle clé** : une réponse **HTTP 401** de Google prouve que toute la chaîne (Claude → MCP → serveur → Google) **fonctionne**. Seul le *credential* est en cause, donc il est inutile de reconfigurer le serveur.

---

## 1. Difficultés à installer et faire tourner Git et npx
- **Symptôme** : commandes `node`, `npx` ou `git` « non reconnues », ou incertitude sur leur installation.
- **Cause** : prérequis manquants, ou **`PATH`** non actualisé. Un terminal ouvert avant l'installation ne voit pas les nouveaux programmes. `npx` est fourni avec **Node.js** (18+ requis) et télécharge le serveur depuis GitHub, ce qui demande généralement **Git**.
- **Solution** : installer Node.js (LTS) et Git, **rouvrir le terminal** (ou redémarrer), vérifier avec `node -v`, `git --version` ou `verifier-prerequis.ps1`.

## 2. `npx` refusé dans PowerShell
- **Symptôme** : `Impossible de charger le fichier C:\Program Files\nodejs\npx.ps1, car l'exécution de scripts est désactivée sur ce système` (`PSSecurityException`, `UnauthorizedAccess`).
- **Cause** : **Execution Policy** de PowerShell, qui bloque les scripts `.ps1`. Node.js est pourtant bien installé.
- **Solution** : utiliser **`npx.cmd`**, ou l'Invite de commandes (`cmd`). Option durable : `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`.
- **Note** : Claude Desktop lance directement `npx.cmd`, donc ce blocage ne gêne que les tests manuels.

## 3. Fichier de configuration introuvable
- **Symptôme** : impossible de trouver `claude_desktop_config.json`.
- **Cause** : le fichier est créé par l'application, il ne se télécharge pas. Pour une installation via le Microsoft Store, le chemin peut différer (hypothèse).
- **Solution** : *Settings → Desktop app → Extensions → Edit config*, ou `%APPDATA%\Claude\claude_desktop_config.json`.

## 4. Antigravity s'ouvre mais n'affiche pas le fichier
- **Symptôme** : *Edit config* ouvre Antigravity, mais il affiche une conversation ou rien, pas le fichier.
- **Cause** : Antigravity est l'**application par défaut associée aux `.json`**. Déjà ouvert, il **réutilise sa fenêtre existante** et montre son panneau d'agent au lieu du fichier.
- **Solution** : ouvrir avec le **Bloc-notes** : `Windows + R` → `notepad %APPDATA%\Claude\claude_desktop_config.json`.

## 5. Difficulté à fusionner plusieurs blocs dans le fichier de config
- **Symptôme** : la configuration est ignorée, `gemini` n'apparaît pas.
- **Cause** : **JSON invalide**. Le bloc `mcpServers` avait été collé **à la suite** du contenu existant, ce qui donne **deux objets racines** `{…}{…}`, interdit en JSON. Le parseur rejette alors le fichier entier, sans message. Un *placeholder* (`VOTRE_NOM`) n'était pas non plus remplacé.
- **Solution** : un **seul** objet racine, avec `preferences` et `mcpServers` comme **clés de même niveau**, séparées par une virgule :

```jsonc
{
  "preferences": { ... },
  "mcpServers": { "gemini": { ... } }
}
```

Vérifier avec `verifier-prerequis.ps1`, qui teste la validité du JSON.

## 6. Difficulté à fermer complètement Claude (« No servers added »)
- **Symptôme** : le fichier est correct, mais *Extensions* affiche **« No servers added »**.
- **Cause** : Claude Desktop lit la config **uniquement au lancement**. Fermer la fenêtre ne quitte pas l'application, et des **processus résiduels** restent en arrière-plan. Hypothèse supplémentaire : l'application peut réécrire le fichier si on l'édite pendant qu'elle tourne.
- **Solution** :
  1. Flèche `^` près de l'horloge → clic droit sur Claude → **Quitter**.
  2. Gestionnaire des tâches (`Ctrl+Maj+Échap`) → **Fin de tâche** sur chaque processus Claude.
  3. **Redémarrer l'ordinateur** si nécessaire. C'est ce qui a fonctionné ici.
  4. Éditer le fichier **pendant que Claude est fermé**, puis relancer.

## 7. Statut « Starting » puis déconnexion
- **Symptôme** : `gemini` reste en *Starting*. Les logs montrent `Server transport closed unexpectedly, this is likely due to the process exiting early`.
- **Cause** : au premier lancement, **cold start**, `npx` télécharge et installe le paquet (le message `npm warn deprecated node-domexception` est sans gravité). Le processus s'est ensuite **arrêté prématurément** sans écrire d'erreur. Cause exacte non établie : probablement liée à la clé (voir erreur 9).
- **Solution** : attendre 1 à 2 min au premier lancement, lire *View logs*, et lancer `tester-serveur-mcp.ps1` pour voir l'erreur réelle.

## 8. Tester la clé API dans le shell
- **Problème** : impossible de savoir si l'échec vient de la clé, du serveur ou de la configuration.
- **Solution** : **isoler la clé** en appelant l'API Gemini directement, sans Claude ni MCP : `tester-cle-api.ps1`, ou `curl.exe -H "x-goog-api-key: …" https://generativelanguage.googleapis.com/v1beta/models`. Une liste de modèles indique une clé valide, une erreur `400` ou `401` une clé refusée.
- **Leçon** : à faire **avant** de toucher à la configuration.

## 9. Erreur 401 alors que Gemini « marchait » : mauvais diagnostic
- **Symptôme** :
  ```
  401 UNAUTHENTICATED — API key not valid. reason: ACCESS_TOKEN_TYPE_UNSUPPORTED
  ```
- **Cause** : la chaîne MCP fonctionnait (le serveur répondait et Google répondait aussi). Le problème venait **uniquement de la clé API** (le *credential*).
- **Pistes essayées qui n'étaient PAS la solution** :
  - changer le *type* de clé (`AQ.` vs `AIza`) ;
  - redémarrer ou actualiser le serveur MCP ;
  - modifier un paramètre booléen comme `GOOGLE_GENAI_USE_VERTEXAI` (passer `false` à `true`).
- **Vraie solution** : **créer une nouvelle clé API** sur [aistudio.google.com/apikey](https://aistudio.google.com/apikey) et la mettre dans `GEMINI_API_KEY`.
- **Leçon** : distinguer **erreur de transport** (le serveur ne démarre pas ou ne répond pas) et **erreur d'authentification** (le serveur répond 401). Une 401 se corrige côté clé, pas côté configuration.

## 10. Même erreur après correction, dans une ancienne conversation
- **Symptôme** : après changement de clé, une conversation ouverte avant le redémarrage renvoie toujours l'ancienne erreur.
- **Cause** (explication probable) : les outils MCP d'une session sont liés au **processus serveur lancé à son ouverture**, qui garde les anciens identifiants.
- **Solution** : ouvrir une **nouvelle conversation** après chaque redémarrage de Claude Desktop.

---

## Sécurité : la clé API est un secret
- Ne jamais la coller dans un chat, une capture d'écran ou un dépôt Git.
- Elle ne doit figurer que dans la variable d'environnement du serveur (`env.GEMINI_API_KEY`).
- Si elle fuit : la **révoquer** dans AI Studio et en **générer une nouvelle** (rotation de clé). Une clé publiée peut être utilisée à vos frais.
