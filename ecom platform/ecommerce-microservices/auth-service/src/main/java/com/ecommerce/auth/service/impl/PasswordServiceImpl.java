package com.ecommerce.auth.service.impl;

import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.Base64;
import java.util.regex.Pattern;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ecommerce.auth.exception.TokenException;
import com.ecommerce.auth.exception.UserNotFoundException;
import com.ecommerce.auth.model.PasswordResetToken;
import com.ecommerce.auth.model.User;
import com.ecommerce.auth.repository.PasswordResetTokenRepository;
import com.ecommerce.auth.repository.UserRepository;
import com.ecommerce.auth.service.PasswordService;

/**
 * Implementation of PasswordService for password-related operations.
 */
@Service
public class PasswordServiceImpl implements PasswordService {

    private final UserRepository userRepository;
    private final PasswordResetTokenRepository passwordResetTokenRepository;
    private final PasswordEncoder passwordEncoder;
    
    @Value("${security.password.min-length:8}")
    private int minPasswordLength;
    
    @Value("${security.password.require-uppercase:true}")
    private boolean requireUppercase;
    
    @Value("${security.password.require-lowercase:true}")
    private boolean requireLowercase;
    
    @Value("${security.password.require-numbers:true}")
    private boolean requireNumbers;
    
    @Value("${security.password.require-special-chars:true}")
    private boolean requireSpecialChars;

    public PasswordServiceImpl(UserRepository userRepository,
                              PasswordResetTokenRepository passwordResetTokenRepository,
                              PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordResetTokenRepository = passwordResetTokenRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    @Transactional
    public boolean initiatePasswordReset(String email) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new UserNotFoundException(email));
        
        // Invalidate any existing reset tokens for this user
        passwordResetTokenRepository.findByUserAndUsedFalse(user)
                .forEach(token -> {
                    token.setUsed(true);
                    passwordResetTokenRepository.save(token);
                });
        
        // Generate new reset token
        PasswordResetToken resetToken = generatePasswordResetToken(user);
        passwordResetTokenRepository.save(resetToken);
        
        // Email service integration would be added here
        // Future enhancement: Send email with reset token to user
        
        return true;
    }

    @Override
    public boolean validatePasswordResetToken(String token) {
        return passwordResetTokenRepository.findByToken(token)
                .map(PasswordResetToken::isValid)
                .orElse(false);
    }

    @Override
    @Transactional
    public boolean resetPassword(String token, String newPassword) {
        if (!isPasswordValid(newPassword)) {
            throw new IllegalArgumentException("Password does not meet security requirements");
        }
        
        PasswordResetToken resetToken = passwordResetTokenRepository.findByToken(token)
                .orElseThrow(() -> TokenException.invalidToken("password reset"));
        
        if (!resetToken.isValid()) {
            throw TokenException.expiredToken("password reset");
        }
        
        User user = resetToken.getUser();
        user.setPassword(passwordEncoder.encode(newPassword));
        user.setPasswordChangedAt(LocalDateTime.now());
        user.setFailedLoginAttempts(0); // Reset failed attempts
        userRepository.save(user);
        
        // Mark token as used
        resetToken.setUsed(true);
        resetToken.setUsedAt(LocalDateTime.now());
        passwordResetTokenRepository.save(resetToken);
        
        return true;
    }

    @Override
    @Transactional
    public boolean changePassword(User user, String currentPassword, String newPassword) {
        if (!passwordEncoder.matches(currentPassword, user.getPassword())) {
            throw new IllegalArgumentException("Current password is incorrect");
        }
        
        if (!isPasswordValid(newPassword)) {
            throw new IllegalArgumentException("New password does not meet security requirements");
        }
        
        user.setPassword(passwordEncoder.encode(newPassword));
        user.setPasswordChangedAt(LocalDateTime.now());
        userRepository.save(user);
        
        return true;
    }

    @Override
    public boolean isPasswordValid(String password) {
        if (password == null || password.length() < minPasswordLength) {
            return false;
        }
        
        if (requireUppercase && !Pattern.compile("[A-Z]").matcher(password).find()) {
            return false;
        }
        
        if (requireLowercase && !Pattern.compile("[a-z]").matcher(password).find()) {
            return false;
        }
        
        if (requireNumbers && !Pattern.compile("\\d").matcher(password).find()) {
            return false;
        }
        
        return !requireSpecialChars || Pattern.compile("[^a-zA-Z0-9]").matcher(password).find();
    }

    @Override
    public PasswordResetToken generatePasswordResetToken(User user) {
        SecureRandom random = new SecureRandom();
        byte[] tokenBytes = new byte[32];
        random.nextBytes(tokenBytes);
        String token = Base64.getUrlEncoder().withoutPadding().encodeToString(tokenBytes);
        
        LocalDateTime expiresAt = LocalDateTime.now().plusHours(24); // 24 hours expiry
        
        return new PasswordResetToken(token, user, expiresAt);
    }
}
