package com.ecommerce.auth.util;

import java.security.KeyFactory;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.spec.X509EncodedKeySpec;
import java.security.spec.PKCS8EncodedKeySpec;
import java.util.Base64;

public class PemUtils {

    // -------------------------
    // Decode PEM → Public Key
    // -------------------------
    public static PublicKey getPublicKeyFromPem(String pem) throws Exception {
        String cleaned = pem
                .replace("-----BEGIN PUBLIC KEY-----", "")
                .replace("-----END PUBLIC KEY-----", "")
                .replaceAll("\\s", "");

        byte[] decoded = Base64.getDecoder().decode(cleaned);
        X509EncodedKeySpec spec = new X509EncodedKeySpec(decoded);
        KeyFactory factory = KeyFactory.getInstance("RSA");
        return factory.generatePublic(spec);
    }

    // -------------------------
    // Decode PEM → Private Key
    // -------------------------
    public static PrivateKey getPrivateKeyFromPem(String pem) throws Exception {
        String cleaned = pem
                .replace("-----BEGIN PRIVATE KEY-----", "")
                .replace("-----END PRIVATE KEY-----", "")
                .replaceAll("\\s", "");

        byte[] decoded = Base64.getDecoder().decode(cleaned);
        PKCS8EncodedKeySpec spec = new PKCS8EncodedKeySpec(decoded);
        KeyFactory factory = KeyFactory.getInstance("RSA");
        return factory.generatePrivate(spec);
    }

    // -------------------------
    // Encode Public Key → PEM
    // -------------------------
    public static String encodePublicKeyToPem(PublicKey publicKey) {
        String base64 = Base64.getEncoder().encodeToString(publicKey.getEncoded());
        return "-----BEGIN PUBLIC KEY-----\n" + wrap(base64) + "\n-----END PUBLIC KEY-----";
    }

    // -------------------------
    // Encode Private Key → PEM
    // -------------------------
    public static String encodePrivateKeyToPem(PrivateKey privateKey) {
        String base64 = Base64.getEncoder().encodeToString(privateKey.getEncoded());
        return "-----BEGIN PRIVATE KEY-----\n" + wrap(base64) + "\n-----END PRIVATE KEY-----";
    }

    // -------------------------
    // Helper: Wrap base64 in 64-char lines
    // -------------------------
    private static String wrap(String base64) {
        StringBuilder wrapped = new StringBuilder();
        int index = 0;
        while (index < base64.length()) {
            wrapped.append(base64, index, Math.min(index + 64, base64.length())).append("\n");
            index += 64;
        }
        return wrapped.toString().trim();
    }
}
