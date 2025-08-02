package com.ecommerce.auth.exception;

/**
 * Exception thrown when a user tries to register with an email that already exists.
 */
public class UserAlreadyExistsException extends RuntimeException {
    
    private static final long serialVersionUID = 1L;
    
    public UserAlreadyExistsException(String email) {
        super("User already exists with email: " + email);
    }
    
    public UserAlreadyExistsException(String message, Throwable cause) {
        super(message, cause);
    }
}
