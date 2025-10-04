package com.vikas.urlshortener.service;

import java.util.Collections;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.vikas.urlshortener.entity.User;
import com.vikas.urlshortener.repository.UserRepository;

@Service
public class UserService implements UserDetailsService {

    @Autowired private UserRepository userRepo;

    public User save(User u) {
        u.setRole("ROLE_USER");
        return userRepo.save(u);
    }

    public User findByUsername(String name) {
        return userRepo.findByUsername(name);
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        User user = userRepo.findByUsername(username);
        if (user == null) throw new UsernameNotFoundException("User not found");

        return new org.springframework.security.core.userdetails.User(
            user.getUsername(), user.getPassword(),
            Collections.singletonList(new SimpleGrantedAuthority(user.getRole()))
        );
    }
}

