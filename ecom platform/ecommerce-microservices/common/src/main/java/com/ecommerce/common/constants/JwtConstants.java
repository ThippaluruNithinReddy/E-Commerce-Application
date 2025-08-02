package com.ecommerce.common.constants;

/**
 * Common JWT constants shared across microservices.
 */
public final class JwtConstants {
    
    private JwtConstants() {
        // Utility class
    }
    
    public static final String ROLES = "roles";
    public static final String TOKEN_TYPE = "token_type";
    public static final String USER_ID = "user_id";
    public static final String ISSUER = "ecommerce-platform";
    public static final String AUTHORIZATION_HEADER = "Authorization";
    public static final String BEARER_PREFIX = "Bearer ";
    
    // Token types
    public static final String ACCESS_TOKEN_TYPE = "access";
    public static final String REFRESH_TOKEN_TYPE = "refresh";
}
