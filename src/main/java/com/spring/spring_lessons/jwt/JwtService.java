package com.spring.spring_lessons.jwt;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.time.Instant;
import java.util.Date;
import java.util.Map;

/**
 * Service utilitaire pour générer et valider des JWT avec la librairie jjwt.
 * - Injecté où nécessaire (ex: contrôleur d'authentification).
 */
@Service
public class JwtService {

    // Clé secrète en Base64 (configurable via application.properties)
    private final SecretKey secretKey;

    // ttl en secondes
    private final long ttlSeconds;

    public JwtService(
            @Value("${app.security.jwt.secret:VGhpcy1pcy1hLURFTU8tc2VjcmV0LWZvci1KSlcuLi4=}") String base64Secret,
            @Value("${app.security.jwt.ttl-seconds:3600}") long ttlSeconds
    ) {
        this.secretKey = Keys.hmacShaKeyFor(Decoders.BASE64.decode(base64Secret));
        this.ttlSeconds = ttlSeconds;
    }

    /** Génère un token pour un "username". */
    public String generateToken(String username, Map<String, Object> claims) {
        Instant now = Instant.now();
        return Jwts.builder()
                .setSubject(username)
                .addClaims(claims)
                .setIssuedAt(Date.from(now))
                .setExpiration(Date.from(now.plusSeconds(ttlSeconds)))
                .signWith(secretKey, SignatureAlgorithm.HS256)
                .compact();
    }

    /** Retourne le sujet (username) si token valide, sinon lève une exception jjwt. */
    public String getSubject(String token) {
        return Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody()
                .getSubject();
    }
}
