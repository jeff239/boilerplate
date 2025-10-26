package com.spring.spring_lessons.user;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * Repository (accès aux données) pour l'entité User.
 * - Etend JpaRepository: Spring Data génère automatiquement l'implémentation (CRUD, pagination, etc.).
 * - @Repository permet à Spring de détecter et d'injecter ce composant dans les services.
 */
@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByEmail(String email);
}
