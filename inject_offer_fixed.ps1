$path = "c:\Users\Win 10\reicetas dolar\index.html"
$lines = Get-Content -Path $path -Encoding UTF8
$newLines = @()
for ($i=0; $i -lt $lines.Length; $i++) {
    $lineNum = $i + 1
    if ($lineNum -lt 1060 -or $lineNum -gt 1157) {
        $newLines += $lines[$i]
    }
    if ($lineNum -eq 1060) {
        $newLines += @'
            <div class="plan-card plan-premium plan-premium-modernizado">
                <style>
                    @keyframes floatingCake {
                        0% { transform: translateY(0px) rotate(0deg); }
                        50% { transform: translateY(-15px) rotate(2deg); filter: drop-shadow(0 15px 15px rgba(0,0,0,0.4)); }
                        100% { transform: translateY(0px) rotate(0deg); }
                    }
                    .img-animated-cake {
                        animation: floatingCake 4s ease-in-out infinite;
                        max-width: 100%;
                        height: auto;
                    }
                </style>

                <div class="premium-badge" style="background: #22c55e; color: #fff; text-shadow: none;">⭐ OFERTA ESPECIAL
                </div>

                <div class="plan-header" style="margin-bottom: 25px;">
                    <span class="plan-subtitle"
                        style="color: #ffffff; font-weight: 700; letter-spacing: 1px; font-size: 14px; text-transform: uppercase; line-height: 1.4; display: block; margin-bottom: 5px;">
                        Empieza hoy tu vida saludable sin renunciar al sabor
                    </span>
                    <h2 class="plan-title"
                        style="color: #ffffff; font-size: 32px; text-shadow: 0 6px 15px rgba(0,0,0,0.6);">
                        📘 Mix de Recetas de la Chef Teresa
                    </h2>
                    <p style="color: rgba(255,255,255,0.95); font-size: 16px; margin-top: 15px; font-weight: 500;">
                        (Cuaderno digital moderno con acceso inmediato)
                    </p>
                </div>

                <div class="plan-mockup-area">
                    <div class="book-mockup-3d-premium">
                        <img decoding="async" loading="lazy"
                            src="https://i.postimg.cc/D0NbRYKX/Ofertas-especiais-de-receitas-saudaveis.png"
                            alt="Mix de Recetas" class="img-animated-cake">
                    </div>
                </div>

                <ul class="plan-list" style="padding: 0; margin: 0; list-style: none; text-align: left; margin-top: 15px;">
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.1s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">+500 Recetas de Pasteles Saludables</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Sin azúcar, sin gluten y sin lactosa — delicioso de verdad</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.2s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">Guía Completa de Sustituciones</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Aprende a adaptar cualquier receta fácilmente</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.3s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">Tabla de Índice Glucémico</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Mayor control para tu alimentación diaria</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.4s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">Recetas Organizadas por Categorías</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Rápido, práctico y fácil de usar</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.5s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">Video Clases Paso a Paso</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Perfecto incluso para principiantes</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.6s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">Clases en Vivo (acceso especial)</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Aprende directamente con expertos</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.7s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">Grupo VIP en WhatsApp</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Soporte, tips y nuevas recetas constantes</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.8s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">BONO SECRETO:</strong><br>
                            <span style="font-size: 14px; color: rgba(255,255,255,0.9); display: block; margin-top: 3px;">Recetas exclusivas solo para alumnos</span></span>
                    </li>
                    <li class="prem-list-item">
                        <div style="flex-shrink: 0; animation: checkScale 0.4s ease backwards 0.9s;"><svg viewBox="0 0 24 24" class="check-verde-glow"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg></div>
                        <span><strong style="color: #fcd34d; font-size: 17px;">Acceso inmediato después de la compra</strong></span>
                    </li>
                </ul>

                <!-- PRICE BLOCK -->
                <div class="pricing-highlight-box"
                    style="background: rgba(0,0,0,0.3); border-radius: 16px; padding: 30px 20px; text-align: center; margin-bottom: 25px; margin-top: 25px; border: 1px solid rgba(255,255,255,0.15); box-shadow: inset 0 0 25px rgba(0,0,0,0.4);">
                    
                    <div style="text-decoration: line-through; color: rgba(255,255,255,0.4); font-size: 16px; margin-bottom: 5px;">
                        ❌ De US$49.90</div>

                    <div style="color: #ffffff; font-size: 26px; font-weight: 900; margin-bottom: 5px; text-transform: uppercase;">
                        🔥 por solo</div>

                    <div style="display: flex; justify-content: center; align-items: center; position: relative; animation: pricePop 1s ease-out forwards;">
                        <div style="font-size: clamp(70px, 18vw, 100px); font-weight: 900; color: #ffffff; text-shadow: 0 5px 20px rgba(0,0,0,0.7); line-height: 1; letter-spacing: -2px; animation: pricePulseEfeito 2s infinite ease-in-out;">
                            <span style="color: #fcd34d; font-size: 0.45em; vertical-align: super; font-weight: 700;">US$</span>14.90
                        </div>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 8px; font-size: 15px; color: #fff; font-weight: 600; margin-top: 20px;">
                        <span style="display: flex; align-items: center; justify-content: center; gap: 8px;"><svg viewBox="0 0 24 24" style="fill: #22c55e; width: 24px; height: 24px;"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg> ✔ Pago único</span>
                        <span style="display: flex; align-items: center; justify-content: center; gap: 8px;"><svg viewBox="0 0 24 24" style="fill: #22c55e; width: 24px; height: 24px;"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg> ✔ Sin mensualidades</span>
                        <span style="display: flex; align-items: center; justify-content: center; gap: 8px;"><svg viewBox="0 0 24 24" style="fill: #22c55e; width: 24px; height: 24px;"><path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" /></svg> ✔ Garantía de 15 días</span>
                    </div>
                </div>

                <a href="https://pay.hotmart.com/B104084789Y?checkoutMode=10" class="btn-premium-new">👉 QUIERO EMPEZAR AHORA</a>
            </div>
'@
    }
}
Set-Content -Path $path -Value $newLines -Encoding UTF8
Write-Output "Animated premium offer injected successfully with SVGs fixed"
