$stlink = "C:\Program Files (x86)\STMicroelectronics\STM32 ST-LINK Utility\ST-LINK Utility\ST-LINK_CLI.exe"
$addr  = "0x20000090"
$len   = 32

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  BME280 Live Monitor" -ForegroundColor Cyan
Write-Host "  Press Ctrl+C to exit" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

while ($true) {
    $output = & $stlink -c SWD HOTPLUG -r8 $addr $len 2>$null
    $hexLines = $output | Select-String '^\s*0x[0-9A-Fa-f]+\s*:'
    $allBytes = @()
    foreach ($hexLine in $hexLines) {
        $line = $hexLine.Line
        $pos = $line.IndexOf(":")
        if ($pos -gt 0) {
            $hexPart = $line.Substring($pos + 1).Trim()
            $lineBytes = $hexPart -split '\s+' | Where-Object { $_ -match '^[0-9A-Fa-f]{2}$' }
            $allBytes += $lineBytes
        }
    }
    if ($allBytes.Count -gt 0) {
        $text = ""
        foreach ($b in $allBytes) {
            $c = [convert]::ToInt32($b, 16)
            if ($c -ge 32 -and $c -le 126) { $text += [char]$c }
            if ($c -eq 0 -or $c -eq 10) { break }
        }
        if ($text.Trim().Length -gt 0) {
            $timestamp = Get-Date -Format "HH:mm:ss"
            Write-Host "[$timestamp] " -NoNewline -ForegroundColor DarkGray
            Write-Host $text.Trim() -ForegroundColor Green
        }
    }
    Start-Sleep -Seconds 2
}
