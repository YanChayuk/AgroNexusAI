package com.example.models;

import lombok.Getter;

@Getter
public enum CultureName {
    WHEAT("Пшеница"),
    CORN("Кукуруза"),
    RYE("Рожь"),
    RICE("Рис"),
    BARLEY("Ячмень"),
    SOY("Соя"),
    RAPESEED("Рапс"),
    BUCKWHEAT("Гречиха"),
    POTATO("Картофель"),
    SUGAR_BEET("Сахарная свекла");

    private final String displayName;

    CultureName(String displayName) {
        this.displayName = displayName;
    }
}