package com.ecommerce.auth.service;

import java.util.Map;
import java.util.Optional;
import java.util.Set;

import org.springframework.data.domain.Page;

import com.ecommerce.auth.model.User;
import com.ecommerce.auth.payload.UserDto;

/**
 * Service interface for user-related operations.
 */
public interface UserService {
    
    /**
     * Get current authenticated user details.
     * 
     * @param principal the authentication principal
     * @return user details
     */
    Object getCurrentUser(Object principal);
    
    /**
     * Find user by email address.
     * 
     * @param email the email address
     * @return Optional containing user if found
     */
    Optional<User> findByEmail(String email);
    
    /**
     * Get user by ID.
     * 
     * @param userId the user ID
     * @return user details
     */
    Object getUserById(Long userId);
    
    /**
     * Update user profile information.
     * 
     * @param userId the user ID
     * @param updateData the update data
     * @return updated user details
     */
    Object updateUserProfile(Long userId, Object updateData);
    
    /**
     * Enable or disable user account.
     * 
     * @param userId the user ID
     * @param enabled the enabled status
     * @return updated user details
     */
    Object updateUserStatus(Long userId, boolean enabled);
    
    /**
     * Update user profile with detailed information.
     * 
     * @param userId the user ID
     * @param profileData the profile data to update
     * @return updated user details
     */
    Object updateUserProfile(Long userId, Map<String, Object> profileData);
    
    /**
     * Update user roles (admin only).
     * 
     * @param userId the user ID
     * @param roleNames the role names to assign
     * @return updated user details
     */
    Object updateUserRoles(Long userId, Set<String> roleNames);
    
    /**
     * Get all users with pagination (admin only).
     * 
     * @param page the page number
     * @param size the page size
     * @return paginated user list
     */
    Page<UserDto> getAllUsers(int page, int size);
    
    /**
     * Get user profile information.
     * 
     * @param userId the user ID
     * @return user profile details
     */
    Object getUserProfile(Long userId);
}

