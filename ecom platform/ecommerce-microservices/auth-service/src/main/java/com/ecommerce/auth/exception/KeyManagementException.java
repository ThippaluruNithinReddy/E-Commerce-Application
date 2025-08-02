package com.ecommerce.auth.exception;

/**
 * Custom exception for key management errors.
 */
public class KeyManagementException extends RuntimeException {
    
    public KeyManagementException(String message) {
        super(message);
    }
    
    public KeyManagementException(String message, Throwable cause) {
        super(message, cause);
    }
}
