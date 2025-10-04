<#assign title="Политика конфиденциальности"/>
<#assign content>
    <div class="container py-5">
        <h1 class="mb-4 text-center">Политика конфиденциальности</h1>
        <p class="lead text-center mb-5">В AgroNexus AI мы ценим вашу конфиденциальность и стремимся к прозрачности в использовании ваших данных.</p>

        <div class="accordion" id="privacyAccordion">
            <div class="accordion-item">
                <h2 class="accordion-header" id="headingOne">
                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne">
                        1. Общие положения
                    </button>
                </h2>
                <div id="collapseOne" class="accordion-collapse collapse show" data-bs-parent="#privacyAccordion">
                    <div class="accordion-body">
                        Настоящая политика конфиденциальности регулирует порядок обработки и защиты персональных данных пользователей веб-сайта AgroNexus AI. Используя наш сайт, вы соглашаетесь с условиями настоящей политики.
                    </div>
                </div>
            </div>

            <div class="accordion-item">
                <h2 class="accordion-header" id="headingTwo">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo">
                        2. Сбор и использование информации
                    </button>
                </h2>
                <div id="collapseTwo" class="accordion-collapse collapse" data-bs-parent="#privacyAccordion">
                    <div class="accordion-body">
                        Мы можем собирать следующие категории данных:
                        <ul>
                            <li>Идентификационные данные (имя, email, номер телефона);</li>
                            <li>Информация о вашем местоположении и предпочтениях;</li>
                            <li>Данные о действиях на сайте (куки, IP-адрес, сессии);</li>
                            <li>Агрегированные метеоданные и данные об урожайности, если вы их предоставляете.</li>
                        </ul>
                        Все данные используются исключительно для:
                        <ul>
                            <li>Предоставления и улучшения сервисов прогнозирования;</li>
                            <li>Аналитики и разработки новых функций с помощью нейросетей;</li>
                            <li>Обеспечения безопасности и устойчивости платформы.</li>
                        </ul>
                    </div>
                </div>
            </div>

            <div class="accordion-item">
                <h2 class="accordion-header" id="headingThree">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree">
                        3. Хранение и защита данных
                    </button>
                </h2>
                <div id="collapseThree" class="accordion-collapse collapse" data-bs-parent="#privacyAccordion">
                    <div class="accordion-body">
                        Ваши данные хранятся на серверах, защищённых современными средствами шифрования и резервного копирования. Мы применяем:
                        <ul>
                            <li>SSL/TLS для передачи данных;</li>
                            <li>Хэширование и шифрование на серверной стороне;</li>
                            <li>Контроль доступа и аудит операций с данными.</li>
                        </ul>
                        Доступ к данным имеют только авторизованные сотрудники и алгоритмы анализа.
                    </div>
                </div>
            </div>

            <div class="accordion-item">
                <h2 class="accordion-header" id="headingFour">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFour">
                        4. Передача данных третьим лицам
                    </button>
                </h2>
                <div id="collapseFour" class="accordion-collapse collapse" data-bs-parent="#privacyAccordion">
                    <div class="accordion-body">
                        Мы не продаем и не передаем ваши данные третьим лицам без вашего согласия, за исключением:
                        <ul>
                            <li>Подрядчиков, обрабатывающих данные по соглашению о конфиденциальности;</li>
                            <li>По запросу государственных органов на основании закона.</li>
                        </ul>
                    </div>
                </div>
            </div>

            <div class="accordion-item">
                <h2 class="accordion-header" id="headingFive">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFive">
                        5. Ваши права
                    </button>
                </h2>
                <div id="collapseFive" class="accordion-collapse collapse" data-bs-parent="#privacyAccordion">
                    <div class="accordion-body">
                        Вы имеете право:
                        <ul>
                            <li>Получить копию ваших персональных данных;</li>
                            <li>Запросить их исправление или удаление;</li>
                            <li>Ограничить их использование или возразить против обработки;</li>
                            <li>Отозвать согласие на использование данных в любой момент.</li>
                        </ul>
                        Для этого напишите нам на <a href="mailto:privacy@agronexus.ai">privacy@agronexus.ai</a>.
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center my-5">
            <a href="/privacy/download" class="btn btn-outline-success btn-lg">
                <i class="fas fa-file-download me-2"></i>Скачать в PDF
            </a>
        </div>

        <div class="mt-5 text-muted small text-center">
            Последнее обновление: 1 мая 2025 г. <br>
            © AgroNexus AI — Искусственный интеллект для устойчивого сельского хозяйства.
        </div>
    </div>
</#assign>
<#include "layout.ftlh"/>