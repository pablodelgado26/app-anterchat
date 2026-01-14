package com.anterachat.anterachat.exceptions;

import java.io.Serial;

public class PasswordAndConfirmationAreDiferentException extends RuntimeException {
    @Serial
	private static final long serialVersionUID = 1L;

	public PasswordAndConfirmationAreDiferentException() {
		super();
	}
}
