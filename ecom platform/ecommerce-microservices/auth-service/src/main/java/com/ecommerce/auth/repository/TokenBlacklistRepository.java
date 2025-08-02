package com.ecommerce.auth.repository;

import com.ecommerce.auth.model.TokenBlacklist;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface TokenBlacklistRepository extends JpaRepository<TokenBlacklist, Long> {
    Optional<TokenBlacklist> findByTokenId(String tokenId);
    boolean existsByTokenId(String tokenId);
}