package com.ecommerce.auth.service.impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ecommerce.auth.enums.RoleType;
import com.ecommerce.auth.exception.UserNotFoundException;
import com.ecommerce.auth.model.Role;
import com.ecommerce.auth.model.User;
import com.ecommerce.auth.payload.UserDto;
import com.ecommerce.auth.repository.RoleRepository;
import com.ecommerce.auth.repository.UserRepository;
import com.ecommerce.auth.security.CustomUserDetails;
import com.ecommerce.auth.service.UserService;
import com.fasterxml.jackson.databind.ObjectMapper;



/**
 * Implementation of UserService for user-related operations.
 */
@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final ObjectMapper objectMapper;    

    public UserServiceImpl(UserRepository userRepository, RoleRepository roleRepository, ObjectMapper objectMapper) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.objectMapper = objectMapper;
    }

    @Override
    public Object getCurrentUser(Object principal) {
        User user;
        if (principal instanceof CustomUserDetails userDetails) {
            user = userDetails.getUser();
        } else if (principal instanceof String email) {
            user = userRepository.findByEmail(email)
                    .orElseThrow(() -> new UserNotFoundException(email));
        } else {
            throw new IllegalArgumentException("Unsupported principal type: " + principal);
        }
        
        return createUserResponse(user);
    }

    @Override
    public Optional<User> findByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    @Override
    public Object getUserById(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new UserNotFoundException(userId));
        return createUserResponse(user);
    }

    @Override
    public Object updateUserProfile(Long userId, Object updateData) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new UserNotFoundException(userId));
        
        // Implementation for profile update would go here
        // For now, just return current user data
        return createUserResponse(user);
    }

    @Override
    public Object updateUserStatus(Long userId, boolean enabled) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new UserNotFoundException(userId));
        
        user.setEnabled(enabled);
        User savedUser = userRepository.save(user);
        return createUserResponse(savedUser);
    }

    @Override
    @Transactional
    public Object updateUserProfile(Long userId, Map<String, Object> profileData) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new UserNotFoundException(userId));
        
        // Update profile fields
        if (profileData.containsKey("name")) {
            user.setName((String) profileData.get("name"));
        }
        if (profileData.containsKey("phone")) {
            user.setPhone((String) profileData.get("phone"));
        }
        if (profileData.containsKey("profileImageUrl")) {
            user.setProfileImageUrl((String) profileData.get("profileImageUrl"));
        }
        
        User savedUser = userRepository.save(user);
        return createUserResponse(savedUser);
    }

  @Override
@PreAuthorize("hasRole('ADMIN')")
@Transactional
public Object updateUserRoles(Long userId, Set<String> roleNames) {
    User user = userRepository.findById(userId)
            .orElseThrow(() -> new UserNotFoundException(userId));

    Set<Role> roles = new HashSet<>();
    for (String roleName : roleNames) {
        try {
            RoleType roleType = RoleType.valueOf(roleName); // ✅ convert String to enum
            Role role = roleRepository.findByName(roleType)
                    .orElseThrow(() -> new IllegalArgumentException("Role not found: " + roleType));
            roles.add(role);
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("Invalid role: " + roleName);
        }
    }

    user.setRoles(new ArrayList<>(roles));
    User savedUser = userRepository.save(user);
    return createUserResponse(savedUser);
}


   
    @Override
    @PreAuthorize("hasRole('ADMIN')")
    public Page<UserDto> getAllUsers(int page, int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<User> userPage = userRepository.findAll(pageable);

        return userPage.map(user -> {
            // Convert List<Role> to Set<String> of role names
            Set<String> roleNames = user.getRoles().stream()
                .map(role -> role.getName().name()) // Convert RoleType enum to String
                .collect(Collectors.toSet());

            return new UserDto(
                user.getId(),
                user.getName(),
                user.getEmail(),
                user.isEnabled(),
                roleNames
            );
        });
    }


    @Override
    public Object getUserProfile(Long userId) {
        return getUserById(userId);
    }

    /**
     * Creates a standardized user response object.
     */
    private Map<String, Object> createUserResponse(User user) {
        Map<String, Object> response = new HashMap<>();
        response.put("id", user.getId());
        response.put("name", user.getName());
        response.put("email", user.getEmail());
        response.put("phone", user.getPhone());
        response.put("profileImageUrl", user.getProfileImageUrl());
        response.put("enabled", user.isEnabled());
        response.put("createdAt", user.getCreatedAt());
        response.put("updatedAt", user.getUpdatedAt());
        response.put("roles", user.getRoles().stream()
                .map(role -> role.getName().name())
                .toList());
        return response;
    }
}
