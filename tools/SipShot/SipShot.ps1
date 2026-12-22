$url = 'https://raw.githubusercontent.com/Sippicom-IT-SOLUTIONS/Siptools/main/bin/SipShot.exe'
$dest = Join-Path $env:TEMP 'SipShot.exe'

Write-Host '--> Downloading SIPPICOM SipShot to %TEMP% and starting it...' -ForegroundColor Cyan

try {
    $wc = New-Object System.Net.WebClient
    $wc.DownloadFile($url, $dest)
    Start-Process -FilePath $dest
    Write-Host '[OK] SipShot started.' -ForegroundColor Green
} catch {
    Write-Host '[Error] Could not launch SipShot binary.' -ForegroundColor Yellow
}
