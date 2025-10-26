package com.spring.spring_lessons.batch;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.batch.core.Job;
import org.springframework.batch.core.Step;
import org.springframework.batch.core.configuration.annotation.EnableBatchProcessing;
import org.springframework.batch.core.job.builder.JobBuilder;
import org.springframework.batch.core.launch.support.RunIdIncrementer;
import org.springframework.batch.core.repository.JobRepository;
import org.springframework.batch.core.step.builder.StepBuilder;
import org.springframework.batch.repeat.RepeatStatus;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.transaction.PlatformTransactionManager;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Configuration Spring Batch.
 * - @EnableBatchProcessing: active l'infrastructure Batch (JobRepository, etc.).
 * - Expose un Job simple qui lit un fichier CSV et logge le nombre de lignes.
 *   Ici on utilise un Tasklet (unité de travail) pour la simplicité.
 */
@Configuration
@EnableBatchProcessing
public class BatchConfig {

    private static final Logger log = LoggerFactory.getLogger(BatchConfig.class);

    @Bean
    public Step importUsersStep(JobRepository jobRepository, PlatformTransactionManager transactionManager) {
        return new StepBuilder("importUsersStep", jobRepository)
                .tasklet((contribution, chunkContext) -> {
                    String inputFile = (String) chunkContext.getStepContext().getJobParameters().get("inputFile");
                    log.info("Batch started. Reading file: {}", inputFile);
                    AtomicInteger count = new AtomicInteger();
                    try {
                        Files.lines(Path.of(inputFile)).forEach(line -> {
                            // Ici on pourrait parser le CSV et persister les users
                            // Pour la démo, on logge simplement les lignes
                            log.debug("CSV line: {}", line);
                            count.incrementAndGet();
                        });
                    } catch (Exception io) {
                        log.error("Erreur de lecture du fichier {}: {}", inputFile, io.getMessage());
                        throw new RuntimeException(io);
                    }
                    log.info("Batch finished. {} lines processed.", count.get());
                    return RepeatStatus.FINISHED;
                }, transactionManager)
                .build();
    }

    /**
     * Déclare un Job nommé importUsersJob utilisé par le contrôleur API pour démarrer le traitement.
     */
    @Bean
    public Job importUsersJob(JobRepository jobRepository, Step importUsersStep) {
        return new JobBuilder("importUsersJob", jobRepository)
                .incrementer(new RunIdIncrementer())
                .start(importUsersStep)
                .build();
    }
}
