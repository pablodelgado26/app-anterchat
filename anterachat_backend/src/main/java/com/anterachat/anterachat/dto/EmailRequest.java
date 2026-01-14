package com.anterachat.anterachat.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class EmailRequest {
    @NotBlank(message = "o email não pode ser vazio")
    @Email(message = "o formato do email não é válido")
    private String email;
}