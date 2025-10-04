package com.example.repositories;

import com.example.models.Feedback;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface FeedbackRepository extends JpaRepository<Feedback, Integer> {
    List<Feedback> findAllByOrderByCreatedAtDesc();

    @Query("SELECT f FROM Feedback f JOIN FETCH f.user u LEFT JOIN FETCH u.userInfo ORDER BY f.createdAt DESC")
    List<Feedback> findAllWithUsers();
}
