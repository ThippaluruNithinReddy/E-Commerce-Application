package com.ecommerce.auth.service;

import com.ecommerce.auth.model.PasswordResetToken;
import com.ecommerce.auth.model.User;

/**
 * Service interface for password-related operations.
 */
public interface PasswordService {
    
    /**
     * Initiates password reset process by generating and sending reset token.
     * 
     * @param email the user's email address
     * @return true if reset email was sent successfully
     */
    boolean initiatePasswordReset(String email);
    
    /**
     * Validates password reset token.
     * 
     * @param token the reset token
     * @return true if token is valid and not expired
     */
    boolean validatePasswordResetToken(String token);
    
    /**
     * Resets user password using valid reset token.
     * 
     * @param token the reset token
     * @param newPassword the new password
     * @return true if password was reset successfully
     */
    boolean resetPassword(String token, String newPassword);
    
    /**
     * Changes user password with current password validation.
     * 
     * @param user the user
     * @param currentPassword the current password
     * @param newPassword the new password
     * @return true if password was changed successfully
     */
    boolean changePassword(User user, String currentPassword, String newPassword);
    
    /**
     * Validates password strength according to policy.
     * 
     * @param password the password to validate
     * @return true if password meets policy requirements
     */
    boolean isPasswordValid(String password);
    
    /**
     * Generates a secure password reset token.
     * 
     * @param user the user for whom to generate token
     * @return the generated token
     */
    PasswordResetToken generatePasswordResetToken(User user);
}
