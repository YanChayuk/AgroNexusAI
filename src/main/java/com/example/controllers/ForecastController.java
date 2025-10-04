package com.example.controllers;

import com.example.models.*;
import com.example.otherfiles.ForecastRequest;
import com.example.otherfiles.ForecastRequestDto;
import com.example.otherfiles.ForecastResponse;
import com.example.otherfiles.WeatherDataDto;
import com.example.repositories.CountryRepository;
import com.example.repositories.CultureRepository;
import com.example.repositories.PredictionRepository;
import com.example.repositories.UserRepository;
import com.example.services.*;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.BaseFont;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.time.OffsetDateTime;
import java.util.Map;

@Controller
@RequestMapping("/forecast")
@Slf4j
@RequiredArgsConstructor
public class ForecastController {
    private final PythonAPIService pythonAPIService;
    private final PredictionRepository predictionRepository;
    private final UserRepository userRepository;
    private final CultureRepository cultureRepository;
    private final CountryRepository countryRepository;

    @GetMapping
    public String showForecastPage(Model model) {
        model.addAttribute("cultures", cultureRepository.findAll());
        return "forecast";
    }
    // API поиска страны (для карты)
    @GetMapping("/find-country")
    @ResponseBody
    public ResponseEntity<?> findCountryByName(@RequestParam String name) {
        log.info("Find country by name: " + name);
        return countryRepository.findByNameContainingIgnoreCase(name)
                .map(country -> Map.of(
                        "id", country.getCountryId(),
                        "name", country.getName()
                ))
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping("/predict")
    @ResponseBody
    public ResponseEntity<ForecastResponse> predictYield(
            @RequestBody @Valid ForecastRequestDto request,
            Authentication authentication) {

        log.info("Predict yield request: {}", request);

        try {
            // 1. Аутентификация (если нужно)
            Integer userId = null;
            if (authentication != null && authentication.isAuthenticated()) {
                userId = userRepository.findByEmail(authentication.getName())
                        .orElseThrow(() -> new UsernameNotFoundException("User not found"))
                        .getUserId();
            }

            // 2. Получение данных о стране и культуре
            Country country = countryRepository.findById(request.getCountryId())
                    .orElseThrow(() -> new IllegalArgumentException("Country not found"));

            Culture culture = cultureRepository.findById(request.getCultureId())
                    .orElseThrow(() -> new IllegalArgumentException("Culture not found"));

            // 3. Запрос погодных данных
            WeatherDataDto weatherData = pythonAPIService.getWeatherData(
                    country.getName(),
                    request.getYear());

            // 4. Подготовка запроса к Python API
            ForecastRequest pythonRequest = new ForecastRequest();
            pythonRequest.setCountry(country.getName());
            pythonRequest.setCrop(culture.getName().getDisplayName());
            pythonRequest.setTemperature(weatherData.getTemperature());
            pythonRequest.setPrecipitation(weatherData.getPrecipitation());

            // 5. Вызов Python API
            ForecastResponse response = pythonAPIService.getYieldPrediction(pythonRequest);

            // 6. Обработка ошибок от Python API
            if ("error".equals(response.getStatus())) {
                throw new IllegalStateException(
                        "Python API error: " + response.getMessage());
            }

            // 7. Сохранение результата (если нужно)
            savePrediction(country, culture, request.getYear(),
                    response.getPredictedYield(), userId);

            return ResponseEntity.ok(response);

        } catch (IllegalArgumentException e) {
            // Ошибки валидации (не найдена страна/культура)
            log.error("Validation error: {}", e.getMessage());
            return ResponseEntity.badRequest().body(
                    new ForecastResponse(null, null, 0.0f, "error", e.getMessage()));
        } catch (IllegalStateException e) {
            // Ошибки от Python API
            log.error("Prediction error: {}", e.getMessage());
            return ResponseEntity.internalServerError().body(
                    new ForecastResponse(null, null, 0.0f, "error", e.getMessage()));
        } catch (Exception e) {
            // Все остальные ошибки
            log.error("Unexpected error: {}", e.getMessage(), e);
            return ResponseEntity.internalServerError().body(
                    new ForecastResponse(null, null, 0.0f, "error", "Internal server error"));
        }
    }

    @GetMapping("/download-report")
    public ResponseEntity<byte[]> downloadReport(
            @RequestParam String country,
            @RequestParam String crop,
            @RequestParam float yield,
            HttpServletResponse response) throws IOException, DocumentException {

        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document document = new Document();
        PdfWriter.getInstance(document, baos);

        document.open();

        // Добавляем шрифт с поддержкой кириллицы
        String fontPath = "/static/fonts/Arial.ttf"; // Поместите файл шрифта в resources/static/fonts/
        BaseFont bf = BaseFont.createFont(fontPath, BaseFont.IDENTITY_H, BaseFont.EMBEDDED);
        Font font = new Font(bf, 12);
        Font headerFont = new Font(bf, 18, Font.BOLD);

        // Заголовок
        Paragraph title = new Paragraph("AgroNexus AI Yield Forecast Report", headerFont);
        title.setAlignment(Element.ALIGN_CENTER);
        title.setSpacingAfter(20);
        document.add(title);

        // Информация о прогнозе
        PdfPTable table = new PdfPTable(2);
        table.setWidthPercentage(100);

        addTableRow(table, "Country:", country, font);
        addTableRow(table, "Crop:", crop, font);
        addTableRow(table, "Predicted Yield:", String.format("%.1f ц/га", yield), font);

        document.add(table);
        document.add(Chunk.NEWLINE);

        // Рекомендации
        Paragraph recommendations = new Paragraph("Agricultural Recommendations:", headerFont);
        recommendations.setSpacingAfter(10);
        document.add(recommendations);

        String advice = getRecommendationText(yield, font);
        document.add(new Paragraph(advice, font));

        document.close();

        byte[] contents = baos.toByteArray();

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_PDF);
        headers.setContentDispositionFormData("attachment", "AgroNexus_AI_report.pdf");
        headers.setCacheControl("must-revalidate, post-check=0, pre-check=0");

        return new ResponseEntity<>(contents, headers, HttpStatus.OK);
    }

