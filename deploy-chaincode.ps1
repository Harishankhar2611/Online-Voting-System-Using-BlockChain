$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$samples = Join-Path $PSScriptRoot 'fabric-samples'
if (-not (Test-Path (Join-Path $samples 'test-network\network.sh'))) { throw 'Run start-network.ps1 first.' }
$chaincodePath = (Join-Path $projectRoot 'blockchain\chaincode').Replace('\', '/')
$command = "cd '$($samples.Replace('\','/'))/test-network' && ./network.sh up createChannel -ca && ./network.sh deployCC -ccn securevote -ccp '$chaincodePath' -ccl javascript"
& 'C:\Program Files\Git\bin\bash.exe' -lc $command
if ($LASTEXITCODE -ne 0) { throw 'Fabric network or chaincode deployment failed.' }
