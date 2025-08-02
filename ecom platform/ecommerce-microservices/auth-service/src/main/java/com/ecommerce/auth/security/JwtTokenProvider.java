package com.ecommerce.auth.security;

import java.time.LocalDateTime;

import org.springframework.security.core.Authentication;

import com.ecommerce.auth.model.User;

import jakarta.servlet.http.HttpServletRequest;

public interface JwtTokenProvider {
    String generateToken(User user);
    String generateRefreshToken(User user);
    boolean validateToken(String token);
    String resolveToken(HttpServletRequest request);
    Authentication getAuthentication(String token);
    String getJti(String token);
    LocalDateTime getExpiry(String token);
    boolean isTokenRevoked(String jti);
}

