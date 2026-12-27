
$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectDir

$PythonExe = Join-Path $ProjectDir ".venv\Scripts\python.exe"
if (-not (Test-Path $PythonExe)) {
    Write-Error "Missing .venv python at: $PythonExe"
    exit 1
}

$LogDir = Join-Path $ProjectDir "logs"
New-Item -ItemType Directory -Path $LogDir -Force | Out-Null

$ApiOut = Join-Path $LogDir "api_stdout.log"
$ApiErr = Join-Path $LogDir "api_stderr.log"

$ApiProc = Start-Process -FilePath $PythonExe `
    -ArgumentList "-m uvicorn src.api.main:app --host 127.0.0.1 --port 8000" `
    -WorkingDirectory $ProjectDir `
    -WindowStyle Hidden `
    -RedirectStandardOutput $ApiOut `
    -RedirectStandardError $ApiErr `
    -PassThru

$UiOut = Join-Path $LogDir "ui_stdout.log"
$UiErr = Join-Path $LogDir "ui_stderr.log"

$UiProc = Start-Process -FilePath $PythonExe `
    -ArgumentList "-m streamlit run src/ui/app.py --server.port 8501 --server.headless true" `
    -WorkingDirectory $ProjectDir `
    -WindowStyle Hidden `
    -RedirectStandardOutput $UiOut `
    -RedirectStandardError $UiErr `
    -PassThru

"$($ApiProc.Id)" | Set-Content (Join-Path $LogDir "api.pid")
"$($UiProc.Id)"  | Set-Content (Join-Path $LogDir "ui.pid")

Write-Host "Started in background:" -ForegroundColor Green
Write-Host "  API:       http://127.0.0.1:8000/docs  (PID: $($ApiProc.Id))"
Write-Host "  Streamlit: http://localhost:8501       (PID: $($UiProc.Id))"
Write-Host "  Logs:      $LogDir"