# Claude + Gemini via MCP

Connecter **Claude Desktop** à **Google Gemini** grâce au protocole MCP (Model Context Protocol), pour que Claude puisse regarder des vidéos YouTube, analyser de l'audio et générer images, voix, musique et vidéos, tout en gardant Claude comme « chef d'orchestre ».

Testé sur **Windows 11** avec le serveur communautaire [`mnthe/gemini-mcp-server`](https://github.com/mnthe/gemini-mcp-server) en mode **Google AI Studio** (clé API, sans compte Google Cloud).

## Contenu du dépôt

| Dossier | Contenu |
|---|---|
| [`01-fonctionnement-et-interet/`](01-fonctionnement-et-interet/) | Comment ça marche, et pourquoi combiner Claude et Gemini (podcasts, YouTube, vidéos…) |
| [`02-guide-installation/`](02-guide-installation/) | Guide pas à pas, et [coûts et paiement](02-guide-installation/paiement.md) |
| [`03-scripts/`](03-scripts/) | Fichiers et scripts prêts à copier-coller (config, tests) |
| [`04-erreurs/`](04-erreurs/) | Toutes les erreurs rencontrées, avec leur cause et leur solution |

## En 5 étapes

1. Installer **Node.js** (LTS) et **Git**. Vérifier avec [`03-scripts/verifier-prerequis.ps1`](03-scripts/verifier-prerequis.ps1).
2. Créer une **clé API** sur [aistudio.google.com/apikey](https://aistudio.google.com/apikey). Elle doit commencer par `AIza`. La tester avec [`03-scripts/tester-cle-api.ps1`](03-scripts/tester-cle-api.ps1).
3. **Quitter complètement** Claude Desktop.
4. Ajouter le bloc `mcpServers` de [`03-scripts/claude_desktop_config.example.json`](03-scripts/claude_desktop_config.example.json) dans `%APPDATA%\Claude\claude_desktop_config.json`.
5. Relancer Claude Desktop, vérifier dans *Settings → Desktop app → Extensions* que `gemini` est **Running**, puis ouvrir une **nouvelle conversation**.

> ⚠️ **Ne jamais commiter de clé API.** Le `.gitignore` exclut les fichiers de config réels. Si une clé fuit, révoquez-la et régénérez-en une.
