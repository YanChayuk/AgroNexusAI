package com.example.services;

import com.example.models.Country;
import com.example.models.Culture;
import com.example.models.User;
import com.example.models.UserInfo;
import com.example.repositories.CountryRepository;
import com.example.repositories.CultureRepository;
import com.example.repositories.UserInfoRepository;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Slf4j
@RequiredArgsConstructor
public class UserInfoService {
    private final UserInfoRepository userInfoRepository;
    private final CountryRepository countryRepository;
    private final CultureRepository cultureRepository;

    @Transactional
    public boolean saveUserInfo(User user, UserInfo userInfo) {
        userInfo.setUser(user);

        Country country = countryRepository.findById(userInfo.getCountry().getCountryId())
                .orElseThrow(() -> new IllegalArgumentException("Страна не найдена"));
        userInfo.setCountry(country);

        Culture culture = cultureRepository.findById(userInfo.getFavouriteCulture().getCultureId())
                .orElseThrow(() -> new IllegalArgumentException("Культура не найдена"));
        userInfo.setFavouriteCulture(culture);

        userInfoRepository.save(userInfo);
        return true;
    }
    @Transactional
    public void updateUserInfo(User user, UserInfo userInfo) {
        UserInfo existingInfo = userInfoRepository.findByUser(user)
                .orElseThrow(() -> new EntityNotFoundException("UserInfo not found for user: " + user.getEmail()));

        // Обновляем поля
        existingInfo.setLastName(userInfo.getLastName());
        existingInfo.setFirstName(userInfo.getFirstName());
        existingInfo.setMiddleName(userInfo.getMiddleName());
        existingInfo.setCity(userInfo.getCity());
        existingInfo.setOrganization(userInfo.getOrganization());

        // Обновляем страну
        if (userInfo.getCountry() != null) {
            Country country = countryRepository.findByCountryId(userInfo.getCountry().getCountryId())
                    .orElseThrow(() -> new EntityNotFoundException("Country not found"));
            existingInfo.setCountry(country);
        }

        // Обновляем культуру
        if (userInfo.getFavouriteCulture() != null) {
            Culture culture = cultureRepository.findByCultureId(userInfo.getFavouriteCulture().getCultureId())
                    .orElseThrow(() -> new EntityNotFoundException("Culture not found"));
            existingInfo.setFavouriteCulture(culture);
        } else {
            existingInfo.setFavouriteCulture(null);
        }

        userInfoRepository.save(existingInfo);
    }
}