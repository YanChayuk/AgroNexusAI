package com.example.controllers;

import com.example.otherfiles.UserInfoDto;
import com.example.services.UserService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/users")
public class UserApiController {

    private final UserService userService;

    public UserApiController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/info")
    public UserInfoDto getUserInfo(@RequestParam String email) {
        return userService.findByEmail(email)
                .map(user -> new UserInfoDto(
                        user.getEmail(),
                        user.getUserInfo().getAvatarImage(),
                        user.getRole().getRole().name()
                ))
                .orElseThrow(() -> new RuntimeException("User not found"));
    }
}