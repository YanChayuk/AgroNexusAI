package com.example.repositories;

import com.example.models.User;
import com.example.models.UserInfo;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface UserInfoRepository extends JpaRepository<UserInfo, Integer> {
    Optional<UserInfo> findByUser(User user);
    // Новый метод для загрузки связанных сущностей
    @EntityGraph(attributePaths = {"country", "favouriteCulture"})
    Optional<UserInfo> findWithAssociationsByUser(User user);
    Optional<UserInfo> findByUserEmail(String email);
    // Метод для получения только аватара (оптимизация)
    @Query("SELECT ui.avatarImage FROM UserInfo ui WHERE ui.user.email = :email")
    Optional<String> findAvatarImageByUserEmail(@Param("email") String email);
}
