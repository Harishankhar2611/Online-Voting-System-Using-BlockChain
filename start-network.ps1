$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$samples = Join-Path $PSScriptRoot 'fabric-samples'
if (-not (Test-Path $samples)) { git clone --depth 1 https://github.com/hyperledger/fabric-samples.git $samples }
Write-Host 'Install Fabric binaries and images using Git Bash:'
Write-Host "& 'C:\Program Files\Git\bin\bash.exe' -lc 'cd \"$($samples -replace '\\','/')\" && curl -sSLO https://raw.githubusercontent.com/hyperledger/fabric/main/scripts/install-fabric.sh && bash install-fabric.sh docker samples binary'"
Write-Host 'After it completes, run deploy-chaincode.ps1.'
