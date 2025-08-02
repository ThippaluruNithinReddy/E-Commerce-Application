package com.ecommerce.auth.service;

import com.ecommerce.auth.payload.LoginRequest;
import com.ecommerce.auth.payload.RegisterRequest;
import java.util.Map;

public interface AuthService {
    Map<String, Object> register(RegisterRequest request);
    Map<String, Object> login(LoginRequest request);
    Map<String, Object> refreshToken(String refreshToken);
}