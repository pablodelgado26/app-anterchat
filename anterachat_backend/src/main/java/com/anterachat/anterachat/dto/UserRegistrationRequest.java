package com.anterachat.anterachat.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class UserRegistrationRequest {
    @NotBlank(message = "nome é obrigatório")
    @Size(min = 2, max = 50, message = "O nome deve ter entre 2 e 50 caractéres")
    private String firstName;

    @NotBlank(message = "sobrenome é obrigatório")
    @Size(min = 2, max = 50, message = "O sobrenome deve ter entre 2 e 50 caractéres")
    private String lastName;

    @NotBlank(message = "o email é obrigatório")
    @Email(message = "o formato do email é inválido")
    private String email;

    @NotBlank(message = "a senha é obrigatória")
    @Size(min = 6, message = "a senha deve ter no mínimo 6 caractéres")
    // opcional: exigir maiúscula, número, símbolo:
    // @Pattern(regexp = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z]).{8,}$", message = "Senha fraca")
    private String password;

    @NotBlank(message = "a confirmação da senha é obrigatória")
    @Size(min = 6, message = "a confirmação da senha deve ter no mínimo 6 caractéres")
    private String confirmPassword;

    @Pattern(regexp = "^[0-9]{10,15}$", message = "o formato do telefone é inválido")
    private String phone;

    @NotBlank(message = "o nickname é obrigatório")
    @Size(min = 3, max = 15, message = "o nickname deve ter entre 3 e 15 caracteres")
    @Pattern(regexp = "^[a-zA-Z0-9]+$", message = "o nickname deve conter apenas letras ou números")
    private String nickname;
}