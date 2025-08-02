package com.ecommerce.auth.exception;

/**
 * Exception thrown when a user account is not found.
 */
public class UserNotFoundException extends RuntimeException {
    
    private static final long serialVersionUID = 1L;
    
    public UserNotFoundException(String email) {
        super("User not found with email: " + email);
    }
    
    public UserNotFoundException(Long userId) {
        super("User not found with ID: " + userId);
    }
    
    public UserNotFoundException(String message, Throwable cause) {
        super(message, cause);
    }
}
