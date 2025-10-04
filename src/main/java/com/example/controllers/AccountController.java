package com.example.controllers;

import com.example.models.*;
import com.example.services.*;
import com.example.repositories.CountryRepository;
import com.example.repositories.CultureRepository;
import com.example.repositories.UserInfoRepository;
import com.example.repositories.UserRepository;
import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.concurrent.TimeUnit;

@Controller
@Slf4j
@RequiredArgsConstructor
public class AccountController {
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private UserInfoRepository userInfoRepository;
    @Autowired
    private CountryRepository countryRepository;
    @Autowired
    private CultureRepository cultureRepository;
    @Autowired
    private PasswordEncoder passwordEncoder;
    @Autowired
    private PredictionService predictionService;

    @GetMapping("/account")
    public String showAccount(Model model) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String email = auth.getName();
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found"));

        UserInfo userInfo = user.getUserInfo();
        if (userInfo == null) {
            userInfo = new UserInfo();
            userInfo.setUser(user);
            userInfoRepository.save(userInfo);
        }

        // Основная информация пользователя
        model.addAttribute("avatarUrl", userInfo.getAvatarImage() == null ?
                "https://e7.pngegg.com/pngimages/961/651/png-clipart-iron-man-digital-art-iron-man-logo-necktie.png": userInfo.getAvatarImage());
        model.addAttribute("lastName", userInfo.getLastName());
        model.addAttribute("firstName", userInfo.getFirstName());
        model.addAttribute("middleName", userInfo.getMiddleName());
        model.addAttribute("email", user.getEmail());
        model.addAttribute("country", userInfo.getCountry() != null ? userInfo.getCountry().getName() : "");
        model.addAttribute("city", userInfo.getCity());
        model.addAttribute("organization", userInfo.getOrganization());
        model.addAttribute("favoriteCrop", userInfo.getFavouriteCulture().getName().getDisplayName() != null ?
                userInfo.getFavouriteCulture().getName().getDisplayName() : "");

        // Для формы редактирования
        model.addAttribute("userInfo", userInfo);
        model.addAttribute("allCountries", countryRepository.findAll());
        model.addAttribute("allCultures", cultureRepository.findAll());

        // Список прогнозов
        List<Prediction> predictions = user.getPrediction();
        model.addAttribute("predictions", predictions);

        return "account";
    }

    @PostMapping("/account/update")
    public String updateProfile(@ModelAttribute UserInfo userInfo,
                                @RequestParam(required = false) String newPassword,
                                RedirectAttributes redirectAttributes) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String email = auth.getName();
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found"));

        // Обновление пароля, если предоставлен новый
        if (newPassword != null && !newPassword.isEmpty()) {
            user.setPassword(passwordEncoder.encode(newPassword));
            userRepository.save(user);
        }

        // Обновление информации о пользователе
        UserInfo existingInfo = user.getUserInfo();
        if (existingInfo == null) {
            userInfo.setUser(user);
            userInfoRepository.save(userInfo);
        } else {
            existingInfo.setLastName(userInfo.getLastName());
            existingInfo.setFirstName(userInfo.getFirstName());
            existingInfo.setMiddleName(userInfo.getMiddleName());
            existingInfo.setCountry(userInfo.getCountry());
            existingInfo.setCity(userInfo.getCity());
            existingInfo.setOrganization(userInfo.getOrganization());
            existingInfo.setFavouriteCulture(userInfo.getFavouriteCulture());
            if (userInfo.getAvatarImage() != null) {
                existingInfo.setAvatarImage(userInfo.getAvatarImage());
            }
            userInfoRepository.save(existingInfo);
        }

        redirectAttributes.addFlashAttribute("success", "Профиль успешно обновлен");

        try {
            TimeUnit.SECONDS.sleep(3);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
        return "redirect:/account";
    }

    @PostMapping("/account/delete")
    public String deleteAccount(RedirectAttributes redirectAttributes) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String email = auth.getName();
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found"));

        userRepository.delete(user);
        SecurityContextHolder.clearContext();

        redirectAttributes.addFlashAttribute("success", "Ваш аккаунт был успешно удален");

        try {
            TimeUnit.SECONDS.sleep(3);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
        return "redirect:/login";
    }

    @GetMapping("/account/export")
    public void exportPredictions(
            @RequestParam(defaultValue = "csv") String format,
            @RequestParam(defaultValue = "false") boolean all,
            HttpServletResponse response) throws IOException {

        List<Prediction> predictions = all ?
                predictionService.getAllUserPredictions() :
                predictionService.getRecentUserPredictions();

        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=predictions.csv");

        try (PrintWriter writer = response.getWriter()) {
            writer.write("Дата,Культура,Урожайность\n");
            predictions.forEach(p -> writer.write(String.format(
                    "%s,%s,%.2f,%s\n",
                    p.getCreatedAt().format(DateTimeFormatter.ofPattern("dd.MM.yyyy")),
                    p.getCulture().getName(),
                    p.getCropSize()
            )));
        }
    }

    @GetMapping("/account/export/pdf")
    public void exportToPdf(HttpServletResponse response) throws IOException, DocumentException {
        List<Prediction> predictions = predictionService.getAllUserPredictions();

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=predictions_report.pdf");

        Document document = new Document();
        PdfWriter.getInstance(document, response.getOutputStream());
        document.open();

        // Заголовок
        document.add(new Paragraph("Отчет по прогнозам AgroNexus AI",
                FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18)));

        // Таблица с данными
        PdfPTable table = new PdfPTable(4);
        table.addCell("Дата");
        table.addCell("Культура");
        table.addCell("Урожайность");

        predictions.forEach(p -> {
            table.addCell(p.getCreatedAt().format(DateTimeFormatter.ofPattern("dd.MM.yyyy")));
            table.addCell(p.getCulture().getName().getDisplayName());
            table.addCell(String.format("%.2f ц/га", p.getCropSize()));
        });

        document.add(table);
        document.close();
    }
}