package com.example.models;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "weather_data")
public class WeatherData {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "weather_id")
    private Integer weatherId;

    @Column(name = "year", nullable = false)
    private Integer year;

    @Column(name = "temperature", nullable = false)
    private Float temperature;

    @Column(name = "precipitation", nullable = false)
    private Float precipitation;

    @OneToMany(mappedBy = "weatherData", cascade = CascadeType.ALL)
    private List<CountryWeather> countryWeather;

    public WeatherData() {
    }

    public Integer getWeatherId() {
        return weatherId;
    }
    public void setWeatherId(Integer weatherId) {
        this.weatherId = weatherId;
    }

    public Integer getYear() {
        return year;
    }
    public void setYear(Integer year) {
        this.year = year;
    }

    public Float getTemperature() {
        return temperature;
    }
    public void setTemperature(Float temperature) {
        this.temperature = temperature;
    }

    public Float getPrecipitation() {
        return precipitation;
    }
    public void setPrecipitation(Float precipitation) {
        this.precipitation = precipitation;
    }

    public List<CountryWeather> getCountryWeather() {
        return countryWeather;
    }
    public void setCountryWeather(List<CountryWeather> countryWeather) {
        this.countryWeather = countryWeather;
    }
}