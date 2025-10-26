package com.spring.spring_lessons.web;

import com.spring.spring_lessons.user.User;
import com.spring.spring_lessons.user.UserService;
import com.spring.spring_lessons.user.dto.UserDto;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.batch.core.Job;
import org.springframework.batch.core.JobParameters;
import org.springframework.batch.core.JobParametersBuilder;
import org.springframework.batch.core.launch.JobLauncher;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Contrôleur REST: expose l'API HTTP.
 * - @RestController combine @Controller + @ResponseBody (retour JSON par défaut).
 * - Injecte UserService pour la logique métier.
 * - Offre un endpoint d'upload qui démarre un Job Spring Batch en arrière-plan.
 */
@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class ApiController {

    private static final Logger log = LoggerFactory.getLogger(ApiController.class);

    private final UserService service;

    // Batch
    private final JobLauncher jobLauncher;
    private final Job importUsersJob;

    @GetMapping
    public List<UserDto> findAll() {
        return service.getAll().stream().map(UserDto::fromEntity).collect(Collectors.toList());
    }

    @GetMapping("/{id}")
    public UserDto findById(@PathVariable Long id) {
        return UserDto.fromEntity(service.getById(id));
    }

    @PostMapping
    public UserDto create(@Validated @RequestBody UserDto dto) {
        User saved = service.create(dto.toEntity());
        return UserDto.fromEntity(saved);
    }

    @PutMapping("/{id}")
    public UserDto update(@PathVariable Long id, @Validated @RequestBody UserDto dto) {
        User updated = service.update(id, dto.toEntity());
        return UserDto.fromEntity(updated);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }

    /**
     * Upload d'un fichier CSV et démarrage d'un job Spring Batch en arrière plan.
     */
    @PostMapping("/upload")
    public ResponseEntity<String> upload(@RequestParam("file") MultipartFile file) throws Exception {
        if (file.isEmpty()) {
            return ResponseEntity.badRequest().body("Fichier vide");
        }
        // Sauvegarde temporaire du fichier pour le job
        Path temp = Files.createTempFile("upload-", ".csv");
        try {
            Files.write(temp, file.getBytes());
        } catch (IOException e) {
            throw new RuntimeException("Impossible d'écrire le fichier", e);
        }
        JobParameters params = new JobParametersBuilder()
                .addString("inputFile", temp.toAbsolutePath().toString())
                .addLong("ts", Instant.now().toEpochMilli())
                .toJobParameters();
        jobLauncher.run(importUsersJob, params);
        log.info("Job Spring Batch démarré pour le fichier {}", temp);
        return ResponseEntity.accepted().body("Traitement démarré");
    }
}