    private void addTableRow(PdfPTable table, String label, String value, Font font) {
        PdfPCell cell1 = new PdfPCell(new Phrase(label, font));
        PdfPCell cell2 = new PdfPCell(new Phrase(value, font));
        table.addCell(cell1);
        table.addCell(cell2);
    }
    private String getRecommendationText(float yield, Font font) {
        if (yield < 30) {
            return "1. Increase fertilizer application rates\n" +
                    "2. Improve irrigation system efficiency\n" +
                    "3. Conduct soil analysis for nutrient deficiencies\n" +
                    "4. Consider crop rotation strategies";
        } else if (yield < 50) {
            return "1. Apply micronutrient supplements\n" +
                    "2. Optimize planting density\n" +
                    "3. Monitor for pests and diseases\n" +
                    "4. Implement precision agriculture techniques";
        } else {
            return "1. Maintain current agricultural practices\n" +
                    "2. Continue regular soil testing\n" +
                    "3. Monitor weather patterns for adjustments\n" +
                    "4. Consider value-added crop processing";
        }
    }
    private void savePrediction(Country country, Culture culture,
                                Integer year, Float yield, Integer userId) {
        Prediction prediction = new Prediction();
        prediction.setCountry(country);
        prediction.setCulture(culture);
        prediction.setDate(year);
        prediction.setCropSize(yield);
        prediction.setCreatedAt(OffsetDateTime.now());

        if (userId != null) {
            prediction.setUser(userRepository.findById(userId).orElse(null));
        }

        predictionRepository.save(prediction);
        log.info("Prediction saved");
    }
}