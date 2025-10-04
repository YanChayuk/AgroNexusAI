<#-- analytics.ftlh -->
<#import "/spring.ftl" as spring/>
<#assign title="Аналитика | AgroNexus AI">
<#assign content>
    <section class="py-5">
        <div class="container">
            <!-- Заголовок с параллакс-эффектом -->
            <div class="text-center mb-5 animate-on-scroll" data-parallax="scroll">
                <h1 class="display-5 fw-bold mb-3">Открытая аналитика</h1>
                <p class="lead text-muted">Реальные данные о нашей работе и эффективности решений</p>
                <div class="mt-4">
                    <span class="badge bg-primary pulse-slow me-2">Обновлено сегодня</span>
                    <span class="badge bg-success pulse-slow">Данные в реальном времени</span>
                </div>
            </div>

            <!-- Основной контент -->
            <div class="row g-4">
                <!-- Блок с ключевыми метриками -->
                <div class="col-lg-6 animate-on-scroll">
                    <div class="card border-0 shadow-sm h-100 hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-chart-line text-primary me-2"></i> Ключевые показатели</h2>

                            <div class="row g-3">
                                <div class="col-md-6">
                                    <div class="p-3 border rounded hover-grow">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-primary bg-opacity-10 p-3 rounded me-3 hover-icon">
                                                <i class="fas fa-percentage text-primary fs-4"></i>
                                            </div>
                                            <div>
                                                <div class="fs-3 fw-bold counter" data-target="87">0</div>
                                                <div class="text-muted small">Точность прогнозов</div>
                                                <div class="progress mt-2" style="height: 6px;">
                                                    <div class="progress-bar bg-primary progress-bar-striped progress-bar-animated"
                                                         role="progressbar" style="width: 87%"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="p-3 border rounded hover-grow">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-success bg-opacity-10 p-3 rounded me-3 hover-icon">
                                                <i class="fas fa-tractor text-success fs-4"></i>
                                            </div>
                                            <div>
                                                <div class="fs-3 fw-bold counter" data-target="1240">0</div>
                                                <div class="text-muted small">Фермерских хозяйств</div>
                                                <div class="progress mt-2" style="height: 6px;">
                                                    <div class="progress-bar bg-success progress-bar-striped progress-bar-animated"
                                                         role="progressbar" style="width: 92%"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="p-3 border rounded hover-grow">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-info bg-opacity-10 p-3 rounded me-3 hover-icon">
                                                <i class="fas fa-globe-europe text-info fs-4"></i>
                                            </div>
                                            <div>
                                                <div class="fs-3 fw-bold counter" data-target="14">0</div>
                                                <div class="text-muted small">Стран работы</div>
                                                <div class="progress mt-2" style="height: 6px;">
                                                    <div class="progress-bar bg-info progress-bar-striped progress-bar-animated"
                                                         role="progressbar" style="width: 70%"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="p-3 border rounded hover-grow">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-warning bg-opacity-10 p-3 rounded me-3 hover-icon">
                                                <i class="fas fa-seedling text-warning fs-4"></i>
                                            </div>
                                            <div>
                                                <div class="fs-3 fw-bold counter" data-target="32">0</div>
                                                <div class="text-muted small">Типа культур</div>
                                                <div class="progress mt-2" style="height: 6px;">
                                                    <div class="progress-bar bg-warning progress-bar-striped progress-bar-animated"
                                                         role="progressbar" style="width: 80%"></div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Дополнительная аналитика -->
                            <div class="mt-4">
                                <div class="alert alert-info bg-opacity-10 border-0">
                                    <i class="fas fa-info-circle me-2"></i>
                                    <strong>В 2023 году</strong> наши алгоритмы помогли увеличить урожайность в среднем на <strong>22%</strong>
                                    у клиентов, использующих систему более 6 месяцев.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Графики эффективности -->
                <div class="col-lg-6 animate-on-scroll">
                    <div class="card border-0 shadow-sm h-100 hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-chart-pie text-primary me-2"></i> Эффективность по культурам</h2>
                            <div class="chart-container" style="height: 300px;">
                                <canvas id="cropChart"></canvas>
                            </div>
                            <div class="mt-3">
                                <p class="small text-muted"><i class="fas fa-lightbulb text-warning me-1"></i>
                                    Наибольшая точность прогнозов достигается для зерновых культур (пшеница, ячмень) - до 93%
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Новый блок: Истории успеха -->
            <div class="row mt-4">
                <div class="col-12 animate-on-scroll">
                    <div class="card border-0 shadow-sm hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-trophy text-primary me-2"></i> Истории успеха</h2>
                            <div class="row g-4">
                                <div class="col-md-4">
                                    <div class="p-3 border rounded h-100 hover-grow">
                                        <div class="d-flex align-items-start mb-3">
                                            <div class="avatar-container me-3">
                                                <img src="https://yt3.googleusercontent.com/ytc/AIdro_nzRgAyf8DYEPjyFhHMYnCRakl5XLMCVqpn8TMrRgZo6Q=s900-c-k-c0x00ffffff-no-rj"
                                                     class="avatar-img rounded-circle"
                                                     alt="ООО 'Золотой колос'"
                                                     onerror="this.src='https://yt3.googleusercontent.com/ytc/AIdro_nzRgAyf8DYEPjyFhHMYnCRakl5XLMCVqpn8TMrRgZo6Q=s900-c-k-c0x00ffffff-no-rj'">
                                            </div>
                                            <div>
                                                <h5 class="mb-1">ООО "Золотой колос"</h5>
                                                <span class="badge bg-success">+27% урожайности</span>
                                            </div>
                                        </div>
                                        <p class="mb-0">"Снизили затраты на удобрения на 15% благодаря точным рекомендациям системы"</p>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="p-3 border rounded h-100 hover-grow">
                                        <div class="d-flex align-items-start mb-3">
                                            <div class="avatar-container me-3">
                                                <img src="https://sun9-5.userapi.com/impf/c636728/v636728640/52ef1/Mklkwca6fpY.jpg?size=425x425&quality=96&sign=5a48268f6a51b4c9256eb57aa527dd67&type=album"
                                                     class="avatar-img rounded-circle"
                                                     alt="Агрохолдинг 'Плодородие'"
                                                     onerror="this.src='https://sun9-5.userapi.com/impf/c636728/v636728640/52ef1/Mklkwca6fpY.jpg?size=425x425&quality=96&sign=5a48268f6a51b4c9256eb57aa527dd67&type=album'">
                                            </div>
                                            <div>
                                                <h5 class="mb-1">Агрохолдинг "Плодородие"</h5>
                                                <span class="badge bg-primary">оптимизация 18% площадей</span>
                                            </div>
                                        </div>
                                        <p class="mb-0">"Прогнозы по орошению позволили сократить водопотребление на 22%"</p>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="p-3 border rounded h-100 hover-grow">
                                        <div class="d-flex align-items-start mb-3">
                                            <div class="avatar-container me-3">
                                                <img src="https://sun9-23.userapi.com/impg/4IYdnfkddRMCCnJIgPcJD53ILyGq1PeeJyC-6w/nKu9wNhaPOQ.jpg?size=770x688&quality=95&sign=bf30a66c79e5081784afe469f0b120fb&c_uniq_tag=g5xZLl4WEuaE-On_r9rwc_6t0IvVudlvt5_mNeHcamQ&type=album"
                                                     class="avatar-img rounded-circle"
                                                     alt="Фермерское хозяйство 'Рассвет'"
                                                     onerror="this.src='https://sun9-23.userapi.com/impg/4IYdnfkddRMCCnJIgPcJD53ILyGq1PeeJyC-6w/nKu9wNhaPOQ.jpg?size=770x688&quality=95&sign=bf30a66c79e5081784afe469f0b120fb&c_uniq_tag=g5xZLl4WEuaE-On_r9rwc_6t0IvVudlvt5_mNeHcamQ&type=album'">
                                            </div>
                                            <div>
                                                <h5 class="mb-1">Фермерское хозяйство "Рассвет"</h5>
                                                <span class="badge bg-warning">снижение рисков</span>
                                            </div>
                                        </div>
                                        <p class="mb-0">"Защитили урожай от заморозков благодаря своевременному предупреждению системы"</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Динамика роста -->
            <div class="row mt-4">
                <div class="col-12 animate-on-scroll">
                    <div class="card border-0 shadow-sm hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-chart-bar text-primary me-2"></i> Динамика роста компании</h2>
                            <div class="chart-container" style="height: 300px;">
                                <canvas id="growthChart"></canvas>
                            </div>
                            <div class="mt-3">
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-primary bg-opacity-10 p-2 rounded me-3">
                                                <i class="fas fa-user-plus text-primary"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold">+320%</div>
                                                <div class="text-muted small">Рост клиентской базы за 3 года</div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-success bg-opacity-10 p-2 rounded me-3">
                                                <i class="fas fa-server text-success"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold">15,000+</div>
                                                <div class="text-muted small">Ежедневных аналитических запросов</div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-info bg-opacity-10 p-2 rounded me-3">
                                                <i class="fas fa-database text-info"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold">42 TB</div>
                                                <div class="text-muted small">Сельхоз данных в обработке</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Финансовые показатели -->
            <div class="row mt-4">
                <div class="col-md-6 animate-on-scroll">
                    <div class="card border-0 shadow-sm h-100 hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-coins text-primary me-2"></i> Финансовые показатели</h2>
                            <ul class="list-group list-group-flush">
                                <li class="list-group-item d-flex justify-content-between align-items-center hover-list-item">
                                    <span>
                                        <i class="fas fa-dollar-sign text-muted me-2"></i>
                                        Годовой оборот
                                    </span>
                                    <span class="badge bg-primary rounded-pill">$4.2M</span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center hover-list-item">
                                    <span>
                                        <i class="fas fa-flask text-muted me-2"></i>
                                        Инвестиции в R&D
                                    </span>
                                    <span class="badge bg-success rounded-pill">18%</span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center hover-list-item">
                                    <span>
                                        <i class="fas fa-chart-line text-muted me-2"></i>
                                        Рост выручки (год к году)
                                    </span>
                                    <span class="badge bg-warning rounded-pill">+42%</span>
                                </li>
                                <li class="list-group-item d-flex justify-content-between align-items-center hover-list-item">
                                    <span>
                                        <i class="fas fa-piggy-bank text-muted me-2"></i>
                                        Экономия клиентов
                                    </span>
                                    <span class="badge bg-info rounded-pill">$12.7M+</span>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>

                <div class="col-md-6 animate-on-scroll">
                    <div class="card border-0 shadow-sm h-100 hover-3d">
                        <div class="card-body p-4">
                            <h2 class="h4 mb-4"><i class="fas fa-users text-primary me-2"></i> Команда и технологии</h2>
                            <div class="row g-3">
                                <div class="col-6">
                                    <div class="p-3 border rounded text-center hover-grow">
                                        <div class="fs-3 fw-bold counter" data-target="47">0</div>
                                        <div class="text-muted small">Сотрудников</div>
                                        <div class="progress mt-2 mx-auto" style="height: 4px; width: 60%;">
                                            <div class="progress-bar bg-primary" role="progressbar" style="width: 100%"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="p-3 border rounded text-center hover-grow">
                                        <div class="fs-3 fw-bold">9</div>
                                        <div class="text-muted small">Научных степеней</div>
                                        <div class="progress mt-2 mx-auto" style="height: 4px; width: 60%;">
                                            <div class="progress-bar bg-success" role="progressbar" style="width: 100%"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="p-3 border rounded text-center hover-grow">
                                        <div class="fs-3 fw-bold">83%</div>
                                        <div class="text-muted small">Технических специалистов</div>
                                        <div class="progress mt-2 mx-auto" style="height: 4px; width: 60%;">
                                            <div class="progress-bar bg-info" role="progressbar" style="width: 83%"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6">
                                    <div class="p-3 border rounded text-center hover-grow">
                                        <div class="fs-3 fw-bold">5</div>
                                        <div class="text-muted small">Офисов</div>
                                        <div class="progress mt-2 mx-auto" style="height: 4px; width: 60%;">
                                            <div class="progress-bar bg-warning" role="progressbar" style="width: 100%"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Технологический стек -->
                            <div class="mt-4">
                                <h5 class="h6 mb-3"><i class="fas fa-microchip text-muted me-2"></i> Используемые технологии:</h5>
                                <div class="d-flex flex-wrap gap-2">
                                    <span class="badge bg-primary bg-opacity-10 text-primary">Python</span>
                                    <span class="badge bg-primary bg-opacity-10 text-primary">TensorFlow</span>
                                    <span class="badge bg-primary bg-opacity-10 text-primary">MySQL</span>
                                    <span class="badge bg-primary bg-opacity-10 text-primary">Kubernetes</span>
                                    <span class="badge bg-primary bg-opacity-10 text-primary">Java</span>
                                    <span class="badge bg-primary bg-opacity-10 text-primary">AWS</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <style>
        /* Стили для аватаров */
        .avatar-container {
            width: 80px;
            height: 80px;
            min-width: 80px;
            position: relative;
            border: 3px solid rgba(40, 167, 69, 0.2);
            border-radius: 50%;
            padding: 3px;
            transition: all 0.3s ease;
        }

        .avatar-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 50%;
            transition: transform 0.3s ease;
        }

        .avatar-container:hover {
            border-color: rgba(40, 167, 69, 0.5);
        }

        .avatar-container:hover .avatar-img {
            transform: scale(1.05);
        }

        /* Для мобильных устройств */
        @media (max-width: 768px) {
            .avatar-container {
                width: 60px;
                height: 60px;
                min-width: 60px;
            }
        }
        /* Анимации и стили */
        .hover-grow {
            transition: all 0.3s ease;
        }

        .hover-grow:hover {
            transform: scale(1.03);
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }

        .hover-3d {
            transition: all 0.3s ease;
        }

        .hover-3d:hover {
            transform: perspective(1000px) rotateX(1deg) rotateY(1deg) scale(1.01);
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .hover-icon:hover {
            animation: bounce 0.5s ease;
        }

        .hover-list-item:hover {
            background-color: rgba(40, 167, 69, 0.05);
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

        .chart-container {
            position: relative;
        }

        .counter {
            font-size: 2.2rem;
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdn.jsdelivr.net/gh/cferdinandi/smooth-scroll/dist/smooth-scroll.polyfills.min.js"></script>
    <script>
        // Анимация чисел
        function animateCounters() {
            const counters = document.querySelectorAll('.counter');
            const speed = 200;

            counters.forEach(counter => {
                const target = +counter.getAttribute('data-target');
                const count = +counter.innerText;
                const increment = target / speed;

                if (count < target) {
                    counter.innerText = Math.ceil(count + increment);
                    setTimeout(animateCounters, 1);
                } else {
                    counter.innerText = target;
                }
            });
        }

        // Инициализация графиков
        function initCharts() {
            // График по культурам
            const cropCtx = document.getElementById('cropChart').getContext('2d');
            new Chart(cropCtx, {
                type: 'doughnut',
                data: {
                    labels: ['Пшеница', 'Кукуруза', 'Картофель', 'Соя', 'Рапс', 'Другие'],
                    datasets: [{
                        data: [28, 22, 18, 15, 10, 7],
                        backgroundColor: [
                            'rgba(40, 167, 69, 0.8)',
                            'rgba(255, 193, 7, 0.8)',
                            'rgba(253, 126, 20, 0.8)',
                            'rgba(32, 201, 151, 0.8)',
                            'rgba(111, 66, 193, 0.8)',
                            'rgba(214, 51, 132, 0.8)'
                        ],
                        borderColor: '#fff',
                        borderWidth: 2,
                        hoverBorderWidth: 3
                    }]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: {
                            position: 'right',
                            labels: {
                                font: {
                                    family: 'Roboto',
                                    size: 12
                                }
                            }
                        },
                        <#--tooltip: {-->
                        <#--    callbacks: {-->
                        <#--        label: function(context) {-->
                        <#--            return `${context.label}: ${context.raw}%`;-->
                        <#--        }-->
                        <#--    }-->
                        <#--}-->
                    },
                    cutout: '65%',
                    animation: {
                        animateScale: true,
                        animateRotate: true
                    }
                }
            });

            // График роста компании
            const growthCtx = document.getElementById('growthChart').getContext('2d');
            new Chart(growthCtx, {
                type: 'line',
                data: {
                    labels: ['2020', '2021', '2022', '2023', '2024'],
                    datasets: [{
                        label: 'Клиенты',
                        data: [320, 540, 890, 1240, 1800],
                        borderColor: '#28a745',
                        backgroundColor: 'rgba(40, 167, 69, 0.1)',
                        borderWidth: 3,
                        pointBackgroundColor: '#fff',
                        pointBorderColor: '#28a745',
                        pointBorderWidth: 2,
                        pointRadius: 5,
                        pointHoverRadius: 7,
                        tension: 0.3,
                        fill: true
                    }]
                },
                options: {
                    responsive: true,
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: {
                                color: 'rgba(0,0,0,0.05)'
                            }
                        },
                        x: {
                            grid: {
                                display: false
                            }
                        }
                    },
                    plugins: {
                        tooltip: {
                            callbacks: {
                                <#--label: function(context) {-->
                                <#--    return `Клиентов: ${context.raw}+`;-->
                                <#--}-->
                            }
                        }
                    }
                }
            });
        }

        // Инициализация при загрузке
        document.addEventListener('DOMContentLoaded', function() {
            // Анимация счетчиков
            animateCounters();

            // Инициализация графиков
            initCharts();

            // Плавная прокрутка
            const scroll = new SmoothScroll('a[href*="#"]', {
                speed: 800,
                speedAsDuration: true
            });

            // Анимация при скролле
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