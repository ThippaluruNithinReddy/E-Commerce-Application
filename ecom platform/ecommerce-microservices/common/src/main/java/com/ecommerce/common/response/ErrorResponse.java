package com.ecommerce.common.response;

import java.time.LocalDateTime;
import java.util.Map;

/**
 * Standard error response structure for consistent error handling across microservices.
 */
public class ErrorResponse {
    
    private String code;
    private String message;
    private LocalDateTime timestamp;
    private Map<String, Object> details;
    
    public ErrorResponse() {
        this.timestamp = LocalDateTime.now();
    }
    
    public ErrorResponse(String code, String message) {
        this();
        this.code = code;
        this.message = message;
    }
    
    public ErrorResponse(String code, String message, Map<String, Object> details) {
        this(code, message);
        this.details = details;
    }
    
    public static ErrorResponseBuilder builder() {
        return new ErrorResponseBuilder();
    }
    
    // Getters and setters
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    
    public LocalDateTime getTimestamp() { return timestamp; }
    public void setTimestamp(LocalDateTime timestamp) { this.timestamp = timestamp; }
    
    public Map<String, Object> getDetails() { return details; }
    public void setDetails(Map<String, Object> details) { this.details = details; }
    
    /**
     * Builder pattern for ErrorResponse
     */
    public static class ErrorResponseBuilder {
        private String code;
        private String message;
        private LocalDateTime timestamp;
        private Map<String, Object> details;
        
        public ErrorResponseBuilder code(String code) {
            this.code = code;
            return this;
        }
        
        public ErrorResponseBuilder message(String message) {
            this.message = message;
            return this;
        }
        
        public ErrorResponseBuilder timestamp(LocalDateTime timestamp) {
            this.timestamp = timestamp;
            return this;
        }
        
        public ErrorResponseBuilder details(Map<String, Object> details) {
            this.details = details;
            return this;
        }
        
        public ErrorResponse build() {
            ErrorResponse errorResponse = new ErrorResponse();
            errorResponse.setCode(this.code);
            errorResponse.setMessage(this.message);
            errorResponse.setTimestamp(this.timestamp != null ? this.timestamp : LocalDateTime.now());
            errorResponse.setDetails(this.details);
            return errorResponse;
        }
    }
}
