package com.example.repositories;

import com.example.models.CountryWeather;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CountryWeatherRepository extends JpaRepository<CountryWeather, Integer> {
}
