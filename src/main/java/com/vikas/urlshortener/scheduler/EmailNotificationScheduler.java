package com.vikas.urlshortener.scheduler;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import com.vikas.urlshortener.entity.Url;
import com.vikas.urlshortener.repository.UrlRepository;
import com.vikas.urlshortener.service.SmsService;
import com.vikas.urlshortener.service.WhatsAppService;

@Component
public class EmailNotificationScheduler {
	@Autowired private UrlRepository urlRepository;
    @Autowired private JavaMailSender mailSender;
    @Autowired private SmsService smsService;
    @Autowired private WhatsAppService whatsAppService;

    @Scheduled(cron = "0 0 8 * * ?")
    public void sendExpiryAlerts() {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime tomorrow = now.plusDays(1);
        List<Url> expiring = urlRepository.findByExpiresAtBetween(now, tomorrow);
        for (Url url : expiring) {
            String email = url.getUser().getEmail();
            String phone = url.getUser().getPhoneNumber();
            String body = "Your short URL '" + url.getShortCode() + "' will expire on " + url.getExpiresAt();
            SimpleMailMessage message = new SimpleMailMessage();
            message.setTo(email);
            message.setSubject("URL Expiry Notice");
            message.setText(body);
            mailSender.send(message);
            smsService.sendSms(phone, body);
            whatsAppService.sendWhatsAppMessage(phone, body);
        }
    }
}


//app password: segl hjuk mifw lowu
//app name: URL Shortener