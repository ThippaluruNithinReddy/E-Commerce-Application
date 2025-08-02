package com.ecommerce.auth.repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.ecommerce.auth.model.User;
import com.ecommerce.auth.model.UserSession;

@Repository
public interface UserSessionRepository extends JpaRepository<UserSession, Long> {

    Optional<UserSession> findByJwtTokenAndIsActiveTrue(String jwtToken);

    List<UserSession> findByUserAndIsActiveTrue(User user);

    List<UserSession> findByLastAccessedAtBeforeAndIsActiveTrue(LocalDateTime lastAccessedAt);

    @Query("SELECT s FROM UserSession s WHERE s.user = :user ORDER BY s.createdAt DESC")
    List<UserSession> findByUserOrderByCreatedAtDesc(User user);

    void deleteByUser(User user);

    @Query("DELETE FROM UserSession s WHERE s.isActive = false AND s.loggedOutAt < :cutoffDate")
    void deleteInactiveSessionsBefore(LocalDateTime cutoffDate);
}
