package com.spring.spring_lessons.user;

import jakarta.persistence.*;
import lombok.*;

/**
 * Entity (modèle de données) représentant un utilisateur.
 * - @Entity: rend la classe gérée par JPA/Hibernate et mappée à une table SQL.
 * - Spring Data JPA utilisera cette entité pour persister les données via le UserRepository.
 * - Elle est utilisée par le service (UserService) et exposée par le contrôleur (ApiController).
 */
@Entity
@Table(name = "users")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class User {

    /**
     * Identifiant technique auto-généré par la base (clé primaire).
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Nom complet de l'utilisateur. */
    @Column(nullable = false)
    private String fullName;

    /** Email unique de l'utilisateur. */
    @Column(nullable = false, unique = true)
    private String email;
}
