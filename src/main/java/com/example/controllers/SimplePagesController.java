package com.example.controllers;

import com.example.security.JwtTokenUtil;
import com.example.otherfiles.Message;
import com.example.models.*;
import com.example.services.*;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfWriter;
import org.springframework.core.io.ClassPathResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
@Slf4j
@RequiredArgsConstructor
public class SimplePagesController {
    private final JwtTokenUtil jwtTokenUtil;
    private final FeedbackService feedbackService;
    private final UserService userService;

    @GetMapping("/")
    public String main() {
        return "main";
    }

    @GetMapping("/analytics")
    public String analytics() {
        return "analytics";
    }

    @GetMapping("/pricing")
    public String pricing() {
        return "pricing";
    }

    @GetMapping("/contact")
    public String contact(Model model) {
        return "contact";
    }

    @GetMapping("/privacy")
    public String privacy(Model model) {
        return "privacy";
    }
    @GetMapping("/privacy/download")
    public ResponseEntity<byte[]> downloadPrivacyPdf() {
        try (ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            Document document = new Document(PageSize.A4, 50, 50, 60, 60);
            PdfWriter.getInstance(document, out);
            document.open();

            // Шрифты
            Font titleFont = new Font(Font.FontFamily.HELVETICA, 20, Font.BOLD, new BaseColor(40, 167, 69));
            Font subtitleFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD, BaseColor.BLACK);
            Font textFont = new Font(Font.FontFamily.HELVETICA, 12, Font.NORMAL, BaseColor.DARK_GRAY);

            // Логотип
            try {
                InputStream logoStream = new ClassPathResource("static/images/logo.png").getInputStream();
                Image logo = Image.getInstance(logoStream.readAllBytes());
                logo.scaleToFit(100, 100);
                logo.setAlignment(Element.ALIGN_CENTER);
                document.add(logo);
            } catch (Exception e) {
                // Можно логировать, если логотип не найден
            }

            // Header
            Paragraph header = new Paragraph("Privacy Policy", titleFont);
            header.setAlignment(Element.ALIGN_CENTER);
            header.setSpacingAfter(20);
            document.add(header);

            // Sections
            addSection(document, "1. Introduction", textFont,
                    "AgroNexus AI is committed to protecting the privacy of its users. This Privacy Policy outlines how we collect, use, and safeguard personal and agronomic data in the course of delivering our forecasting services.");

            addSection(document, "2. Data Collection", textFont,
                    "We collect personal data (such as name and email address) and agronomic data (such as field location and crop type) solely for the purpose of improving forecast accuracy and user experience.");

            addSection(document, "3. Use of Data", textFont,
                    "Collected data is used exclusively for generating personalized forecasts and improving the performance of our machine learning models. We do not share or sell personal information to third parties.");

            addSection(document, "4. Data Security", textFont,
                    "AgroNexus AI implements advanced encryption and access control measures to ensure the security of all stored and transmitted data. Regular backups and monitoring systems help prevent data loss and breaches.");

            addSection(document, "5. User Rights", textFont,
                    "Users have the right to access, modify, or delete their personal data at any time. Requests can be submitted via the contact information provided on our website.");

            addSection(document, "6. Policy Updates", textFont,
                    "This Privacy Policy may be updated periodically. All changes will be posted on our website, and continued use of the service constitutes acceptance of the updated policy.");

            // Footer
            Paragraph footer = new Paragraph("\n© 2025 AgroNexus AI. All rights reserved.", subtitleFont);
            footer.setAlignment(Element.ALIGN_CENTER);
            footer.setSpacingBefore(30);
            document.add(footer);

            document.close();

            return ResponseEntity.ok()
                    .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=Terms of Use.pdf")
                    .contentType(MediaType.APPLICATION_PDF)
                    .body(out.toByteArray());
        } catch (Exception e) {
            return ResponseEntity.internalServerError().build();
        }
    }

    @GetMapping("/terms")
    public String terms(Model model) {
        return "terms";
    }
    @GetMapping("/terms/download")
    public ResponseEntity<byte[]> downloadTermsPdf() {
        try (ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            Document document = new Document(PageSize.A4, 50, 50, 60, 60);
            PdfWriter.getInstance(document, out);
            document.open();

            // Шрифты
            Font titleFont = new Font(Font.FontFamily.HELVETICA, 20, Font.BOLD, new BaseColor(40, 167, 69));
            Font subtitleFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD, BaseColor.BLACK);
            Font textFont = new Font(Font.FontFamily.HELVETICA, 12, Font.NORMAL, BaseColor.DARK_GRAY);

            // Логотип
            try {
                InputStream logoStream = new ClassPathResource("static/images/logo.png").getInputStream();
                Image logo = Image.getInstance(logoStream.readAllBytes());
                logo.scaleToFit(100, 100);
                logo.setAlignment(Element.ALIGN_CENTER);
                document.add(logo);
            } catch (Exception e) {
                // Можно логировать, если логотип не найден
            }

            // Header
            Paragraph header = new Paragraph("Terms of Use", titleFont);
            header.setAlignment(Element.ALIGN_CENTER);
            header.setSpacingAfter(20);
            document.add(header);

            // Sections
            addSection(document, "1. General Provisions", textFont,
                    "AgroNexus AI provides an intelligent web service designed to forecast agricultural crop yields based on meteorological data and artificial intelligence algorithms. By using the service, the user fully agrees to these terms.");

            addSection(document, "2. Use of the Service", textFont,
                    "Users are permitted to use the service solely for lawful purposes related to agricultural analytics. Any unauthorized use, including hacking, scraping, or mass copying of information, is strictly prohibited.");

            addSection(document, "3. Privacy and Security", textFont,
                    "AgroNexus AI is committed to maintaining the confidentiality of user data by encrypting personal and agronomic information using modern security algorithms. Details can be found in our Privacy Policy.");

            addSection(document, "4. Limitation of Liability", textFont,
                    "AgroNexus AI is not liable for any decisions made based on its forecasts or for service interruptions caused by external technical factors. The user assumes the risks associated with potential forecast inaccuracies.");

            addSection(document, "5. Terms Updates", textFont,
                    "These terms may be updated without prior notice. Updates are published on the website and take effect upon publication. We recommend reviewing the current version regularly.");

            // Footer/Conclusion
            Paragraph footer = new Paragraph("\n© 2025 AgroNexus AI. All rights reserved.", subtitleFont);
            footer.setAlignment(Element.ALIGN_CENTER);
            footer.setSpacingBefore(30);
            document.add(footer);

            document.close();

            return ResponseEntity.ok()
                    .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=Terms of Use.pdf")
                    .contentType(MediaType.APPLICATION_PDF)
                    .body(out.toByteArray());
        } catch (Exception e) {
            return ResponseEntity.internalServerError().build();
        }
    }

    private void addSection(Document doc, String title, Font textFont, String content) throws DocumentException {
        Font sectionTitleFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD, new BaseColor(33, 37, 41));
        Paragraph sectionTitle = new Paragraph(title, sectionTitleFont);
        sectionTitle.setSpacingBefore(15);
        sectionTitle.setSpacingAfter(5);
        doc.add(sectionTitle);

        Paragraph paragraph = new Paragraph(content, textFont);
        paragraph.setLeading(18);
        doc.add(paragraph);
    }
}