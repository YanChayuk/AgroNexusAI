package com.example.models;

import jakarta.persistence.*;

import java.util.List;

@Entity
@Table(name = "cultures")
public class Culture {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "culture_id")
    private Integer cultureId;

    @Enumerated(EnumType.STRING)
    @Column(name = "name", unique = true, nullable = false)
    private CultureName name;

    @Column(name = "typical_climate", nullable = false)
    private String typicalClimate;

    @Column(name = "typical_soil", nullable = false)
    private String typicalSoil;

    @OneToMany(mappedBy = "favouriteCulture")
    private List<UserInfo> userInfo;

    @OneToMany(mappedBy = "culture")
    private List<Prediction> prediction;

    public Culture() {
    }

    public Integer getCultureId() {
        return cultureId;
    }
    public void setCultureId(Integer cultureId) {
        this.cultureId = cultureId;
    }

    public CultureName getName() {
        return name;
    }
    public void setName(CultureName name) {
        this.name = name;
    }

    public String getTypicalClimate() {
        return typicalClimate;
    }
    public void setTypicalClimate(String typicalClimate) {
        this.typicalClimate = typicalClimate;
    }

    public String getTypicalSoil() {
        return typicalSoil;
    }
    public void setTypicalSoil(String typicalSoil) {
        this.typicalSoil = typicalSoil;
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