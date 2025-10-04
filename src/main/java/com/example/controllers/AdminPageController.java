package com.example.controllers;

import com.example.models.*;
import com.example.otherfiles.Message;
import com.example.repositories.CountryRepository;
import com.example.repositories.CountryWeatherRepository;
import com.example.repositories.CultureRepository;
import com.example.repositories.RoleRepository;
import com.example.services.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.TimeUnit;

@Controller
@Slf4j
@RequiredArgsConstructor
public class AdminPageController {
    private final UserService userService;
    private final WeatherDataService weatherService;
    private final UserInfoService userInfoService;
    private final RoleRepository roleRepository;
    private final CountryRepository countryRepository;
    private final CultureRepository cultureRepository;
    private final CountryWeatherRepository countryWeatherRepository;

    @GetMapping("/admin")
    public String showAdminPage(Model model) {
        model.addAttribute("countries", countryRepository.findAll());
        model.addAttribute("cultures", cultureRepository.findAll());
        model.addAttribute("weatherData", weatherService.getAllWeatherData());
        model.addAttribute("countryWeather", countryWeatherRepository.findAll());
        model.addAttribute("admins", userService.getAdminsWithInfo());
        return "admin";
    }

    @PostMapping("/admin/addAdmin")
    public String registerAdmin(
            @RequestParam String email,
            @RequestParam String password,
            @RequestParam String lastName,
            @RequestParam String firstName,
            @RequestParam(required = false) String middleName,
            @RequestParam Integer countryId,
            @RequestParam(required = false) String city,
            @RequestParam String organization,
            @RequestParam(required = false) Integer favouriteCultureId,
            @RequestParam(required = false) String avatarImage,
            RedirectAttributes redirectAttributes) {

        try {
            User user = new User();
            user.setEmail(email);
            user.setPassword(password);
            Role role = (Role) roleRepository.findByRole(RoleType.administrator)
                    .orElseThrow(() -> new IllegalStateException("Роль администратора не найдена"));
            user.setRole(role);

            if (!userService.saveUser(user)) {
                throw new RuntimeException("Ошибка при сохранении администратора");
            }

            Optional<User> savedUser = userService.findByEmail(email);

            UserInfo userInfo = new UserInfo();
            userInfo.setLastName(lastName);
            userInfo.setFirstName(firstName);
            userInfo.setMiddleName(middleName);

            Country country = new Country();
            country.setCountryId(countryId);
            userInfo.setCountry(country);

            userInfo.setCity(city);
            userInfo.setOrganization(organization);

            Culture culture = new Culture();
            culture.setCultureId(favouriteCultureId);
            userInfo.setFavouriteCulture(culture);

            if (avatarImage == null || avatarImage.isEmpty()) {
                avatarImage = "https://e7.pngegg.com/pngimages/961/651/png-clipart-iron-man-digital-art-iron-man-logo-necktie.png";
            }
            userInfo.setAvatarImage(avatarImage);

            if (!userInfoService.saveUserInfo(savedUser.orElse(null), userInfo)) {
                throw new RuntimeException("Ошибка при сохранении информации об администраторе");
            }

            redirectAttributes.addFlashAttribute("message",
                    new Message("success", "Добавление прошло успешно!"));
            return "redirect:/admin";

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("message", new Message("error", e.getMessage()));
        } catch (Exception e) {
            log.error("Ошибка при добавлении", e);
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Ошибка при добавлении. Пожалуйста, попробуйте позже."));
        }

        return "redirect:/admin";
    }

