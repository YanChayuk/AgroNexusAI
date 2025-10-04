package com.example.services;

import com.example.models.Prediction;
import com.example.models.User;
import com.example.repositories.PredictionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Service
public class PredictionService {
    private final PredictionRepository predictionRepository;
    @Autowired
    private UserService userService;

    @Autowired
    public PredictionService(PredictionRepository predictionRepository) {
        this.predictionRepository = predictionRepository;
    }
    // Получить все прогнозы текущего пользователя
    public List<Prediction> getAllUserPredictions() {
        User currentUser = getCurrentUser();
        return predictionRepository.findByUserOrderByDateDesc(currentUser);
    }
    // Получить последние N прогнозов (например, 10 последних)
    public List<Prediction> getRecentUserPredictions() {
        User currentUser = getCurrentUser();
        return predictionRepository.findTop10ByUserOrderByDateDesc(currentUser);
    }
    // Форматирование даты (если нужно)
    public String formatDate(LocalDate date) {
        return date.format(DateTimeFormatter.ofPattern("dd.MM.yyyy"));
    }
    // Вспомогательный метод для получения текущего пользователя
    private User getCurrentUser() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        String email = authentication.getName();
        // Здесь нужно использовать ваш сервис для получения User по email
        return userService.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found"));
    }
}