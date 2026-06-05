package com.ProHands.job_Pro_Hands.security;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.Map;
import java.util.Objects;

@Component
@Slf4j
public class JwtValidator {

    // Pulls the secret key from your application.properties / application.yml
    @Value("${app.jwt.secret-key}")
    private String secretKey;

    // Allows you to bypass security during local testing if needed
    @Value("${app.security.disabled:false}")
    private boolean securityDisabled;

    private final ObjectMapper objectMapper = new ObjectMapper();

    public Claims validateAndGetClaims(String token) {
        try {
            if (securityDisabled) {
                log.warn("Security is disabled. Extracting claims without verifying JWT signature.");
                String[] splitToken = token.split("\\.");
                if (splitToken.length > 1) {
                    String payload = new String(Base64.getUrlDecoder().decode(splitToken[1]), StandardCharsets.UTF_8);
                    Map<String, Object> claimsMap = objectMapper.readValue(payload, new TypeReference<Map<String, Object>>() {});
                    return Jwts.claims().add(claimsMap).build();
                } else {
                    throw new BadCredentialsException("Invalid token format");
                }
            }

            // This uses the new JJWT 0.12.5 syntax to securely parse and verify the token
            var jws = Jwts.parser()
                    .verifyWith(getSigningKey())
                    .build()
                    .parseSignedClaims(token);

            if (!Objects.equals("HS256", jws.getHeader().getAlgorithm())) {
                log.error("Invalid JWT algorithm: expected HS256, got {}", jws.getHeader().getAlgorithm());
                throw new BadCredentialsException("Invalid JWT algorithm");
            }

            return jws.getPayload();

        } catch (JwtException | IllegalArgumentException e) {
            log.error("Invalid JWT token: {}", e.getMessage());
            throw new BadCredentialsException("Invalid JWT token");
        } catch (Exception ex) {
            log.error("Error processing JWT token", ex);
            throw new BadCredentialsException("Error processing JWT token");
        }
    }

    private SecretKey getSigningKey() {
        byte[] keyBytes = secretKey.getBytes(StandardCharsets.UTF_8);
        return Keys.hmacShaKeyFor(keyBytes);
    }
}