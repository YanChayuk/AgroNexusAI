package com.example.services;

import com.example.models.*;
import com.example.repositories.*;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import com.example.repositories.CountryRepository;
import java.util.List;
import java.util.Optional;

@Service
@Slf4j
@RequiredArgsConstructor
public class WeatherDataService {
    private final WeatherDataRepository weatherDataRepository;
    private final CountryRepository countryRepository;
    private final CountryWeatherRepository countryWeatherRepository;

    public List<WeatherData> getAllWeatherData() {
        return weatherDataRepository.findAll();
    }
    public Optional<WeatherData> getWeatherDataById(Integer id) {
        return weatherDataRepository.findById(id);
    }
    public boolean weatherExistsForCountryAndYear(Integer countryId, Integer year) {
        return weatherDataRepository.existsByCountryIdAndYear(countryId, year);
    }
    public boolean weatherExistsForCountryAndYearAndIdNot(Integer countryId, Integer year, Integer excludeWeatherId) {
        return weatherDataRepository.existsByCountryIdAndYearAndIdNot(countryId, year, excludeWeatherId);
    }
    public WeatherData saveWeatherData(WeatherData weatherData) {
        return weatherDataRepository.save(weatherData);
    }
    public void linkWeatherToCountry(Integer weatherId, Integer countryId) {
        CountryWeather countryWeather = countryWeatherRepository.findById(weatherId)
                .orElseThrow(() -> new EntityNotFoundException("Weather data not found: id=" + weatherId));

        Country country = countryRepository.findById(countryId)
                .orElseThrow(() -> new EntityNotFoundException("Country not found: id=" + countryId));

        countryWeather.setCountry(country);
        countryWeatherRepository.save(countryWeather);
    }
    public void updateWeatherCountryLink(Integer weatherId, Integer countryId) {
        linkWeatherToCountry(weatherId, countryId); // Повторно использовать метод
    }
    public void deleteWeatherData(Integer id) {
        weatherDataRepository.deleteById(id);
    }
    public Optional<WeatherData> getWeatherByCountryAndYear(Integer countryId, Integer year) {
        return weatherDataRepository.findByCountryIdAndYear(countryId, year);
    }
}
