package com.spring.spring_lessons.shell;

import com.spring.spring_lessons.mail.MailService;
import lombok.RequiredArgsConstructor;
import org.springframework.shell.command.annotation.Command;
import org.springframework.shell.command.annotation.Option;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.List;

/**
 * Commande Spring Shell d'exemple.
 * - Permet d'envoyer un historique de commandes à un client par email.
 * - Lancez l'app puis utilisez la console Spring Shell (si activée) ou exécutez la commande via tests.
 */
@Component
@Command(command = "order")
@RequiredArgsConstructor
public class OrderShell {

    private final MailService mailService;

    /**
     * Envoie un email avec historique de commandes.
     * Exemple: order send --to user@example.com --customer "Jean" --orders "CMD-1,CMD-2,CMD-3"
     */
    @Command(command = "send")
    public String sendOrderHistory(
            @Option(longNames = "to", required = true) String to,
            @Option(longNames = "customer", required = true) String customer,
            @Option(longNames = "orders", required = true) String ordersCsv
    ) {
        List<String> orders = Arrays.stream(ordersCsv.split(","))
                .map(String::trim)
                .filter(s -> !s.isBlank())
                .toList();
        mailService.sendOrderHistory(to, customer, orders);
        return "Email déclenché vers " + to + " pour " + customer + " (" + orders.size() + " commandes)";
    }
}
