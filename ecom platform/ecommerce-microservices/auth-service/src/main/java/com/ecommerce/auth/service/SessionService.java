package com.ecommerce.auth.service;

import java.util.List;

import com.ecommerce.auth.model.User;
import com.ecommerce.auth.model.UserSession;

/**
 * Service interface for session management operations.
 */
public interface SessionService {

    /**
     * Creates a new user session.
     *
     * @param user the user
     * @param jwtToken the JWT token
     * @param refreshToken the refresh token
     * @param ipAddress the client IP address
     * @param userAgent the client user agent
     * @return the created session
     */
    UserSession createSession(User user, String jwtToken, String refreshToken, String ipAddress, String userAgent);

    /**
     * Invalidates (deletes/revokes) a refresh token.
     *
     * @param refreshToken the refresh token to invalidate
     * @return true if token was invalidated
     */
    boolean invalidateRefreshToken(String refreshToken);

    /**
     * Invalidates a session by JWT token.
     *
     * @param jwtToken the JWT token
     * @return true if session was invalidated
     */
    boolean invalidateSession(String jwtToken);

    /**
     * Invalidates all active sessions for a user.
     *
     * @param user the user
     * @return true if sessions were invalidated
     */
    boolean invalidateAllUserSessions(User user);

    /**
     * Checks if a session is valid.
     *
     * @param jwtToken the JWT token
     * @return true if session is valid
     */
    boolean isSessionValid(String jwtToken);

    /**
     * Updates the last accessed time of a session.
     *
     * @param jwtToken the JWT token
     */
    void updateLastAccessed(String jwtToken);

    /**
     * Gets all active sessions for a user.
     *
     * @param user the user
     * @return list of active sessions
     */
    List<UserSession> getActiveSessions(User user);

    /**
     * Cleans up expired sessions.
     */
    void cleanupExpiredSessions();


}
