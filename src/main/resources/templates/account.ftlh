<#-- account.ftlh -->
<#assign title = "Личный кабинет — AgroNexus AI">
<#assign content>
    <div class="container my-5">
        <div class="profile-container bg-white rounded-4 shadow-sm p-4 p-md-5 animate-on-scroll">
            <div class="profile-header d-flex flex-column flex-md-row justify-content-between gap-4 mb-5">
                <div class="user-info d-flex flex-column flex-md-row align-items-center align-items-md-start gap-4">
                    <img src="${avatarUrl}" alt="Аватар" class="avatar rounded-circle border border-3 border-success"
                         style="width: 100px; height: 100px; object-fit: cover;">
                    <div class="details">
                        <h2 class="text-success mb-2">${lastName} ${firstName} ${middleName!''}</h2>
                        <div class="d-flex flex-wrap gap-3 mb-2">
                        <span class="badge bg-success bg-opacity-10 text-success">
                            <i class="fas fa-envelope me-1"></i> ${email}
                        </span>
                            <span class="badge bg-success bg-opacity-10 text-success">
                            <i class="fas fa-map-marker-alt me-1"></i> ${country!''}, ${city!''}
                        </span>
                            <span class="badge bg-success bg-opacity-10 text-success">
                            <i class="fas fa-building me-1"></i> ${organization}
                        </span>
                        </div>
                        <p class="mb-0"><i class="fas fa-seedling text-success me-2"></i> Любимая
                            культура: ${favoriteCrop!''}</p>
                    </div>
                </div>
                <div class="actions d-flex flex-column gap-2">
                    <button class="btn btn-outline-success" data-bs-toggle="modal" data-bs-target="#editProfileModal">
                        <i class="fas fa-edit me-2"></i> Редактировать
                    </button>
                    <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteAccountModal">
                        <i class="fas fa-trash me-2"></i> Удалить аккаунт
                    </button>
                    <form action="/logout" method="post" class="d-inline">
                        <button class="btn btn-outline-danger w-100">
                            <i class="fas fa-sign-out-alt me-2"></i> Выйти
                        </button>
                    </form>
                </div>
            </div>

            <div class="forecast-section animate-on-scroll" style="transition-delay: 0.2s">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3 class="text-success mb-0"><i class="fas fa-history me-2"></i> История прогнозов</h3>
                    <button class="btn btn-sm btn-success" id="exportBtn">
                        <i class="fas fa-download me-1"></i> Экспорт
                    </button>
                </div>

                <div class="table-responsive">
                    <table class="table table-hover align-middle">
                        <thead class="table-success">
                        <tr>
                            <th><i class="fas fa-calendar-alt me-2"></i>Год прогнозирования</th>
                            <th><i class="fas fa-seedling me-2"></i>Культура</th>
                            <th><i class="fas fa-chart-line me-2"></i>Урожайность (кг/га)</th>
                            <th><i class="fas fa-calendar-alt me-2"></i>Дата создания прогноза</th>
                            <th class="text-end"><i class="fas fa-cog"></i></th>
                        </tr>
                        </thead>
                        <tbody>
                        <#list predictions as prediction>
                            <tr>
                                <td>${prediction.date?c}</td>
                                <td>${prediction.culture.name.displayName}</td>
                                <td>${prediction.cropSize}</td>
                                <td>${prediction.customCreatedAt}</td>
                                <td class="text-end">
                                    <button class="btn btn-sm btn-outline-secondary">
                                        <i class="fas fa-ellipsis-v"></i>
                                    </button>
                                </td>
                            </tr>
                        </#list>
                        </tbody>
                    </table>
                </div>

                <nav aria-label="Page navigation" class="mt-4">
                    <ul class="pagination justify-content-center">
                        <li class="page-item disabled">
                            <a class="page-link" href="#" tabindex="-1">Назад</a>
                        </li>
                        <li class="page-item active"><a class="page-link" href="#">1</a></li>
                        <li class="page-item"><a class="page-link" href="#">2</a></li>
                        <li class="page-item"><a class="page-link" href="#">3</a></li>
                        <li class="page-item">
                            <a class="page-link" href="#">Вперед</a>
                        </li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>

    <!-- Модальное окно редактирования профиля -->
    <div class="modal fade" id="editProfileModal" tabindex="-1" aria-labelledby="editProfileModalLabel"
         aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="/account/update" method="post" enctype="multipart/form-data">
                    <div class="modal-header">
                        <h5 class="modal-title text-success" id="editProfileModalLabel">Редактирование профиля</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="lastName" class="form-label">Фамилия</label>
                                <input type="text" class="form-control" id="lastName" name="lastName"
                                       value="${userInfo.lastName!''}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="firstName" class="form-label">Имя</label>
                                <input type="text" class="form-control" id="firstName" name="firstName"
                                       value="${userInfo.firstName!''}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="middleName" class="form-label">Отчество</label>
                                <input type="text" class="form-control" id="middleName" name="middleName"
                                       value="${userInfo.middleName!''}">
                            </div>
                            <div class="col-md-6">
                                <label for="organization" class="form-label">Организация</label>
                                <input type="text" class="form-control" id="organization" name="organization"
                                       value="${userInfo.organization!''}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="country" class="form-label">Страна</label>
                                <select class="form-select" id="country" name="country">
                                    <option value="">Выберите страну</option>
                                    <#list allCountries as country>
                                        <option value="${country.countryId}" ${(userInfo.country?? && userInfo.country.countryId == country.countryId)?then('selected','')}>
                                            ${country.name}
                                        </option>
                                    </#list>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="city" class="form-label">Город</label>
                                <input type="text" class="form-control" id="city" name="city"
                                       value="${userInfo.city!''}">
                            </div>
                            <div class="col-md-6">
                                <label for="favouriteCulture" class="form-label">Любимая культура</label>
                                <select class="form-select" id="favouriteCulture" name="favouriteCulture">
                                    <option value="">Выберите культуру</option>
                                    <#list allCultures as culture>
                                        <option value="${culture.cultureId}" ${(userInfo.favouriteCulture?? && userInfo.favouriteCulture.cultureId == culture.cultureId)?then('selected','')}>
                                            ${culture.name.displayName}
                                        </option>
                                    </#list>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="avatarUrl" class="form-label">Ссылка на аватар</label>
                                <input type="url" class="form-control" id="avatarUrl"
                                       name="avatarUrl" value="${avatarUrl!'${userInfo.avatarImage}'}">
                            </div>
                            <div class="col-12">
                                <label for="newPassword" class="form-label">Новый пароль</label>
                                <input type="password" class="form-control" id="newPassword" name="newPassword"
                                       placeholder="Оставьте пустым, если не хотите менять">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Отмена</button>
                        <button type="submit" class="btn btn-success">Сохранить изменения</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Модальное окно удаления аккаунта -->
    <div class="modal fade" id="deleteAccountModal" tabindex="-1" aria-labelledby="deleteAccountModalLabel"
         aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="/account/delete" method="post">
                    <div class="modal-header">
                        <h5 class="modal-title text-danger" id="deleteAccountModalLabel">Удаление аккаунта</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <p>Вы уверены, что хотите удалить свой аккаунт? Это действие нельзя отменить.</p>
                        <p class="text-danger">Все ваши данные, включая историю прогнозов, будут безвозвратно
                            удалены.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Отмена</button>
                        <button type="submit" class="btn btn-danger">Удалить аккаунт</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <style>
        .profile-container {
            border: 1px solid rgba(40, 167, 69, 0.2);
        }

        .avatar {
            transition: transform 0.3s ease;
        }

        .avatar:hover {
            transform: scale(1.05);
        }

        .table-hover tbody tr:hover {
            background-color: rgba(40, 167, 69, 0.05);
        }
    </style>
    <#noparse>
        <script>
            document.getElementById('exportBtn').addEventListener('click', function () {
                // Показать модальное окно с выбором формата
                const modalHtml = `
        <div class="modal fade" id="exportModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Экспорт данных</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label">Выберите формат:</label>
                            <select class="form-select" id="exportFormat">
                                <option value="csv">CSV</option>
                                <option value="pdf">PDF</option>
                            </select>
                        </div>
                        <div class="form-check mb-3">
                            <input class="form-check-input" type="checkbox" id="exportAll" checked>
                            <label class="form-check-label">Экспортировать всю историю</label>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Отмена</button>
                        <button type="button" class="btn btn-success" id="confirmExport">Экспорт</button>
                    </div>
                </div>
            </div>
        </div>
    `;

                const modalEl = document.createElement('div');
                modalEl.innerHTML = modalHtml;
                document.body.appendChild(modalEl);

                const modal = new bootstrap.Modal(modalEl.querySelector('#exportModal'));
                modal.show();

                document.getElementById('confirmExport').addEventListener('click', function () {
                    const format = document.getElementById('exportFormat').value;
                    const exportAll = document.getElementById('exportAll').checked;

                    // Отправляем запрос на сервер
                    window.location.href = `/account/export?format=${format}&all=${exportAll}`;
                    modal.hide();
                });

                // Удаляем модальное окно после закрытия
                modalEl.querySelector('#exportModal').addEventListener('hidden.bs.modal', function () {
                    document.body.removeChild(modalEl);
                });
            });
        </script>
    </#noparse>
</#assign>

<#include "layout.ftlh">