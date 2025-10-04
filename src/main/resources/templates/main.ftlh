<#-- main.ftlh -->
<#assign title = "AgroNexus AI">
<#assign content>
    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 animate-on-scroll">
                    <h1 class="display-4 fw-bold mb-4">Точный прогноз урожайности с искусственным интеллектом</h1>
                    <p class="lead mb-4">Используйте передовые технологии AI для максимизации урожая и минимизации рисков</p>
                    <div class="d-flex flex-wrap gap-3">
                        <a href="/forecast" class="btn btn-success btn-lg px-4 py-3">
                            <i class="fas fa-chart-line me-2"></i> Попробовать сейчас
                        </a>
                        <a href="#features" class="btn btn-outline-success btn-lg px-4 py-3">
                            <i class="fas fa-play-circle me-2"></i> Видеообзор
                        </a>
                    </div>
                </div>
                <div class="col-lg-6 mt-5 mt-lg-0 animate-on-scroll">
                    <img src="images/combine.jpg"
                         alt="Прогнозирование урожайности"
                         class="img-fluid rounded shadow floating">
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="py-5 bg-light">
        <div class="container py-5">
            <div class="text-center mb-5 animate-on-scroll">
                <h2 class="fw-bold mb-3">Наши возможности</h2>
                <p class="lead text-muted">Инновационные решения для сельского хозяйства</p>
            </div>

            <div class="row g-4">
                <div class="col-md-4 animate-on-scroll">
                    <div class="feature-card p-4 h-100 text-center border-0 bg-white rounded-3 shadow-sm">
                        <div class="feature-icon">
                            <i class="fas fa-satellite-dish"></i>
                        </div>
                        <h3>Спутниковый мониторинг</h3>
                        <p class="text-muted">Анализ состояния посевов с использованием данных дистанционного зондирования Земли</p>
                    </div>
                </div>

                <div class="col-md-4 animate-on-scroll" style="transition-delay: 0.2s">
                    <div class="feature-card p-4 h-100 text-center border-0 bg-white rounded-3 shadow-sm">
                        <div class="feature-icon">
                            <i class="fas fa-cloud-sun-rain"></i>
                        </div>
                        <h3>Метеоаналитика</h3>
                        <p class="text-muted">Прогнозирование влияния погодных условий на урожайность с точностью до 95%</p>
                    </div>
                </div>

                <div class="col-md-4 animate-on-scroll" style="transition-delay: 0.4s">
                    <div class="feature-card p-4 h-100 text-center border-0 bg-white rounded-3 shadow-sm">
                        <div class="feature-icon">
                            <i class="fas fa-robot"></i>
                        </div>
                        <h3>AI-рекомендации</h3>
                        <p class="text-muted">Персонализированные советы по оптимизации сельхозпроцессов</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Demo Section -->
    <section class="py-5">
        <div class="container py-5">
            <div class="row align-items-center">
                <div class="col-lg-6 mb-5 mb-lg-0 animate-on-scroll">
                    <div class="ratio ratio-16x9 shadow-lg rounded overflow-hidden">
                        <iframe src="https://www.youtube.com/embed/dQw4w9WgXcQ"
                                title="Демонстрация AgroNexus AI"
                                allowfullscreen></iframe>
                    </div>
                </div>
                <div class="col-lg-6 animate-on-scroll" style="transition-delay: 0.3s">
                    <h2 class="fw-bold mb-4">Как это работает?</h2>
                    <div class="d-flex mb-4">
                        <div class="me-4 text-success">
                            <i class="fas fa-check-circle fa-2x"></i>
                        </div>
                        <div>
                            <h4>Сбор данных</h4>
                            <p class="text-muted mb-0">Интеграция с метеостанциями, спутниками и IoT-датчиками</p>
                        </div>
                    </div>
                    <div class="d-flex mb-4">
                        <div class="me-4 text-success">
                            <i class="fas fa-check-circle fa-2x"></i>
                        </div>
                        <div>
                            <h4>Анализ</h4>
                            <p class="text-muted mb-0">Обработка данных нейросетевыми алгоритмами</p>
                        </div>
                    </div>
                    <div class="d-flex">
                        <div class="me-4 text-success">
                            <i class="fas fa-check-circle fa-2x"></i>
                        </div>
                        <div>
                            <h4>Визуализация</h4>
                            <p class="text-muted mb-0">Удобные дашборды и отчеты в реальном времени</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</#assign>

<#include "layout.ftlh">