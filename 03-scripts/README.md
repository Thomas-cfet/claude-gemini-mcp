# Scripts à copier-coller

| Fichier | Usage |
|---|---|
| [`claude_desktop_config.example.json`](claude_desktop_config.example.json) | Bloc `mcpServers` à **fusionner** dans `%APPDATA%\Claude\claude_desktop_config.json` |
| [`verifier-prerequis.ps1`](verifier-prerequis.ps1) | Vérifie Node.js 18+, `npx`, Git et la validité du JSON, crée les dossiers `Documents\Gemini\…` |
| [`tester-cle-api.ps1`](tester-cle-api.ps1) | Teste la clé API **directement** auprès de Google, sans Claude |
| [`tester-serveur-mcp.ps1`](tester-serveur-mcp.ps1) | Lance le serveur MCP à la main pour lire ses erreurs |

## Lancer un script `.ps1`
PowerShell bloque souvent les scripts par défaut. Ouvrez PowerShell dans ce dossier et lancez :

```powershell
powershell -ExecutionPolicy Bypass -File .\verifier-prerequis.ps1
```

`-ExecutionPolicy Bypass` ne s'applique qu'à cette exécution et ne modifie pas votre système.

## Ordre conseillé
1. `verifier-prerequis.ps1`
2. `tester-cle-api.ps1`. Si la clé est refusée, inutile d'aller plus loin.
3. Modifier la config (Claude **fermé**), relancer Claude.
4. En cas d'échec seulement : `tester-serveur-mcp.ps1`.

## Test rapide sans script
```powershell
curl.exe -s -H "x-goog-api-key: VOTRE_CLE" https://generativelanguage.googleapis.com/v1beta/models
```
Une liste de modèles indique une clé valide, une erreur `400` ou `401` une clé refusée. Cette commande laisse la clé dans l'historique du terminal : préférez le script.
