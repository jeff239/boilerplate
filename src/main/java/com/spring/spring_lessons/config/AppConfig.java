package com.spring.spring_lessons.config;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Classe de configuration générique.
 * - @Configuration: indique à Spring que cette classe contient des définitions de beans.
 * - Vous pourriez y déclarer des beans utilitaires, des customizers, etc.
 */
@Configuration
public class AppConfig {

    /**
     * Exemple de bean métier simple pour montrer la création et l'injection de beans.
     * Ce bean peut être injecté où besoin via @Autowired ou constructeur.
     */
    @Bean
    public Logger appLogger() {
        // Renvoie un logger partagé si besoin (en pratique, on utilise souvent LoggerFactory dans chaque classe)
        return LoggerFactory.getLogger("APP");
    }
}
