package com.vikas.urlshortener.controller;

import java.io.IOException;
import java.security.Principal;
import java.time.LocalDateTime;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.vikas.urlshortener.entity.Url;
import com.vikas.urlshortener.entity.User;
import com.vikas.urlshortener.service.UrlService;
import com.vikas.urlshortener.service.UserService;

import jakarta.servlet.http.HttpServletResponse;

@Controller
public class UrlController {
    @Autowired private UrlService urlService;
    @Autowired private UserService userService;

    @GetMapping("/")
    public String index() { return "index"; }

    @PostMapping("/shorten")
    public String shorten(@RequestParam String url,
                          @RequestParam String expiry,
                          Model model,
                          Principal principal) {

        // Allow both authenticated and anonymous users
        User user = null;
        if (principal != null) {
            user = userService.findByUsername(principal.getName());
        }

        Url u = new Url();
        u.setOriginalUrl(url);
        u.setExpiresAt(LocalDateTime.parse(expiry));
        u.setUser(user); // null for anonymous users

        Url saved = urlService.createShortUrl(u);

        String shortPath = "/s/" + saved.getShortCode();
        model.addAttribute("shortUrl", shortPath);
        model.addAttribute("originalUrl", saved.getOriginalUrl());
        model.addAttribute("qrUrl", "https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=http://localhost:8080" + shortPath);

        return "result";
    }



    @GetMapping("/s/{code}")
    public String redirect(@PathVariable String code, HttpServletResponse res, Model model) throws IOException {
        Url u = urlService.getByCode(code);

        if (u == null) {
            model.addAttribute("error", "This link does not exist.");
            return "error"; // JSP with error message
        }
        
        // If expired, don't redirect
        if (u.getExpiresAt().isBefore(LocalDateTime.now())) {

            model.addAttribute("error", "This link has expired.");
            return "error"; // JSP that says "Link expired"
        }

        // Valid, not expired → increase click count and redirect
        u.setClickCount(u.getClickCount() + 1);
        urlService.createShortUrl(u); // Save update

        res.sendRedirect(u.getOriginalUrl());
        return null;
    }


    @GetMapping("/dashboard")
    public String dashboard(Model model, Principal principal) {
        User user = userService.findByUsername(principal.getName());
        model.addAttribute("activeUrls", urlService.getActiveUrls(user));
        model.addAttribute("expiredUrls", urlService.getExpiredUrls(user));

        return "dashboard";
    }

    @GetMapping("/login")
    public String login(Principal principal) {
        if (principal != null) {
            return "redirect:/dashboard"; // already logged in
        }
        return "login";
    }

    @GetMapping("/register")
    public String register(Principal principal) {
        if (principal != null) {
            return "redirect:/dashboard"; // already logged in
        }
        return "register";
    }


    @PostMapping("/register")
    public String doRegister(User user) {
        user.setPassword(new BCryptPasswordEncoder().encode(user.getPassword()));
        userService.save(user);
        return "redirect:/login";
    }
}
