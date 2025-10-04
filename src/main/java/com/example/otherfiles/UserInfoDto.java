package com.example.otherfiles;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class UserInfoDto {
    String email;
    String avatarImage;
    String role;
}
