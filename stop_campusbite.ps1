$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$LogDir = Join-Path $ProjectDir "logs"

foreach ($name in @("api", "ui")) {
    $pidFile = Join-Path $LogDir "$name.pid"
    if (Test-Path $pidFile) {
        $procId = Get-Content $pidFile
        $proc = Get-Process -Id $procId -ErrorAction SilentlyContinue
        if ($proc) {
            Stop-Process -Id $procId -Force
            Write-Host "🛑 تم إيقاف $name (PID: $procId)" -ForegroundColor Yellow
        } else {
            Write-Host "ℹ️ عملية $name (PID: $procId) متوقفة بالفعل."
        }
        Remove-Item $pidFile -Force
    }
}