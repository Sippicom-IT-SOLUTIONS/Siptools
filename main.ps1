$BASE_URL = 'https://raw.githubusercontent.com/Sippicom-IT-SOLUTIONS/Siptools/main'
$esc = [char]27
$orange = "$esc[38;2;247;141;31m"
$gold   = "$esc[38;2;255;184;28m"
$reset  = "$esc[0m"

# String-based shade blocks for 100% codepage immunity
$b0 = ' '
$b1 = "$([char]0x2591)" # light shade
$b2 = "$([char]0x2592)" # medium shade
$b3 = "$([char]0x2593)" # dark shade
$b4 = "$([char]0x2588)" # full block

function Show-Header {
    Clear-Host
    Write-Host ''
    Write-Host ("                $orange" + '       ' + $b1 + ($b2 * 18) + $b1 + "$reset")
    Write-Host ("                $orange" + '      ' + $b2 + $b3 + $b2 + $b1 + '              ' + $b1 + ($b2 * 2) + $b1 + "$reset")
    Write-Host ("                $orange" + '   ' + $b1 + ' ' + $b1 + $b3 + ($b1 * 19) + ($b2 * 2) + ($b1 * 3) + "$reset")
    Write-Host ("                $orange" + ' ' + $b1 + ($b2 * 2) + ($b1 * 2) + $b3 + ($b1 * 20) + ($b2 * 5) + $b1 + "$reset")
    Write-Host ("                $orange" + $b1 + $b3 + $b2 + '  ' + $b2 + $b3 + $b1 + '                  ' + $b1 + $b3 + $b1 + '  ' + $b2 + $b3 + $b2 + "$reset")
    Write-Host ("                $orange" + ($b2 * 2) + '   ' + $b1 + $b2 + $b1 + '                  ' + $b1 + $b2 + $b1 + '   ' + ($b1 * 2) + "$reset")
    Write-Host ("                $orange" + $b1 + $b3 + $b2 + '  ' + ($b1 * 2) + '                    ' + ($b1 * 2) + "$reset")
    Write-Host ("                $orange" + ' ' + $b1 + ($b2 * 5) + ($b1 * 20) + $b2 + ($b1 * 3) + "$reset")
    Write-Host ("                $orange" + '   ' + ($b1 * 3) + $b2 + ($b1 * 20) + ($b2 * 5) + $b1 + "$reset")
    Write-Host ("                $orange" + '     ' + ($b1 * 2) + '                    ' + ($b1 * 2) + '  ' + $b2 + $b3 + $b1 + "$reset")
    Write-Host ("                $orange" + ($b1 * 2) + '   ' + $b1 + $b2 + $b1 + '                  ' + $b1 + $b2 + $b1 + '   ' + ($b2 * 2) + "$reset")
    Write-Host ("                $orange" + $b2 + $b3 + $b2 + '  ' + $b1 + $b3 + $b1 + '                  ' + $b1 + $b3 + $b2 + '  ' + $b2 + $b3 + $b1 + "$reset")
    Write-Host ("                $orange" + ' ' + $b1 + ($b2 * 5) + ($b1 * 20) + $b3 + ($b1 * 2) + ($b2 * 2) + $b1 + "$reset")
    Write-Host ("                $orange" + '   ' + ($b1 * 3) + ($b2 * 2) + ($b1 * 19) + $b3 + $b1 + ' ' + $b1 + "$reset")
    Write-Host ("                $orange" + '      ' + $b1 + ($b2 * 2) + $b1 + '              ' + $b1 + $b2 + $b3 + $b2 + "$reset")
    Write-Host ("                $orange" + '       ' + $b1 + ($b2 * 18) + $b1 + "$reset")
    Write-Host ''
    Write-Host "                 $gold--== SIPPICOM IT-SOLUTIONS ==--$reset"
    Write-Host '==================================================================' -ForegroundColor DarkYellow
    Write-Host '               SIPPICOM IT-SOLUTIONS - SIPTOOLS HUB' -ForegroundColor Yellow
    Write-Host '     Downloads the selected tool from GitHub and starts it' -ForegroundColor Gray
    Write-Host '==================================================================' -ForegroundColor DarkYellow
    Write-Host ''
}

