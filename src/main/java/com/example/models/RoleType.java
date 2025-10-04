package com.example.models;

import org.springframework.security.core.GrantedAuthority;

public enum RoleType implements GrantedAuthority {
    agronomist, administrator;

    @Override
    public String getAuthority() {
        return name();
    }
}