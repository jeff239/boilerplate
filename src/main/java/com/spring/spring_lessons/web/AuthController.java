package com.spring.spring_lessons.web;

import com.spring.spring_lessons.jwt.JwtService;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

/**
 * Contrôleur d'exemple pour générer et valider des JWT.
 */
@RestController
@RequestMapping("/api/jwt")
@RequiredArgsConstructor
public class AuthController {

    private final JwtService jwtService;

    /** Génère un token pour un sujet (username). */
    @PostMapping
    public Map<String, String> generate(@RequestBody JwtRequest req) {
        String token = jwtService.generateToken(req.getSubject(), Map.of("role", "USER"));
        return Map.of("token", token);
    }

    /** Valide un token et renvoie son sujet. */
    @PostMapping("/validate")
    public Map<String, String> validate(@RequestBody ValidateRequest req) {
        String subject = jwtService.getSubject(req.getToken());
        return Map.of("subject", subject);
    }

    @Data
    public static class JwtRequest { private String subject; }

    @Data
    public static class ValidateRequest { private String token; }
}
