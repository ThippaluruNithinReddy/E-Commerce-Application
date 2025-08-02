package com.ecommerce.auth.security;

import java.security.PrivateKey;
import java.security.PublicKey;
import java.time.Instant;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Component;

import com.ecommerce.auth.model.User;
import com.ecommerce.auth.repository.TokenBlacklistRepository;
import com.ecommerce.auth.repository.UserRepository;
import com.ecommerce.auth.service.UserService;
import com.ecommerce.auth.util.JwtConstants;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpServletRequest;

@Component
public class JwtTokenProviderImpl implements JwtTokenProvider {

    private static final Logger logger = LoggerFactory.getLogger(JwtTokenProviderImpl.class);

    private final RsaKeyManager rsaKeyManager;
    private final UserService userService;
    private final UserRepository userRepo;
    private final TokenBlacklistRepository tokenBlacklistRepository;

    private PrivateKey privateKey;
    private PublicKey publicKey;

    @Value("${jwt.expiration}")
    private long accessTokenValidityMs;

    @Value("${jwt.refreshExpirationMs}")
    private long refreshTokenValidityMs;

    public JwtTokenProviderImpl(RsaKeyManager rsaKeyManager, UserService userService, UserRepository userRepo, TokenBlacklistRepository tokenBlacklistRepository) {
        this.rsaKeyManager = rsaKeyManager;
        this.userService = userService;
        this.userRepo = userRepo;
        this.tokenBlacklistRepository = tokenBlacklistRepository;
    }

    @PostConstruct
    public void init() {
        this.privateKey = rsaKeyManager.getPrivateKey();
        this.publicKey = rsaKeyManager.getPublicKey();
    }

    @Override
    public String generateToken(User user) {
        Instant now = Instant.now();
        Instant expiry = now.plusMillis(accessTokenValidityMs);

        String jti = UUID.randomUUID().toString(); // unique token ID

        Set<String> roles = user.getRoles().stream()
                .map(role -> role.getName().name())
                .collect(Collectors.toSet());

        return Jwts.builder()
                .setSubject(user.getEmail())
                .setId(jti)
                .setIssuedAt(Date.from(now))
                .setExpiration(Date.from(expiry))
                .claim(JwtConstants.ROLES, roles)
                .signWith(privateKey, SignatureAlgorithm.RS256)
                .compact();
    }

    @Override
    public String generateRefreshToken(User user) {
        Instant now = Instant.now();
        Instant expiry = now.plusMillis(refreshTokenValidityMs);

        String jti = UUID.randomUUID().toString();

        return Jwts.builder()
                .setSubject(user.getEmail())
                .setId(jti)
                .setIssuedAt(Date.from(now))
                .setExpiration(Date.from(expiry))
                .claim(JwtConstants.TOKEN_TYPE, "refresh")
                .signWith(privateKey, SignatureAlgorithm.RS256)
                .compact();
    }

    @Override
    public boolean validateToken(String token) {
        try {
            Jwts.parserBuilder()
                    .setSigningKey(publicKey)
                    .build()
                    .parseClaimsJws(token);
            return true;
        } catch (JwtException | IllegalArgumentException e) {
            logger.debug("JWT validation failed: {}", e.getMessage());
            return false;
        }
    }

    @Override
    public String resolveToken(HttpServletRequest request) {
        String header = request.getHeader("Authorization");
        if (header != null && header.startsWith("Bearer ")) {
            return header.substring(7);
        }
        return null;
    }

    @Override
    public Authentication getAuthentication(String token) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(publicKey)
                .build()
                .parseClaimsJws(token)
                .getBody();

        String email = claims.getSubject();

        // Use eager fetch for roles to avoid LazyInitializationException
        User user = userRepo.findByEmailWithRoles(email)
                .orElseThrow(() -> new RuntimeException("User not found"));

        CustomUserDetails userDetails = new CustomUserDetails(user);

        return new UsernamePasswordAuthenticationToken(userDetails, null, userDetails.getAuthorities());
    }

    public String getJti(String token) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(publicKey)
                .build()
                .parseClaimsJws(token)
                .getBody();
        return claims.getId();
    }

    public LocalDateTime getExpiry(String token) {
    Date expiryDate = Jwts.parserBuilder()
            .setSigningKey(publicKey)
            .build()
            .parseClaimsJws(token)
            .getBody()
            .getExpiration();

    return expiryDate.toInstant().atZone(java.time.ZoneId.systemDefault()).toLocalDateTime();
    }   

    @Override
    public boolean isTokenRevoked(String jti) {
        return tokenBlacklistRepository.existsByTokenId(jti);
    }
}
