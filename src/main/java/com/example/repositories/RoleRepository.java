package com.example.repositories;

import com.example.models.Role;
import com.example.models.RoleType;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface RoleRepository extends JpaRepository<Role, Integer> {
    Optional<Object> findByRole(RoleType role);
}
