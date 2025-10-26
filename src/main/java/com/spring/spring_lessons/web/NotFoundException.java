package com.spring.spring_lessons.web;

/**
 * Exception métier simple pour signifier qu'une ressource n'a pas été trouvée.
 * - Levée par le service lorsqu'un User n'existe pas.
 * - Interceptée par GlobalExceptionHandler pour renvoyer un code HTTP 404.
 */
public class NotFoundException extends RuntimeException {
    public NotFoundException(String message) {
        super(message);
    }
}