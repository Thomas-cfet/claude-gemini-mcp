# Vérifie Node.js, npx et Git, puis crée les dossiers de sortie Gemini.
# Lancement (si les scripts sont bloqués) :
#   powershell -ExecutionPolicy Bypass -File .\verifier-prerequis.ps1

$ok = $true

function Test-Cmd($name, $versionArgs) {
    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if (-not $cmd) {
        Write-Host "[X] $name introuvable. Installez-le puis rouvrez le terminal (ou redémarrez)." -ForegroundColor Red
        return $false
    }
    $v = & $cmd.Source $versionArgs 2>&1 | Select-Object -First 1
    Write-Host "[OK] $name : $v" -ForegroundColor Green
    return $true
}

if (-not (Test-Cmd "node" "-v")) { $ok = $false }
else {
    $major = [int]((node -v).TrimStart("v").Split(".")[0])
    if ($major -lt 18) {
        Write-Host "[X] Node.js $major trop ancien : il faut v18 ou plus." -ForegroundColor Red
        $ok = $false
    }
}
# npx.cmd évite le blocage de l'Execution Policy sur npx.ps1
if (-not (Test-Cmd "npx.cmd" "-v")) { $ok = $false }
if (-not (Test-Cmd "git" "--version")) { $ok = $false }

$base = Join-Path ([Environment]::GetFolderPath("MyDocuments")) "Gemini"
foreach ($sub in "images", "audio", "musique", "videos") {
    New-Item -ItemType Directory -Force -Path (Join-Path $base $sub) | Out-Null
}
Write-Host "[OK] Dossiers de sortie prêts : $base" -ForegroundColor Green
Write-Host "     Votre nom d'utilisateur pour la config : $env:USERNAME"

$config = Join-Path $env:APPDATA "Claude\claude_desktop_config.json"
if (Test-Path $config) {
    Write-Host "[OK] Fichier de config trouvé : $config" -ForegroundColor Green
    try {
        Get-Content $config -Raw | ConvertFrom-Json | Out-Null
        Write-Host "[OK] Le JSON est valide." -ForegroundColor Green
    } catch {
        Write-Host "[X] Le JSON est INVALIDE (virgule, accolade ou deux blocs collés ?)." -ForegroundColor Red
        $ok = $false
    }
} else {
    Write-Host "[!] Config absente à $config. Utilisez Settings > Developer > Edit config dans Claude Desktop." -ForegroundColor Yellow
}

if ($ok) { Write-Host "`nTout est prêt." -ForegroundColor Green }
else { Write-Host "`nCorrigez les points en rouge avant de continuer." -ForegroundColor Red }
