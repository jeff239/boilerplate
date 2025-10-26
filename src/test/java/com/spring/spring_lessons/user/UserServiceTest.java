package com.spring.spring_lessons.user;

import com.spring.spring_lessons.SpringLessonsApplication;
import com.spring.spring_lessons.web.NotFoundException;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentMatchers;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.when;

/**
 * Exemple de test basique avec @SpringBootTest pour un service.
 * - On mocke le repository pour tester la logique du service sans vraie base de données.
 */
@SpringBootTest(classes = {UserService.class})
class UserServiceTest {

    @Autowired
    private UserService service;

    @MockBean
    private UserRepository repository;

    @Test
    void should_get_user_by_id() {
        User u = User.builder().id(1L).fullName("Test User").email("test@example.com").build();
        when(repository.findById(1L)).thenReturn(Optional.of(u));

        User actual = service.getById(1L);
        assertThat(actual.getEmail()).isEqualTo("test@example.com");
    }

    @Test
    void should_throw_not_found_if_missing() {
        when(repository.findById(42L)).thenReturn(Optional.empty());
        assertThrows(NotFoundException.class, () -> service.getById(42L));
    }
}
