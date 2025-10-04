package com.example.otherfiles;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class ForecastRequest {
    private String country;
    private String crop;
    private Float temperature;
    private Float precipitation;

    public ForecastRequest() {
    }
}