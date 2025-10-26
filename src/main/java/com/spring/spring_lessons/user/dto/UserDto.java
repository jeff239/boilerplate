package com.spring.spring_lessons.user.dto;

import com.spring.spring_lessons.user.User;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO (Data Transfer Object) utilisé pour échanger des données avec l'extérieur (API/JSON).
 * - Evite d'exposer directement l'entité JPA et permet de contrôler le contrat d'API.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserDto {
    private Long id;
    private String fullName;
    private String email;

    /** Mapping entité -> DTO */
    public static UserDto fromEntity(User u) {
        if (u == null) return null;
        return UserDto.builder()
                .id(u.getId())
                .fullName(u.getFullName())
                .email(u.getEmail())
                .build();
    }

    /** Mapping DTO -> entité */
    public User toEntity() {
        return User.builder()
                .id(this.id)
                .fullName(this.fullName)
                .email(this.email)
                .build();
    }
}