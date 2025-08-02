package com.ecommerce.auth.model;

import com.ecommerce.common.model.BaseEntity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

/**
 * Entity representing user sessions for tracking login/logout activities.
 */
@Entity
@Table(name = "user_sessions")
public class UserSession extends BaseEntity {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @Column(name = "session_token", unique = true, nullable = false)
    private String sessionToken;
    
    @Column(name = "jwt_token", unique = true, nullable = false)
    private String jwtToken;
    
    @Column(name = "refresh_token", unique = true)
    private String refreshToken;
    
    @Column(name = "ip_address")
    private String ipAddress;
    
    @Column(name = "user_agent", length = 500)
    private String userAgent;
    
    @Column(name = "device_info")
    private String deviceInfo;
    
    @Column(name = "is_active", nullable = false)
    private boolean isActive = true;
    
    @Column(name = "expires_at", nullable = false)
    private java.time.LocalDateTime expiresAt;
    
    @Column(name = "last_accessed_at")
    private java.time.LocalDateTime lastAccessedAt;
    
    @Column(name = "logged_out_at")
    private java.time.LocalDateTime loggedOutAt;
    
    // Constructors
    public UserSession() {}
    
    public UserSession(User user, String sessionToken, String ipAddress, String userAgent) {
        this.user = user;
        this.sessionToken = sessionToken;
        this.ipAddress = ipAddress;
        this.userAgent = userAgent;
        this.isActive = true;
        this.expiresAt = java.time.LocalDateTime.now().plusDays(30); // 30 days session
        this.lastAccessedAt = java.time.LocalDateTime.now();
    }
    
    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
    
    public String getSessionToken() { return sessionToken; }
    public void setSessionToken(String sessionToken) { this.sessionToken = sessionToken; }
    
    public String getJwtToken() { return jwtToken; }
    public void setJwtToken(String jwtToken) { this.jwtToken = jwtToken; }
    
    public String getRefreshToken() { return refreshToken; }
    public void setRefreshToken(String refreshToken) { this.refreshToken = refreshToken; }
    
    public String getIpAddress() { return ipAddress; }
    public void setIpAddress(String ipAddress) { this.ipAddress = ipAddress; }
    
    public String getUserAgent() { return userAgent; }
    public void setUserAgent(String userAgent) { this.userAgent = userAgent; }
    
    public String getDeviceInfo() { return deviceInfo; }
    public void setDeviceInfo(String deviceInfo) { this.deviceInfo = deviceInfo; }
    
    public boolean isActive() { return isActive; }
    public void setIsActive(boolean isActive) { this.isActive = isActive; }
    
    public java.time.LocalDateTime getExpiresAt() { return expiresAt; }
    public void setExpiresAt(java.time.LocalDateTime expiresAt) { this.expiresAt = expiresAt; }
    
    public java.time.LocalDateTime getLastAccessedAt() { return lastAccessedAt; }
    public void setLastAccessedAt(java.time.LocalDateTime lastAccessedAt) { this.lastAccessedAt = lastAccessedAt; }
    
    public java.time.LocalDateTime getLoggedOutAt() { return loggedOutAt; }
    public void setLoggedOutAt(java.time.LocalDateTime loggedOutAt) { this.loggedOutAt = loggedOutAt; }
}
