package com.spring.spring_lessons.user;

import com.spring.spring_lessons.web.NotFoundException;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Service métier pour la gestion des utilisateurs.
 * - @Service: détecté par Spring et injectable via @Autowired (ou constructeur).
 * - Transactionnel: les opérations d'écriture sont encapsulées dans des transactions.
 * - Interagit avec le repository pour accéder aux données et est appelé par le contrôleur.
 */
@Service
@RequiredArgsConstructor
public class UserService {

    private static final Logger log = LoggerFactory.getLogger(UserService.class);

    private final UserRepository repository;

    /** Création d'un utilisateur. */
    @Transactional
    public User create(User u) {
        log.info("Creating user with email={}", u.getEmail());
        return repository.save(u);
    }

    /** Lecture d'un utilisateur par id. */
    @Transactional(readOnly = true)
    public User getById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new NotFoundException("User not found: " + id));
    }

    /** Liste de tous les utilisateurs. */
    @Transactional(readOnly = true)
    public List<User> getAll() {
        return repository.findAll();
    }

    /** Mise à jour simple (fullName, email) */
    @Transactional
    public User update(Long id, User input) {
        User existing = getById(id);
        existing.setFullName(input.getFullName());
        existing.setEmail(input.getEmail());
        log.debug("Updating user id={}", id);
        return repository.save(existing);
    }

    /** Suppression */
    @Transactional
    public void delete(Long id) {
        if (!repository.existsById(id)) {
            throw new NotFoundException("User not found: " + id);
        }
        log.warn("Deleting user id={}", id);
        repository.deleteById(id);
    }
}