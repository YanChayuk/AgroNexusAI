package com.example.otherfiles;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class ForecastRequestDto {
    private Integer countryId;    // ID страны из БД
    private Integer cultureId;   // ID культуры из БД
    private Integer year;        // Год прогнозирования
}