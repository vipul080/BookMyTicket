package com.vipul.bookmyticket.auth.internal.dto;

import com.vipul.bookmyticket.auth.internal.User;

public class RegisterResponse {
    private Long id;
    private String name;
    private String email;
    private String createdAt;

    public RegisterResponse from(User user){
        this.id = user.getId();
        this.name = user.getName();
        this.email = user.getEmail();
        this.createdAt = user.getCreatedAt().toString();
        return this;
    }
}
