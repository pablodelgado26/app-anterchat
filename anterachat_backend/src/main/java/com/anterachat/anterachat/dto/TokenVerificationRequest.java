package com.anterachat.anterachat.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class TokenVerificationRequest {
    @NotBlank(message = "o mail não pode ser vazio")
    @Email(message = "o formato do email é inválido")
    private String email;

    @NotBlank(message = "o token não pode ser vazio")
    private String token;
}