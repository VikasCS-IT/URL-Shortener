package com.vikas.urlshortener.repository;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.vikas.urlshortener.entity.Url;
import com.vikas.urlshortener.entity.User;

@Repository
public interface UrlRepository extends JpaRepository<Url, Long> {
	List<Url> findByUser(User user);
    List<Url> findByExpiresAtBetween(LocalDateTime from, LocalDateTime to);
    Url findByShortCode(String shortCode);
    
    List<Url> findByUserAndExpiresAtAfter(User user, LocalDateTime time);
    List<Url> findByUserAndExpiresAtBefore(User user, LocalDateTime time);

    List<Url> findByExpiresAtBefore(LocalDateTime cutoffDate);

}
