package com.example.controllers;

import com.example.otherfiles.RegisterRequest;
import com.example.security.JwtTokenUtil;
import com.example.models.*;
import com.example.otherfiles.Message;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.example.repositories.*;
import com.example.services.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.time.Duration;

@Controller
@Slf4j
@RequiredArgsConstructor
public class AuthController {
    private final UserService userService;
    private final UserInfoService userInfoService;
    private final CountryRepository countryRepository;
    private final CultureRepository cultureRepository;
    private final JwtTokenUtil jwtTokenUtil;
    private final AuthenticationManager authenticationManager;
    private final RoleRepository roleRepository;

    // Константы для кук
    private static final String JWT_COOKIE_NAME = "JWT";
    private static final String ROLE_COOKIE_NAME = "ROLE";
    private static final Duration REMEMBER_ME_DURATION = Duration.ofDays(30);

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @GetMapping("/register")
    public String showRegisterPage(Model model) {
        model.addAttribute("countries", countryRepository.findAll());
        model.addAttribute("cultures", cultureRepository.findAll());
        return "register";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam String email,
            @RequestParam String password,
            @RequestParam(required = false, defaultValue = "false") boolean remember,
            HttpServletResponse response,
            RedirectAttributes redirectAttributes) {

        try {
            Authentication authentication = authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(email, password)
            );

            User user = (User) authentication.getPrincipal();
            String avatar = userService.getUserAvatar(email);
            String token = jwtTokenUtil.generateToken(user.getEmail(), user.getRole().getRole().name(), avatar);

            // Убедитесь, что куки устанавливаются правильно
            Cookie jwtCookie = new Cookie(JWT_COOKIE_NAME, token);
            jwtCookie.setHttpOnly(false);
            jwtCookie.setSecure(false);
            jwtCookie.setPath("/");
            jwtCookie.setMaxAge(remember ? (int) REMEMBER_ME_DURATION.getSeconds() : -1);
            response.addCookie(jwtCookie);

            Cookie roleCookie = new Cookie(ROLE_COOKIE_NAME, user.getRole().getRole().name());
            roleCookie.setPath("/");
            roleCookie.setMaxAge(remember ? (int) REMEMBER_ME_DURATION.getSeconds() : -1);
            response.addCookie(roleCookie);

            SecurityContextHolder.getContext().setAuthentication(authentication);

            return "redirect:/";
        } catch (BadCredentialsException e) {
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Неверный email или пароль"));
            return "redirect:/login";
        } catch (Exception e) {
            log.error("Login error", e);
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Ошибка входа. Попробуйте позже."));
            return "redirect:/login";
        }
    }

    @PostMapping("/register")
    public String register(
            @ModelAttribute RegisterRequest request,
            RedirectAttributes redirectAttributes) {

        if (!request.isAgreeTerms()) {
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Необходимо принять условия использования"));
            return "redirect:/register";
        }

        try {
            // Проверка существования пользователя
            if (userService.findByEmail(request.getEmail()).isPresent()) {
                throw new IllegalArgumentException("Пользователь с таким email уже существует");
            }

            // Создание пользователя
            User user = new User();
            user.setEmail(request.getEmail());
            user.setPassword(request.getPassword());

            Role role = (Role) roleRepository.findByRole(RoleType.agronomist)
                    .orElseThrow(() -> new IllegalStateException("Роль агронома не найдена"));
            user.setRole(role);

            userService.saveUser(user);

            // Создание UserInfo
            UserInfo userInfo = UserInfo.builder()
                    .lastName(request.getLastName())
                    .firstName(request.getFirstName())
                    .middleName(request.getMiddleName())
                    .country(countryRepository.findById(request.getCountryId())
                            .orElseThrow(() -> new IllegalArgumentException("Страна не найдена")))
                    .city(request.getCity())
                    .organization(request.getOrganization())
                    .favouriteCulture(request.getFavouriteCultureId() != null ?
                            cultureRepository.findById(request.getFavouriteCultureId()).orElse(null) :
                            null)
                    .avatarImage(request.getAvatarImage() != null && !request.getAvatarImage().isEmpty() ?
                            request.getAvatarImage() :
                            "https://example.com/default-avatar.png")
                    .build();

            userInfoService.saveUserInfo(user, userInfo);

            redirectAttributes.addFlashAttribute("message",
                    new Message("success", "Регистрация прошла успешно! Теперь вы можете войти."));

            return "redirect:/login";

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("message", new Message("error", e.getMessage()));
        } catch (Exception e) {
            log.error("Registration error", e);
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Ошибка при регистрации. Пожалуйста, попробуйте позже."));
        }
        return "redirect:/register";
    }

    @GetMapping("/logout")
    public String logout(HttpServletResponse response) {
        // Очистка контекста безопасности
        SecurityContextHolder.clearContext();

        // Удаление кук
        deleteCookie(response, JWT_COOKIE_NAME);
        deleteCookie(response, ROLE_COOKIE_NAME);

        return "redirect:/";
    }

    // Вспомогательные методы для работы с куками
    private void setCookie(HttpServletResponse response, String name, String value, boolean remember) {
        Cookie cookie = new Cookie(name, value);
        cookie.setHttpOnly(true);
        cookie.setPath("/");
        if (remember) {
            cookie.setMaxAge((int) REMEMBER_ME_DURATION.getSeconds());
        }
        response.addCookie(cookie);
    }
    private void deleteCookie(HttpServletResponse response, String name) {
        Cookie cookie = new Cookie(name, null);
        cookie.setMaxAge(0);
        cookie.setPath("/");
        response.addCookie(cookie);
    }
}