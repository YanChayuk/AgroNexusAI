<#-- pricing.ftlh -->
<#import "/spring.ftl" as spring/>
<#assign title="Тарифные планы | AgroNexus AI">
<#assign content>
    <section class="pricing-page py-5">
        <div class="container">
            <!-- Hero-блок с анимацией -->
            <div class="pricing-header text-center mb-5 animate-on-scroll" style="background: url('https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center; background-size: cover; padding: 5rem 0; border-radius: 15px; position: relative;">
                <div class="position-absolute top-0 start-0 w-100 h-100" style="background: rgba(0,0,0,0.5); border-radius: 15px;"></div>
                <div class="position-relative text-white">
                    <h1 class="display-4 fw-bold mb-3 animate-pop-in" style="animation-delay: 0.3s;">Оптимальные тарифы для агробизнеса</h1>
                    <p class="lead mb-4 animate-pop-in" style="animation-delay: 0.6s;">Повышайте урожайность с точными прогнозами AI</p>
                    <div class="d-flex justify-content-center gap-3 animate-pop-in" style="animation-delay: 0.9s;">
                        <span class="badge bg-success fs-6">Скидка 20% на годовой план</span>
                        <span class="badge bg-info fs-6">Бесплатный тест 7 дней</span>
                    </div>
                </div>
            </div>

            <!-- Сравнение тарифов -->
            <div class="comparison-table mb-5 animate-on-scroll">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover">
                        <thead class="table-light">
                        <tr>
                            <th style="width: 30%">Функции</th>
                            <th class="text-center">Базовый</th>
                            <th class="text-center">Профессиональный</th>
                            <th class="text-center">Премиум</th>
                            <th class="text-center">Корпоративный</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td>Количество стран</td>
                            <td class="text-center">1</td>
                            <td class="text-center">3</td>
                            <td class="text-center">5</td>
                            <td class="text-center">Неограниченно</td>
                        </tr>
                        <tr>
                            <td>Доступные культуры</td>
                            <td class="text-center">5</td>
                            <td class="text-center">15+</td>
                            <td class="text-center">30+</td>
                            <td class="text-center">Все</td>
                        </tr>
                        <tr>
                            <td>История прогнозов</td>
                            <td class="text-center">30 дней</td>
                            <td class="text-center">90 дней</td>
                            <td class="text-center">1 год</td>
                            <td class="text-center">Неограниченно</td>
                        </tr>
                        <tr>
                            <td>API доступ</td>
                            <td class="text-center"><i class="fas fa-times text-danger"></i></td>
                            <td class="text-center">1000 запросов</td>
                            <td class="text-center">5000 запросов</td>
                            <td class="text-center">Неограниченно</td>
                        </tr>
                        <tr>
                            <td>Поддержка</td>
                            <td class="text-center">Email</td>
                            <td class="text-center">Чат + Email</td>
                            <td class="text-center">Приоритетная</td>
                            <td class="text-center">Персональный менеджер</td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Карточки тарифов с анимацией -->
            <div class="row g-4 justify-content-center animate-on-scroll">
                <!-- Базовый тариф -->
                <div class="col-lg-3 col-md-6">
                    <div class="card h-100 border-0 shadow-sm feature-card hover-scale" style="border-top: 4px solid #0d6efd!important;">
                        <div class="card-body p-4 d-flex flex-column">
                            <div class="text-center mb-4">
                                <div class="icon-wrapper bg-primary bg-opacity-10 rounded-circle d-inline-flex align-items-center justify-content-center" style="width: 80px; height: 80px;">
                                    <i class="fas fa-seedling text-primary fs-3"></i>
                                </div>
                            </div>
                            <h3 class="h4 card-title text-center">Базовый</h3>
                            <div class="price text-center my-3">
                                <span class="display-5 fw-bold">99 BYN</span>
                                <span class="text-muted">/месяц</span>
                                <div class="text-success small">или 79 BYN при годовой оплате</div>
                            </div>
                            <ul class="list-unstyled mb-4 flex-grow-1">
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Прогнозы для 1 страны</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>5 культур на выбор</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>История прогнозов (30 дней)</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Email-поддержка</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Еженедельные отчеты</li>
                            </ul>
                            <button class="btn btn-outline-primary w-100 mt-auto hover-elevate">Начать</button>
                        </div>
                    </div>
                </div>

                <!-- Профессиональный тариф -->
                <div class="col-lg-3 col-md-6">
                    <div class="card h-100 border-0 shadow feature-card hover-scale" style="border-top: 4px solid var(--primary)!important;">
                        <div class="position-absolute top-0 start-50 translate-middle mt-3">
                            <span class="badge bg-primary py-2 px-3 pulse">Рекомендуем</span>
                        </div>
                        <div class="card-body p-4 d-flex flex-column">
                            <div class="text-center mb-4">
                                <div class="icon-wrapper bg-primary bg-opacity-10 rounded-circle d-inline-flex align-items-center justify-content-center" style="width: 80px; height: 80px;">
                                    <i class="fas fa-tractor text-success fs-3"></i>
                                </div>
                            </div>
                            <h3 class="h4 card-title text-center">Профессиональный</h3>
                            <div class="price text-center my-3">
                                <span class="display-5 fw-bold">199 BYN</span>
                                <span class="text-muted">/месяц</span>
                                <div class="text-success small">или 159 BYN при годовой оплате</div>
                            </div>
                            <ul class="list-unstyled mb-4 flex-grow-1">
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Прогнозы для 3 стран</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>15+ культур</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Расширенная аналитика</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>API доступ (1000 запросов)</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Приоритетная поддержка</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Ежедневные отчеты</li>
                            </ul>
                            <button class="btn btn-outline-success w-100 mt-auto hover-elevate">Начать</button>
                        </div>
                    </div>
                </div>

                <!-- Премиум тариф -->
                <div class="col-lg-3 col-md-6">
                    <div class="card h-100 border-0 shadow-sm feature-card hover-scale" style="border-top: 4px solid #ffc107!important;">
                        <div class="card-body p-4 d-flex flex-column">
                            <div class="text-center mb-4">
                                <div class="icon-wrapper bg-warning bg-opacity-10 rounded-circle d-inline-flex align-items-center justify-content-center" style="width: 80px; height: 80px;">
                                    <i class="fas fa-chart-line text-warning fs-3"></i>
                                </div>
                            </div>
                            <h3 class="h4 card-title text-center">Премиум</h3>
                            <div class="price text-center my-3">
                                <span class="display-5 fw-bold">299 BYN</span>
                                <span class="text-muted">/месяц</span>
                                <div class="text-success small">или 239 BYN при годовой оплате</div>
                            </div>
                            <ul class="list-unstyled mb-4 flex-grow-1">
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Прогнозы для 5 стран</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>30+ культур</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Продвинутая аналитика</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>API доступ (5000 запросов)</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>24/7 поддержка</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Кастомные отчеты</li>
                            </ul>
                            <button class="btn btn-outline-warning w-100 mt-auto hover-elevate">Начать</button>
                        </div>
                    </div>
                </div>

                <!-- Корпоративный тариф -->
                <div class="col-lg-3 col-md-6">
                    <div class="card h-100 border-0 shadow-sm feature-card hover-scale" style="border-top: 4px solid #6f42c1!important;">
                        <div class="card-body p-4 d-flex flex-column">
                            <div class="text-center mb-4">
                                <div class="icon-wrapper bg-white rounded-circle d-inline-flex align-items-center justify-content-center" style="width: 80px; height: 80px; border: 2px solid #6f42c1;">
                                    <i class="fas fa-building text-purple fs-3"></i>
                                </div>
                            </div>
                            <h3 class="h4 card-title text-center">Корпоративный</h3>
                            <div class="price text-center my-3">
                                <span class="display-5 fw-bold">Индивидуально</span>
                            </div>
                            <ul class="list-unstyled mb-4 flex-grow-1">
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Неограниченные страны</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Все культуры</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Полный API доступ</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Персональный аналитик</li>
                            </ul>
                            <button class="btn btn-outline-purple w-100 mt-auto hover-elevate">Начать</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Дополнительная информация -->
            <div class="row mt-5 animate-on-scroll">
                <div class="col-lg-4 mb-4">
                    <div class="card border-0 shadow-sm h-100 hover-guarantee">
                        <div class="card-body text-center p-4">
                            <i class="fas fa-percentage text-primary fs-1 mb-3"></i>
                            <h3>Гибкая система скидок</h3>
                            <p>Скидка 20% при оплате за год. Специальные условия для сельхозкооперативов и фермерских хозяйств.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 mb-4">
                    <div class="card border-0 shadow-sm h-100 hover-guarantee">
                        <div class="card-body text-center p-4">
                            <i class="fas fa-hand-holding-usd text-success fs-1 mb-3"></i>
                            <h3>Гарантия возврата</h3>
                            <p>Если сервис не оправдает ваши ожидания в течение 14 дней - мы вернем деньги без вопросов.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 mb-4">
                    <div class="card border-0 shadow-sm h-100 hover-guarantee">
                        <div class="card-body text-center p-4">
                            <i class="fas fa-user-tie text-info fs-1 mb-3"></i>
                            <h3>Персональный демо-тур</h3>
                            <p>Закажите бесплатную демонстрацию возможностей системы с нашим специалистом.</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- FAQ Section с анимацией -->
            <div class="faq-section mt-5 pt-5 animate-on-scroll">
                <div class="text-center mb-5">
                    <h2>Частые вопросы</h2>
                    <p class="lead text-muted">Все, что вам нужно знать перед покупкой</p>
                </div>

                <div class="accordion" id="faqAccordion">
                    <div class="accordion-item border-0 shadow-sm mb-3">
                        <h3 class="accordion-header" id="headingOne">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne">
                                <i class="fas fa-exchange-alt me-2 text-primary"></i> Можно ли поменять тариф позже?
                            </button>
                        </h3>
                        <div id="collapseOne" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Да, вы можете перейти на другой тариф в любой момент. При переходе на более дорогой тариф будет произведен перерасчет пропорционально оставшемуся времени. При переходе на более дешевый тариф - остаток средств зачислится на ваш счет.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item border-0 shadow-sm mb-3">
                        <h3 class="accordion-header" id="headingTwo">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo">
                                <i class="fas fa-calendar-check me-2 text-success"></i> Есть ли пробный период?
                            </button>
                        </h3>
                        <div id="collapseTwo" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Для "Профессионального" и "Премиум" тарифов доступен 7-дневный бесплатный период с полным функционалом. Для корпоративных клиентов возможна расширенная демо-версия на 14 дней.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item border-0 shadow-sm mb-3">
                        <h3 class="accordion-header" id="headingThree">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree">
                                <i class="fas fa-code me-2 text-info"></i> Как работает API?
                            </button>
                        </h3>
                        <div id="collapseThree" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Мы предоставляем полную документацию REST API с примерами кода на Python, JavaScript и PHP. API поддерживает OAuth 2.0 аутентификацию и позволяет интегрировать прогнозы урожайности в ваши внутренние системы. Для корпоративных клиентов возможна разработка кастомных endpoints.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item border-0 shadow-sm mb-3">
                        <h3 class="accordion-header" id="headingFour">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFour">
                                <i class="fas fa-lock me-2 text-warning"></i> Как защищены мои данные?
                            </button>
                        </h3>
                        <div id="collapseFour" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Все данные передаются по защищенному HTTPS соединению с 256-битным шифрованием. Мы соблюдаем GDPR и не передаем ваши данные третьим лицам. Вы можете запросить полное удаление ваших данных в любой момент.
                            </div>
                        </div>
                    </div>

                    <div class="accordion-item border-0 shadow-sm">
                        <h3 class="accordion-header" id="headingFive">
                            <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFive">
                                <i class="fas fa-chart-bar me-2 text-danger"></i> Насколько точны прогнозы?
                            </button>
                        </h3>
                        <div id="collapseFive" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                            <div class="accordion-body">
                                Точность наших прогнозов составляет 92-96% для основных сельхозкультур, что подтверждено независимыми аудитами. Мы используем комбинацию спутниковых данных, метеорологической информации и машинного обучения. Точность может варьироваться в зависимости от региона и культуры.
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- CTA блок -->
            <div class="cta-section bg-primary text-white p-5 rounded-3 mt-5 text-center animate-on-scroll" style="background: linear-gradient(135deg, #28a745, #5cb85c);">
                <h2 class="mb-4">Остались вопросы?</h2>
                <p class="lead mb-4">Наши специалисты с радостью проконсультируют вас и помогут выбрать оптимальный тариф</p>
                <div class="d-flex justify-content-center gap-3">
                    <a href="/contact" class="btn btn-light btn-lg px-4 hover-elevate">
                        <i class="fas fa-phone-alt me-2"></i>Заказать звонок
                    </a>
                    <a href="/contact" class="btn btn-outline-light btn-lg px-4 hover-elevate">
                        <i class="fas fa-envelope me-2"></i>Написать нам
                    </a>
                </div>
            </div>
        </div>
    </section>

    <style>
        /* Дополнительные стили */
        :root {
            --purple: #6f42c1;
        }

        .bg-purple {
            background-color: var(--purple);
        }

        .text-purple {
            color: var(--purple);
        }

        .btn-outline-purple {
            color: var(--purple);
            border-color: var(--purple);
        }

        .btn-outline-purple:hover {
            background-color: var(--purple);
            color: white;
        }

        .hover-scale {
            transition: transform 0.3s ease;
        }

        .hover-scale:hover {
            transform: scale(1.03);
        }

        .hover-elevate {
            transition: all 0.3s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .hover-elevate:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .pulse {
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .animate-pop-in {
            animation: pop-in 0.6s cubic-bezier(0.34, 1.56, 0.64, 1) both;
        }

        @keyframes pop-in {
            0% { opacity: 0; transform: scale(0.8); }
            100% { opacity: 1; transform: scale(1); }
        }

        .icon-wrapper {
            transition: all 0.3s ease;
        }

        .feature-card:hover .icon-wrapper {
            transform: rotate(10deg) scale(1.1);
            background-color: rgba(40, 167, 69, 0.2) !important;
        }

        /* Анимация для карточек гарантий */
        .hover-guarantee {
            transition: all 0.3s ease;
            transform: translateY(0);
        }

        .hover-guarantee:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important;
            background: linear-gradient(135deg, #f8f9fa, #ffffff);
        }

        /* Стили для кнопок */
        .btn-outline-success {
            color: #28a745;
            border-color: #28a745;
        }

        .btn-outline-success:hover {
            background-color: #28a745;
            color: white;
        }

        .btn-outline-warning {
            color: #ffc107;
            border-color: #ffc107;
        }

        .btn-outline-warning:hover {
            background-color: #ffc107;
            color: white;
        }
    </style>
</#assign>

<#include "layout.ftlh">