function Launch-Tool ($ToolName, $ExeName) {
    Write-Host ''
    Write-Host ('--> Downloading ' + $ToolName + ' to %TEMP% and starting it...') -ForegroundColor Cyan
    $exeUrl = $BASE_URL + '/bin/' + $ExeName
    $targetPath = Join-Path $env:TEMP $ExeName
    try {
        $wc = New-Object System.Net.WebClient
        $wc.DownloadFile($exeUrl, $targetPath)
        Start-Process -FilePath $targetPath
        Write-Host ('[OK] ' + $ToolName + ' started.') -ForegroundColor Green
    } catch {
        Write-Host ('[Error] Could not fetch ' + $ExeName) -ForegroundColor Yellow
    }
}

do {
    Show-Header
    Write-Host 'Select a tool:' -ForegroundColor Cyan
    Write-Host ''
    Write-Host '  [1] > RootOfTrust    - RDP File Signing & Certificates' -ForegroundColor White
    Write-Host '  [2] > PaperJamZero   - Print Spooler Repair & Printer Migration' -ForegroundColor White
    Write-Host '  [3] > TurnKeyPC      - Workstation Setup (with window)' -ForegroundColor White
    Write-Host '  [4] > TurnKeyFast    - Workstation Setup (no prompts)' -ForegroundColor White
    Write-Host '  [5] > CtrlAltPass    - Password & PIN Generator' -ForegroundColor White
    Write-Host '  [6] > PingMeMaybe    - Network Scanner & Topology Map' -ForegroundColor White
    Write-Host '  [7] > SipShot        - Click Recorder for Step-by-Step Guides' -ForegroundColor White
    Write-Host '  [8] > Download All   - Save all seven .exe files to this folder' -ForegroundColor White
    Write-Host '  [Q] > Exit' -ForegroundColor Red
    Write-Host ''
    Write-Host 'Enter selection [1-8, Q]: ' -NoNewline -ForegroundColor Yellow

    $choice = Read-Host

    switch ($choice) {
        '1' { Launch-Tool 'RootOfTrust' 'RootOfTrust.exe'; Start-Sleep -Seconds 1 }
        '2' { Launch-Tool 'PaperJamZero' 'PaperJamZero.exe'; Start-Sleep -Seconds 1 }
        '3' { Launch-Tool 'TurnKeyPC' 'TurnKeyPC.exe'; Start-Sleep -Seconds 1 }
        '4' { Launch-Tool 'TurnKeyFast' 'TurnKeyFast.exe'; Start-Sleep -Seconds 1 }
        '5' { Launch-Tool 'CtrlAltPass' 'CtrlAltPass.exe'; Start-Sleep -Seconds 1 }
        '6' { Launch-Tool 'PingMeMaybe' 'PingMeMaybe.exe'; Start-Sleep -Seconds 1 }
        '7' { Launch-Tool 'SipShot' 'SipShot.exe'; Start-Sleep -Seconds 1 }
        '8' {
            Write-Host ''
            Write-Host '--> Downloading all seven .exe files to the current folder...' -ForegroundColor Cyan
            $bins = @('RootOfTrust.exe', 'PaperJamZero.exe', 'TurnKeyPC.exe', 'TurnKeyFast.exe', 'CtrlAltPass.exe', 'PingMeMaybe.exe', 'SipShot.exe')
            $wc = New-Object System.Net.WebClient
            $failed = 0
            foreach ($b in $bins) {
                Write-Host ('    Downloading ' + $b + ' ... ') -NoNewline
                try {
                    $wc.DownloadFile($BASE_URL + '/bin/' + $b, (Join-Path (Get-Location).Path $b))
                    Write-Host 'OK' -ForegroundColor Green
                } catch {
                    Write-Host 'Failed' -ForegroundColor Red
                    $failed++
                }
            }
            Write-Host ''
            if ($failed -eq 0) {
                Write-Host ('All ' + $bins.Count + ' files saved to ' + (Get-Location).Path + '.')
            } else {
                Write-Host ([string]$failed + ' of ' + $bins.Count + ' downloads failed. Check the network and try again.') -ForegroundColor Yellow
            }
            Write-Host 'Press any key to continue...'
            [void][Console]::ReadKey($true)
        }
        'Q' {
            Write-Host ''
            Write-Host 'Siptools hub closed.' -ForegroundColor Yellow
            break
        }
    }
} while ($choice -ne 'Q')
