# Run a job on Windows and ping Picokoi (https://picokoi.com): success, or /fail on error.
# Schedule with Task Scheduler, for example:
#   schtasks /Create /SC DAILY /ST 03:00 /TN "Nightly job" /TR "pwsh -File C:\jobs\job.ps1"
# Set PICOKOI_PING_URL (https://ping.picokoi.com/<token>) as a machine environment variable.

$ErrorActionPreference = 'Stop'

function Send-PicokoiPing([string]$Suffix = '') {
    if (-not $env:PICOKOI_PING_URL) { return }
    try {
        Invoke-RestMethod -Uri ($env:PICOKOI_PING_URL + $Suffix) -TimeoutSec 10 | Out-Null
    } catch {
        Write-Warning 'picokoi ping failed'
    }
}

try {
    Write-Output 'replace with your job'
    Send-PicokoiPing
} catch {
    Send-PicokoiPing '/fail'
    throw
}
