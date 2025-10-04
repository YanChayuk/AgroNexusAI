package com.example.models;

import jakarta.persistence.*;
import java.util.Objects;

@Entity
@Table(name = "country_weather")
public class CountryWeather {
    @EmbeddedId
    private CountryWeatherId id;

    @ManyToOne
    @MapsId("countryId")
    @JoinColumn(name = "country_id")
    private Country country;

    @ManyToOne
    @MapsId("weatherId")
    @JoinColumn(name = "weather_id")
    private WeatherData weatherData;

    public CountryWeather() {}

    @Embeddable
    public static class CountryWeatherId implements java.io.Serializable {
        private Integer countryId;
        private Integer weatherId;

        @Override
        public boolean equals(Object o) {
            if (this == o) return true;
            if (o == null || getClass() != o.getClass()) return false;
            CountryWeatherId that = (CountryWeatherId) o;
            return Objects.equals(countryId, that.countryId) &&
                    Objects.equals(weatherId, that.weatherId);
        }

        @Override
        public int hashCode() {
            return Objects.hash(countryId, weatherId);
        }
    }

    public CountryWeatherId getId() { return id; }
    public void setId(CountryWeatherId id) { this.id = id; }
    public Country getCountry() { return country; }
    public void setCountry(Country country) { this.country = country; }
    public WeatherData getWeatherData() { return weatherData; }
    public void setWeatherData(WeatherData weatherData) { this.weatherData = weatherData; }
}