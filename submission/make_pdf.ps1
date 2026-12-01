# Usage: ./make_pdf.ps1 -RepoUrl https://github.com/<user>/<repo>
param([string]$RepoUrl = "https://github.com/YOUR-USERNAME/sakura-stay-hotel-booking")
$dir = $PSScriptRoot
$html = (Get-Content "$dir\report.html" -Raw -Encoding UTF8) -replace '\{\{REPO_URL\}\}', $RepoUrl
$tmp = "$dir\_render.html"
Set-Content $tmp $html -Encoding UTF8
$chrome = "C:\Program Files\Google\Chrome\Application\chrome.exe"
$out = "$dir\TMA3084_Lab_102208_SyazwanBinSalleh.pdf"
& $chrome --headless=new --disable-gpu --no-pdf-header-footer --print-to-pdf="$out" "file:///$($tmp -replace '\\','/')" 2>$null
Start-Sleep -Seconds 3
Remove-Item $tmp
Write-Output "PDF: $out"
