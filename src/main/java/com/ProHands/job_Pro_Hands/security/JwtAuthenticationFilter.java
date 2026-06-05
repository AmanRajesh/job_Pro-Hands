package com.ProHands.job_Pro_Hands.security;

import io.jsonwebtoken.Claims;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationToken;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.time.Instant;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@Component
@RequiredArgsConstructor
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtValidator jwtValidator;

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
            throws ServletException, IOException {

        String authHeader = request.getHeader("Authorization");

        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            String token = authHeader.substring(7);

            try {
                Claims claims = jwtValidator.validateAndGetClaims(token);
                String username = claims.getSubject();

                if (username != null && SecurityContextHolder.getContext().getAuthentication() == null) {

                    // Convert timestamps for Spring Security strict standards
                    Map<String, Object> claimsMap = new HashMap<>(claims);
                    fixTimestamp(claimsMap, "iat", claims.getIssuedAt());
                    fixTimestamp(claimsMap, "exp", claims.getExpiration());

                    Jwt jwt = Jwt.withTokenValue(token)
                            .header("alg", "HS256")
                            .claims(c -> c.putAll(claimsMap))
                            .build();

                    // Create the token and set it in the context!
                    JwtAuthenticationToken auth = new JwtAuthenticationToken(jwt, Collections.emptyList(), username);
                    SecurityContextHolder.getContext().setAuthentication(auth);
                }
            } catch (Exception e) {
                // If token is bad, we just let it proceed unauthenticated so Spring Security can block it later
                logger.error("Could not set user authentication in security context", e);
            }
        }

        filterChain.doFilter(request, response);
    }

    private void fixTimestamp(Map<String, Object> claimsMap, String key, Date dateFromClaims) {
        if (dateFromClaims != null) {
            claimsMap.put(key, dateFromClaims.toInstant());
        } else if (claimsMap.containsKey(key)) {
            Object val = claimsMap.get(key);
            if (val instanceof Number n) {
                claimsMap.put(key, Instant.ofEpochSecond(n.longValue()));
            }
        }
    }
}