<#-- forecast.ftlh -->
<#import "/spring.ftl" as spring/>
<#assign title="Прогнозирование урожайности -- AgroNexus AI">
<#assign content>
    <main>
        <section class="py-5">
            <div class="container">
                <div class="row g-4">
                    <div class="col-lg-8">
                        <div class="card shadow-sm border-0">
                            <div class="card-body p-4">
                                <h3 class="text-success mb-4">Параметры прогноза</h3>
                                <form id="forecastForm">
                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label for="cultureSelect" class="form-label">Культура</label>
                                            <select class="form-select" id="cultureSelect" required>
                                                <option value="" selected disabled>Выберите культуру</option>
                                                <#list cultures as culture>
                                                    <option value="${culture.cultureId}">${culture.name.displayName}</option>
                                                </#list>
                                            </select>
                                        </div>
                                        <div class="col-md-6">
                                            <label for="yearSelect" class="form-label">Год прогнозирования</label>
                                            <select class="form-select" id="yearSelect" required>
                                                <#list 2024..2028 as year>
                                                    <option value="${year}">${year?c}</option>
                                                </#list>
                                            </select>
                                        </div>

                                        <!-- Блок с картой -->
                                        <div class="col-12">
                                            <div class="mb-3">
                                                <label class="form-label">Выберите страну на карте</label>
                                                <div id="map" style="height: 400px; border-radius: 8px;"></div>
                                            </div>
                                            <div class="alert alert-info">
                                                <i class="fas fa-info-circle me-2"></i>
                                                Кликните на карте, чтобы выбрать страну
                                            </div>
                                        </div>

                                        <!-- Скрытые поля для координат и страны -->
                                        <input type="hidden" id="countryId" name="countryId">
                                        <input type="hidden" id="latitude" name="latitude">
                                        <input type="hidden" id="longitude" name="longitude">

                                        <div class="col-12 mt-3">
                                            <button type="submit" class="btn btn-success btn-lg px-4"
                                                    id="predictButton">
                                                <i class="fas fa-chart-line me-2"></i> Рассчитать прогноз
                                            </button>
                                            <div class="spinner-border text-primary ms-3 d-none" role="status"
                                                 id="loadingSpinner">
                                                <span class="visually-hidden">Загрузка...</span>
                                            </div>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>

                    <!-- Блок с результатами (остаётся без изменений) -->
                    <div class="col-lg-4">
                        <div class="card shadow-sm border-0 sticky-top" style="top: 20px;">
                            <div class="card-body p-4">
                                <h3 class="text-success mb-4">Результаты прогноза</h3>
                                <div id="forecastResults">
                                    <div class="text-center py-4">
                                        <div class="d-flex justify-content-center mb-3">
                                            <i class="fas fa-seedling fa-4x text-success"></i>
                                        </div>
                                        <p class="text-muted">Заполните параметры и нажмите "Рассчитать прогноз"</p>
                                    </div>
                                </div>
                                <div id="forecastDetails" style="display: none;">
                                    <div class="d-flex justify-content-between mb-2">
                                        <span>Ожидаемая урожайность:</span>
                                        <strong id="yieldValue">-</strong>
                                    </div>
                                    <hr>
                                    <div class="alert alert-success">
                                        <div class="d-flex align-items-center">
                                            <i class="fas fa-info-circle me-2"></i>
                                            <span id="forecastAdvice">Рекомендации появятся после расчета</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <#noparse>
        <!-- Яндекс.Карты -->
        <script src="https://api-maps.yandex.ru/2.1/?apikey=59ebb693-1e01-4e42-8bf6-280050e9fea6&lang=ru_RU"
                type="text/javascript"></script>
        <script>
            // Инициализация карты
            ymaps.ready(initMap);
            function initMap() {
                const map = new ymaps.Map("map", {
                    center: [45, 40],
                    zoom: 3,
                    controls: ['zoomControl']
                });

                let placemark;

                // Обработчик клика по карте
                map.events.add('click', async function (e) {
                    const coords = e.get('coords');

                    // Установка маркера
                    if (placemark) {
                        placemark.geometry.setCoordinates(coords);
                    } else {
                        placemark = new ymaps.Placemark(coords, {}, {
                            preset: 'islands#greenDotIcon'
                        });
                        map.geoObjects.add(placemark);
                    }

                    // Сохраняем координаты
                    document.getElementById('latitude').value = coords[0].toFixed(6);
                    document.getElementById('longitude').value = coords[1].toFixed(6);

                    // Определяем страну по координатам
                    try {
                        const country = await ymaps.geocode(coords, {kind: 'country'}).then(function (res) {
                            return res.geoObjects.get(0);
                        });

                        if (country) {
                            const countryName = country.properties.get('name');
                            // Ищем ID страны
                            fetch(`/forecast/find-country?name=${encodeURIComponent(countryName)}`)
                                .then(response => {
                                    if (!response.ok) throw new Error('Страна не найдена');
                                    return response.json();
                                })
                                .then(data => {
                                    document.getElementById('countryId').value = data.id;
                                    showAlert(`Выбрана страна: ${countryName}`, 'success');
                                })
                                .catch(() => {
                                    showAlert('Выбранная страна не поддерживается', 'warning');
                                });
                        }
                    } catch (e) {
                        console.error('Ошибка определения страны:', e);
                        showAlert('Не удалось определить страну', 'danger');
                    }
                });
            }
            function showAlert(message, type) {
                const alert = document.createElement('div');
                alert.className = `alert alert-${type} alert-dismissible fade show mt-3`;
                alert.innerHTML = `
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        `;

                const alertContainer = document.getElementById('map').parentNode;
                const existingAlert = alertContainer.querySelector('.alert');
                if (existingAlert) {
                    existingAlert.replaceWith(alert);
                } else {
                    alertContainer.appendChild(alert);
                }
            }
            // Обработка формы прогноза
            document.getElementById('forecastForm').addEventListener('submit', async function (e) {
                e.preventDefault();

                // Проверяем, что страна выбрана
                if (!document.getElementById('countryId').value) {
                    showAlert('Пожалуйста, выберите страну на карте', 'warning');
                    return;
                }

                setFormLoading(true);

                try {
                    // Получаем значения из формы
                    const countryId = parseInt(document.getElementById('countryId').value);
                    const cultureId = parseInt(document.getElementById('cultureSelect').value);
                    // Исправлено: получаем value выбранного option, а не индекс
                    const yearRaw = document.getElementById('yearSelect').value;
                    const year = Number(yearRaw.replace(/\D+/g, ''));
                    console.log('Parsed year:', year);

                    const response = await fetch('/forecast/predict', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/json'
                        },
                        body: JSON.stringify({
                            countryId: countryId,
                            cultureId: cultureId,
                            year: year
                        })
                    });

                    if (!response.ok) {
                        const errorData = await response.json();
                        throw new Error(errorData.message || 'Ошибка сервера');
                    }

                    const data = await response.json();

                    console.log('API Response:', {
                        status: data.status,
                        predictedYield: data.predictedYield,
                        type: typeof data.predictedYield
                    });

                    showResults(data);
                } catch (error) {
                    console.error('Ошибка:', error);
                    showAlert(error.message, 'danger');
                } finally {
                    setFormLoading(false);
                }
            });
            function setFormLoading(isLoading) {
                const form = document.getElementById('forecastForm');
                const button = document.getElementById('predictButton');
                const spinner = document.getElementById('loadingSpinner');

                Array.from(form.elements).forEach(element => {
                    element.disabled = isLoading;
                });

                button.disabled = isLoading;
                spinner.classList.toggle('d-none', !isLoading);
            }

            function showResults(data) {
                const resultsContainer = document.getElementById('forecastResults');
                const detailsContainer = document.getElementById('forecastDetails');
                const yieldElement = document.getElementById('yieldValue');
                const adviceElement = document.getElementById('forecastAdvice');

                if (data.status === 'success') {
                    resultsContainer.style.display = 'none';
                    detailsContainer.style.display = 'block';

                    // 1. Проверяем наличие predictedYield
                    const hasYield = data.predictedYield !== undefined && data.predictedYield !== null;

                    // 2. Отображаем значение или "Нет данных"
                    yieldElement.textContent = hasYield
                        ? `${parseFloat(data.predictedYield).toFixed(1)} ц/га`
                        : 'Нет данных';

                    // 3. Генерация рекомендаций только при наличии данных
                    if (hasYield) {
                        const yieldValue = parseFloat(data.predictedYield);
                        if (yieldValue < 30) {
                            adviceElement.textContent = 'Рекомендуем увеличить норму внесения удобрений...';
                        } else if (yieldValue < 50) {
                            adviceElement.textContent = 'Хороший потенциал урожайности...';
                        } else {
                            adviceElement.textContent = 'Отличные показатели!...';
                        }
                    } else {
                        adviceElement.textContent = 'Недостаточно данных для рекомендаций';
                    }

                    // 4. Кнопка скачивания только при наличии данных
                    if (hasYield) {
                        addDownloadButton(data);
                    } else {
                        const btn = document.querySelector('.download-btn');
                        if (btn) btn.remove();
                    }
                } else {
                    resultsContainer.style.display = 'block';
                    detailsContainer.style.display = 'none';
                }
            }

            function addDownloadButton(data) {
                const downloadBtn = document.createElement('button');
                downloadBtn.className = 'btn btn-outline-primary mt-3';
                downloadBtn.innerHTML = '<i class="fas fa-file-pdf me-2"></i> Скачать отчет';

                downloadBtn.addEventListener('click', () => {
                    const url = `/forecast/download-report?country=${encodeURIComponent(data.country)}&crop=${encodeURIComponent(data.crop)}&yield=${data.predictedYield}`;
                    window.open(url, '_blank');
                });

                const detailsContainer = document.getElementById('forecastDetails');
                const existingBtn = detailsContainer.querySelector('.download-btn');

                if (existingBtn) {
                    existingBtn.replaceWith(downloadBtn);
                } else {
                    downloadBtn.classList.add('download-btn');
                    detailsContainer.appendChild(downloadBtn);
                }
            }
        </script>
    </#noparse>

    <style>
        #forecastDetails {
            transition: all 0.3s ease;
        }

        .download-btn {
            transition: transform 0.2s;
        }

        .download-btn:hover {
            transform: translateY(-2px);
        }

        /* Добавьте в ваш существующий стиль */
        .card {
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }

        .btn-outline-primary {
            border-color: #28a745;
            color: #28a745;
        }

        .btn-outline-primary:hover {
            background-color: #28a745;
            color: white;
        }
        #map {
            width: 100%;
            height: 400px;
            border-radius: 8px;
            border: 1px solid #dee2e6;
        }

        .alert {
            margin-top: 1rem;
        }

        .spinner-border {
            width: 2rem;
            height: 2rem;
        }
    </style>
</#assign>

<#include "layout.ftlh">