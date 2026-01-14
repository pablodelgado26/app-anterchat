package com.anterachat.anterachat.controller;

import com.anterachat.anterachat.dto.EmailRequest;
import com.anterachat.anterachat.dto.PasswordConfirmResetRequest;
import com.anterachat.anterachat.dto.SimpleRegisterRequest;
import com.anterachat.anterachat.dto.TokenVerificationRequest;
import com.anterachat.anterachat.dto.UserDataLoggedInResponse;
import com.anterachat.anterachat.dto.UserLoginRequest;
import com.anterachat.anterachat.dto.UserRegistrationRequest;
import com.anterachat.anterachat.model.User;
import com.anterachat.anterachat.service.AuthService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    /**
     * Rora 1: Envia o email e gera/autaliza o token.
     * POST /api/auth/request-token
     */
    @PostMapping("/request-token")
    public ResponseEntity<Map<String, String>> requestToken(@Valid @RequestBody EmailRequest request) {
        String token = authService.requestToken(request.getEmail());

        return ResponseEntity.ok(Map.of(
                "message", "Token gerado e/ou atualizado com sucesso",
                "token", token));
    }

    /**
     * Rota 2: Verifica o email e o token
     * POST /api/auth/verify-token
     */
    @PostMapping("/verify-token")
    public ResponseEntity<String> verifyToken(@Valid @RequestBody TokenVerificationRequest request) {
        boolean isValid = authService.verifyToken(request.getEmail(), request.getToken());

        if (isValid) {
            return ResponseEntity.ok("token válido");
        } else {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("token inválido ou expirado");
        }
    }

    /**
     * Rota 3: Cadastra um novo usuário após a confirmação do email.
     * POST /api/auth/register
     */
    @PostMapping("/register")
    public ResponseEntity<?> registerUser(@Valid @RequestBody UserRegistrationRequest request) {
        User newUser = authService.registerUser(request);
        return ResponseEntity.ok(newUser);
    }

    /**
     * Rota 4: Efetua o login do usuário
     * POST /api/auth/login
     */
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody UserLoginRequest request) {
        UserDataLoggedInResponse userData = authService.login(request.getEmail(), request.getPassword());
        return ResponseEntity.ok(userData);
    }

    /**
     * Rota 5: Solicita o reset da senha do usuário
     * POST /api/auth/reset-password
     */
    @PostMapping("/reset-password")
    public ResponseEntity<String> requestPasswordReset(@Valid @RequestBody EmailRequest request) {
        String token = authService.requestPasswordReset(request.getEmail());
        return ResponseEntity.ok(token);
    }

    /**
     * Rota 6: Confirma o reset da senha do usuário
     * POST /api/auth/confirm-password-reset
     */
    @PostMapping("/confirm-password-reset")
    public ResponseEntity<Boolean> confirmPasswordReset(@Valid @RequestBody PasswordConfirmResetRequest request) {
        boolean isConfirmed = authService.confirmPasswordReset(request.getEmail(), request.getToken(),
                request.getPassword(), request.getConfirmPassword());
        return ResponseEntity.ok(isConfirmed);
    }

    /**
     * Rota 7: Obtém os dados do usuário
     * GET /api/auth/me
     */
    @GetMapping("/me")
    public ResponseEntity<UserDataLoggedInResponse> getLoggedUser(@RequestHeader("Authorization") String authHeader) {
        UserDataLoggedInResponse userData = authService.getLoggedUser(authHeader);
        return ResponseEntity.ok(userData);
    }

    /**
     * Rota 8: Verifica se já existe o email no banco
     * GET /api/auth/email/emailinformado@email.com
     */
    @GetMapping("/email/{email}")
    public ResponseEntity<Boolean> checkEmail(@PathVariable String email) {
    	boolean exists = authService.emailExists(email);
    	return ResponseEntity.ok(exists);
    }

    /**
     * Rota 9: Verifica se já existe o nickname no banco
     * GET /api/auth/nicknamke/algumnnickname
     */
    @GetMapping("/nickname/{nickname}")
    public  ResponseEntity<Boolean> checkNickname(@PathVariable String nickname) {
        boolean exists = authService.nicknameExists(nickname);
        return ResponseEntity.ok(exists);
    }

    /**
     * Rota 10: Registro simplificado (nome, email, senha)
     * POST /api/auth/simple-register
     */
    @PostMapping("/simple-register")
    public ResponseEntity<?> simpleRegister(@Valid @RequestBody SimpleRegisterRequest request) {
        User newUser = authService.simpleRegister(request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(Map.of("message", "Usuário cadastrado com sucesso!", "user", newUser));
    }
}