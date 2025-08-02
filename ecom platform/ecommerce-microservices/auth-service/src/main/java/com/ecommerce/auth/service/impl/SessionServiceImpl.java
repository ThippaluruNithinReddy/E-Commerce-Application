package com.ecommerce.auth.service.impl;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ecommerce.auth.model.TokenBlacklist;
import com.ecommerce.auth.model.User;
import com.ecommerce.auth.model.UserSession;
import com.ecommerce.auth.repository.RefreshTokenRepository;
import com.ecommerce.auth.repository.TokenBlacklistRepository;
import com.ecommerce.auth.repository.UserSessionRepository;
import com.ecommerce.auth.security.JwtTokenProviderImpl;
import com.ecommerce.auth.service.SessionService;

/**
 * Implementation of SessionService for session management operations.
 */
@Service
public class SessionServiceImpl implements SessionService {
    private final UserSessionRepository userSessionRepository;
    private final JwtTokenProviderImpl jwtTokenProvider;
    private final TokenBlacklistRepository tokenBlacklistRepository;
    private final RefreshTokenRepository refreshTokenRepository;

    public SessionServiceImpl(UserSessionRepository userSessionRepository, JwtTokenProviderImpl jwtTokenProvider, TokenBlacklistRepository tokenBlacklistRepository, RefreshTokenRepository refreshTokenRepository) {
        this.userSessionRepository = userSessionRepository;
        this.jwtTokenProvider = jwtTokenProvider;
        this.tokenBlacklistRepository = tokenBlacklistRepository;
        this.refreshTokenRepository = refreshTokenRepository;
    }

    @Override
    @Transactional
    public boolean invalidateRefreshToken(String refreshToken) {
        Optional<com.ecommerce.auth.model.RefreshToken> tokenOpt = refreshTokenRepository.findByToken(refreshToken);
        if (tokenOpt.isPresent()) {
            com.ecommerce.auth.model.RefreshToken token = tokenOpt.get();
            token.setRevoked(true);
            refreshTokenRepository.save(token);
            return true;
        }
        return false;
    }



    @Override
    @Transactional
    public UserSession createSession(User user, String jwtToken, String refreshToken, String ipAddress, String userAgent) {
        UserSession session = new UserSession();
        session.setUser(user);
        session.setJwtToken(jwtToken);
        session.setRefreshToken(refreshToken);
        session.setIpAddress(ipAddress);
        session.setUserAgent(userAgent);
        session.setIsActive(true);
        session.setCreatedAt(LocalDateTime.now());
        session.setLastAccessedAt(LocalDateTime.now());
        // Set expiresAt to match access token expiry
        if (jwtToken != null) {
            session.setExpiresAt(jwtTokenProvider.getExpiry(jwtToken));
            // Use JWT ID as session token if available
            String sessionToken = jwtTokenProvider.getJti(jwtToken);
            session.setSessionToken(sessionToken != null ? sessionToken : jwtToken);
        } else {
            // fallback: set to 24 hours from now
            session.setExpiresAt(LocalDateTime.now().plusHours(24));
            session.setSessionToken(java.util.UUID.randomUUID().toString());
        }
        return userSessionRepository.save(session);
    }

    @Override
    @Transactional
    public boolean invalidateSession(String jwtToken) {
        Optional<UserSession> sessionOpt = userSessionRepository.findByJwtTokenAndIsActiveTrue(jwtToken);
        if (sessionOpt.isPresent()) {
            UserSession session = sessionOpt.get();

            // Blacklist token
            String jti = jwtTokenProvider.getJti(jwtToken);
            String username = session.getUser().getEmail(); // or getUsername()
            LocalDateTime expiresAt = jwtTokenProvider.getExpiry(jwtToken); // You’ll add this method below

            TokenBlacklist blacklist = new TokenBlacklist(jti, username, expiresAt);
            tokenBlacklistRepository.save(blacklist);

            // Mark session as inactive
            session.setIsActive(false);
            session.setLoggedOutAt(LocalDateTime.now());
            userSessionRepository.save(session);

            return true;
        }
        return false;
    }


    @Override
    @Transactional
    public boolean invalidateAllUserSessions(User user) {
        List<UserSession> activeSessions = userSessionRepository.findByUserAndIsActiveTrue(user);
        for (UserSession session : activeSessions) {
            session.setIsActive(false);
            session.setLoggedOutAt(LocalDateTime.now());
        }
        userSessionRepository.saveAll(activeSessions);
        return !activeSessions.isEmpty();
    }

    @Override
    public boolean isSessionValid(String jwtToken) {
        return userSessionRepository.findByJwtTokenAndIsActiveTrue(jwtToken).isPresent();
    }

    @Override
    @Transactional
    public void updateLastAccessed(String jwtToken) {
        userSessionRepository.findByJwtTokenAndIsActiveTrue(jwtToken)
                .ifPresent(session -> {
                    session.setLastAccessedAt(LocalDateTime.now());
                    userSessionRepository.save(session);
                });
    }

    @Override
    public List<UserSession> getActiveSessions(User user) {
        return userSessionRepository.findByUserAndIsActiveTrue(user);
    }

    @Override
    @Transactional
    public void cleanupExpiredSessions() {
        LocalDateTime expiryTime = LocalDateTime.now().minusHours(24); // Sessions expire after 24 hours of inactivity
        List<UserSession> expiredSessions = userSessionRepository.findByLastAccessedAtBeforeAndIsActiveTrue(expiryTime);
        for (UserSession session : expiredSessions) {
            session.setIsActive(false);
            session.setLoggedOutAt(LocalDateTime.now());
        }
        userSessionRepository.saveAll(expiredSessions);
    }


}
