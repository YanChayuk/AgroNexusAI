package com.example.repositories;

import com.example.models.Culture;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface CultureRepository extends JpaRepository<Culture, Integer> {;
    Optional<Culture> findByCultureId(Integer id);

    Optional<Culture> findByName(String crop);
}
