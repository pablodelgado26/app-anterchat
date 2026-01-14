package com.anterachat.anterachat.exceptions;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import java.util.Date;
import java.util.List;

@ControllerAdvice
public class AuthExceptionHandler {
    @ExceptionHandler(EmailAlreadyExistsException.class)
    public ResponseEntity<MessageExceptionHandler> handleEmailExists(EmailAlreadyExistsException ex) {
        List<MessageExceptionHandler.FieldAndErrorHandler> errors = List.of(
                new MessageExceptionHandler.FieldAndErrorHandler("email", ex.getEmail()));

        MessageExceptionHandler error = MessageExceptionHandler.builder()
                .timestamp(new Date())
                .status(HttpStatus.BAD_REQUEST.value())
                .message("Erro no cadastro.")
                .errors(errors)
                .build();

        return new ResponseEntity<>(error, HttpStatus.CONFLICT);
    }

    @ExceptionHandler(InvalidPasswordException.class)
    public ResponseEntity<MessageExceptionHandler> handlerInvalidPassword(InvalidPasswordException ex) {
        List<MessageExceptionHandler.FieldAndErrorHandler> errors = List.of(
                new MessageExceptionHandler.FieldAndErrorHandler("password", ex.getMessage()));

        MessageExceptionHandler error = MessageExceptionHandler.builder()
                .timestamp(new Date())
                .status(HttpStatus.BAD_REQUEST.value())
                .message("Erro na validação.")
                .errors(errors)
                .build();

        return new ResponseEntity<>(error, HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(UserNotFoundException.class)
    public ResponseEntity<MessageExceptionHandler> handlerUserNotFound(UserNotFoundException ex) {
        List<MessageExceptionHandler.FieldAndErrorHandler> errors = List.of(
                new MessageExceptionHandler.FieldAndErrorHandler("email", ex.getMessage()));

        MessageExceptionHandler error = MessageExceptionHandler.builder()
                .timestamp(new Date())
                .status(HttpStatus.NOT_FOUND.value())
                .message("Usuário não encontrado.")
                .errors(errors)
                .build();

        return new ResponseEntity<>(error, HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(TokenNotFoundException.class)
    public ResponseEntity<MessageExceptionHandler> handleTokenNotFound(TokenNotFoundException ex) {
        List<MessageExceptionHandler.FieldAndErrorHandler> errors = List.of(
                new MessageExceptionHandler.FieldAndErrorHandler("token", ex.getMessage()));

        MessageExceptionHandler error = MessageExceptionHandler.builder()
                .timestamp(new Date())
                .status(HttpStatus.NOT_FOUND.value())
                .message("Erro ao localizar o token.")
                .errors(errors)
                .build();

        return new ResponseEntity<>(error, HttpStatus.BAD_REQUEST);
    }

    @ExceptionHandler(TokenExpiredException.class)
    public ResponseEntity<MessageExceptionHandler> handleTokenExpired(TokenExpiredException ex) {
        List<MessageExceptionHandler.FieldAndErrorHandler> errors = List.of(
                new MessageExceptionHandler.FieldAndErrorHandler("token", ex.getMessage()));

        MessageExceptionHandler error = MessageExceptionHandler.builder()
                .timestamp(new Date())
                .status(HttpStatus.BAD_REQUEST.value())
                .message("Token expirado.")
                .errors(errors)
                .build();

        return new ResponseEntity<>(error, HttpStatus.NOT_FOUND);
    }

    @ExceptionHandler(TokenInvalidException.class)
    public ResponseEntity<MessageExceptionHandler> handleTokenInvalid(TokenInvalidException ex) {
        List<MessageExceptionHandler.FieldAndErrorHandler> errors = List.of(
                new MessageExceptionHandler.FieldAndErrorHandler("token", ex.getMessage()));

        MessageExceptionHandler error = MessageExceptionHandler.builder()
                .timestamp(new Date())
                .status(HttpStatus.BAD_REQUEST.value())
                .message("Token fornecido é inválido")
                .errors(errors)
                .build();

        return new ResponseEntity<>(error, HttpStatus.BAD_REQUEST);
    }
}