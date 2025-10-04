package com.example.services;

import com.example.models.*;
import com.example.repositories.*;
import jakarta.persistence.EntityNotFoundException;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Iterator;
import java.util.List;
import java.util.Optional;

@Service
@Slf4j
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;
    private final UserInfoRepository userInfoRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    @Transactional
    public boolean saveUser(User user) {
        if (userRepository.findByEmail(user.getEmail()).isPresent()) {
            throw new IllegalArgumentException("Пользователь с таким email уже существует");
        }

        user.setPassword(passwordEncoder.encode(user.getPassword()));
        Role agronomistRole = (Role) roleRepository.findByRole(RoleType.agronomist)
                .orElseThrow(() -> new IllegalStateException("Роль агронома не найдена в базе данных"));
        user.setRole(agronomistRole);
        userRepository.save(user);
        return true;
    }
    public List<User> allUsers() {
        return userRepository.findAll();
    }
    public List<User> getAdminsWithInfo() {
        List<User> users = userRepository.findAll();
        users.removeIf(user -> !user.getRole().getRole().equals(RoleType.administrator));
        return users;
    }
    public boolean authenticateUser(String email, String password) {
        User dbUser = userRepository.findByEmail(email)
                .orElseThrow(() -> new BadCredentialsException("User not found"));
        return passwordEncoder.matches(password, dbUser.getPassword());
    }
    public Optional<User> findByEmail(String email) {
        return userRepository.findByEmail(email);
    }
    public boolean userExistsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }
    public User getUserById(Integer id) {
        return userRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("User not found with id: " + id));
    }
    public void updateUser(User user) {
        if (user.getPassword() != null && !user.getPassword().isEmpty()) {
            user.setPassword(passwordEncoder.encode(user.getPassword()));
        }
        userRepository.save(user);
    }
    public void deleteUser(Integer id) {
        // Проверка, что пользователь не удаляет сам себя
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        User currentUser = findByEmail(authentication.getName())
                .orElseThrow(() -> new IllegalStateException("Current user not found"));

        if (currentUser.getUserId().equals(id)) {
            throw new IllegalArgumentException("Cannot delete yourself");
        }

        userRepository.deleteById(id);
    }
    public String getUserAvatar(String email) {
        return userInfoRepository.findByUserEmail(email)
                .map(UserInfo::getAvatarImage)
                .orElse(null);  // Возвращаем null, если аватар не найден
    }
}