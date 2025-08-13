
Write-Host "Downloading AluPerf..." -ForegroundColor Cyan
$repo = "https://github.com/rameshjesani917-arch/aluperf/raw/main"

# Download EXE
Invoke-WebRequest "$repo/app/AluPerf.exe" -OutFile "$PSScriptRoot\AluPerf.exe"

# Download resources as ZIP
Write-Host "Downloading resources..." -ForegroundColor Yellow
Invoke-WebRequest "$repo/resources.zip" -OutFile "$PSScriptRoot\resources.zip"

# Extract resources
Expand-Archive "$PSScriptRoot\resources.zip" -DestinationPath "$PSScriptRoot\resources" -Force

# Launch the app
Write-Host "Launching AluPerf..." -ForegroundColor Green
Start-Process "$PSScriptRoot\AluPerf.exe"
