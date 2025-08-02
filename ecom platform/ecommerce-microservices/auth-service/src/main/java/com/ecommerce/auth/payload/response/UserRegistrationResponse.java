package com.ecommerce.auth.payload.response;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Response DTO for user registration.
 */
public class UserRegistrationResponse {
    
    private Long id;
    private String name;
    private String email;
    private String phone;
    private boolean enabled;
    private boolean emailVerified;
    private LocalDateTime createdAt;
    private List<String> roles;
    
    public UserRegistrationResponse() {}
    
    public UserRegistrationResponse(Long id, String name, String email, String phone, 
                                   boolean enabled, boolean emailVerified, 
                                   LocalDateTime createdAt, List<String> roles) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.enabled = enabled;
        this.emailVerified = emailVerified;
        this.createdAt = createdAt;
        this.roles = roles;
    }
    
    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public boolean isEnabled() { return enabled; }
    public void setEnabled(boolean enabled) { this.enabled = enabled; }
    
    public boolean isEmailVerified() { return emailVerified; }
    public void setEmailVerified(boolean emailVerified) { this.emailVerified = emailVerified; }
    
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    
    public List<String> getRoles() { return roles; }
    public void setRoles(List<String> roles) { this.roles = roles; }
}
