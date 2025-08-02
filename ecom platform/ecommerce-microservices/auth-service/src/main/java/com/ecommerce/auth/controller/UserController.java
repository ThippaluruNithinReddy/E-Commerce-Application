package com.ecommerce.auth.controller;

import java.util.Map;
import java.util.Set;

import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.ecommerce.auth.payload.UserDto;
import com.ecommerce.auth.service.UserService;
import com.ecommerce.common.response.ApiResponse;

import jakarta.validation.Valid;

/**
 * REST Controller for user profile operations.
 */
@RestController
@RequestMapping("/api/user")
public class UserController {

    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    /**
     * Get current authenticated user's profile.
     * 
     * @param user the authenticated user principal
     * @return ResponseEntity with user profile data
     */
    @GetMapping("/profile")
    public ResponseEntity<ApiResponse<Object>> getCurrentUserProfile(@AuthenticationPrincipal Object user) {
        var result = userService.getCurrentUser(user);
        return ResponseEntity.ok(ApiResponse.success("User profile retrieved successfully", result));
    }
    
    /**
     * Get user by ID (admin only).
     * 
     * @param userId the user ID
     * @return ResponseEntity with user data
     */
    @GetMapping("/{userId}")
    public ResponseEntity<ApiResponse<Object>> getUserById(@PathVariable("userId") Long userId) {
        var result = userService.getUserById(userId);
        return ResponseEntity.ok(ApiResponse.success("User retrieved successfully", result));
    }

    /**
     * Update user profile.
     * 
     * @param userId the user ID
     * @param profileData the profile data to update
     * @return ResponseEntity with updated user data
     */
    @PutMapping("/{userId}/profile")
    public ResponseEntity<ApiResponse<Object>> updateProfile(
            @PathVariable("userId") Long userId,
            @Valid @RequestBody Map<String, Object> profileData) {
        try {
            var result = userService.updateUserProfile(userId, profileData);
            return ResponseEntity.ok(ApiResponse.success("Profile updated successfully", result));
        } catch (Exception e) {
            return ResponseEntity.badRequest()
                .body(ApiResponse.error("Failed to update profile: " + e.getMessage(), null));
        }
    }

    /**
     * Update user roles (admin only).
     * 
     * @param userId the user ID
     * @param request the role update request
     * @return ResponseEntity with updated user data
     */
    @PutMapping("/{userId}/roles")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Object>> updateUserRoles(
            @PathVariable("userId") Long userId,
            @Valid @RequestBody Map<String, Set<String>> request) {
        try {
            Set<String> roleNames = request.get("roles");
            var result = userService.updateUserRoles(userId, roleNames);
            return ResponseEntity.ok(ApiResponse.success("User roles updated successfully", result));
        } catch (Exception e) {
            return ResponseEntity.badRequest()
                .body(ApiResponse.error("Failed to update roles: " + e.getMessage(), null));
        }
    }

    /**
     * Enable or disable user account (admin only).
     * 
     * @param userId the user ID
     * @param enabled the enabled status
     * @return ResponseEntity with updated user data
     */
    @PutMapping("/{userId}/status")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Object>> updateUserStatus(
            @PathVariable("userId") Long userId,
            @RequestParam(name = "enabled") boolean enabled) {
        try {
            var result = userService.updateUserStatus(userId, enabled);
            return ResponseEntity.ok(ApiResponse.success("User status updated successfully", result));
        } catch (Exception e) {
            return ResponseEntity.badRequest()
                .body(ApiResponse.error("Failed to update status: " + e.getMessage(), null));
        }
    }

    /**
     * Get all users with pagination (admin only).
     * 
     * @param page the page number (default: 0)
     * @param size the page size (default: 10)
     * @return ResponseEntity with paginated user list
     */
    @GetMapping("/all")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Object>> getAllUsers(
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "10") int size) {
        try {
            Page<UserDto> result = userService.getAllUsers(page, size);

            Map<String, Object> response = Map.of(
                "users", result.getContent(),
                "currentPage", result.getNumber(),
                "totalItems", result.getTotalElements(),
                "totalPages", result.getTotalPages()
            );

            return ResponseEntity.ok(ApiResponse.success("Users retrieved successfully", response));
        } catch (Exception e) {
            return ResponseEntity.badRequest()
                .body(ApiResponse.error("Failed to retrieve users: " + e.getMessage(), null));
        }
    }
}
