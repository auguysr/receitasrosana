$filePath = "c:\Users\Win 10\reicetas dolar\index.html"
$cssPath = "c:\Users\Win 10\reicetas dolar\style.css"
$content = Get-Content -Path $filePath -Raw -Encoding UTF8

# 1. Extract <style> contents
$styleBlocks = [scriptblock]::Create('return [regex]::Matches($args[0], "(?s)<style>(.*?)</style>")')
$matches = $styleBlocks.Invoke($content)

$cssContent = ""
foreach ($match in $matches) {
    if ($match.Groups.Count -gt 1) {
        $cssContent += $match.Groups[1].Value + "`r`n"
    }
}

# Fix css
$cssContent = $cssContent -replace 'animation:\s*floatRotate[^;]+;', '/* removed heavy floating rotation */'
$cssContent = $cssContent -replace 'backdrop-filter:\s*[^;]+;', '/* removed blur */'

Set-Content -Path $cssPath -Value $cssContent -Encoding UTF8

# Remove all <style> blocks
$content = [regex]::Replace($content, '(?s)<style>.*?</style>', '')

# Add `<link rel="stylesheet" href="style.css">`
if ($content -match '</title>') {
    $content = $content -replace '</title>', "</title>`r`n    <link rel=`"stylesheet`" href=`"style.css`">"
}

# 2. VSL video -> div & Iframe replacement
$oldVideo = '<video id="vsl-video" playsinline preload="none" poster="vsl-thumbnail.jpg"'
$newVideoDiv = '<div id="vsl-video-frame" style="position:absolute; top:0; left:0; width:100%; height:100%; z-index:2;"></div>'
$newVideoDiv += '<img src="vsl-thumbnail.jpg" id="vsl-thumb" style="position: absolute; top:0; left:0; width:100%; height:100%; object-fit: cover; z-index: 1;">'

# We replace the entire video block safely. Let's just find `<video id="vsl-video" * </video>`
$content = [regex]::Replace($content, '(?s)<video id="vsl-video"[\s\S]*?</video>', $newVideoDiv)

# 3. JS Replacements
$content = $content -replace "const vslVideo = document.getElementById\('vsl-video'\);", "const vslVideo = document.getElementById('vsl-video-frame');"

# Remove the JS inside `if (vslVideo.paused)` and replace it. Since it's multiline, we'll try a regex.
$repl = "
                    const frameContainer = document.getElementById('vsl-video-frame');
                    if(frameContainer && frameContainer.innerHTML === '') {
                        frameContainer.innerHTML = '<iframe src=`"https://streamable.com/e/qzoxer?autoplay=1&nocontrols=0`" frameborder=`"0`" width=`"100%`" height=`"100%`" allowfullscreen style=`"width:100%;height:100%;position:absolute;left:0px;top:0px;overflow:hidden;`"></iframe>';
                        vslPlayBtn.style.display = 'none';
                        const thumb = document.getElementById('vsl-thumb');
                        if(thumb) thumb.style.display = 'none';
                    }
"

$content = [regex]::Replace($content, '(?s)if \(vslVideo\.paused\) \{.*?\vslVideo\.pause\(\);\s*.*?\}', $repl)

# Remove other listeners
$content = [regex]::Replace($content, '(?s)vslVideo\.addEventListener\(''ended''[\s\S]*\}\);', '/* removed ended listener */')
$content = [regex]::Replace($content, '(?s)vslVideo\.addEventListener\(''pause''[\s\S]*\}\);', '/* removed pause listener */')
$content = [regex]::Replace($content, '(?s)vslVideo\.addEventListener\(''play''[\s\S]*\}\);', '/* removed play listener */')

Set-Content -Path $filePath -Value $content -Encoding UTF8
Write-Host "Refactoring done via Powershell"
