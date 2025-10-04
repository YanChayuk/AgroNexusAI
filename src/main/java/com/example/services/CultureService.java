package com.example.services;

import com.example.models.Culture;
import com.example.repositories.CultureRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@Slf4j
@RequiredArgsConstructor
public class CultureService {
    private final CultureRepository cultureRepository;

    public List<Culture> getAllCultures() {
        return cultureRepository.findAll();
    }
}
