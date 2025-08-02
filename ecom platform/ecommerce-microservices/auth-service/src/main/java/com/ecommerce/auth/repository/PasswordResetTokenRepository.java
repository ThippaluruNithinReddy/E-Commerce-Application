package com.ecommerce.auth.repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.ecommerce.auth.model.PasswordResetToken;
import com.ecommerce.auth.model.User;

@Repository
public interface PasswordResetTokenRepository extends JpaRepository<PasswordResetToken, Long> {

    Optional<PasswordResetToken> findByToken(String token);

    List<PasswordResetToken> findByUserAndUsedFalse(User user);

    @Query("SELECT p FROM PasswordResetToken p WHERE p.user = :user AND p.used = false ORDER BY p.createdAt DESC")
    List<PasswordResetToken> findActiveTokensByUser(User user);

    @Query("DELETE FROM PasswordResetToken p WHERE p.expiresAt < :now")
    void deleteExpiredTokens(LocalDateTime now);

    void deleteByUser(User user);
}
