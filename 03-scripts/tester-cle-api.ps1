# Teste une clé API Gemini directement, sans Claude ni MCP.
# Permet de savoir si un problème vient de la CLÉ ou de la CONFIGURATION.
# La clé est saisie masquée : elle n'apparaît ni à l'écran ni dans l'historique.
# Lancement :
#   powershell -ExecutionPolicy Bypass -File .\tester-cle-api.ps1

$secure = Read-Host "Collez votre clé API Gemini (saisie masquée)" -AsSecureString
$key = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
    [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure))

if (-not $key.StartsWith("AIza")) {
    Write-Host "[!] La clé ne commence pas par 'AIza'. Ce n'est probablement pas une clé AI Studio." -ForegroundColor Yellow
}

try {
    $r = Invoke-RestMethod -Method Get `
        -Uri "https://generativelanguage.googleapis.com/v1beta/models" `
        -Headers @{ "x-goog-api-key" = $key }
    $n = @($r.models).Count
    Write-Host "[OK] Clé valide : $n modèles accessibles." -ForegroundColor Green
    Write-Host "     Le problème éventuel vient donc de la configuration, pas de la clé."
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    Write-Host "[X] Clé refusée (HTTP $code)." -ForegroundColor Red
    Write-Host $_.ErrorDetails.Message
    Write-Host "`nSolution : créez une NOUVELLE clé sur https://aistudio.google.com/apikey"
} finally {
    $key = $null
}
