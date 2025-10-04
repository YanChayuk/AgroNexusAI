package com.example.models;

import jakarta.persistence.*;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;

@Entity
@Table(name = "predictions")
public class Prediction {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "prediction_id")
    private Integer predictionId;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id")
    private User user;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "culture_id")
    private Culture culture;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "country_id")
    private Country country;

    @Column(name = "date", nullable = false)
    private Integer date;

    @Column(name = "crop_size", nullable = false)
    private Float cropSize;

    @Column(name = "created_at", columnDefinition = "TIMESTAMP(6) DEFAULT CURRENT_TIMESTAMP(6)")
    private OffsetDateTime createdAt;

    public Prediction() {
    }

    public Integer getPredictionId() {
        return predictionId;
    }
    public void setPredictionId(Integer predictionId) {
        this.predictionId = predictionId;
    }

    public User getUser() {
        return user;
    }
    public void setUser(User user) {
        this.user = user;
    }

    public Culture getCulture() {
        return culture;
    }
    public void setCulture(Culture culture) {
        this.culture = culture;
    }

    public Country getCountry() {
        return country;
    }
    public void setCountry(Country country) {
        this.country = country;
    }

    public Integer getDate() {
        return date;
    }
    public void setDate(Integer date) {
        this.date = date;
    }

    public Float getCropSize() {
        return cropSize;
    }
    public void setCropSize(Float cropSize) {
        this.cropSize = cropSize;
    }

    public OffsetDateTime getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(OffsetDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public String getCustomCreatedAt() {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd.MM.yyyy HH:mm");
        return createdAt.format(formatter);
    }
}