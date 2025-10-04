package com.example.repositories;

import com.example.models.Country;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface CountryRepository extends JpaRepository<Country, Integer> {
    Optional<Country> findByCountryId(Integer id);
    boolean existsByName(String name);
    boolean existsByShortName(String shortName);
    Optional<Country> findByNameContainingIgnoreCase(String name);
}
