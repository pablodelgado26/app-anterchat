package com.anterachat.anterachat.dto;

import lombok.Data;

@Data
public class PasswordConfirmResetRequest {
    private String email;
    private String token;
    private String password;
    private String confirmPassword;
}
