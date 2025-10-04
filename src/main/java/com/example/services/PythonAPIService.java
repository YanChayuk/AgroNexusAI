package com.example.services;

import com.example.models.*;
import com.example.otherfiles.ForecastRequest;
import com.example.otherfiles.ForecastResponse;
import com.example.otherfiles.WeatherDataDto;
import com.example.repositories.CountryRepository;
import com.example.repositories.CultureRepository;
import com.example.repositories.WeatherDataRepository;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestClientException;
import org.springframework.web.client.RestTemplate;

import java.io.IOException;
import java.util.Collections;

@Service
@Slf4j
@RequiredArgsConstructor
public class PythonAPIService {
    private final RestTemplate restTemplate;
    private final WeatherDataRepository weatherDataRepository;
    private final CountryRepository countryRepository;

    private static final String PYTHON_API_URL = "http://localhost:8000/predict";

    public ForecastResponse getYieldPrediction(ForecastRequest request) {
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        try {
            ResponseEntity<ForecastResponse> response = restTemplate.postForEntity(
                    PYTHON_API_URL,
                    new HttpEntity<>(request, headers),
                    ForecastResponse.class);

            if (response.getBody() == null) {
                return createErrorResponse(request, "Empty response from Python API");
            }

            ForecastResponse body = response.getBody();
            if (body != null && body.getPredictedYield() == null) {
                body.setPredictedYield(0.0f);
            }

            if ("error".equals(body.getStatus())) {
                return new ForecastResponse(
                        request.getCountry(),
                        request.getCrop(),
                        0.0f,
                        "error",
                        body.getMessage() != null ? body.getMessage() : "Unknown error");
            }

            if (body.getPredictedYield() == null) {
                return createErrorResponse(request, "Yield data is missing in response");
            }

            return body;

        } catch (HttpClientErrorException e) {
            return parsePythonError(e, request);
        } catch (Exception e) {
            return new ForecastResponse(
                    request.getCountry(),
                    request.getCrop(),
                    0.0f,  // Значение по умолчанию
                    "error",
                    "API request failed: " + e.getMessage());
        }
    }

    private ForecastResponse parsePythonError(HttpClientErrorException e, ForecastRequest request) {
        try {
            JsonNode root = new ObjectMapper().readTree(e.getResponseBodyAsString());
            return new ForecastResponse(
                    request.getCountry(),
                    request.getCrop(),
                    0.0f,
                    "error",
                    root.path("message").asText());
        } catch (IOException ioEx) {
            return new ForecastResponse(
                    request.getCountry(),
                    request.getCrop(),
                    0.0f,
                    "error",
                    "Failed to parse error: " + e.getMessage());
        }
    }

    public WeatherDataDto getWeatherData(String countryName, Integer year) {
        Country country = countryRepository.findByNameContainingIgnoreCase(countryName)
                .orElseThrow(() -> new IllegalArgumentException("Country not found"));

        WeatherData weatherData = weatherDataRepository.findByCountryIdAndYear(country.getCountryId(), year)
                .orElseThrow(() -> new IllegalArgumentException("Weather data not found for selected year"));

        return new WeatherDataDto(
                weatherData.getTemperature(),
                weatherData.getPrecipitation());
    }

    private ForecastResponse createErrorResponse(ForecastRequest request, String message) {
        return new ForecastResponse(
                request.getCountry(),
                request.getCrop(),
                0.0f,
                "error",
                message);
    }
}