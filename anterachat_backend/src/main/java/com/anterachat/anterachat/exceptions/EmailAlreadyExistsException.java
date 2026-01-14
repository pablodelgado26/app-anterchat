package com.anterachat.anterachat.exceptions;

import lombok.Data;

import java.io.Serial;

@Data
public class EmailAlreadyExistsException extends RuntimeException {
    @Serial
	private static final long serialVersionUID = 1L;
	
	private final String email;

    public EmailAlreadyExistsException(String email) {
        super("O email '" + email + "' já está cadastrado.");
        this.email = email;
    }
}