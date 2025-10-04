package com.example.controllers;

import com.example.models.Feedback;
import com.example.models.User;
import com.example.otherfiles.Message;
import com.example.security.JwtTokenUtil;
import com.example.services.FeedbackService;
import com.example.services.UserService;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
@Slf4j
@RequiredArgsConstructor
public class AboutController {
    private final JwtTokenUtil jwtTokenUtil;
    private final FeedbackService feedbackService;
    private final UserService userService;

    @GetMapping("/about")
    public String aboutPage(HttpServletRequest request, Model model) {
        // Модель Testimonial.java
        class Testimonial {
            private String name;
            private String company;
            private String comment;
            private int rating;
            private String photoUrl;

            public Testimonial(String name, String company, String comment, int rating, String photoUrl) {
                this.name = name;
                this.company = company;
                this.comment = comment;
                this.rating = rating;
                this.photoUrl = photoUrl;
            }
        }
        // Искусственные комментарии
        List<Testimonial> testimonials = Arrays.asList(
                new Testimonial(
                        "Иван Петров",
                        "Агрохолдинг \"Зерно России\"",
                        "Точность прогнозов урожайности превысила наши ожидания...",
                        5,
                        "https://randomuser.me/api/portraits/men/32.jpg"
                ),
                new Testimonial(
                        "Ольга Сидорова",
                        "СХП \"Плодородие\"",
                        "Интуитивно понятный интерфейс и детализированные отчеты...",
                        4,
                        "https://randomuser.me/api/portraits/women/44.jpg"
                ),
                new Testimonial(
                        "Алексей Воронин",
                        "Фермерское хозяйство",
                        "Сервис помог сократить расходы на удобрения на 15%...",
                        4,
                        "https://randomuser.me/api/portraits/men/75.jpg"
                )
        );
        model.addAttribute("testimonials", testimonials);

        try {
            String token = jwtTokenUtil.getTokenFromRequest(request);
            if (token != null) {
                String email = jwtTokenUtil.getEmailFromToken(token);
                User user = userService.findByEmail(email).orElse(null);
                model.addAttribute("user", user);
            }
        } catch (Exception e) {
            log.warn("Could not get user from token", e);
        }
        if (request.getCookies() != null) {
            Map<String, String> cookiesMap = Arrays.stream(request.getCookies())
                    .collect(Collectors.toMap(Cookie::getName, Cookie::getValue));
            model.addAttribute("cookies", cookiesMap);
        }

        model.addAttribute("feedbacks", feedbackService.getAllFeedbacks());
        return "about";
    }

    @PostMapping("/add-feedback")
    @PreAuthorize("isAuthenticated()")
    public String addFeedback(
            @RequestParam String text,
            @RequestParam Integer mark,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {

        try {
            // Получаем email из JWT токена
            String token = jwtTokenUtil.getTokenFromRequest(request);
            String email = jwtTokenUtil.getEmailFromToken(token);

            User user = userService.findByEmail(email)
                    .orElseThrow(() -> new UsernameNotFoundException("User not found"));

            Feedback feedback = new Feedback();
            feedback.setUser(user);
            feedback.setText(text);
            feedback.setMark(mark);
            feedback.setCreatedAt(OffsetDateTime.now());

            feedbackService.saveFeedback(feedback);

            redirectAttributes.addFlashAttribute("message",
                    new Message("success", "Спасибо за ваш отзыв!"));
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Ошибка при сохранении отзыва: " + e.getMessage()));
        }
        return "redirect:/about";
    }

    @PostMapping("/update-feedback")
    @PreAuthorize("isAuthenticated()")
    public String updateFeedback(
            @RequestParam Integer feedbackId,
            @RequestParam String text,
            @RequestParam Integer mark,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {
        log.info("Post update пришел");
        try {
            log.info("Post update пришел");
            String token = jwtTokenUtil.getTokenFromRequest(request);
            String email = jwtTokenUtil.getEmailFromToken(token);
            Feedback feedback = feedbackService.getFeedbackById(feedbackId);

            if (!feedback.isOwner(email)) {
                throw new AccessDeniedException("You can only edit your own feedback");
            }

            feedbackService.updateFeedback(feedbackId, text, mark);
            redirectAttributes.addFlashAttribute("message",
                    new Message("success", "Отзыв успешно обновлен!"));
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Ошибка при обновлении отзыва: " + e.getMessage()));
        }
        return "redirect:/about";
    }

    @PostMapping("/delete-feedback")
    @PreAuthorize("isAuthenticated()")
    public String deleteFeedback(
            @RequestParam Integer feedbackId,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {
        log.info("Post delete пришел");
        try {
            log.info("Post delete пришел");
            String token = jwtTokenUtil.getTokenFromRequest(request);
            String email = jwtTokenUtil.getEmailFromToken(token);
            Feedback feedback = feedbackService.getFeedbackById(feedbackId);

            if (!feedback.isOwner(email)) {
                throw new AccessDeniedException("You can only delete your own feedback");
            }

            feedbackService.deleteFeedback(feedbackId);
            redirectAttributes.addFlashAttribute("message",
                    new Message("success", "Отзыв успешно удален!"));
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("message",
                    new Message("error", "Ошибка при удалении отзыва: " + e.getMessage()));
        }
        return "redirect:/about";
    }
}
