$ErrorActionPreference = "Stop"

$Root = $PSScriptRoot
Set-Location $Root

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "Created .env. Open it and fill in your API keys before starting."
}

if (-not (Test-Path "frontend\.env")) {
    Copy-Item "frontend\.env.example" "frontend\.env"
}

$BackendUrl = "http://localhost:8001"
if (Test-Path ".env") {
    $BackendUrlLine = Get-Content ".env" | Where-Object { $_ -match '^EXPO_PUBLIC_BACKEND_URL=' } | Select-Object -First 1
    if ($BackendUrlLine) {
        $BackendUrl = ($BackendUrlLine -split '=', 2)[1].Trim()
    }
}
Set-Content "frontend\.env" "EXPO_PUBLIC_BACKEND_URL=$BackendUrl"

$PythonCommand = Get-Command py -ErrorAction SilentlyContinue
if ($PythonCommand) {
    py -3 -m venv "backend\.venv"
} else {
    python -m venv "backend\.venv"
}
& "backend\.venv\Scripts\python.exe" -m pip install --upgrade pip
& "backend\.venv\Scripts\python.exe" -m pip install -r "backend\requirements.txt"

Set-Location "frontend"
corepack enable
corepack yarn install
