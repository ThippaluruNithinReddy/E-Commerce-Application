package com.ecommerce.auth.security;

import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.util.List;
import java.util.Map;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import com.ecommerce.auth.util.PemUtils;

import jakarta.annotation.PostConstruct;

@Component
public class RsaKeyManager {

    private static final String DEFAULT_KEY_ID = "authorization";
    private static final String PUBLIC_KEY_COLUMN = "public_key";
    private static final String PRIVATE_KEY_COLUMN = "private_key";

    private final JdbcTemplate jdbcTemplate;
    private RSAPublicKey publicKey;
    private RSAPrivateKey privateKey;

    public RsaKeyManager(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @PostConstruct
    public void init() throws Exception {
        var result = fetchKeyFromDB(DEFAULT_KEY_ID);
        if (!result.isEmpty()) {
            this.publicKey = (RSAPublicKey) PemUtils.getPublicKeyFromPem(result.get(PUBLIC_KEY_COLUMN));
            this.privateKey = (RSAPrivateKey) PemUtils.getPrivateKeyFromPem(result.get(PRIVATE_KEY_COLUMN));
        } else {
            generateAndStoreNewKeyPair(DEFAULT_KEY_ID);
        }
    }

    private Map<String, String> fetchKeyFromDB(String keyId) {
        List<Map<String, Object>> result = jdbcTemplate.queryForList(
                "SELECT public_key, private_key FROM rsa_keys WHERE key_id = ? LIMIT 1", keyId
        );

        if (!result.isEmpty()) {
            Map<String, Object> row = result.get(0);
            return Map.of(
                    PUBLIC_KEY_COLUMN, (String) row.get(PUBLIC_KEY_COLUMN),
                    PRIVATE_KEY_COLUMN, (String) row.get(PRIVATE_KEY_COLUMN)
            );
        }

        return Map.of(); // Return empty map instead of null
    }

    private void generateAndStoreNewKeyPair(String keyId) throws Exception {
        KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
        generator.initialize(2048);
        KeyPair pair = generator.generateKeyPair();

        String publicPem = PemUtils.encodePublicKeyToPem(pair.getPublic());
        String privatePem = PemUtils.encodePrivateKeyToPem(pair.getPrivate());

        jdbcTemplate.update(
                "INSERT INTO rsa_keys (key_id, public_key, private_key) VALUES (?, ?, ?)",
                keyId, publicPem, privatePem
        );

        this.publicKey = (RSAPublicKey) pair.getPublic();
        this.privateKey = (RSAPrivateKey) pair.getPrivate();
    }

    public RSAPublicKey getPublicKey() {
        return publicKey;
    }

    public RSAPrivateKey getPrivateKey() {
        return privateKey;
    }
}
