<#-- contacts.ftlh -->
<#import "/spring.ftl" as spring/>
<#assign title="Контакты | AgroNexus AI">
<#assign content>
    <section class="py-5">
        <div class="container">
            <!-- Заголовок с анимацией -->
            <div class="text-center mb-5 animate-on-scroll">
                <h1 class="display-5 fw-bold mb-3">Свяжитесь с нами</h1>
                <p class="lead text-muted">Мы всегда открыты для сотрудничества и готовы ответить на ваши вопросы</p>
                <div class="mt-3">
                    <span class="badge bg-primary pulse-slow me-2"><i class="fas fa-circle-notch fa-spin me-2"></i>Онлайн поддержка</span>
                    <span class="badge bg-success pulse-slow"><i class="fas fa-check-circle me-2"></i>Отвечаем в течение 1 часа</span>
                </div>
            </div>

            <!-- Основной контент -->
            <div class="row g-4">
                <!-- Контактная информация -->
                <div class="col-lg-6 animate-on-scroll">
                    <div class="card h-100 border-0 shadow-sm hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-map-marker-alt text-primary me-2"></i> Наши контакты</h2>

                            <!-- Офис -->
                            <div class="mb-4 p-3 bg-light rounded hover-grow">
                                <div class="d-flex align-items-start">
                                    <div class="flex-shrink-0 text-primary">
                                        <i class="fas fa-building fs-4"></i>
                                    </div>
                                    <div class="flex-grow-1 ms-3">
                                        <h3 class="h5 mb-2">Главный офис</h3>
                                        <p class="mb-1"><i class="fas fa-map-pin text-muted me-2"></i> 220073, Беларусь, Минск</p>
                                        <p class="mb-1"><i class="fas fa-road text-muted me-2"></i> ул. Сурганова, 57Б, офис 312</p>
                                        <p class="mb-0"><i class="fas fa-clock text-muted me-2"></i> Пн-Пт: 9:00-18:00</p>
                                    </div>
                                </div>
                            </div>

                            <!-- Контактные данные -->
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <div class="p-3 border rounded hover-grow">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-primary bg-opacity-10 p-3 rounded me-3 hover-icon">
                                                <i class="fas fa-headset text-primary fs-4"></i>
                                            </div>
                                            <div>
                                                <h4 class="h6 mb-1">Техподдержка</h4>
                                                <p class="mb-1 small"><a href="tel:+375291234567" class="text-decoration-none">+375 (29) 123-45-67</a></p>
                                                <p class="mb-0 small"><a href="mailto:support@agronexus.ai" class="text-decoration-none">support@agronexus.ai</a></p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="p-3 border rounded hover-grow">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-success bg-opacity-10 p-3 rounded me-3 hover-icon">
                                                <i class="fas fa-handshake text-success fs-4"></i>
                                            </div>
                                            <div>
                                                <h4 class="h6 mb-1">Коммерция</h4>
                                                <p class="mb-1 small"><a href="tel:+375297654321" class="text-decoration-none">+375 (29) 765-43-21</a></p>
                                                <p class="mb-0 small"><a href="mailto:sales@agronexus.ai" class="text-decoration-none">sales@agronexus.ai</a></p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Соцсети -->
                            <div class="mt-4">
                                <h3 class="h5 mb-3"><i class="fas fa-hashtag text-primary me-2"></i> Мы в соцсетях</h3>
                                <div class="d-flex flex-wrap gap-3">
                                    <a href="#" class="social-icon linkedin hover-grow">
                                        <i class="fab fa-linkedin-in"></i>
                                    </a>
                                    <a href="#" class="social-icon telegram hover-grow">
                                        <i class="fab fa-telegram-plane"></i>
                                    </a>
                                    <a href="#" class="social-icon youtube hover-grow">
                                        <i class="fab fa-youtube"></i>
                                    </a>
                                    <a href="#" class="social-icon whatsapp hover-grow">
                                        <i class="fab fa-whatsapp"></i>
                                    </a>
                                    <a href="#" class="social-icon viber hover-grow">
                                        <i class="fab fa-viber"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Форма обратной связи -->
                <div class="col-lg-6 animate-on-scroll">
                    <div class="card h-100 border-0 shadow-sm hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-paper-plane text-primary me-2"></i> Напишите нам</h2>

                            <form id="contactForm" class="needs-validation" novalidate>
                                <div class="mb-3">
                                    <label for="name" class="form-label">Ваше имя <span class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fas fa-user"></i></span>
                                        <input type="text" class="form-control" id="name" name="name" required>
                                        <div class="invalid-feedback">Пожалуйста, введите ваше имя</div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="email" class="form-label">Email <span class="text-danger">*</span></label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                        <input type="email" class="form-control" id="email" name="email" required>
                                        <div class="invalid-feedback">Пожалуйста, введите корректный email</div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="phone" class="form-label">Телефон</label>
                                    <div class="input-group">
                                        <span class="input-group-text"><i class="fas fa-phone"></i></span>
                                        <input type="tel" class="form-control" id="phone" name="phone" placeholder="+375 (__) ___ __ __">
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="subject" class="form-label">Тема <span class="text-danger">*</span></label>
                                    <select class="form-select" id="subject" name="subject" required>
                                        <option value="" selected disabled>Выберите тему обращения</option>
                                        <option value="support">Техническая поддержка</option>
                                        <option value="sales">Коммерческие вопросы</option>
                                        <option value="cooperation">Сотрудничество</option>
                                        <option value="career">Карьера в компании</option>
                                        <option value="other">Другое</option>
                                    </select>
                                    <div class="invalid-feedback">Пожалуйста, выберите тему</div>
                                </div>

                                <div class="mb-3">
                                    <label for="message" class="form-label">Сообщение <span class="text-danger">*</span></label>
                                    <textarea class="form-control" id="message" name="message" rows="4" required></textarea>
                                    <div class="invalid-feedback">Пожалуйста, напишите ваше сообщение</div>
                                </div>

                                <div class="mb-4 form-check">
                                    <input type="checkbox" class="form-check-input" id="consent" required>
                                    <label class="form-check-label" for="consent">
                                        Я согласен на обработку персональных данных в соответствии с
                                        <a href="/privacy" class="text-decoration-none">политикой конфиденциальности</a>
                                    </label>
                                </div>

                                <button type="submit" class="btn btn-primary w-100 py-2 hover-elevate">
                                    <i class="fas fa-paper-plane me-2"></i> Отправить сообщение
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Карта с анимацией -->
            <div class="row mt-5 animate-on-scroll">
                <div class="col-12">
                    <div class="card border-0 shadow-sm hover-3d">
                        <div class="card-header bg-primary text-white">
                            <i class="fas fa-map-marked-alt me-2"></i> Как нас найти
                        </div>
                        <div class="card-body p-0" style="height: 400px;">
                            <iframe
                                    src="https://yandex.ru/map-widget/v1/?ll=27.561881%2C53.902284&z=16&l=map&pt=27.561881,53.902284,pm2rdl"
                                    width="100%" height="100%" frameborder="0" style="border-radius: 0 0 8px 8px;">
                            </iframe>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Команда поддержки -->
            <div class="row mt-5 g-4 animate-on-scroll">
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100 hover-3d">
                        <div class="card-body text-center p-4">
                            <div class="avatar mx-auto mb-3">
                                <img src="https://randomuser.me/api/portraits/women/43.jpg" class="rounded-circle" width="80" alt="Менеджер">
                            </div>
                            <h3 class="h5">Анна Петрова</h3>
                            <p class="text-muted small mb-3">Менеджер по работе с клиентами</p>
                            <p class="mb-3"><a href="mailto:anna@agronexus.ai" class="text-decoration-none">anna@agronexus.ai</a></p>
                            <button class="btn btn-sm btn-outline-primary hover-elevate">
                                <i class="fas fa-calendar-alt me-1"></i> Записаться на встречу
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100 hover-3d">
                        <div class="card-body text-center p-4">
                            <div class="avatar mx-auto mb-3">
                                <img src="https://randomuser.me/api/portraits/men/32.jpg" class="rounded-circle" width="80" alt="Техподдержка">
                            </div>
                            <h3 class="h5">Иван Сидоров</h3>
                            <p class="text-muted small mb-3">Руководитель техподдержки</p>
                            <p class="mb-3"><a href="mailto:ivan@agronexus.ai" class="text-decoration-none">ivan@agronexus.ai</a></p>
                            <button class="btn btn-sm btn-outline-success hover-elevate">
                                <i class="fas fa-headset me-1"></i> Онлайн-чат
                            </button>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100 hover-3d">
                        <div class="card-body text-center p-4">
                            <div class="avatar mx-auto mb-3">
                                <img src="https://randomuser.me/api/portraits/men/65.jpg" class="rounded-circle" width="80" alt="Коммерция">
                            </div>
                            <h3 class="h5">Дмитрий Иванов</h3>
                            <p class="text-muted small mb-3">Коммерческий директор</p>
                            <p class="mb-3"><a href="mailto:dmitry@agronexus.ai" class="text-decoration-none">dmitry@agronexus.ai</a></p>
                            <button class="btn btn-sm btn-outline-warning hover-elevate">
                                <i class="fas fa-handshake me-1"></i> Обсудить проект
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <style>
        /* Анимации */
        .hover-3d {
            transition: all 0.3s ease;
        }
        .hover-3d:hover {
            transform: perspective(1000px) rotateX(1deg) rotateY(1deg) translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1) !important;
        }

        .hover-grow {
            transition: all 0.3s ease;
        }
        .hover-grow:hover {
            transform: scale(1.03);
        }

        .hover-icon:hover {
            animation: bounce 0.5s ease;
        }

        .hover-elevate {
            transition: all 0.3s ease;
        }
        .hover-elevate:hover {
            transform: translateY(-3px);
            box-shadow: 0 7px 15px rgba(0,0,0,0.1);
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-5px); }
        }

        .pulse-slow {
            animation: pulse 3s infinite;
        }
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        /* Стили для социальных иконок */
        .social-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 18px;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        .social-icon.linkedin { background-color: #0077b5; }
        .social-icon.telegram { background-color: #0088cc; }
        .social-icon.youtube { background-color: #ff0000; }
        .social-icon.whatsapp { background-color: #25d366; }
        .social-icon.viber { background-color: #7360f2; }
        .social-icon:hover {
            transform: scale(1.1) rotate(5deg);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        /* Стили для формы */
        .needs-validation .form-control:valid,
        .needs-validation .form-select:valid {
            border-color: #28a745;
        }
        .needs-validation .form-control:invalid,
        .needs-validation .form-select:invalid {
            border-color: #dc3545;
        }

        /* Аватарки */
        .avatar {
            width: 80px;
            height: 80px;
            border: 3px solid var(--primary);
            border-radius: 50%;
            padding: 2px;
        }
    </style>

    <script>
        // Валидация формы
        document.addEventListener('DOMContentLoaded', function() {
            // Пример валидации формы
            const form = document.getElementById('contactForm');
            form.addEventListener('submit', function(event) {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);

            // Маска для телефона
            const phoneInput = document.getElementById('phone');
            if (phoneInput) {
                phoneInput.addEventListener('input', function(e) {
                    let x = e.target.value.replace(/\D/g, '').match(/(\d{0,3})(\d{0,2})(\d{0,3})(\d{0,2})(\d{0,2})/);
                    e.target.value = !x[2] ? x[1] : '+375 (' + x[2] + ') ' + x[3] + (x[4] ? '-' + x[4] : '') + (x[5] ? '-' + x[5] : '');
                });
            }

            // Инициализация анимаций
            const animateElements = document.querySelectorAll('.animate-on-scroll');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('animated');
                    }
                });
            }, { threshold: 0.1 });

            animateElements.forEach(el => observer.observe(el));
        });
    </script>
</#assign>

<#include "layout.ftlh">