<#-- login.ftlh -->
<#import "/spring.ftl" as spring/>
<#assign title="Авторизация | AgroNexus AI">
<#assign content>
    <section class="py-5">
        <div class="container">
            <!-- Блок для уведомлений -->
            <div class="row justify-content-center animate-on-scroll">
                <div class="col-lg-8">
                    <#if message??>
                        <div class="alert alert-${message.type} alert-dismissible fade show" role="alert">
                            <i class="fas
                            <#if message.type == 'success'>fa-check-circle
                            <#elseif message.type == 'warning'>fa-exclamation-triangle
                            <#else>fa-exclamation-circle</#if>
                            me-2"></i>
                            ${message.text}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </#if>
                </div>
            </div>
            <div class="row justify-content-center">
                <div class="col-lg-6 col-md-8 animate-on-scroll">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-5">
                            <!-- Логотип и заголовок -->
                            <div class="text-center mb-4">
                                <img src="images/main_logo.jpg" alt="AgroNexus AI" width="120" class="mb-3">
                                <h2 class="h4">Вход в систему</h2>
                                <p class="text-muted">Введите ваши учетные данные</p>
                            </div>
                            <!-- Форма авторизации -->
                            <form action="/login" method="post">
                                <!-- Поле Email -->
                                <div class="mb-3">
                                    <label for="email" class="form-label">Email</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-envelope"></i>
                                        </span>
                                        <input type="email"
                                               class="form-control"
                                               id="email"
                                               name="email"
                                               placeholder="Ваш email"
                                               required>
                                    </div>
                                </div>

                                <!-- Поле Пароль -->
                                <div class="mb-3">
                                    <label for="password" class="form-label">Пароль</label>
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-lock"></i>
                                        </span>
                                        <input type="password"
                                               class="form-control"
                                               id="password"
                                               name="password"
                                               placeholder="Ваш пароль"
                                               required>
                                        <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                </div>

                                <!-- Дополнительные опции -->
                                <div class="d-flex justify-content-between mb-4">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="remember" name="remember">
                                        <label class="form-check-label" for="remember">Запомнить меня</label>
                                    </div>
                                    <a href="/forgot-password" class="text-decoration-none">Забыли пароль?</a>
                                </div>

                                <!-- Кнопка входа -->
                                <button type="submit" class="btn btn-primary w-100 py-2 mb-3">
                                    Войти
                                </button>

                                <!-- Ссылка на регистрацию -->
                                <div class="text-center">
                                    <p class="mb-0">Еще нет аккаунта?
                                        <a href="/register" class="text-decoration-none">Зарегистрироваться</a>
                                    </p>
                                </div>
                            </form>

                            <!-- Социальные сети (опционально) -->
                            <div class="mt-4 pt-3 border-top">
                                <p class="text-center text-muted mb-3">Или войдите через</p>
                                <div class="d-flex justify-content-center gap-3">
                                    <a href="/oauth2/authorization/google" class="btn btn-outline-danger">
                                        <i class="fab fa-google"></i> Google
                                    </a>
                                    <a href="/oauth2/authorization/github" class="btn btn-outline-dark">
                                        <i class="fab fa-github"></i> GitHub
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <style>
        /* Стили для уведомлений */
        .alert {
            border-radius: 8px;
            border-left: 4px solid;
        }

        .alert-success {
            border-left-color: #28a745;
            background-color: #f0fff4;
        }

        .alert-danger {
            border-left-color: #dc3545;
            background-color: #fff0f0;
        }

        .alert-warning {
            border-left-color: #ffc107;
            background-color: #fffbf0;
        }

        .alert-info {
            border-left-color: #17a2b8;
            background-color: #f0f9ff;
        }
        /* Дополнительные стили для страницы авторизации */
        .card {
            border-radius: 12px;
            overflow: hidden;
        }

        .input-group-text {
            background-color: #f8f9fa;
            transition: all 0.3s ease;
        }

        .form-control:focus + .input-group-text {
            background-color: #e9ecef;
        }

        #togglePassword {
            cursor: pointer;
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Показать/скрыть пароль
        document.getElementById('togglePassword').addEventListener('click', function() {
            const passwordInput = document.getElementById('password');
            const icon = this.querySelector('i');

            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.classList.replace('fa-eye', 'fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                icon.classList.replace('fa-eye-slash', 'fa-eye');
            }
        });

        // Анимация для формы
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            form.classList.add('animate-on-scroll');
        });

        // Автоматическое скрытие уведомлений через 5 секунд
        document.addEventListener('DOMContentLoaded', function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                setTimeout(() => {
                    const bsAlert = new bootstrap.Alert(alert);
                    bsAlert.close();
                }, 5000);
            });
        });
    </script>
</#assign>

<#include "layout.ftlh">