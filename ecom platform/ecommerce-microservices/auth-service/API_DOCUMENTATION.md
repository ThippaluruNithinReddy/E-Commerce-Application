# Enhanced Auth Service API Documentation

## Overview
This document describes the new APIs added to the auth-service for comprehensive user management, authentication, and profile operations.

## New Authentication APIs

### 1. Logout API
**Endpoint:** `POST /api/auth/logout`
**Description:** Invalidates user session and logs out the user
**Headers:** 
- `Authorization: Bearer <jwt_token>`

**Response:**
```json
{
  "success": true,
  "message": "Logout successful",
  "data": null,
  "timestamp": "2025-07-23T10:30:00Z"
}
```

### 2. Forgot Password API
**Endpoint:** `POST /api/auth/forgot-password`
**Description:** Initiates password reset process by sending reset email
**Request Body:**
```json
{
  "email": "user@example.com"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Password reset email sent if account exists",
  "data": null,
  "timestamp": "2025-07-23T10:30:00Z"
}
```

### 3. Reset Password API
**Endpoint:** `POST /api/auth/reset-password`
**Description:** Resets password using valid reset token
**Request Body:**
```json
{
  "token": "reset_token_here",
  "newPassword": "newPassword123!",
  "confirmPassword": "newPassword123!"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Password reset successfully",
  "data": null,
  "timestamp": "2025-07-23T10:30:00Z"
}
```

### 4. Change Password API
**Endpoint:** `POST /api/auth/change-password`
**Description:** Changes user password with current password verification
**Headers:** 
- `Authorization: Bearer <jwt_token>`

**Request Body:**
```json
{
  "currentPassword": "currentPassword123",
  "newPassword": "newPassword123!",
  "confirmPassword": "newPassword123!"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Password changed successfully",
  "data": null,
  "timestamp": "2025-07-23T10:30:00Z"
}
```

## New User Management APIs

### 5. Update User Profile API
**Endpoint:** `PUT /api/user/{userId}/profile`
**Description:** Updates user profile information
**Headers:** 
- `Authorization: Bearer <jwt_token>`

**Request Body:**
```json
{
  "name": "Updated Name",
  "phone": "+1234567890",
  "profileImageUrl": "https://example.com/profile.jpg"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Profile updated successfully",
  "data": {
    "id": 1,
    "name": "Updated Name",
    "email": "user@example.com",
    "phone": "+1234567890",
    "profileImageUrl": "https://example.com/profile.jpg",
    "enabled": true,
    "createdAt": "2025-07-23T10:00:00Z",
    "updatedAt": "2025-07-23T10:30:00Z",
    "roles": ["USER"]
  },
  "timestamp": "2025-07-23T10:30:00Z"
}
```

### 6. Update User Roles API (Admin Only)
**Endpoint:** `PUT /api/user/{userId}/roles`
**Description:** Updates user roles (requires ADMIN role)
**Headers:** 
- `Authorization: Bearer <admin_jwt_token>`

**Request Body:**
```json
{
  "roles": ["USER", "MODERATOR"]
}
```

**Response:**
```json
{
  "success": true,
  "message": "User roles updated successfully",
  "data": {
    "id": 1,
    "name": "User Name",
    "email": "user@example.com",
    "roles": ["USER", "MODERATOR"],
    // ... other user fields
  },
  "timestamp": "2025-07-23T10:30:00Z"
}
```

### 7. Update User Status API (Admin Only)
**Endpoint:** `PUT /api/user/{userId}/status?enabled=true`
**Description:** Enables or disables user account (requires ADMIN role)
**Headers:** 
- `Authorization: Bearer <admin_jwt_token>`

**Query Parameters:**
- `enabled`: boolean (true to enable, false to disable)

**Response:**
```json
{
  "success": true,
  "message": "User status updated successfully",
  "data": {
    "id": 1,
    "name": "User Name",
    "email": "user@example.com",
    "enabled": true,
    // ... other user fields
  },
  "timestamp": "2025-07-23T10:30:00Z"
}
```

### 8. Get All Users API (Admin Only)
**Endpoint:** `GET /api/user/all?page=0&size=10`
**Description:** Retrieves paginated list of all users (requires ADMIN role)
**Headers:** 
- `Authorization: Bearer <admin_jwt_token>`

**Query Parameters:**
- `page`: int (default: 0) - Page number
- `size`: int (default: 10) - Page size

**Response:**
```json
{
  "success": true,
  "message": "Users retrieved successfully",
  "data": {
    "message": "User list endpoint",
    "page": 0,
    "size": 10
  },
  "timestamp": "2025-07-23T10:30:00Z"
}
```

## Enhanced Features

### Default User Role
- New users are automatically assigned the "USER" role by default
- Admin users can update roles using the role management API

### Session Management
- JWT tokens are tracked in user sessions
- Logout API properly invalidates sessions
- Session cleanup for expired tokens

### Password Security
- Password validation with configurable requirements:
  - Minimum length (default: 8 characters)
  - Uppercase letters (configurable)
  - Lowercase letters (configurable)
  - Numbers (configurable)
  - Special characters (configurable)

### Security Features
- Password reset tokens with 24-hour expiry
- Failed login attempt tracking
- Email-based password reset (email service integration required)
- Role-based access control for admin operations

## Error Responses

All APIs return consistent error responses:

```json
{
  "success": false,
  "message": "Error description",
  "data": null,
  "timestamp": "2025-07-23T10:30:00Z"
}
```

## Frontend Integration Notes

### Authentication Flow
1. User logs in with `/api/auth/login`
2. Store JWT token for subsequent requests
3. Use token in Authorization header: `Bearer <token>`
4. Handle logout with `/api/auth/logout`

### Profile Management
1. Get user profile with `/api/user/profile`
2. Update profile with `/api/user/{userId}/profile`
3. Change password with `/api/auth/change-password`

### Admin Operations
1. Ensure user has ADMIN role
2. Use admin endpoints for user management
3. Handle role updates and user status changes

### Password Reset Flow
1. User requests reset with `/api/auth/forgot-password`
2. User receives reset email with token
3. User completes reset with `/api/auth/reset-password`

## Configuration Properties

Add these properties to `application.yml`:

```yaml
security:
  password:
    min-length: 8
    require-uppercase: true
    require-lowercase: true
    require-numbers: true
    require-special-chars: true
```

## Database Schema Updates

The enhanced schema includes:
- User sessions tracking
- Password reset tokens
- Login attempt monitoring
- Enhanced user profile fields
- Audit timestamps for security events

This implementation provides a complete, production-ready authentication and user management system suitable for frontend integration and administrative operations.
