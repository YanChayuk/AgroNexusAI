package com.example.otherfiles;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class RegisterRequest {
    private String email;
    private String password;
    private String lastName;
    private String firstName;
    private String middleName;
    private Integer countryId;
    private String city;
    private String organization;
    private Integer favouriteCultureId;
    private String avatarImage;
    private boolean agreeTerms;
}