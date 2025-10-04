package com.vikas.urlshortener.service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import com.vikas.urlshortener.entity.Url;
import com.vikas.urlshortener.entity.User;
import com.vikas.urlshortener.repository.UrlRepository;

@Service
public class UrlService {
    @Autowired private UrlRepository urlRepo;
    public Url createShortUrl(Url url) {
        url.setCreatedAt(LocalDateTime.now());
        url.setShortCode(UUID.randomUUID().toString().substring(0, 6));
        return urlRepo.save(url);
    }
    public Url getByCode(String code) { return urlRepo.findByShortCode(code); }
    public List<Url> getByUser(User user) { return urlRepo.findByUser(user); }
    
    
    public List<Url> getActiveUrls(User user) {
        return urlRepo.findByUserAndExpiresAtAfter(user, LocalDateTime.now());
    }

    public List<Url> getExpiredUrls(User user) {
        return urlRepo.findByUserAndExpiresAtBefore(user, LocalDateTime.now());
    }

    @Scheduled(cron = "0 0 2 * * ?") // Every day at 2 AM
    public void deleteExpiredUrls() {
        LocalDateTime now = LocalDateTime.now().minusDays(30);
        List<Url> oldExpired = urlRepo.findByExpiresAtBefore(now);
        urlRepo.deleteAll(oldExpired);
        System.out.println("Deleted " + oldExpired.size() + " expired URLs older than 30 days.");
    }
    


}
