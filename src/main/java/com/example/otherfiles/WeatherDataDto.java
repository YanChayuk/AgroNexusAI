package com.example.otherfiles;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class WeatherDataDto {
    private Float temperature;
    private Float precipitation;
}