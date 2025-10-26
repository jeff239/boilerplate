package com.spring.spring_lessons.security;

import jakarta.servlet.http.HttpServletResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.AuthenticationEntryPoint;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

/**
 * Configuration Spring Security.
 * - Déclare une chaîne de filtres (SecurityFilterChain) avec HTTP stateless et filtre JWT.
 * - Ouvre certaines routes (page d'accueil, ressources statiques, endpoints JWT) et protège le reste.
 * - Fournit un AuthenticationEntryPoint qui renvoie un 401 JSON en cas d'accès non authentifié.
 */
@Configuration
@EnableMethodSecurity
public class SecurityConfig {

    private static final Logger log = LoggerFactory.getLogger(SecurityConfig.class);

    @Bean
    public AuthenticationEntryPoint restAuthenticationEntryPoint() {
        return (request, response, authException) -> {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.setContentType("application/json");
            String path = request.getRequestURI();
            String body = "{\"error\":\"unauthorized\",\"message\":\"Authentication required\",\"path\":\"" + path + "\"}";
            response.getWriter().write(body);
        };
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http, JwtAuthFilter jwtAuthFilter,
                                           AuthenticationEntryPoint restAuthenticationEntryPoint) throws Exception {
        http
            // Pas de session: API stateless avec JWT
            .sessionManagement(sm -> sm.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            // CSRF inutile pour API stateless (gênant pour POST/PUT en tests)
            .csrf(csrf -> csrf.disable())
            // Gestion des exceptions
            .exceptionHandling(e -> e.authenticationEntryPoint(restAuthenticationEntryPoint))
            // Autorisations par route
            .authorizeHttpRequests(auth -> auth
                // Ressources publiques
                .requestMatchers("/", "/index", "/css/**", "/js/**", "/images/**").permitAll()
                // Endpoints d'auth JWT publics pour obtenir/valider un token
                .requestMatchers("/api/jwt/**").permitAll()
                // Actuator si présent (non installé ici)
                // .requestMatchers("/actuator/**").permitAll()
                // Tout le reste nécessite une authentification
                .anyRequest().authenticated()
            )
            // Ajoute notre filtre JWT avant le filtre d'auth standard
            .addFilterBefore(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class);

        return http.build();
    }
}
