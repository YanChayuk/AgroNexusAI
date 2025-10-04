package com.example.services;

import com.example.models.Country;
import com.example.models.User;
import com.example.repositories.CountryRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@Slf4j
@RequiredArgsConstructor
public class CountryService {
    private final CountryRepository countryRepository;

    public List<Country> getAllCountries() {
        return countryRepository.findAll();
    }
    public Optional<Country> findCountryByName(String name) {
        return countryRepository.findByNameContainingIgnoreCase(name);
    }
}
