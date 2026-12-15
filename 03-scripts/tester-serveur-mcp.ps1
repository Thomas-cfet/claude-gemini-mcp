# Lance le serveur MCP Gemini à la main, avec les mêmes réglages que Claude Desktop,
# pour voir les erreurs qu'il n'affiche pas dans les logs de Claude.
# Si rien ne s'affiche et que le programme reste en attente : il fonctionne.
# Arrêter avec Ctrl+C.
# Lancement :
#   powershell -ExecutionPolicy Bypass -File .\tester-serveur-mcp.ps1

$secure = Read-Host "Collez votre clé API Gemini (saisie masquée)" -AsSecureString
$env:GEMINI_API_KEY = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
    [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure))
$env:GOOGLE_GENAI_USE_VERTEXAI = "false"

Write-Host "Démarrage du serveur (1 à 2 minutes au premier lancement)..." -ForegroundColor Cyan
# npx.cmd plutôt que npx : contourne le blocage de npx.ps1 par l'Execution Policy
npx.cmd -y github:mnthe/gemini-mcp-server

Remove-Item Env:GEMINI_API_KEY -ErrorAction SilentlyContinue
