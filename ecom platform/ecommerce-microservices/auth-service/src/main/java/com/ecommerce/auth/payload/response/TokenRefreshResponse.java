package com.ecommerce.auth.payload.response;

/**
 * Response DTO for token refresh operations.
 */
public class TokenRefreshResponse {
    
    private String accessToken;
    private String tokenType = "Bearer";
    private int expiresIn; // in seconds
    
    public TokenRefreshResponse() {}
    
    public TokenRefreshResponse(String accessToken, int expiresIn) {
        this.accessToken = accessToken;
        this.expiresIn = expiresIn;
    }
    
    // Getters and Setters
    public String getAccessToken() { return accessToken; }
    public void setAccessToken(String accessToken) { this.accessToken = accessToken; }
    
    public String getTokenType() { return tokenType; }
    public void setTokenType(String tokenType) { this.tokenType = tokenType; }
    
    public int getExpiresIn() { return expiresIn; }
    public void setExpiresIn(int expiresIn) { this.expiresIn = expiresIn; }
}
