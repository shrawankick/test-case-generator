<#
    Spin up the entire local development stack for Windows users.
    Requires Docker, .NET 8 SDK and Node.js to be installed.
#>

Write-Host "Starting infrastructure services…"
Push-Location infra
docker compose up -d
Pop-Location

Write-Host "Starting backend API…"
Start-Process -NoNewWindow -FilePath "dotnet" -WorkingDirectory "backend/src/Api" -ArgumentList "run"

Write-Host "Starting background worker…"
Start-Process -NoNewWindow -FilePath "dotnet" -WorkingDirectory "backend/src/Worker" -ArgumentList "run"

Write-Host "Starting frontend…"
Push-Location frontend/web
npm install
Start-Process -NoNewWindow -FilePath "npm" -ArgumentList "run dev"
Pop-Location