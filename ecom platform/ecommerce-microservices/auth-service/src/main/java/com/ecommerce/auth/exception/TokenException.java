package com.ecommerce.auth.exception;

/**
 * Exception thrown when token-related operations fail.
 */
public class TokenException extends RuntimeException {
    
    private static final long serialVersionUID = 1L;
    
    private final String tokenType;
    
    public TokenException(String message, String tokenType) {
        super(message);
        this.tokenType = tokenType;
    }
    
    public TokenException(String message, String tokenType, Throwable cause) {
        super(message, cause);
        this.tokenType = tokenType;
    }
    
    public String getTokenType() {
        return tokenType;
    }
    
    public static TokenException invalidToken(String tokenType) {
        return new TokenException("Invalid " + tokenType + " token", tokenType);
    }
    
    public static TokenException expiredToken(String tokenType) {
        return new TokenException(tokenType + " token has expired", tokenType);
    }
    
    public static TokenException revokedToken(String tokenType) {
        return new TokenException(tokenType + " token has been revoked", tokenType);
    }
}
