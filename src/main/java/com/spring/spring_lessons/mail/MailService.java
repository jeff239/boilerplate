package com.spring.spring_lessons.mail;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.core.io.ByteArrayResource;
import org.springframework.mail.MailSender;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;
import org.thymeleaf.TemplateEngine;
import org.thymeleaf.context.Context;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

/**
 * Service d'envoi de mails basé sur JavaMailSender et Thymeleaf.
 * - Si les propriétés SMTP ne sont pas renseignées, l'envoi sera simulé et seulement loggé.
 */
@Service
@RequiredArgsConstructor
public class MailService {

    private static final Logger log = LoggerFactory.getLogger(MailService.class);

    private final JavaMailSender mailSender;
    private final TemplateEngine templateEngine;
    private final PdfService pdfService;

    /**
     * Envoie un email d'historique de commandes avec un PDF en pièce jointe.
     */
    public void sendOrderHistory(String to, String customerName, List<String> orders) {
        // Contenu HTML via Thymeleaf
        Context ctx = new Context();
        ctx.setVariables(Map.of(
                "customerName", customerName,
                "orders", orders
        ));
        String html = templateEngine.process("email/order-history", ctx);

        byte[] pdf = pdfService.buildOrderHistoryPdf(customerName, orders);

        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true, StandardCharsets.UTF_8.name());
            helper.setTo(to);
            helper.setSubject("Votre historique de commandes");
            helper.setText(html, true);
            helper.addAttachment("historique.pdf", new ByteArrayResource(pdf));
            mailSender.send(message);
            log.info("Email envoyé à {} (historique de commandes)", to);
        } catch (Exception ex) {
            // Si une config SMTP manque, on log seulement
            log.warn("SMTP non configuré ou erreur d'envoi. Simulation: envoi à {} avec {} commandes. Cause: {}",
                    to, orders.size(), ex.getMessage());
            log.debug("Contenu HTML:\n{}", html);
        }
    }
}
