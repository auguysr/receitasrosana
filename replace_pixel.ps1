$path = 'c:\Users\Win 10\reicetas dolar\index.html'
$content = Get-Content -Raw -Path $path -Encoding UTF8

$regex = '(?s)<!-- Meta Pixel Code -->.*?<!-- End Meta Pixel Code -->\s*(<!-- Meta Pixel Code -->.*?<!-- End Meta Pixel Code -->)?'

$replacement = @"
<!-- Meta Pixel Code -->
    <script>
        !function(f,b,e,v,n,t,s)
        {if(f.fbq)return;n=f.fbq=function(){n.callMethod?
        n.callMethod.apply(n,arguments):n.queue.push(arguments)};
        if(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version='2.0';
        n.queue=[];t=b.createElement(e);t.async=!0;
        t.src=v;s=b.getElementsByTagName(e)[0];
        s.parentNode.insertBefore(t,s)}(window, document,'script',
        'https://connect.facebook.net/en_US/fbevents.js');
        fbq('init', '1287174016704765');
        fbq('track', 'PageView');
    </script>
    <noscript><img height="1" width="1" style="display:none"
        src="https://www.facebook.com/tr?id=1287174016704765&ev=PageView&noscript=1"
    /></noscript>
    <!-- End Meta Pixel Code -->
"@

$content = [regex]::Replace($content, $regex, $replacement)

Set-Content -Path $path -Value $content -Encoding UTF8
Write-Output "Pixel Replacement Complete"
