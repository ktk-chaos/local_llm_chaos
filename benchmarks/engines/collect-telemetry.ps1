# Adapted from the R1 collector. Not rerun or validated after adaptation.
# Requires PowerShell 7, NVIDIA SMI and Windows CIM.
# Operational limits: runs until Ctrl+C; CSV growth is not bounded.
# Monitor free disk space and use a private, dedicated output directory.
# Existing-file check and creation are not atomic; do not run concurrent
# collectors with the same RunId or use an untrusted output directory.
param(
    [Parameter(Mandatory=$true)][ValidatePattern('^[a-zA-Z0-9_-]+$')][string]$RunId,
    [string]$OutputDirectory = ".\telemetry"
)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null
$out = Join-Path $OutputDirectory "telemetry_$RunId.csv"
if (Test-Path -LiteralPath $out) { throw "Output already exists: $out" }
"Time,GpuPct,VramUsedMiB,VramTotalMiB,GpuTempC,GpuPowerW,RamAvailMB,CommitGiB,PagesInputPersec" | Set-Content -LiteralPath $out -Encoding UTF8
Write-Host "Recording to $out (Ctrl+C to stop)"
while ($true) {
    $ts = Get-Date -Format "o"
    $nv = (nvidia-smi --query-gpu=utilization.gpu,memory.used,memory.total,temperature.gpu,power.draw --format=csv,noheader,nounits | Select-Object -First 1) -replace '\s',''
    if ($LASTEXITCODE -ne 0 -or -not $nv) { throw "nvidia-smi failed" }
    $m = Get-CimInstance Win32_PerfFormattedData_PerfOS_Memory
    $c = [string]::Format([cultureinfo]::InvariantCulture,"{0:F2}",($m.CommittedBytes/1GB))
    $row = "$ts,$nv,$($m.AvailableMBytes),$c,$($m.PagesInputPersec)"
    Add-Content -LiteralPath $out -Value $row -Encoding UTF8
    Write-Host $row
    Start-Sleep -Seconds 1
}
