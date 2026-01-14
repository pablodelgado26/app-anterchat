package com.anterachat.anterachat.dto;

import lombok.Data;

@Data
public class UserLoginRequest {
    private String email;
    private String password;
}
