package com.ecommerce.auth.controller;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.ecommerce.auth.model.User;
import com.ecommerce.auth.payload.ChangePasswordRequest;
import com.ecommerce.auth.payload.LoginRequest;
import com.ecommerce.auth.payload.PasswordResetRequest;
import com.ecommerce.auth.payload.RefreshTokenRequest;
import com.ecommerce.auth.payload.RegisterRequest;
import com.ecommerce.auth.payload.ResetPasswordRequest;
import com.ecommerce.auth.security.CustomUserDetails;
import com.ecommerce.auth.service.AuthService;
import com.ecommerce.auth.service.PasswordService;
import com.ecommerce.auth.service.SessionService;
import com.ecommerce.common.response.ApiResponse;

import jakarta.validation.Valid;

/**
 * REST Controller for authentication operations.
 * 
 * Provides endpoints for user registration, login, token refresh, logout,
 * and password management operations.
 * All responses follow a consistent API response format for frontend consumption.
 */
@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private static final String PASSWORD_MISMATCH_MESSAGE = "Password confirmation does not match";
    private static final String PASSWORD_MISMATCH_CODE = "PASSWORD_MISMATCH";
    private static final String RESET_EMAIL_MESSAGE = "Password reset email sent if account exists";

    private final AuthService authService;
    private final PasswordService passwordService;
    private final SessionService sessionService;

    public AuthController(AuthService authService, PasswordService passwordService, SessionService sessionService) {
        this.authService = authService;
        this.passwordService = passwordService;
        this.sessionService = sessionService;
    }

    /**
     * Register a new user account.
     * 
     * @param registerRequest the registration request
     * @return ResponseEntity with registration result
     */
    @PostMapping("/register")
    public ResponseEntity<ApiResponse<Object>> register(@Valid @RequestBody RegisterRequest registerRequest) {
        Object result = authService.register(registerRequest);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("User registered successfully", result));
    }

    /**
     * Authenticate user and return JWT tokens.
     * 
     * @param loginRequest the login request
     * @return ResponseEntity with authentication result
     */
    @PostMapping("/login")
    public ResponseEntity<ApiResponse<Object>> login(@Valid @RequestBody LoginRequest loginRequest) {
        Object result = authService.login(loginRequest);
        return ResponseEntity.ok(ApiResponse.success("Login successful", result));
    }

    /**
     * Refresh JWT token using refresh token.
     * 
     * @param refreshTokenRequest the refresh token request
     * @return ResponseEntity with new tokens
     */
    @PostMapping("/refresh")
    public ResponseEntity<ApiResponse<Object>> refreshToken(@Valid @RequestBody RefreshTokenRequest refreshTokenRequest) {
        Object result = authService.refreshToken(refreshTokenRequest.getRefreshToken());
        return ResponseEntity.ok(ApiResponse.success("Token refreshed successfully", result));
    }

    /**
     * Logout user by invalidating tokens.
     * 
     * @param authHeader the authorization header containing JWT token
     * @return ResponseEntity confirming logout
     */
    @PostMapping("/logout")
    public ResponseEntity<ApiResponse<Object>> logout(@RequestHeader("Authorization") String authHeader) {
        try {
            if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                return ResponseEntity.badRequest().body(ApiResponse.error("Invalid Authorization header", null));
            }
            String token = authHeader.substring(7);
            boolean invalidated = sessionService.invalidateSession(token);
            if (invalidated) {
                return ResponseEntity.ok(ApiResponse.success("Logout successful. Token invalidated.", null));
            } else {
                return ResponseEntity.ok(ApiResponse.success("Logout successful. Token was already invalid or not found.", null));
            }
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(ApiResponse.error("Logout failed: " + e.getMessage(), null));
        }
    }

    /**
     * Initiate password reset by sending reset token to user's email.
     * 
     * @param request the password reset request containing email
     * @return ResponseEntity confirming reset initiation
     */
    @PostMapping("/password-reset")
    public ResponseEntity<ApiResponse<Object>> initiatePasswordReset(@Valid @RequestBody PasswordResetRequest request) {
        try {
            passwordService.initiatePasswordReset(request.getEmail());
            return ResponseEntity.ok(ApiResponse.success(RESET_EMAIL_MESSAGE, null));
        } catch (Exception e) {
            // Don't reveal if email exists or not for security
            return ResponseEntity.ok(ApiResponse.success(RESET_EMAIL_MESSAGE, null));
        }
    }

    /**
     * Reset password using reset token.
     * 
     * @param request the reset password request
     * @return ResponseEntity confirming password reset
     */
    @PostMapping("/password-reset/confirm")
    public ResponseEntity<ApiResponse<Object>> resetPassword(@Valid @RequestBody ResetPasswordRequest request) {
        try {
            if (!request.isPasswordConfirmed()) {
                return ResponseEntity.badRequest()
                        .body(ApiResponse.error(PASSWORD_MISMATCH_MESSAGE, PASSWORD_MISMATCH_CODE));
            }

            passwordService.resetPassword(request.getToken(), request.getNewPassword());
            return ResponseEntity.ok(ApiResponse.success("Password reset successful", null));
        } catch (Exception e) {
            return ResponseEntity.badRequest()
                    .body(ApiResponse.error("Invalid or expired reset token", "INVALID_TOKEN"));
        }
    }

    /**
     * Change password for authenticated user.
     * 
     * @param request the change password request
     * @param authentication the authentication object
     * @return ResponseEntity confirming password change
     */
    @PostMapping("/change-password")
    public ResponseEntity<ApiResponse<Object>> changePassword(
            @Valid @RequestBody ChangePasswordRequest request,
            Authentication authentication) {
        try {
            if (!request.isPasswordConfirmed()) {
                return ResponseEntity.badRequest()
                        .body(ApiResponse.error(PASSWORD_MISMATCH_MESSAGE, PASSWORD_MISMATCH_CODE));
            }

            User user = getUserFromAuthentication(authentication);
            passwordService.changePassword(user, request.getCurrentPassword(), request.getNewPassword());
            
            return ResponseEntity.ok(ApiResponse.success("Password changed successfully", null));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest()
                    .body(ApiResponse.error(e.getMessage(), "INVALID_REQUEST"));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(ApiResponse.error("An error occurred while changing password", "INTERNAL_ERROR"));
        }
    }

    /**
     * Helper method to extract user from authentication.
     */
    private User getUserFromAuthentication(Authentication authentication) {
        if (authentication.getPrincipal() instanceof CustomUserDetails userDetails) {
            return userDetails.getUser();
        }
        throw new IllegalArgumentException("Invalid authentication principal");
    }
}
