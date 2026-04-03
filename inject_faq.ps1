$path = "c:\Users\Win 10\reicetas dolar\index.html"
$content = Get-Content -Raw -Path $path -Encoding UTF8

$target = @"
    <!-- ============================================================
     SECTION 6B — GUARANTEE
============================================================ -->
"@

$faqHTML = @"
    <!-- ============================================================
     SECTION FAQ
============================================================ -->
    <section class="section-faq" id="faq-section">
        <style>
            .section-faq {
                background-color: #faf9f6;
                padding: 60px 20px;
                position: relative;
                z-index: 2;
            }
            .faq-container {
                max-width: 800px;
                margin: 0 auto;
            }
            .faq-title {
                text-align: center;
                color: #ea580c;
                font-family: 'Source Serif 4', serif;
                font-weight: 900;
                font-style: italic;
                font-size: clamp(32px, 6vw, 45px);
                margin-bottom: 40px;
                text-transform: uppercase;
            }
            .faq-item {
                background: #ffffff;
                border-radius: 12px;
                margin-bottom: 15px;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
                overflow: hidden;
                border: 1px solid #e5e7eb;
            }
            .faq-question {
                width: 100%;
                text-align: left;
                padding: 20px;
                background: none;
                border: none;
                display: flex;
                justify-content: space-between;
                align-items: center;
                cursor: pointer;
                font-weight: 700;
                font-size: 16px;
                color: #451a03;
                font-family: 'Montserrat', sans-serif;
                transition: background 0.3s;
            }
            .faq-question:hover {
                background: #fffbeb;
            }
            .faq-icon {
                font-size: 26px;
                color: #f0a82b;
                transition: transform 0.3s ease;
                font-weight: 400;
                line-height: 1;
            }
            .faq-answer {
                max-height: 0;
                overflow: hidden;
                transition: max-height 0.4s ease-out;
                background: #ffffff;
            }
            .faq-answer-inner {
                padding: 0 20px 20px 20px;
                color: #4b5563;
                font-family: 'Montserrat', sans-serif;
                font-size: 15px;
                line-height: 1.5;
            }
            .faq-item.active .faq-answer {
                max-height: 350px;
            }
            .faq-item.active .faq-icon {
                transform: rotate(45deg);
            }
            @media (max-width: 600px) {
                .section-faq {
                    padding: 40px 15px;
                }
                .faq-question {
                    font-size: 15px;
                    padding: 15px;
                }
                .faq-answer-inner {
                    padding: 0 15px 15px 15px;
                }
            }
        </style>

        <div class="faq-container">
            <h2 class="faq-title">Preguntas Frecuentes</h2>

            <div class="faq-accordion">
                <!-- ITEM 1 -->
                <div class="faq-item">
                    <button class="faq-question">
                        <span>1. ¿Las recetas son realmente sin gluten, azúcar y lactosa?</span>
                        <span class="faq-icon">+</span>
                    </button>
                    <div class="faq-answer">
                        <div class="faq-answer-inner">
                            Sí, todas las recetas fueron desarrolladas especialmente para ser 100% libres de gluten, azúcar refinada y lactosa, sin perder sabor ni textura.
                        </div>
                    </div>
                </div>

                <!-- ITEM 2 -->
                <div class="faq-item">
                    <button class="faq-question">
                        <span>2. ¿Necesito experiencia en cocina para preparar las recetas?</span>
                        <span class="faq-icon">+</span>
                    </button>
                    <div class="faq-answer">
                        <div class="faq-answer-inner">
                            No. Las recetas están explicadas paso a paso, de forma sencilla, ideales incluso para principiantes.
                        </div>
                    </div>
                </div>

                <!-- ITEM 3 -->
                <div class="faq-item">
                    <button class="faq-question">
                        <span>3. ¿Los ingredientes son fáciles de conseguir?</span>
                        <span class="faq-icon">+</span>
                    </button>
                    <div class="faq-answer">
                        <div class="faq-answer-inner">
                            Sí, utilizamos ingredientes accesibles que puedes encontrar fácilmente en supermercados o tiendas naturales.
                        </div>
                    </div>
                </div>

                <!-- ITEM 4 -->
                <div class="faq-item">
                    <button class="faq-question">
                        <span>4. ¿Puedo hacer estas recetas para vender?</span>
                        <span class="faq-icon">+</span>
                    </button>
                    <div class="faq-answer">
                        <div class="faq-answer-inner">
                            Sí, muchas personas ya están utilizando estas recetas para generar ingresos vendiendo pasteles saludables.
                        </div>
                    </div>
                </div>

                <!-- ITEM 5 -->
                <div class="faq-item">
                    <button class="faq-question">
                        <span>5. ¿Cómo recibo el acceso al contenido?</span>
                        <span class="faq-icon">+</span>
                    </button>
                    <div class="faq-answer">
                        <div class="faq-answer-inner">
                            El acceso es inmediato después de la compra. Recibirás todo en formato digital para ver desde tu celular, tablet o computadora.
                        </div>
                    </div>
                </div>

                <!-- ITEM 6 -->
                <div class="faq-item">
                    <button class="faq-question">
                        <span>6. ¿El contenido incluye bonos adicionales?</span>
                        <span class="faq-icon">+</span>
                    </button>
                    <div class="faq-answer">
                        <div class="faq-answer-inner">
                            Sí, además del recetario principal, también recibirás materiales extras como coberturas, menús y guías prácticas.
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            document.querySelectorAll('.faq-question').forEach(button => {
                button.addEventListener('click', () => {
                    const faqItem = button.parentElement;
                    const isActive = faqItem.classList.contains('active');
                    
                    document.querySelectorAll('.faq-item').forEach(item => {
                        item.classList.remove('active');
                    });

                    if (!isActive) {
                        faqItem.classList.add('active');
                    }
                });
            });
        </script>
    </section>

    <!-- ============================================================
     SECTION 6B — GUARANTEE
============================================================ -->
"@

# PowerShell string replacement might fail on \r\n vs \n. Use Regex.
$targetRegex = '(?s)<!-- ============================================================\s*SECTION 6B — GUARANTEE\s*============================================================ -->'
$content = [regex]::Replace($content, $targetRegex, $faqHTML)

Set-Content -Path $path -Value $content -Encoding UTF8
Write-Output "FAQ injected successfully."