    @PostMapping("/admin/countries/add")
    public String addCountry(
            @RequestParam String name,
            @RequestParam String shortName,
            @RequestParam String climate,
            @RequestParam String soilQuality,
            RedirectAttributes redirectAttributes) {

        // Проверка на уникальность имени и кода
        if (countryRepository.existsByName(name)) {
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Страна с таким названием уже существует"));
            //return "redirect:/admin#countries";
        }

        if (countryRepository.existsByShortName(shortName)) {
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Страна с таким кодом уже существует"));
            //return "redirect:/admin#countries";
        }

        Country country = new Country();
        country.setName(name);
        country.setShortName(shortName);
        country.setClimate(climate);
        country.setSoilQuality(soilQuality);

        countryRepository.save(country);

        redirectAttributes.addFlashAttribute("message",
                new Message("success", "Страна успешно добавлена"));

        try {
            TimeUnit.SECONDS.sleep(3);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
        return "redirect:/admin#countries";
    }

    @GetMapping("/admin/countries/check-name")
    @ResponseBody
    public Map<String, Boolean> checkCountryName(@RequestParam String name) {
        Map<String, Boolean> response = new HashMap<>();
        response.put("exists", countryRepository.existsByName(name));
        return response;
    }

    @GetMapping("/admin/countries/check-code")
    @ResponseBody
    public Map<String, Boolean> checkCountryCode(@RequestParam String code) {
        Map<String, Boolean> response = new HashMap<>();
        response.put("exists", countryRepository.existsByShortName(code));
        return response;
    }

    @PostMapping("/admin/countries/update/{id}")
    @ResponseBody
    public Map<String, Object> updateCountry(
            @PathVariable Integer id,
            @RequestParam String name,
            @RequestParam String shortName,
            @RequestParam String climate,
            @RequestParam String soilQuality) {

        Map<String, Object> response = new HashMap<>();

        try {
            Country country = countryRepository.findByCountryId(id)
                    .orElseThrow(() -> new IllegalArgumentException("Страна не найдена"));

            // Проверка на уникальность имени и кода (исключая текущую страну)
            if (!country.getName().equals(name) && countryRepository.existsByName(name)) {
                throw new IllegalArgumentException("Страна с таким названием уже существует");
            }

            if (!country.getShortName().equals(shortName) && countryRepository.existsByShortName(shortName)) {
                throw new IllegalArgumentException("Страна с таким кодом уже существует");
            }

            country.setName(name);
            country.setShortName(shortName);
            country.setClimate(climate);
            country.setSoilQuality(soilQuality);

            countryRepository.save(country);

            response.put("success", true);
            response.put("message", "Страна успешно обновлена");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
        }

        return response;
    }

    @PostMapping("/admin/countries/delete/{id}")
    @ResponseBody
    public Map<String, Object> deleteCountry(@PathVariable Integer id) {
        Map<String, Object> response = new HashMap<>();

        try {
            countryRepository.deleteById(id);
            response.put("success", true);
            response.put("message", "Страна успешно удалена");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
        }

        return response;
    }

    @PostMapping("/admin/cultures/update/{id}")
    @ResponseBody
    public Map<String, Object> updateCulture(
            @PathVariable Integer id,
            @RequestParam String typicalClimate,
            @RequestParam String typicalSoil) {

        Map<String, Object> response = new HashMap<>();

        try {
            Culture culture = cultureRepository.findByCultureId(id)
                    .orElseThrow(() -> new IllegalArgumentException("Культура не найдена"));

            culture.setTypicalClimate(typicalClimate);
            culture.setTypicalSoil(typicalSoil);

            cultureRepository.save(culture);

            response.put("success", true);
            response.put("message", "Данные культуры успешно обновлены");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
        }

        return response;
    }

    @PostMapping("/admin/weather/add")
    public String addWeatherData(
            @RequestParam Integer countryId,
            @RequestParam Integer year,
            @RequestParam Float temperature,
            @RequestParam Float precipitation,
            RedirectAttributes redirectAttributes) {

        try {
            // Проверка на уникальность года для страны
            if (weatherService.weatherExistsForCountryAndYear(countryId, year)) {
                redirectAttributes.addFlashAttribute("message",
                        new Message("error", "Для этой страны уже есть данные за указанный год"));
                return "redirect:/admin#weather";
            }

            WeatherData weatherData = new WeatherData();
            weatherData.setYear(year);
            weatherData.setTemperature(temperature);
            weatherData.setPrecipitation(precipitation);

            // Сохраняем погодные данные
            WeatherData savedWeather = weatherService.saveWeatherData(weatherData);

            // Связываем со страной
            Country country = countryRepository.findById(countryId)
                    .orElseThrow(() -> new IllegalArgumentException("Страна не найдена"));
            weatherService.linkWeatherToCountry(savedWeather.getWeatherId(), country.getCountryId());

            redirectAttributes.addFlashAttribute("message",
                    new Message("success", "Погодные данные успешно добавлены"));
        } catch (Exception e) {
            log.error("Ошибка при добавлении погодных данных", e);
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Ошибка при добавлении данных: " + e.getMessage()));
        }

        return "redirect:/admin#weather";
    }

    @GetMapping("/admin/weather/check-year")
    @ResponseBody
    public Map<String, Boolean> checkYearForCountry(
            @RequestParam Integer countryId,
            @RequestParam Integer year,
            @RequestParam(required = false) Integer weatherId) {

        Map<String, Boolean> response = new HashMap<>();
        boolean exists = weatherService.weatherExistsForCountryAndYearAndIdNot(
                countryId,
                year,
                weatherId
        );
        response.put("exists", exists);
        return response;
    }

    @PostMapping("/admin/weather/update/{id}")
    @ResponseBody
    public Map<String, Object> updateWeatherData(
            @PathVariable Integer id,
            @RequestParam Integer countryId,
            @RequestParam Integer year,
            @RequestParam Float temperature,
            @RequestParam Float precipitation) {

        Map<String, Object> response = new HashMap<>();

        try {
            WeatherData weatherData = weatherService.getWeatherDataById(id)
                    .orElseThrow(() -> new IllegalArgumentException("Погодные данные не найдены"));

            // Обновляем данные
            weatherData.setYear(year);
            weatherData.setTemperature(temperature);
            weatherData.setPrecipitation(precipitation);

            // Сохраняем обновленные данные
            weatherService.saveWeatherData(weatherData);

            // Обновляем связь со страной
            weatherService.updateWeatherCountryLink(id, countryId);

            response.put("success", true);
            response.put("message", "Погодные данные успешно обновлены");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
        }

        return response;
    }

    @PostMapping("/admin/weather/delete/{id}")
    @ResponseBody
    public Map<String, Object> deleteWeatherData(@PathVariable Integer id) {
        Map<String, Object> response = new HashMap<>();

        try {
            weatherService.deleteWeatherData(id);
            response.put("success", true);
            response.put("message", "Погодные данные успешно удалены");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
        }

        return response;
    }

    @GetMapping("/admin/checkAdminEmail")
    @ResponseBody
    public Map<String, Boolean> checkAdminEmail(@RequestParam String email) {
        Map<String, Boolean> response = new HashMap<>();
        response.put("exists", userService.userExistsByEmail(email));
        return response;
    }

    @PostMapping("/admin/updateAdmin/{id}")
    @ResponseBody
    public Map<String, Object> updateAdmin(
            @PathVariable Integer id,
            @RequestParam String email,
            @RequestParam(required = false) String password,
            @RequestParam String lastName,
            @RequestParam String firstName,
            @RequestParam(required = false) String middleName,
            @RequestParam Integer countryId,
            @RequestParam(required = false) String city,
            @RequestParam String organization,
            @RequestParam(required = false) Integer favouriteCultureId) {

        Map<String, Object> response = new HashMap<>();

        try {
            // Проверяем, что email уникальный (исключая текущего пользователя)
            User existingUser = userService.findByEmail(email).orElse(null);
            if (existingUser != null && !existingUser.getUserId().equals(id)) {
                response.put("success", false);
                response.put("message", "Администратор с таким email уже существует");
                response.put("field", "email");
                return response;
            }

            // Обновляем данные пользователя
            User user = userService.getUserById(id);
            user.setEmail(email);
            if (password != null && !password.isEmpty()) {
                user.setPassword(password);
            }

            // Обновляем информацию о пользователе
            UserInfo userInfo = user.getUserInfo();
            if (userInfo == null) {
                userInfo = new UserInfo();
            }

            userInfo.setLastName(lastName);
            userInfo.setFirstName(firstName);
            userInfo.setMiddleName(middleName);

            Country country = new Country();
            country.setCountryId(countryId);
            userInfo.setCountry(country);

            userInfo.setCity(city);
            userInfo.setOrganization(organization);

            if (favouriteCultureId != null) {
                Culture culture = new Culture();
                culture.setCultureId(favouriteCultureId);
                userInfo.setFavouriteCulture(culture);
            } else {
                userInfo.setFavouriteCulture(null);
            }

            // Сохраняем изменения
            userService.updateUser(user);
            userInfoService.updateUserInfo(user, userInfo);

            response.put("success", true);
            response.put("message", "Администратор успешно обновлен");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
        }

        return response;
    }

    @PostMapping("/admin/deleteAdmin/{id}")
    @ResponseBody
    public Map<String, Object> deleteAdmin(@PathVariable Integer id) {
        Map<String, Object> response = new HashMap<>();

        try {
            // Нельзя удалить самого себя
            Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
            User currentUser = userService.findByEmail(authentication.getName())
                    .orElseThrow(() -> new IllegalStateException("Текущий пользователь не найден"));

            if (currentUser.getUserId().equals(id)) {
                throw new IllegalArgumentException("Нельзя удалить самого себя");
            }

            userService.deleteUser(id);
            response.put("success", true);
            response.put("message", "Администратор успешно удален");
        } catch (Exception e) {
            response.put("success", false);
            response.put("message", e.getMessage());
        }

        return response;
    }
}