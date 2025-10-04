package com.example.models;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "countries")
public class Country {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "country_id")
    private Integer countryId;

    @Column(name = "name", unique = true, nullable = false)
    private String name;

    @Column(name = "short_name", unique = true, nullable = false)
    private String shortName;

    @Column(name = "climate", nullable = false)
    private String climate;

    @Column(name = "soil_quality", nullable = false)
    private String soilQuality;

    @OneToMany(mappedBy = "country", cascade = CascadeType.ALL)
    private List<CountryWeather> countryWeather;

    @OneToMany(mappedBy = "country")
    private List<UserInfo> userInfo;

    @OneToMany(mappedBy = "country")
    private List<Prediction> prediction;

    public Country() {
    }

    public Integer getCountryId() {
        return countryId;
    }
    public void setCountryId(Integer countryId) {
        this.countryId = countryId;
    }

    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public String getShortName() {
        return shortName;
    }
    public void setShortName(String shortName) {
        this.shortName = shortName;
    }

    public String getClimate() {
        return climate;
    }
    public void setClimate(String climate) {
        this.climate = climate;
    }

    public String getSoilQuality() {
        return soilQuality;
    }
    public void setSoilQuality(String soilQuality) {
        this.soilQuality = soilQuality;
    }

    public List<CountryWeather> getCountryWeather() {
        return countryWeather;
    }
    public void setCountryWeather(List<CountryWeather> countryWeather) {
        this.countryWeather = countryWeather;
    }

    public List<UserInfo> getUserInfo() {
        return userInfo;
    }
    public void setUserInfo(List<UserInfo> userInfo) {
        this.userInfo = userInfo;
    }

    public List<Prediction> getPrediction() {
        return prediction;
    }
    public void setPrediction(List<Prediction> prediction) {
        this.prediction = prediction;
    }
}