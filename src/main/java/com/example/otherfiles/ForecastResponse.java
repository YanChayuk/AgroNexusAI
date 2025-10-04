package com.example.otherfiles;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.Getter;

@Data
@AllArgsConstructor
@Getter
public class ForecastResponse {
    @JsonProperty("country")
    private String country;
    @JsonProperty("crop")
    private String crop;

    @JsonProperty("predictedYield")
    private Float predictedYield;

    @JsonProperty("status")
    private String status;
    @JsonProperty("message")
    private String message;

    public ForecastResponse() {
    }

    public void setPredictedYield(Float predictedYield) {
        this.predictedYield = predictedYield != null ? predictedYield : 0.0f;
    }
}