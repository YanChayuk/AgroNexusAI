<#-- register.ftlh -->
<#import "/spring.ftl" as spring/>
<#assign title="Регистрация | AgroNexus AI">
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
                <div class="col-lg-8 animate-on-scroll">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-5">
                            <!-- Заголовок -->
                            <div class="text-center mb-5">
                                <img src="images/main_logo.jpg" alt="AgroNexus AI"
                                     class="mb-3 img-fluid" style="max-width: 180px; height: auto; border-radius: 8px;">
                                <h2 class="h4">Создание аккаунта</h2>
                                <p class="text-muted">Заполните форму для регистрации</p>
                            </div>

                            <!-- Форма регистрации -->
                            <form action="/register" method="post">
                                <div class="row">
                                    <!-- Основные поля -->
                                    <div class="col-md-6">
                                        <!-- Email -->
                                        <div class="mb-3">
                                            <label for="email" class="form-label">Email <span class="text-danger">*</span></label>
                                            <div class="input-group">
                                                <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                                <input type="email" class="form-control" id="email" name="email"
                                                       placeholder="example@domain.com" required>
                                            </div>
                                        </div>

                                        <!-- Пароль -->
                                        <div class="mb-3">
                                            <label for="password" class="form-label">Пароль <span class="text-danger">*</span></label>
                                            <div class="input-group">
                                                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                                <input type="password" class="form-control" id="password" name="password"
                                                       placeholder="Не менее 8 символов" required minlength="8">
                                                <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                            </div>
                                            <div class="form-text">Пароль должен содержать минимум 8 символов</div>
                                        </div>

                                        <!-- Повтор пароля -->
                                        <div class="mb-3">
                                            <label for="confirmPassword" class="form-label">Повторите пароль <span class="text-danger">*</span></label>
                                            <div class="input-group">
                                                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                                <input type="password" class="form-control" id="confirmPassword"
                                                       placeholder="Повторите ваш пароль" required>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <!-- ФИО -->
                                        <div class="mb-3">
                                            <label for="lastName" class="form-label">Фамилия <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="lastName" name="lastName" required>
                                        </div>

                                        <div class="mb-3">
                                            <label for="firstName" class="form-label">Имя <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="firstName" name="firstName" required>
                                        </div>

                                        <div class="mb-3">
                                            <label for="middleName" class="form-label">Отчество</label>
                                            <input type="text" class="form-control" id="middleName" name="middleName">
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-6">
                                        <!-- Страна -->
                                        <div class="mb-3">
                                            <label for="country" class="form-label">Страна <span class="text-danger">*</span></label>
                                            <select class="form-select" id="country" name="countryId" required>
                                                <option value="" selected disabled>Выберите страну</option>
                                                <#list countries as country>
                                                    <option value="${country.countryId}">${country.name}</option>
                                                </#list>
                                            </select>
                                        </div>

                                        <!-- Город -->
                                        <div class="mb-3">
                                            <label for="city" class="form-label">Город</label>
                                            <input type="text" class="form-control" id="city" name="city">
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <!-- Организация -->
                                        <div class="mb-3">
                                            <label for="organization" class="form-label">Организация <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="organization" name="organization" required>
                                        </div>

                                        <!-- Культура -->
                                        <div class="mb-3">
                                            <label for="culture" class="form-label">Любимая с/х культура <span class="text-danger">*</span></label>
                                            <select class="form-select" id="culture" name="favouriteCultureId" required>
                                                <option value="" selected disabled>Выберите культуру</option>
                                                <#list cultures as culture>
                                                    <option value="${culture.cultureId}">${culture.getName().displayName}</option>
                                                </#list>
                                            </select>
                                        </div>
                                    </div>
                                </div>

                                <!-- Аватарка -->
                                <div class="mb-3">
                                    <label for="avatarImage" class="form-label">Ссылка на аватарку</label>
                                    <input type="url" class="form-control" id="avatarImage" name="avatarImage"
                                           placeholder="https://example.com/avatar.jpg"
                                           value="https://e7.pngegg.com/pngimages/961/651/png-clipart-iron-man-digital-art-iron-man-logo-necktie.png">
                                    <div class="form-text">Оставьте ссылку на изображение или будет использовано изображение по умолчанию</div>
                                </div>

                                <!-- Соглашение -->
                                <div class="mb-4 form-check">
                                    <input type="checkbox" class="form-check-input" id="agreeTerms" name="agreeTerms" required>
                                    <label class="form-check-label" for="agreeTerms">
                                        Я согласен с <a href="/terms" target="_blank" class="text-decoration-none">условиями использования</a> и
                                        <a href="/privacy" target="_blank" class="text-decoration-none">политикой конфиденциальности</a>
                                        <span class="text-danger">*</span>
                                    </label>
                                    <div class="invalid-feedback">
                                        Вы должны принять условия использования
                                    </div>
                                </div>

                                <!-- Кнопка регистрации -->
                                <button type="submit" class="btn btn-primary w-100 py-2 mb-3">
                                    Зарегистрироваться
                                </button>

                                <!-- Ссылка на вход -->
                                <div class="text-center">
                                    <p class="mb-0">Уже есть аккаунт?
                                        <a href="/login" class="text-decoration-none">Войти</a>
                                    </p>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <style>
        /* Дополнительные стили */
        .card {
            border-radius: 12px;
        }

        .form-label {
            font-weight: 500;
        }

        .input-group-text {
            min-width: 45px;
        }

        #togglePassword {
            cursor: pointer;
        }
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
    </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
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

        // Показать/скрыть пароль
        document.getElementById('togglePassword').addEventListener('click', function() {
            const passwordInput = document.getElementById('password');
            const confirmInput = document.getElementById('confirmPassword');
            const icon = this.querySelector('i');

            const type = passwordInput.type === 'password' ? 'text' : 'password';
            passwordInput.type = type;
            confirmInput.type = type;
            icon.classList.toggle('fa-eye-slash');
        });

        // Валидация паролей
        document.querySelector('form').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Пароли не совпадают!');
                document.getElementById('confirmPassword').focus();
            }
        });

        document.querySelector('form').addEventListener('submit', function(event) {
            if (!document.getElementById('agreeTerms').checked) {
                event.preventDefault();
                document.getElementById('agreeTerms').focus();
                // Можно добавить анимацию или выделение
            }
        });
    </script>
</#assign>

<#include "layout.ftlh">