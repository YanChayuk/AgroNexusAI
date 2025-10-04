<#import "/spring.ftl" as spring>

<nav class="navbar navbar-expand-lg navbar-dark bg-success fixed-top shadow-sm">
    <div class="container">
        <!-- Логотип и кнопка меню -->
        <a class="navbar-brand fw-bold d-flex align-items-center" href="/">
            <i class="fas fa-leaf me-2"></i>
            <span>Agro</span><span class="fw-light">Nexus</span>
            <small class="badge bg-light text-success ms-2">AI</small>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Основное меню -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a href="/forecast" class="nav-link d-flex align-items-center">
                        <i class="fas fa-chart-line me-1"></i> Прогноз
                    </a>
                </li>
                <li class="nav-item"><a href="/analytics" class="nav-link">Аналитика</a></li>
                <li class="nav-item"><a href="/pricing" class="nav-link">Тарифы</a></li>
                <li class="nav-item"><a href="/about" class="nav-link">О проекте</a></li>
                <li class="nav-item"><a href="/contact" class="nav-link">Контакты</a></li>
            </ul>

            <!-- Секция авторизации -->
            <div class="d-flex align-items-center" id="auth-section">
                <!-- Дефолтное состояние будет заменено JS -->
                <a href="/login" class="btn btn-outline-light btn-sm me-2"><i class="fas fa-sign-in-alt me-1"></i> Вход</a>
                <a href="/register" class="btn btn-light btn-sm text-success"><i class="fas fa-user-plus me-1"></i>
                    Регистрация</a>
            </div>
        </div>
    </div>
</nav>

<style>
    .dropdown-menu {
        min-width: 220px;
        border-radius: 1rem;
        border: none;
        box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
        animation: fadeIn 0.2s ease-in-out;
    }

    .dropdown-item {
        padding: 0.65rem 1.2rem;
        font-size: 0.95rem;
        display: flex;
        align-items: center;
        gap: 0.5rem;
        transition: background-color 0.2s ease, color 0.2s ease;
    }

    .dropdown-item:hover {
        background-color: rgba(25, 135, 84, 0.1);
        color: #198754;
    }

    .dropdown-item i {
        width: 18px;
        text-align: center;
    }

    .dropdown-toggle::after {
        display: none;
    }

    .dropdown-toggle {
        transition: opacity 0.2s ease;
    }

    .dropdown-toggle:hover {
        opacity: 0.85;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(5px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .dropdown-divider {
        margin: 0.25rem 0;
    }

    #auth-loading {
        width: 24px;
        height: 24px;
    }
</style>

<#noparse>
    <script>
        // Выносим функции в глобальную область видимости
        function getCookie(name) {
            const value = `; ${document.cookie}`;
            const parts = value.split(`; ${name}=`);
            if (parts.length === 2) return parts.pop().split(';').shift();
        }

        function parseJwt(token) {
            try {
                const base64Url = token.split('.')[1];
                const base64 = base64Url.replace(/-/g, '+').replace(/_/g, '/');
                return JSON.parse(atob(base64));
            } catch (e) {
                console.error('JWT parsing error:', e);
                return {};
            }
        }

        // Основная функция обновления хедера
        function updateAuthSection() {
            const authSection = document.getElementById('auth-section');
            if (!authSection) return;

            const jwtToken = getCookie('JWT');
            console.log('JWT Token from cookies:', jwtToken); // Для отладки

            if (!jwtToken) {
                // Если нет токена, оставляем дефолтные кнопки
                authSection.innerHTML = `
                <a href="/login" class="btn btn-outline-light btn-sm me-2">
                    <i class="fas fa-sign-in-alt me-1"></i> Вход
                </a>
                <a href="/register" class="btn btn-light btn-sm text-success">
                    <i class="fas fa-user-plus me-1"></i> Регистрация
                </a>
            `;
                return;
            }

            // Показываем индикатор загрузки
            authSection.innerHTML = `<div class="spinner-border spinner-border-sm text-light"></div>`;

            try {
                const payload = parseJwt(jwtToken);
                console.log('JWT Payload:', payload); // Для отладки

                const email = payload.sub;
                const role = payload.role;
                const isAdmin = role === 'administrator';
                const isAgronomist = role === 'agronomist';
                const avatarUrl = payload.avatar || 'https://e7.pngegg.com/pngimages/961/651/png-clipart-iron-man-digital-art-iron-man-logo-necktie.png';

                // Генерируем HTML для авторизованного пользователя
                authSection.innerHTML = `
                <div class="dropdown">
                    <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle"
                       id="userDropdown" data-bs-toggle="dropdown">
                        <img src="${avatarUrl}"
                             alt="Аватар"
                             class="rounded-circle me-2"
                             width="32"
                             height="32">
                        <span>${email}</span>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow">
                        <li><a class="dropdown-item" href="/account"><i class="fas fa-user-circle me-2"></i>Личный кабинет</a></li>
                        ${isAdmin ? '<li><a class="dropdown-item text-primary" href="/admin"><i class="fas fa-tools me-2"></i>Панель админа</a></li>' : ''}
                        <li><hr class="dropdown-divider"></li>
                        <li><a href="/logout" class="dropdown-item text-danger"><i class="fas fa-sign-out-alt me-2"></i>Выйти</a></li>
                    </ul>
                </div>
            `;

                // Инициализируем Bootstrap dropdown после вставки HTML
                const dropdownElement = authSection.querySelector('.dropdown-toggle');
                if (dropdownElement) {
                    new bootstrap.Dropdown(dropdownElement);
                }

            } catch (e) {
                console.error('Auth section update error:', e);
                // В случае ошибки возвращаем дефолтные кнопки
                authSection.innerHTML = `
                <a href="/login" class="btn btn-outline-light btn-sm me-2">
                    <i class="fas fa-sign-in-alt me-1"></i> Вход
                </a>
                <a href="/register" class="btn btn-light btn-sm text-success">
                    <i class="fas fa-user-plus me-1"></i> Регистрация
                </a>
            `;
            }
        }

        // Запускаем при загрузке страницы
        document.addEventListener('DOMContentLoaded', function () {
            updateAuthSection();
            // Также можно обновлять при изменениях (опционально)
            setInterval(updateAuthSection, 20000); // Проверка каждые 20 секунд
        });
    </script>
</#noparse>