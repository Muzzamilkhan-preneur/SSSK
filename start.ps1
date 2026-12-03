$ErrorActionPreference = "Stop"

$Root = $PSScriptRoot
$EnvFile = Join-Path $Root ".env"

if (-not (Test-Path $EnvFile)) {
    throw "Missing .env. Run setup.ps1 first."
}

$EnvText = Get-Content $EnvFile -Raw
if ($EnvText -match "your-openai-api-key|your-project\.supabase\.co|your-supabase-service-role-key") {
    throw "Configure your keys in .env before starting."
}

$BackendUrlLine = Get-Content $EnvFile | Where-Object { $_ -match '^EXPO_PUBLIC_BACKEND_URL=' } | Select-Object -First 1
if ($BackendUrlLine) {
    $BackendUrl = ($BackendUrlLine -split '=', 2)[1].Trim()
    Set-Content (Join-Path $Root "frontend\.env") "EXPO_PUBLIC_BACKEND_URL=$BackendUrl"
}

$BackendPython = Join-Path $Root "backend\.venv\Scripts\python.exe"
if (-not (Test-Path $BackendPython)) {
    throw "Backend dependencies are not installed. Run setup.ps1 first."
}

Start-Process -FilePath "powershell" -ArgumentList @(
    "-NoExit",
    "-Command",
    "Set-Location '$((Join-Path $Root 'backend').Replace("'","''"))'; & '$($BackendPython.Replace("'","''"))' -m uvicorn server:app --reload --host 0.0.0.0 --port 8001"
)

Start-Process -FilePath "powershell" -ArgumentList @(
    "-NoExit",
    "-Command",
    "Set-Location '$((Join-Path $Root 'frontend').Replace("'","''"))'; corepack yarn web"
)
