<#-- admin.ftlh -->
<#import "/spring.ftl" as spring/>
<#assign title="Админ-панель | AgroNexus AI">
<#assign content>
    <section class="py-5">
        <div class="container">
            <!-- Заголовок -->
            <div class="text-center mb-5 animate-on-scroll">
                <h1 class="display-5 fw-bold mb-3">Административная панель</h1>
                <p class="lead text-muted">Управление системными данными и пользователями</p>
            </div>

            <!-- Табы для навигации -->
            <ul class="nav nav-tabs mb-4 animate-on-scroll" id="adminTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" id="countries-tab" data-bs-toggle="tab" data-bs-target="#countries"
                            type="button" role="tab">
                        <i class="fas fa-globe me-2"></i>Страны
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="cultures-tab" data-bs-toggle="tab" data-bs-target="#cultures"
                            type="button" role="tab">
                        <i class="fas fa-seedling me-2"></i>Культуры
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="weather-tab" data-bs-toggle="tab" data-bs-target="#weather"
                            type="button" role="tab">
                        <i class="fas fa-cloud-sun me-2"></i>Погода
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="admins-tab" data-bs-toggle="tab" data-bs-target="#admins" type="button"
                            role="tab">
                        <i class="fas fa-user-shield me-2"></i>Администраторы
                    </button>
                </li>
            </ul>

            <!-- Контент табов -->
            <div class="tab-content animate-on-scroll" id="adminTabsContent">
                <!-- Вкладка стран -->
                <div class="tab-pane fade show active" id="countries" role="tabpanel">
                    <div class="card border-0 shadow-sm mb-4">
                        <div class="card-header bg-primary text-white">
                            <i class="fas fa-plus-circle me-2"></i>Добавить новую страну
                        </div>
                        <div class="card-body">
                            <form id="addCountryForm" action="/admin/countries/add" method="post">
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="countryName" class="form-label">Название страны *</label>
                                        <input type="text" class="form-control" id="countryName" name="name" required>
                                        <div class="invalid-feedback" id="nameError"></div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="countryShortName" class="form-label">Короткое название (код)
                                            *</label>
                                        <input type="text" class="form-control" id="countryShortName" name="shortName"
                                               maxlength="3" required>
                                        <div class="invalid-feedback" id="shortNameError"></div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="countryClimate" class="form-label">Тип климата *</label>
                                        <select class="form-select" id="countryClimate" name="climate" required>
                                            <option value="Субарктический">Субарктический</option>
                                            <option value="Умеренный холодный">Умеренный холодный</option>
                                            <option value="Умеренный">Умеренный</option>
                                            <option value="Умеренный теплый">Умеренный теплый</option>
                                            <option value="Субтропический">Субтропический</option>
                                            <option value="Тропический">Тропический</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="countrySoil" class="form-label">Качество почвы *</label>
                                        <select class="form-select" id="countrySoil" name="soilQuality" required>
                                            <option value="Песчаные">Песчаные</option>
                                            <option value="Иловые">Иловые</option>
                                            <option value="Подзолистые">Подзолистые</option>
                                            <option value="Каштановые">Каштановые</option>
                                            <option value="Суглинистые">Суглинистые</option>
                                            <option value="Чернозем">Чернозем</option>
                                        </select>
                                    </div>
                                    <div class="col-12">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save me-2"></i>Сохранить страну
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>

                    <div class="card border-0 shadow-sm">
                        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                            <div>
                                <i class="fas fa-list me-2"></i>Список стран
                            </div>
                            <div class="input-group" style="width: 300px;">
                                <input type="text" id="countrySearch" class="form-control"
                                       placeholder="Поиск по странам...">
                                <button class="btn btn-light" type="button">
                                    <i class="fas fa-search"></i>
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Название</th>
                                        <th>Код</th>
                                        <th>Климат</th>
                                        <th>Почва</th>
                                        <th>Действия</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <#if countries??>
                                        <#list countries as country>
                                            <tr>
                                                <td>${country.countryId}</td>
                                                <td>${country.name}</td>
                                                <td>${country.shortName}</td>
                                                <td>${country.climate}</td>
                                                <td>${country.soilQuality}</td>
                                                <td>
                                                    <button class="btn btn-sm btn-outline-primary me-2 edit-country-btn"
                                                            data-id="${country.countryId}"
                                                            data-name="${country.name}"
                                                            data-shortname="${country.shortName}"
                                                            data-climate="${country.climate}"
                                                            data-soil="${country.soilQuality}">
                                                        <i class="fas fa-edit"></i>
                                                    </button>
                                                    <button class="btn btn-sm btn-outline-danger delete-country-btn"
                                                            data-id="${country.countryId}">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </#list>
                                    </#if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Вкладка культур -->
                <div class="tab-pane fade" id="cultures" role="tabpanel">
                    <div class="card border-0 shadow-sm">
                        <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
                            <div>
                                <i class="fas fa-seedling me-2"></i>Список культур
                            </div>
                            <div class="input-group" style="width: 300px;">
                                <input type="text" id="cultureSearch" class="form-control"
                                       placeholder="Поиск по культурам...">
                                <button class="btn btn-light" type="button">
                                    <i class="fas fa-search"></i>
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Название</th>
                                        <th>Климат</th>
                                        <th>Почва</th>
                                        <th>Действия</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <#if cultures??>
                                        <#list cultures as culture>
                                            <tr>
                                                <td>${culture.cultureId}</td>
                                                <td>
                                                    <#switch culture.name>
                                                        <#case "WHEAT">Пшеница<#break>
                                                        <#case "CORN">Кукуруза<#break>
                                                        <#case "RYE">Рожь<#break>
                                                        <#case "RICE">Рис<#break>
                                                        <#case "BARLEY">Ячмень<#break>
                                                        <#case "SOY">Соя<#break>
                                                        <#case "RAPESEED">Рапс<#break>
                                                        <#case "BUCKWHEAT">Гречиха<#break>
                                                        <#case "POTATO">Картофель<#break>
                                                        <#case "SUGAR_BEET">Сахарная свекла<#break>
                                                    </#switch>
                                                </td>
                                                <td>${culture.typicalClimate}</td>
                                                <td>${culture.typicalSoil}</td>
                                                <td>
                                                    <button class="btn btn-sm btn-outline-success edit-culture-btn"
                                                            data-id="${culture.cultureId}"
                                                            data-name="${culture.name}"
                                                            data-climate="${culture.typicalClimate}"
                                                            data-soil="${culture.typicalSoil}">
                                                        <i class="fas fa-edit"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </#list>
                                    </#if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Вкладка погоды -->
                <div class="tab-pane fade" id="weather" role="tabpanel">
                    <div class="card border-0 shadow-sm mb-4">
                        <div class="card-header bg-info text-white">
                            <i class="fas fa-filter me-2"></i>Фильтрация и аналитика
                        </div>
                        <div class="card-body">
                            <div class="row g-3">
                                <div class="col-md-3">
                                    <label for="filterCountry" class="form-label">Страна</label>
                                    <select class="form-select" id="filterCountry">
                                        <option value="">Все страны</option>
                                        <#if countries??>
                                            <#list countries as country>
                                                <option value="${country.name}">${country.name}</option>
                                            </#list>
                                        </#if>
                                    </select>
                                </div>
                                <div class="col-md-3">
                                    <label for="filterYear" class="form-label">Год</label>
                                    <select class="form-select" id="filterYear">
                                        <option value="">Все годы</option>
                                        <#if years??>
                                            <#list years as year>
                                                <option value="${year}">${year}</option>
                                            </#list>
                                        </#if>
                                    </select>
                                </div>
                                <div class="col-md-3">
                                    <label for="filterTempMin" class="form-label">Температура от</label>
                                    <input type="number" class="form-control" id="filterTempMin" placeholder="°C">
                                </div>
                                <div class="col-md-3">
                                    <label for="filterTempMax" class="form-label">Температура до</label>
                                    <input type="number" class="form-control" id="filterTempMax" placeholder="°C">
                                </div>
                                <div class="col-md-3">
                                    <label for="filterPrecipMin" class="form-label">Осадки от</label>
                                    <input type="number" class="form-control" id="filterPrecipMin" placeholder="мм">
                                </div>
                                <div class="col-md-3">
                                    <label for="filterPrecipMax" class="form-label">Осадки до</label>
                                    <input type="number" class="form-control" id="filterPrecipMax" placeholder="мм">
                                </div>
                                <div class="col-md-3">
                                    <label for="filterClimate" class="form-label">Тип климата</label>
                                    <select class="form-select" id="filterClimate">
                                        <option value="">Все типы</option>
                                        <option value="Субарктический">Субарктический</option>
                                        <option value="Умеренный холодный">Умеренный холодный</option>
                                        <option value="Умеренный">Умеренный</option>
                                        <option value="Умеренный теплый">Умеренный теплый</option>
                                        <option value="Субтропический">Субтропический</option>
                                        <option value="Тропический">Тропический</option>
                                    </select>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">&nbsp;</label>
                                    <div class="d-flex gap-2">
                                        <button class="btn btn-primary w-100" id="applyFilters">
                                            <i class="fas fa-filter me-2"></i>Применить
                                        </button>
                                        <button class="btn btn-outline-secondary" id="resetFilters" title="Сбросить фильтры">
                                            <i class="fas fa-sync"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>

                            <div class="row mt-4">
                                <div class="col-12">
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <h5 class="mb-0">Аналитика данных</h5>
                                        <button class="btn btn-success" id="generateReport">
                                            <i class="fas fa-file-pdf me-2"></i>Скачать PDF отчет
                                        </button>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-3">
                                            <div class="card bg-light">
                                                <div class="card-body text-center">
                                                    <h6 class="card-title">Средняя температура</h6>
                                                    <h3 id="avgTemp">0°C</h3>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="card bg-light">
                                                <div class="card-body text-center">
                                                    <h6 class="card-title">Средние осадки</h6>
                                                    <h3 id="avgPrecip">0 мм</h3>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="card bg-light">
                                                <div class="card-body text-center">
                                                    <h6 class="card-title">Записей найдено</h6>
                                                    <h3 id="recordsCount">0</h3>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="card bg-light">
                                                <div class="card-body text-center">
                                                    <h6 class="card-title">Период</h6>
                                                    <h3 id="periodRange">-</h3>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mt-4">
                                        <canvas id="weatherChart" height="100"></canvas>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="card border-0 shadow-sm">
                        <div class="card-header bg-info text-white d-flex justify-content-between align-items-center">
                            <div>
                                <i class="fas fa-list me-2"></i>Погодные данные
                                <span class="badge bg-light text-dark ms-2" id="filteredCount">
                                    ${countryWeather?size} записей
                                </span>
                            </div>
                            <div class="input-group" style="width: 300px;">
                                <input type="text" id="weatherSearch" class="form-control"
                                       placeholder="Поиск...">
                                <button class="btn btn-light" type="button">
                                    <i class="fas fa-search"></i>
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-hover" id="weatherTable">
                                    <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Страна</th>
                                        <th>Год</th>
                                        <th>Температура</th>
                                        <th>Осадки</th>
                                        <th>Климат</th>
                                        <th>Действия</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <#if countryWeather??>
                                        <#list countryWeather as cw>
                                            <tr data-country="${cw.country.name!''}"
                                                data-year="${cw.weatherData.year}"
                                                data-temp="${cw.weatherData.temperature}"
                                                data-precip="${cw.weatherData.precipitation}"
                                                data-climate="${cw.country.climate!''}">
                                                <td>${cw.weatherData.weatherId}</td>
                                                <td>
                                                    <#if cw.country??>
                                                        ${cw.country.name}
                                                    <#else>
                                                        Не указана
                                                    </#if>
                                                </td>
                                                <td>${cw.weatherData.year?c}</td>
                                                <td>${cw.weatherData.temperature}°C</td>
                                                <td>${cw.weatherData.precipitation} мм</td>
                                                <td>${cw.country.climate!''}</td>
                                                <td>
                                                    <button class="btn btn-sm btn-outline-info me-2 edit-weather-btn"
                                                            data-id="${cw.weatherData.weatherId}"
                                                            data-countryid="${cw.country.countryId!''}"
                                                            data-year="${cw.weatherData.year}"
                                                            data-temp="${cw.weatherData.temperature}"
                                                            data-precip="${cw.weatherData.precipitation}">
                                                        <i class="fas fa-edit"></i>
                                                    </button>
                                                    <button class="btn btn-sm btn-outline-danger delete-weather-btn"
                                                            data-id="${cw.weatherData.weatherId}">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </#list>
                                    </#if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Вкладка администраторов -->
                <div class="tab-pane fade" id="admins" role="tabpanel">
                    <div class="card border-0 shadow-sm mb-4">
                        <div class="card-header bg-warning text-dark">
                            <i class="fas fa-plus-circle me-2"></i>Добавить администратора
                        </div>
                        <div class="card-body">
                            <form id="addAdminForm" action="/admin/addAdmin" method="post">
                                <div class="row g-3">
                                    <!-- Основные данные -->
                                    <div class="col-md-6">
                                        <label for="adminEmail" class="form-label">Email *</label>
                                        <input type="email" class="form-control" id="adminEmail" name="email" required>
                                        <div class="invalid-feedback" id="emailError"></div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="adminPassword" class="form-label">Пароль *</label>
                                        <input type="password" class="form-control" id="adminPassword" name="password" required>
                                    </div>

                                    <!-- ФИО -->
                                    <div class="col-md-4">
                                        <label for="adminLastName" class="form-label">Фамилия *</label>
                                        <input type="text" class="form-control" id="adminLastName" name="lastName" required>
                                    </div>
                                    <div class="col-md-4">
                                        <label for="adminFirstName" class="form-label">Имя *</label>
                                        <input type="text" class="form-control" id="adminFirstName" name="firstName" required>
                                    </div>
                                    <div class="col-md-4">
                                        <label for="adminMiddleName" class="form-label">Отчество</label>
                                        <input type="text" class="form-control" id="adminMiddleName" name="middleName">
                                    </div>

                                    <!-- Локация -->
                                    <div class="col-md-6">
                                        <label for="adminCountry" class="form-label">Страна *</label>
                                        <select class="form-select" id="adminCountry" name="countryId" required>
                                            <#if countries??>
                                                <#list countries as country>
                                                    <option value="${country.countryId}">${country.name}</option>
                                                </#list>
                                            </#if>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="adminCity" class="form-label">Город</label>
                                        <input type="text" class="form-control" id="adminCity" name="city">
                                    </div>

                                    <!-- Организация и культура -->
                                    <div class="col-md-6">
                                        <label for="adminOrg" class="form-label">Организация *</label>
                                        <input type="text" class="form-control" id="adminOrg" name="organization" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="adminCulture" class="form-label">Любимая культура</label>
                                        <select class="form-select" id="adminCulture" name="favouriteCultureId">
                                            <option value="">Не выбрана</option>
                                            <#if cultures??>
                                                <#list cultures as culture>
                                                    <option value="${culture.cultureId}">
                                                        <#switch culture.name>
                                                            <#case "WHEAT">Пшеница<#break>
                                                            <#case "CORN">Кукуруза<#break>
                                                            <#case "RYE">Рожь<#break>
                                                            <#case "RICE">Рис<#break>
                                                            <#case "BARLEY">Ячмень<#break>
                                                            <#case "SOY">Соя<#break>
                                                            <#case "RAPESEED">Рапс<#break>
                                                            <#case "BUCKWHEAT">Гречиха<#break>
                                                            <#case "POTATO">Картофель<#break>
                                                            <#case "SUGAR_BEET">Сахарная свекла<#break>
                                                        </#switch>
                                                    </option>
                                                </#list>
                                            </#if>
                                        </select>
                                    </div>

                                    <div class="col-12">
                                        <button type="submit" class="btn btn-warning">
                                            <i class="fas fa-user-plus me-2"></i>Добавить администратора
                                        </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>

                    <div class="card border-0 shadow-sm">
                        <div class="card-header bg-warning text-dark d-flex justify-content-between align-items-center">
                            <div>
                                <i class="fas fa-list me-2"></i>Список администраторов
                            </div>
                            <div class="input-group" style="width: 300px;">
                                <input type="text" id="adminSearch" class="form-control" placeholder="Поиск по админам...">
                                <button class="btn btn-light" type="button">
                                    <i class="fas fa-search"></i>
                                </button>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Email</th>
                                        <th>ФИО</th>
                                        <th>Страна</th>
                                        <th>Организация</th>
                                        <th>Действия</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <#if admins??>
                                        <#list admins as admin>
                                            <tr>
                                                <td>${admin.userId}</td>
                                                <td>${admin.email}</td>
                                                <td>
                                                    ${admin.userInfo.lastName}
                                                    ${admin.userInfo.firstName}
                                                    <#if admin.userInfo.middleName??>
                                                        ${admin.userInfo.middleName}
                                                    </#if>
                                                </td>
                                                <td>
                                                    <#if admin.userInfo.country??>
                                                        ${admin.userInfo.country.name}
                                                    <#else>
                                                        Не указана
                                                    </#if>
                                                </td>
                                                <td>${admin.userInfo.organization}</td>
                                                <td>
                                                    <button class="btn btn-sm btn-outline-warning me-2 edit-admin-btn"
                                                            data-id="${admin.userId}"
                                                            data-email="${admin.email}"
                                                            data-lastname="${admin.userInfo.lastName}"
                                                            data-firstname="${admin.userInfo.firstName}"
                                                            data-middlename="${admin.userInfo.middleName!''}"
                                                            data-countryid="${admin.userInfo.country.countryId!''}"
                                                            data-city="${admin.userInfo.city!''}"
                                                            data-org="${admin.userInfo.organization}"
                                                            data-cultureid="${admin.userInfo.favouriteCulture.cultureId!''}">
                                                        <i class="fas fa-edit"></i>
                                                    </button>
                                                    <button class="btn btn-sm btn-outline-danger delete-admin-btn"
                                                            data-id="${admin.userId}">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </#list>
                                    </#if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Модальное окно для редактирования страны -->
            <div class="modal fade" id="editCountryModal" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header bg-primary text-white">
                            <h5 class="modal-title">Редактировать страну</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"
                                    aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <form id="editCountryForm" method="post">
                                <input type="hidden" id="editCountryId" name="countryId">
                                <div class="mb-3">
                                    <label for="editCountryName" class="form-label">Название страны</label>
                                    <input type="text" class="form-control" id="editCountryName" name="name"
                                           required>
                                </div>
                                <div class="mb-3">
                                    <label for="editCountryShortName" class="form-label">Короткое название</label>
                                    <input type="text" class="form-control" id="editCountryShortName"
                                           name="shortName" maxlength="3" required>
                                </div>
                                <div class="mb-3">
                                    <label for="editCountryClimate" class="form-label">Климат</label>
                                    <select class="form-select" id="editCountryClimate" name="climate" required>
                                        <option value="Субарктический">Субарктический</option>
                                        <option value="Умеренный холодный">Умеренный холодный</option>
                                        <option value="Умеренный">Умеренный</option>
                                        <option value="Умеренный теплый">Умеренный теплый</option>
                                        <option value="Субтропический">Субтропический</option>
                                        <option value="Тропический">Тропический</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label for="editCountrySoil" class="form-label">Почва</label>
                                    <select class="form-select" id="editCountrySoil" name="soilQuality" required>
                                        <option value="Песчаные">Песчаные</option>
                                        <option value="Иловые">Иловые</option>
                                        <option value="Подзолистые">Подзолистые</option>
                                        <option value="Каштановые">Каштановые</option>
                                        <option value="Суглинистые">Суглинистые</option>
                                        <option value="Чернозем">Чернозем</option>
                                    </select>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Отмена
                                    </button>
                                    <button type="submit" class="btn btn-primary">Сохранить изменения</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Модальное окно для редактирования культуры -->
            <div class="modal fade" id="editCultureModal" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header bg-success text-white">
                            <h5 class="modal-title">Редактировать культуру</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal"
                                    aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <form id="editCultureForm" method="post">
                                <input type="hidden" id="editCultureId" name="cultureId">

                                <div class="mb-3">
                                    <label class="form-label">Название культуры</label>
                                    <input type="text" class="form-control" id="editCultureNameDisplay" disabled>
                                </div>

                                <div class="mb-3">
                                    <label for="editCultureClimate" class="form-label">Типичный климат</label>
                                    <input type="text" class="form-control" id="editCultureClimate"
                                           name="typicalClimate" required>
                                </div>

                                <div class="mb-3">
                                    <label for="editCultureSoil" class="form-label">Типичная почва</label>
                                    <input type="text" class="form-control" id="editCultureSoil" name="typicalSoil"
                                           required>
                                </div>

                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Отмена
                                    </button>
                                    <button type="submit" class="btn btn-success">Сохранить изменения</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Модальное окно для редактирования погоды -->
            <div class="modal fade" id="editWeatherModal" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header bg-info text-white">
                            <h5 class="modal-title">Редактировать погодные данные</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <form id="editWeatherForm" method="post">
                                <input type="hidden" id="editWeatherId" name="weatherId">

                                <div class="mb-3">
                                    <label for="editWeatherCountry" class="form-label">Страна *</label>
                                    <select class="form-select" id="editWeatherCountry" name="countryId" required>
                                        <#if countries??>
                                            <#list countries as country>
                                                <option value="${country.countryId}">${country.name}</option>
                                            </#list>
                                        </#if>
                                    </select>
                                </div>

                                <div class="mb-3">
                                    <label for="editWeatherYear" class="form-label">Год *</label>
                                    <input type="number" class="form-control" id="editWeatherYear" name="year"
                                           min="2000" max="2030" required>
                                    <div class="invalid-feedback" id="editYearError"></div>
                                </div>

                                <div class="mb-3">
                                    <label for="editWeatherTemp" class="form-label">Температура (°C) *</label>
                                    <input type="number" step="0.1" class="form-control" id="editWeatherTemp"
                                           name="temperature" required>
                                </div>

                                <div class="mb-3">
                                    <label for="editWeatherPrecip" class="form-label">Осадки (мм) *</label>
                                    <input type="number" step="0.1" class="form-control" id="editWeatherPrecip"
                                           name="precipitation" required>
                                </div>

                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Отмена
                                    </button>
                                    <button type="submit" class="btn btn-info text-white">Сохранить изменения</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Модальное окно для редактирования админа -->
            <div class="modal fade" id="editAdminModal" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog modal-lg">
                    <div class="modal-content">
                        <div class="modal-header bg-warning text-dark">
                            <h5 class="modal-title">Редактировать администратора</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <form id="editAdminForm" method="post">
                                <input type="hidden" id="editAdminId" name="userId">

                                <div class="row g-3">
                                    <!-- Основные данные -->
                                    <div class="col-md-6">
                                        <label for="editAdminEmail" class="form-label">Email *</label>
                                        <input type="email" class="form-control" id="editAdminEmail" name="email" required>
                                        <div class="invalid-feedback" id="editEmailError"></div>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="editAdminPassword" class="form-label">Пароль</label>
                                        <input type="password" class="form-control" id="editAdminPassword" name="password" placeholder="Оставьте пустым, чтобы не изменять">
                                    </div>

                                    <!-- ФИО -->
                                    <div class="col-md-4">
                                        <label for="editAdminLastName" class="form-label">Фамилия *</label>
                                        <input type="text" class="form-control" id="editAdminLastName" name="lastName" required>
                                    </div>
                                    <div class="col-md-4">
                                        <label for="editAdminFirstName" class="form-label">Имя *</label>
                                        <input type="text" class="form-control" id="editAdminFirstName" name="firstName" required>
                                    </div>
                                    <div class="col-md-4">
                                        <label for="editAdminMiddleName" class="form-label">Отчество</label>
                                        <input type="text" class="form-control" id="editAdminMiddleName" name="middleName">
                                    </div>

                                    <!-- Локация -->
                                    <div class="col-md-6">
                                        <label for="editAdminCountry" class="form-label">Страна *</label>
                                        <select class="form-select" id="editAdminCountry" name="countryId" required>
                                            <#if countries??>
                                                <#list countries as country>
                                                    <option value="${country.countryId}">${country.name}</option>
                                                </#list>
                                            </#if>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="editAdminCity" class="form-label">Город</label>
                                        <input type="text" class="form-control" id="editAdminCity" name="city">
                                    </div>

                                    <!-- Организация и культура -->
                                    <div class="col-md-6">
                                        <label for="editAdminOrg" class="form-label">Организация *</label>
                                        <input type="text" class="form-control" id="editAdminOrg" name="organization" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label for="editAdminCulture" class="form-label">Любимая культура</label>
                                        <select class="form-select" id="editAdminCulture" name="favouriteCultureId">
                                            <option value="">Не выбрана</option>
                                            <#if cultures??>
                                                <#list cultures as culture>
                                                    <option value="${culture.cultureId}">
                                                        <#switch culture.name>
                                                            <#case "WHEAT">Пшеница<#break>
                                                            <#case "CORN">Кукуруза<#break>
                                                            <#case "RYE">Рожь<#break>
                                                            <#case "RICE">Рис<#break>
                                                            <#case "BARLEY">Ячмень<#break>
                                                            <#case "SOY">Соя<#break>
                                                            <#case "RAPESEED">Рапс<#break>
                                                            <#case "BUCKWHEAT">Гречиха<#break>
                                                            <#case "POTATO">Картофель<#break>
                                                            <#case "SUGAR_BEET">Сахарная свекла<#break>
                                                        </#switch>
                                                    </option>
                                                </#list>
                                            </#if>
                                        </select>
                                    </div>
                                </div>

                                <div class="modal-footer mt-3">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Отмена</button>
                                    <button type="submit" class="btn btn-warning">Сохранить изменения</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <style>
        /* Стили для вкладки погоды */
        #weather .card-header {
            background-color: #0dcaf0 !important;
        }

        #weather .btn-outline-info {
            color: #0dcaf0;
            border-color: #0dcaf0;
        }

        #weather .btn-outline-info:hover {
            background-color: #0dcaf0;
            color: white;
        }

        .weather-stats-card {
            background: linear-gradient(135deg, #0dcaf0 0%, #0b5ed7 100%);
            color: white;
            border-radius: 10px;
        }

        .filter-badge {
            background-color: #0dcaf0;
            color: white;
        }

        /* Анимации для графиков */
        .chart-container {
            position: relative;
            height: 300px;
            width: 100%;
        }

        /* Стили для таблицы с фильтрами */
        #weatherTable thead th {
            background-color: #e3f2fd;
            font-weight: 600;
        }

        /* Индикаторы статистики */
        .stat-card {
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 15px rgba(13, 202, 240, 0.2);
        }
        /* Специфичные стили для вкладки админов */
        #admins .card-header {
            background-color: #ffc107 !important;
        }

        #admins .btn-outline-warning {
            color: #ffc107;
            border-color: #ffc107;
        }

        #admins .btn-outline-warning:hover {
            background-color: #ffc107;
            color: #212529;
        }

        #editAdminModal .modal-header {
            background-color: #ffc107 !important;
            color: #212529 !important;
        }

        /* Анимации для строк таблицы */
        #admins tbody tr {
            transition: all 0.3s ease;
        }

        #admins tbody tr:hover {
            transform: translateX(5px);
            box-shadow: 0 2px 8px rgba(255, 193, 7, 0.1);
        }

        /* Стили для поиска */
        #adminSearch {
            transition: all 0.3s ease;
        }

        #adminSearch:focus {
            border-color: #ffc107;
            box-shadow: 0 0 0 0.25rem rgba(255, 193, 7, 0.25);
        }
        /* Специфичные стили для вкладки погоды */
        #weather .card-header {
            background-color: #0dcaf0 !important;
        }

        #weather .btn-outline-info {
            color: #0dcaf0;
            border-color: #0dcaf0;
        }

        #weather .btn-outline-info:hover {
            background-color: #0dcaf0;
            color: white;
        }

        #editWeatherModal .modal-header {
            background-color: #0dcaf0 !important;
        }

        /* Анимации для строк таблицы */
        #weather tbody tr {
            transition: all 0.3s ease;
        }

        #weather tbody tr:hover {
            transform: translateX(5px);
            box-shadow: 0 2px 8px rgba(13, 202, 240, 0.1);
        }

        /* Стили для поиска */
        #weatherSearch {
            transition: all 0.3s ease;
        }

        #weatherSearch:focus {
            border-color: #0dcaf0;
            box-shadow: 0 0 0 0.25rem rgba(13, 202, 240, 0.25);
        }

        /* Убираем пробелы в годах */
        #weather tbody td:nth-child(3) {
            font-feature-settings: "tnum";
            font-variant-numeric: tabular-nums;
        }

        /* Специфичные стили для вкладки культур */
        #cultures .card-header {
            background-color: #198754 !important;
        }

        #cultures .btn-outline-success {
            color: #198754;
            border-color: #198754;
        }

        #cultures .btn-outline-success:hover {
            background-color: #198754;
            color: white;
        }

        #editCultureModal .modal-header {
            background-color: #198754 !important;
        }

        /* Анимации для строк таблицы */
        #cultures tbody tr {
            transition: all 0.3s ease;
        }

        #cultures tbody tr:hover {
            transform: translateX(5px);
            box-shadow: 0 2px 8px rgba(25, 135, 84, 0.1);
        }

        /* Стили для поиска */
        #cultureSearch {
            transition: all 0.3s ease;
        }

        #cultureSearch:focus {
            border-color: #198754;
            box-shadow: 0 0 0 0.25rem rgba(25, 135, 84, 0.25);
        }

        /* Стили для админ-панели */
        .nav-tabs .nav-link {
            color: #495057;
            font-weight: 500;
            border: none;
            padding: 12px 20px;
            transition: all 0.3s ease;
        }

        .nav-tabs .nav-link.active {
            color: #fff;
            background-color: var(--primary);
            border-radius: 8px 8px 0 0;
        }

        .nav-tabs .nav-link:not(.active):hover {
            color: var(--primary);
            background-color: rgba(40, 167, 69, 0.1);
        }

        .card-header {
            border-radius: 8px 8px 0 0 !important;
            font-weight: 500;
        }

        .table th {
            font-weight: 600;
            background-color: #f8f9fa;
        }

        .table-hover tbody tr:hover {
            background-color: rgba(40, 167, 69, 0.05);
        }

        .btn-outline-primary,
        .btn-outline-success,
        .btn-outline-info,
        .btn-outline-warning,
        .btn-outline-danger {
            transition: all 0.3s ease;
        }

        .btn-outline-primary:hover {
            background-color: var(--primary);
            color: white;
        }

        .btn-outline-success:hover {
            background-color: var(--success);
            color: white;
        }

        .btn-outline-info:hover {
            background-color: var(--info);
            color: white;
        }

        .btn-outline-warning:hover {
            background-color: var(--warning);
            color: white;
        }

        .btn-outline-danger:hover {
            background-color: var(--danger);
            color: white;
        }

        :root {
            --primary: #0d6efd;
            --success: #198754;
            --info: #0dcaf0;
            --warning: #ffc107;
            --danger: #dc3545;
        }
    </style>

    <#noparse>
        <!-- Подключаем библиотеки для графиков и PDF -->
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.28/jspdf.plugin.autotable.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/@jsdevtools/ko-font@0.0.3/font.min.js"></script>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                // Инициализация модальных окон
                const editCountryModal = new bootstrap.Modal(document.getElementById('editCountryModal'));
                const editCultureModal = new bootstrap.Modal(document.getElementById('editCultureModal'));
                const editWeatherModal = new bootstrap.Modal(document.getElementById('editWeatherModal'));
                const editAdminModal = new bootstrap.Modal(document.getElementById('editAdminModal'));

                // Валидация форм
                const forms = document.querySelectorAll('form');
                forms.forEach(form => {
                    form.addEventListener('submit', function (event) {
                        if (!form.checkValidity()) {
                            event.preventDefault();
                            event.stopPropagation();
                        }
                        form.classList.add('was-validated');
                    }, false);
                });

                // Обработчики для кнопок редактирования страны
                document.querySelectorAll('.edit-country-btn').forEach(btn => {
                    btn.addEventListener('click', function () {
                        const id = this.getAttribute('data-id');
                        const name = this.getAttribute('data-name');
                        const shortName = this.getAttribute('data-shortname');
                        const climate = this.getAttribute('data-climate');
                        const soil = this.getAttribute('data-soil');

                        document.getElementById('editCountryId').value = id;
                        document.getElementById('editCountryName').value = name;
                        document.getElementById('editCountryShortName').value = shortName;
                        document.getElementById('editCountryClimate').value = climate;
                        document.getElementById('editCountrySoil').value = soil;

                        editCountryModal.show();
                    });
                });
                // Обработчик формы редактирования страны
                document.getElementById('editCountryForm').addEventListener('submit', function (e) {
                    e.preventDefault();
                    const formData = new FormData(this);
                    const countryId = formData.get('countryId');

                    fetch(`/admin/countries/update/${countryId}`, {
                        method: 'POST',
                        body: formData,
                        headers: {
                            'X-CSRF-TOKEN': document.querySelector('input[name="_csrf"]').value
                        }
                    })
                        .then(response => {
                            if (!response.ok) throw new Error('Ошибка сети');
                            return response.json();
                        })
                        .then(data => {
                            if (data.success) {
                                location.reload();
                            } else {
                                alert(data.message || 'Ошибка при обновлении');
                            }
                        })
                        .catch(error => {
                            console.error('Error:', error);
                            alert('Произошла ошибка при обновлении страны');
                        });
                });
                // Обработчики для кнопок удаления страны
                document.querySelectorAll('.delete-country-btn').forEach(btn => {
                    btn.addEventListener('click', function () {
                        const countryId = this.getAttribute('data-id');
                        if (confirm('Вы уверены, что хотите удалить эту страну?')) {
                            fetch(`/admin/countries/delete/${countryId}`, {
                                method: 'POST',
                                headers: {
                                    'X-CSRF-TOKEN': document.querySelector('input[name="_csrf"]').value
                                }
                            })
                                .then(response => {
                                    if (!response.ok) throw new Error('Ошибка сети');
                                    return response.json();
                                })
                                .then(data => {
                                    if (data.success) {
                                        location.reload();
                                    } else {
                                        alert(data.message || 'Ошибка при удалении');
                                    }
                                })
                                .catch(error => {
                                    console.error('Error:', error);
                                    alert('Произошла ошибка при удалении страны');
                                });
                        }
                    });
                });
                // Поиск по странам
                document.getElementById('countrySearch').addEventListener('input', function () {
                    const searchText = this.value.toLowerCase();
                    document.querySelectorAll('#countries tbody tr').forEach(row => {
                        const name = row.querySelector('td:nth-child(2)').textContent.toLowerCase();
                        const code = row.querySelector('td:nth-child(3)').textContent.toLowerCase();
                        row.style.display = (name.includes(searchText) || code.includes(searchText) ? '' : 'none');
                    });
                });
                // Валидация уникальности названия и кода страны
                document.getElementById('countryName')?.addEventListener('blur', checkCountryName);
                document.getElementById('countryShortName')?.addEventListener('blur', checkCountryCode);

                // Обработчики для кнопок редактирования культуры
                document.querySelectorAll('.edit-culture-btn').forEach(btn => {
                    btn.addEventListener('click', function () {
                        const id = this.getAttribute('data-id');
                        const name = this.getAttribute('data-name');
                        const climate = this.getAttribute('data-climate');
                        const soil = this.getAttribute('data-soil');

                        document.getElementById('editCultureId').value = id;

                        let displayName = '';
                        switch (name) {
                            case 'WHEAT':
                                displayName = 'Пшеница';
                                break;
                            case 'CORN':
                                displayName = 'Кукуруза';
                                break;
                            case 'RYE':
                                displayName = 'Рожь';
                                break;
                            case 'RICE':
                                displayName = 'Рис';
                                break;
                            case 'BARLEY':
                                displayName = 'Ячмень';
                                break;
                            case 'SOY':
                                displayName = 'Соя';
                                break;
                            case 'RAPESEED':
                                displayName = 'Рапс';
                                break;
                            case 'BUCKWHEAT':
                                displayName = 'Гречиха';
                                break;
                            case 'POTATO':
                                displayName = 'Картофель';
                                break;
                            case 'SUGAR_BEET':
                                displayName = 'Сахарная свекла';
                                break;
                            default:
                                displayName = name;
                        }

                        document.getElementById('editCultureNameDisplay').value = displayName;
                        document.getElementById('editCultureClimate').value = climate;
                        document.getElementById('editCultureSoil').value = soil;

                        editCultureModal.show();
                    });
                });
                // Обработчик формы редактирования культуры
                document.getElementById('editCultureForm').addEventListener('submit', function (e) {
                    e.preventDefault();
                    const formData = new FormData(this);
                    const cultureId = formData.get('cultureId');

                    fetch(`/admin/cultures/update/${cultureId}`, {
                        method: 'POST',
                        body: formData,
                        headers: {
                            'X-CSRF-TOKEN': document.querySelector('input[name="_csrf"]').value
                        }
                    })
                        .then(response => {
                            if (!response.ok) throw new Error('Ошибка сети');
                            return response.json();
                        })
                        .then(data => {
                            if (data.success) {
                                location.reload();
                            } else {
                                alert(data.message || 'Ошибка при обновлении культуры');
                            }
                        })
                        .catch(error => {
                            console.error('Error:', error);
                            alert('Произошла ошибка при обновлении культуры');
                        });
                });
                // Поиск по культурам
                document.getElementById('cultureSearch').addEventListener('input', function () {
                    const searchText = this.value.toLowerCase();
                    document.querySelectorAll('#cultures tbody tr').forEach(row => {
                        const name = row.querySelector('td:nth-child(2)').textContent.toLowerCase();
                        const climate = row.querySelector('td:nth-child(3)').textContent.toLowerCase();
                        const soil = row.querySelector('td:nth-child(4)').textContent.toLowerCase();
                        row.style.display = (name.includes(searchText) || climate.includes(searchText) || soil.includes(searchText)) ? '' : 'none';
                    });
                });

                // Обработчики для кнопок редактирования погоды
                document.querySelectorAll('.edit-weather-btn').forEach(btn => {
                    btn.addEventListener('click', function () {
                        const id = this.getAttribute('data-id');
                        const countryId = this.getAttribute('data-countryid');
                        const year = this.getAttribute('data-year');
                        const temp = this.getAttribute('data-temp');
                        const precip = this.getAttribute('data-precip');

                        document.getElementById('editWeatherId').value = id;
                        document.getElementById('editWeatherCountry').value = countryId;
                        document.getElementById('editWeatherYear').value = year;
                        document.getElementById('editWeatherTemp').value = temp;
                        document.getElementById('editWeatherPrecip').value = precip;

                        editWeatherModal.show();
                    });
                });
                // Обработчик формы редактирования погоды
                document.getElementById('editWeatherForm').addEventListener('submit', function (e) {
                    e.preventDefault();

                    const formData = new FormData(this);
                    const weatherId = formData.get('weatherId');
                    const countryId = formData.get('countryId');
                    const year = formData.get('year');

                    // Проверка уникальности года для страны
                    fetch(`/admin/weather/check-year?countryId=${countryId}&year=${year}&weatherId=${weatherId}`)
                        .then(response => response.json())
                        .then(data => {
                            if (data.exists) {
                                document.getElementById('editWeatherYear').classList.add('is-invalid');
                                document.getElementById('editYearError').textContent =
                                    'Для этой страны уже есть данные за указанный год';
                            } else {
                                // Если проверка пройдена, отправляем форму
                                fetch(`/admin/weather/update/${weatherId}`, {
                                    method: 'POST',
                                    body: formData,
                                    headers: {
                                        'X-CSRF-TOKEN': document.querySelector('input[name="_csrf"]').value
                                    }
                                })
                                    .then(response => {
                                        if (!response.ok) throw new Error('Ошибка сети');
                                        return response.json();
                                    })
                                    .then(data => {
                                        if (data.success) {
                                            location.reload();
                                        } else {
                                            alert(data.message || 'Ошибка при обновлении данных');
                                        }
                                    })
                                    .catch(error => {
                                        console.error('Error:', error);
                                        alert('Произошла ошибка при обновлении погодных данных');
                                    });
                            }
                        });
                });
                // Обработчик для кнопок удаления погоды
                document.querySelectorAll('.delete-weather-btn').forEach(btn => {
                    btn.addEventListener('click', function () {
                        const weatherId = this.getAttribute('data-id');

                        if (confirm('Вы уверены, что хотите удалить эти погодные данные?')) {
                            fetch(`/admin/weather/delete/${weatherId}`, {
                                method: 'POST',
                                headers: {
                                    'X-CSRF-TOKEN': document.querySelector('input[name="_csrf"]').value
                                }
                            })
                                .then(response => {
                                    if (!response.ok) throw new Error('Ошибка сети');
                                    return response.json();
                                })
                                .then(data => {
                                    if (data.success) {
                                        location.reload();
                                    } else {
                                        alert(data.message || 'Ошибка при удалении');
                                    }
                                })
                                .catch(error => {
                                    console.error('Error:', error);
                                    alert('Произошла ошибка при удалении погодных данных');
                                });
                        }
                    });
                });
                // Проверка уникальности года при добавлении
                document.getElementById('weatherYear').addEventListener('blur', function () {
                    const countryId = document.getElementById('weatherCountry').value;
                    const year = this.value;

                    if (!year) return;

                    fetch(`/admin/weather/check-year?countryId=${countryId}&year=${year}`)
                        .then(response => response.json())
                        .then(data => {
                            if (data.exists) {
                                document.getElementById('weatherYear').classList.add('is-invalid');
                                document.getElementById('yearError').textContent =
                                    'Для этой страны уже есть данные за указанный год';
                            } else {
                                document.getElementById('weatherYear').classList.remove('is-invalid');
                            }
                        });
                });
                // Поиск по погодным данным
                document.getElementById('weatherSearch').addEventListener('input', function () {
                    const searchText = this.value.toLowerCase();
                    document.querySelectorAll('#weather tbody tr').forEach(row => {
                        const country = row.querySelector('td:nth-child(2)').textContent.toLowerCase();
                        const year = row.querySelector('td:nth-child(3)').textContent.toLowerCase();

                        if (country.includes(searchText) || year.includes(searchText)) {
                            row.style.display = '';
                        } else {
                            row.style.display = 'none';
                        }
                    });
                });

                // Обработчики для кнопок редактирования админа
                document.querySelectorAll('.edit-admin-btn').forEach(btn => {
                    btn.addEventListener('click', function() {
                        const id = this.getAttribute('data-id');
                        const email = this.getAttribute('data-email');
                        const lastName = this.getAttribute('data-lastname');
                        const firstName = this.getAttribute('data-firstname');
                        const middleName = this.getAttribute('data-middlename');
                        const countryId = this.getAttribute('data-countryid');
                        const city = this.getAttribute('data-city');
                        const org = this.getAttribute('data-org');
                        const cultureId = this.getAttribute('data-cultureid');

                        document.getElementById('editAdminId').value = id;
                        document.getElementById('editAdminEmail').value = email;
                        document.getElementById('editAdminLastName').value = lastName;
                        document.getElementById('editAdminFirstName').value = firstName;
                        document.getElementById('editAdminMiddleName').value = middleName;
                        document.getElementById('editAdminCountry').value = countryId;
                        document.getElementById('editAdminCity').value = city;
                        document.getElementById('editAdminOrg').value = org;
                        document.getElementById('editAdminCulture').value = cultureId;

                        editAdminModal.show();
                    });
                });
                // Обработчик формы редактирования админа
                document.getElementById('editAdminForm').addEventListener('submit', function(e) {
                    e.preventDefault();

                    const formData = new FormData(this);
                    const userId = formData.get('userId');

                    fetch(`/admin/updateAdmin/${userId}`, {
                        method: 'POST',
                        body: formData,
                        headers: {
                            'X-CSRF-TOKEN': document.querySelector('input[name="_csrf"]').value
                        }
                    })
                        .then(response => {
                            if (!response.ok) throw new Error('Ошибка сети');
                            return response.json();
                        })
                        .then(data => {
                            if (data.success) {
                                location.reload();
                            } else {
                                if (data.field === 'email') {
                                    document.getElementById('editAdminEmail').classList.add('is-invalid');
                                    document.getElementById('editEmailError').textContent = data.message;
                                } else {
                                    alert(data.message || 'Ошибка при обновлении администратора');
                                }
                            }
                        })
                        .catch(error => {
                            console.error('Error:', error);
                            alert('Произошла ошибка при обновлении администратора');
                        });
                });
                // Обработчик для кнопок удаления админа
                document.querySelectorAll('.delete-admin-btn').forEach(btn => {
                    btn.addEventListener('click', function() {
                        const userId = this.getAttribute('data-id');

                        if (confirm('Вы уверены, что хотите удалить этого администратора?')) {
                            fetch(`/admin/deleteAdmin/${userId}`, {
                                method: 'POST',
                                headers: {
                                    'X-CSRF-TOKEN': document.querySelector('input[name="_csrf"]').value
                                }
                            })
                                .then(response => {
                                    if (!response.ok) throw new Error('Ошибка сети');
                                    return response.json();
                                })
                                .then(data => {
                                    if (data.success) {
                                        location.reload();
                                    } else {
                                        alert(data.message || 'Ошибка при удалении');
                                    }
                                })
                                .catch(error => {
                                    console.error('Error:', error);
                                    alert('Произошла ошибка при удалении администратора');
                                });
                        }
                    });
                });
                // Проверка уникальности email при добавлении
                document.getElementById('adminEmail').addEventListener('blur', function() {
                    const email = this.value;

                    if (!email) return;

                    fetch(`/admin/checkAdminEmail?email=${encodeURIComponent(email)}`)
                        .then(response => response.json())
                        .then(data => {
                            if (data.exists) {
                                document.getElementById('adminEmail').classList.add('is-invalid');
                                document.getElementById('emailError').textContent = 'Администратор с таким email уже существует';
                            } else {
                                document.getElementById('adminEmail').classList.remove('is-invalid');
                            }
                        });
                });
                // Поиск по администраторам
                document.getElementById('adminSearch').addEventListener('input', function() {
                    const searchText = this.value.toLowerCase();
                    document.querySelectorAll('#admins tbody tr').forEach(row => {
                        const email = row.querySelector('td:nth-child(2)').textContent.toLowerCase();
                        const name = row.querySelector('td:nth-child(3)').textContent.toLowerCase();
                        const country = row.querySelector('td:nth-child(4)').textContent.toLowerCase();
                        const org = row.querySelector('td:nth-child(5)').textContent.toLowerCase();

                        if (email.includes(searchText) || name.includes(searchText) ||
                            country.includes(searchText) || org.includes(searchText)) {
                            row.style.display = '';
                        } else {
                            row.style.display = 'none';
                        }
                    });
                });

                function checkCountryName() {
                    const nameInput = document.getElementById('countryName');
                    const nameError = document.getElementById('nameError');
                    if (!nameInput.value.trim()) return;

                    fetch(`/admin/countries/check-name?name=${encodeURIComponent(nameInput.value)}`)
                        .then(response => response.json())
                        .then(data => {
                            nameInput.classList.toggle('is-invalid', data.exists);
                            if (data.exists) nameError.textContent = 'Страна с таким названием уже существует';
                        });
                }

                function checkCountryCode() {
                    const codeInput = document.getElementById('countryShortName');
                    const codeError = document.getElementById('shortNameError');
                    if (!codeInput.value.trim()) return;

                    fetch(`/admin/countries/check-code?code=${encodeURIComponent(codeInput.value)}`)
                        .then(response => response.json())
                        .then(data => {
                            codeInput.classList.toggle('is-invalid', data.exists);
                            if (data.exists) codeError.textContent = 'Страна с таким кодом уже существует';
                        });
                }
            });
            document.addEventListener('DOMContentLoaded', function () {
                // Инициализация Chart.js
                let weatherChart = null;
                const ctx = document.getElementById('weatherChart').getContext('2d');

                // Данные для фильтрации
                let filteredData = [];
                let allWeatherData = [];

                // Собираем все данные при загрузке
                document.querySelectorAll('#weatherTable tbody tr').forEach(row => {
                    allWeatherData.push({
                        id: row.cells[0].textContent,
                        country: row.cells[1].textContent,
                        year: parseInt(row.cells[2].textContent),
                        temperature: parseFloat(row.cells[3].textContent),
                        precipitation: parseFloat(row.cells[4].textContent),
                        climate: row.cells[5].textContent,
                        element: row
                    });
                });

                filteredData = [...allWeatherData];

                // Функция применения фильтров
                function applyFilters() {
                    const country = document.getElementById('filterCountry').value;
                    const year = document.getElementById('filterYear').value;
                    const tempMin = document.getElementById('filterTempMin').value;
                    const tempMax = document.getElementById('filterTempMax').value;
                    const precipMin = document.getElementById('filterPrecipMin').value;
                    const precipMax = document.getElementById('filterPrecipMax').value;
                    const climate = document.getElementById('filterClimate').value;

                    filteredData = allWeatherData.filter(item => {
                        let match = true;

                        if (country && item.country !== country) match = false;
                        if (year && item.year !== parseInt(year)) match = false;
                        if (tempMin && item.temperature < parseFloat(tempMin)) match = false;
                        if (tempMax && item.temperature > parseFloat(tempMax)) match = false;
                        if (precipMin && item.precipitation < parseFloat(precipMin)) match = false;
                        if (precipMax && item.precipitation > parseFloat(precipMax)) match = false;
                        if (climate && item.climate !== climate) match = false;

                        return match;
                    });

                    updateTable();
                    updateStatistics();
                    updateChart();
                }

                // Обновление таблицы
                function updateTable() {
                    // Скрываем все строки
                    allWeatherData.forEach(item => {
                        item.element.style.display = 'none';
                    });

                    // Показываем отфильтрованные
                    filteredData.forEach(item => {
                        item.element.style.display = '';
                    });

                    document.getElementById('filteredCount').textContent = `${filteredData.length} записей`;
                }

                // Обновление статистики
                function updateStatistics() {
                    if (filteredData.length === 0) {
                        document.getElementById('avgTemp').textContent = '0°C';
                        document.getElementById('avgPrecip').textContent = '0 мм';
                        document.getElementById('recordsCount').textContent = '0';
                        document.getElementById('periodRange').textContent = '-';
                        return;
                    }

                    const temps = filteredData.map(item => item.temperature);
                    const precips = filteredData.map(item => item.precipitation);
                    const years = filteredData.map(item => item.year);

                    const avgTemp = (temps.reduce((a, b) => a + b, 0) / temps.length).toFixed(1);
                    const avgPrecip = (precips.reduce((a, b) => a + b, 0) / precips.length).toFixed(1);
                    const minYear = Math.min(...years);
                    const maxYear = Math.max(...years);
                    const periodRange = minYear === maxYear ? minYear : `${minYear}-${maxYear}`;

                    document.getElementById('avgTemp').textContent = `${avgTemp}°C`;
                    document.getElementById('avgPrecip').textContent = `${avgPrecip} мм`;
                    document.getElementById('recordsCount').textContent = filteredData.length;
                    document.getElementById('periodRange').textContent = periodRange;
                }

                function getRandomColor() {
                    const colors = [
                        '#FF6384', '#36A2EB', '#FFCE56', '#4BC0C0', '#9966FF', '#FF9F40',
                        '#FF6384', '#C9CBCF', '#4BC0C0', '#FFCD56', '#C9CBCF', '#FF6384',
                        '#36A2EB', '#FFCE56', '#FF6384', '#36A2EB', '#FFCE56', '#4BC0C0'
                    ];
                    return colors[Math.floor(Math.random() * colors.length)];
                }

                // Обновление графика
                function updateChart() {
                    if (weatherChart) {
                        weatherChart.destroy();
                    }

                    const years = [...new Set(filteredData.map(item => item.year))].sort();
                    const countries = [...new Set(filteredData.map(item => item.country))];

                    // Группируем данные по годам и странам
                    const datasets = countries.map(country => {
                        const data = years.map(year => {
                            const item = filteredData.find(d => d.country === country && d.year === year);
                            return item ? item.temperature : null;
                        });

                        return {
                            label: country,
                            data: data,
                            borderColor: getRandomColor(),
                            backgroundColor: 'transparent',
                            tension: 0.4,
                            pointRadius: 4
                        };
                    });

                    weatherChart = new Chart(ctx, {
                        type: 'line',
                        data: {
                            labels: years,
                            datasets: datasets
                        },
                        options: {
                            responsive: true,
                            plugins: {
                                title: {
                                    display: true,
                                    text: 'Динамика температуры по годам',
                                    font: { size: 16 }
                                },
                                tooltip: {
                                    mode: 'index',
                                    intersect: false
                                }
                            },
                            scales: {
                                y: {
                                    title: {
                                        display: true,
                                        text: 'Температура (°C)'
                                    }
                                },
                                x: {
                                    title: {
                                        display: true,
                                        text: 'Год'
                                    }
                                }
                            }
                        }
                    });
                }

                // Генерация качественного PDF отчета на английском
                document.getElementById('generateReport').addEventListener('click', function() {
                    const { jsPDF } = window.jspdf;
                    const doc = new jsPDF();

                    // Текущая дата
                    const currentDate = new Date().toLocaleDateString('en-US', {
                        year: 'numeric',
                        month: 'long',
                        day: 'numeric'
                    });

                    // Заголовок отчета
                    doc.setFontSize(20);
                    doc.setFont(undefined, 'bold');
                    doc.text('WEATHER DATA ANALYTICS REPORT', 105, 25, { align: 'center' });

                    doc.setFontSize(12);
                    doc.setFont(undefined, 'normal');
                    doc.text('Generated on: ' + currentDate, 105, 35, { align: 'center' });

                    // Линия разделитель
                    doc.setDrawColor(13, 202, 240);
                    doc.setLineWidth(0.5);
                    doc.line(20, 42, 190, 42);

                    // Статистика в красивом оформлении
                    doc.setFontSize(16);
                    doc.setFont(undefined, 'bold');
                    doc.text('SUMMARY STATISTICS', 20, 55);

                    doc.setFontSize(10);
                    doc.setFont(undefined, 'normal');

                    // Статистические карточки
                    const stats = [
                        { label: 'AVERAGE TEMPERATURE', value: document.getElementById('avgTemp').textContent, y: 65 },
                        { label: 'AVERAGE PRECIPITATION', value: document.getElementById('avgPrecip').textContent, y: 75 },
                        { label: 'RECORDS COUNT', value: document.getElementById('recordsCount').textContent, y: 85 },
                        { label: 'DATA PERIOD', value: document.getElementById('periodRange').textContent, y: 95 }
                    ];

                    stats.forEach(stat => {
                        doc.setFillColor(240, 248, 255);
                        doc.rect(20, stat.y - 4, 170, 8, 'F');

                        doc.setFont(undefined, 'bold');
                        doc.text(stat.label + ':', 25, stat.y);

                        doc.setFont(undefined, 'normal');
                        doc.text(stat.value, 80, stat.y);
                    });

                    // Фильтры, которые были применены
                    doc.setFontSize(12);
                    doc.setFont(undefined, 'bold');
                    doc.text('APPLIED FILTERS', 20, 110);

                    doc.setFontSize(10);
                    doc.setFont(undefined, 'normal');

                    const filters = [
                        'Country: ' + (document.getElementById('filterCountry').value || 'All'),
                        'Year: ' + (document.getElementById('filterYear').value || 'All'),
                        'Temperature: ' + getTemperatureRange(),
                        'Precipitation: ' + getPrecipitationRange(),
                        'Climate: ' + (document.getElementById('filterClimate').value || 'All')
                    ];

                    filters.forEach((filter, index) => {
                        doc.text('• ' + filter, 25, 120 + index * 5);
                    });

                    // Таблица с данными
                    doc.setFontSize(12);
                    doc.setFont(undefined, 'bold');
                    doc.text('WEATHER DATA TABLE', 20, 150);

                    const tableData = filteredData.map(item => [
                        item.country,
                        item.year.toString(),
                        item.temperature.toFixed(1) + '°C',
                        item.precipitation.toFixed(1) + 'mm',
                        item.climate || 'N/A'
                    ]);

                    doc.autoTable({
                        startY: 160,
                        head: [
                            ['Country', 'Year', 'Temperature', 'Precipitation', 'Climate Type']
                        ],
                        body: tableData,
                        theme: 'grid',
                        headStyles: {
                            fillColor: [13, 202, 240],
                            textColor: 255,
                            fontStyle: 'bold'
                        },
                        styles: {
                            fontSize: 9,
                            cellPadding: 3
                        },
                        alternateRowStyles: {
                            fillColor: [240, 240, 240]
                        },
                        margin: { top: 10 }
                    });

                    // Футер с информацией
                    const finalY = doc.lastAutoTable.finalY + 10;
                    doc.setFontSize(8);
                    doc.setTextColor(100, 100, 100);
                    doc.text('Report generated by AgroNexus AI Weather Analytics System', 105, finalY, { align: 'center' });
                    doc.text('Page 1 of 1', 105, finalY + 5, { align: 'center' });

                    // Сохраняем PDF
                    const fileName = 'weather_analytics_report_' + new Date().toISOString().split('T')[0] + '.pdf';
                    doc.save(fileName);
                });

                // Вспомогательные функции для форматирования фильтров
                function getTemperatureRange() {
                    const min = document.getElementById('filterTempMin').value;
                    const max = document.getElementById('filterTempMax').value;

                    if (!min && !max) return 'All';
                    if (min && max) return min + '°C to ' + max + '°C';
                    if (min) return 'Above ' + min + '°C';
                    if (max) return 'Below ' + max + '°C';
                    return 'All';
                }

                function getPrecipitationRange() {
                    const min = document.getElementById('filterPrecipMin').value;
                    const max = document.getElementById('filterPrecipMax').value;

                    if (!min && !max) return 'All';
                    if (min && max) return min + 'mm to ' + max + 'mm';
                    if (min) return 'Above ' + min + 'mm';
                    if (max) return 'Below ' + max + 'mm';
                    return 'All';
                }

                // Обработчики событий
                document.getElementById('applyFilters').addEventListener('click', applyFilters);
                document.getElementById('resetFilters').addEventListener('click', resetFilters);

                // Инициализация при загрузке
                updateStatistics();
                updateChart();
            });
        </script>
    </#noparse>
</#assign>

<#include "layout.ftlh">