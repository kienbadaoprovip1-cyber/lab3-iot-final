param([ValidateSet('cpu','dml')][string]$Provider = 'cpu')
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$env:ORT_NUM_THREADS = '4'
$env:ORT_PROVIDER = $Provider
$env:MODEL_BACKEND = 'yolo'
$env:MODEL_FOLDER = 'model_yolo_nano'
$env:EXECUTION_LOCATION = 'local'
$env:PORT = '8080'
& npm.cmd start
exit $LASTEXITCODE
