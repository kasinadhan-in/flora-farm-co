
package com.florafarm.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.florafarm.entity.User;
import com.florafarm.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(
            @RequestParam String fullName,
            @RequestParam String username,
            @RequestParam String email,
            @RequestParam String phone,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            RedirectAttributes redirectAttributes) {

        try {
            fullName = fullName.trim();
            username = username.trim();
            email = email.trim();
            phone = phone.trim();

            if (fullName.isEmpty() || username.isEmpty()
                    || email.isEmpty() || phone.isEmpty()
                    || password.isEmpty()) {
                throw new IllegalArgumentException(
                        "Please complete all fields.");
            }

            if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
                throw new IllegalArgumentException(
                        "Please enter a valid email address.");
            }

            if (!phone.matches("[0-9]{10,15}")) {
                throw new IllegalArgumentException(
                        "Enter a valid phone number (10 to 15 digits).");
            }

            if (password.length() < 8) {
                throw new IllegalArgumentException(
                        "Password must contain at least 8 characters.");
            }

            if (!password.equals(confirmPassword)) {
                throw new IllegalArgumentException(
                        "Passwords do not match.");
            }

            userService.registerCustomer(
                    fullName, username, email, phone, password);

            redirectAttributes.addFlashAttribute(
                    "success", "Registration successful. Please log in.");

            return "redirect:/login";

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/register";
        }
    }

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam String username,
            @RequestParam String password,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        try {
            User user = userService.login(username.trim(), password);

            session.setAttribute("loggedInUserId", user.getUserId());
            session.setAttribute("loggedInUserName", user.getFullName());
            session.setAttribute("loggedInUserType",
                    user.getAccountType().name());

            if (user.getAccountType() == User.AccountType.FARMER) {
    return "redirect:/farmer/dashboard";
}

return "redirect:/";

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/login";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session,
                         RedirectAttributes redirectAttributes) {

        session.invalidate();

        redirectAttributes.addFlashAttribute(
                "success", "You have been logged out.");

        return "redirect:/login";
    }
}
