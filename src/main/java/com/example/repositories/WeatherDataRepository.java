package com.example.repositories;

import com.example.models.*;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface WeatherDataRepository extends JpaRepository<WeatherData, Integer> {
    @Query("SELECT CASE WHEN COUNT(cw) > 0 THEN true ELSE false END " +
            "FROM CountryWeather cw " +
            "WHERE cw.country.countryId = :countryId " +
            "AND cw.weatherData.year = :year " +
            "AND (:weatherId IS NULL OR cw.weatherData.weatherId != :weatherId)")
    boolean existsByCountryIdAndYearAndIdNot(
            @Param("countryId") Integer countryId,
            @Param("year") Integer year,
            @Param("weatherId") Integer weatherId);

    @Query("SELECT CASE WHEN COUNT(cw) > 0 THEN true ELSE false END " +
            "FROM CountryWeather cw " +
            "WHERE cw.country.countryId = :countryId " +
            "AND cw.weatherData.year = :year")
    boolean existsByCountryIdAndYear(@Param("countryId") Integer countryId, @Param("year") Integer year);

    @Query("SELECT wd FROM WeatherData wd " +
            "JOIN CountryWeather cw ON cw.weatherData.weatherId = wd.weatherId " +
            "WHERE cw.country.countryId = :countryId AND wd.year = :year")
    Optional<WeatherData> findByCountryIdAndYear(
            @Param("countryId") Integer countryId,
            @Param("year") Integer year);
}
