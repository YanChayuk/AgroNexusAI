package com.example.repositories;

import com.example.models.Prediction;
import com.example.models.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.util.List;

public interface PredictionRepository extends JpaRepository<Prediction, Integer> {
    List<Prediction> findByUserOrderByCreatedAtDesc(User user);

    @Query("SELECT p FROM Prediction p JOIN FETCH p.culture JOIN FETCH p.country WHERE p.user = :user ORDER BY p.createdAt DESC")
    List<Prediction> findUserPredictionsWithDetails(@Param("user") User user);

    List<Prediction> findByUserOrderByDateDesc(User user);

    List<Prediction> findTop10ByUserOrderByDateDesc(User user);
}
