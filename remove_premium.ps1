$path = "c:\Users\Win 10\reicetas dolar\index.html"
$lines = Get-Content -Path $path -Encoding UTF8
$newLines = @()
for ($i=0; $i -lt $lines.Length; $i++) {
    $lineNum = $i + 1
    if ($lineNum -lt 1148 -or $lineNum -gt 1333) {
        $newLines += $lines[$i]
    }
}
Set-Content -Path $path -Value $newLines -Encoding UTF8
Write-Output "Premium plan removed"
