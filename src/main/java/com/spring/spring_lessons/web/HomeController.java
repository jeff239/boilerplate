package com.spring.spring_lessons.web;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * Contrôleur MVC classique pour servir une page Thymeleaf.
 * - @Controller retourne le nom d'un template (src/main/resources/templates).
 */
@Controller
public class HomeController {

    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("message", "Bienvenue sur Spring Lessons!");
        return "index"; // rend templates/index.html
    }
}
