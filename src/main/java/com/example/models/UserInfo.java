package com.example.models;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;

@Entity
@Table(name = "user_info")
@Builder
@AllArgsConstructor
public class UserInfo {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_info_id")
    private Integer userInfoId;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id", referencedColumnName = "user_id")
    private User user;

    @Column(name = "last_name", nullable = false)
    private String lastName;

    @Column(name = "first_name", nullable = false)
    private String firstName;

    @Column(name = "middle_name")
    private String middleName;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "country_id", referencedColumnName = "country_id")
    private Country country;

    @Column(name = "city")
    private String city;

    @Column(name = "organization", nullable = false)
    private String organization;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "favourite_culture_id", referencedColumnName = "culture_id")
    private Culture favouriteCulture;

    @Column(name = "avatar_image")
    private String avatarImage;

    public UserInfo() {
    }

    public Integer getUserInfoId() {
        return userInfoId;
    }
    public void setUserInfoId(Integer userInfoId) {
        this.userInfoId = userInfoId;
    }

    public User getUser() {
        return user;
    }
    public void setUser(User user) {
        this.user = user;
    }

    public String getLastName() {
        return lastName;
    }
    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getFirstName() {
        return firstName;
    }
    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getMiddleName() {
        return middleName;
    }
    public void setMiddleName(String middleName) {
        this.middleName = middleName;
    }

    public Country getCountry() {
        return country;
    }
    public void setCountry(Country country) {
        this.country = country;
    }

    public String getCity() {
        return city;
    }
    public void setCity(String city) {
        this.city = city;
    }

    public String getOrganization() {
        return organization;
    }
    public void setOrganization(String organization) {
        this.organization = organization;
    }

    public Culture getFavouriteCulture() {
        return favouriteCulture;
    }
    public void setFavouriteCulture(Culture favouriteCulture) {
        this.favouriteCulture = favouriteCulture;
    }

    public String getAvatarImage() {
        return this.avatarImage != null ?
                this.avatarImage :
                "https://e7.pngegg.com/pngimages/961/651/png-clipart-iron-man-digital-art-iron-man-logo-necktie.png";
    }
    public void setAvatarImage(String avatarImage) {
        this.avatarImage = avatarImage;
    }
}