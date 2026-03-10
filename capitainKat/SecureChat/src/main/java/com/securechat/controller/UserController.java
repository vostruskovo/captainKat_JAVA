package com.securechat.controller;

import com.securechat.model.User;
import com.securechat.repository.UserRepository;
import com.securechat.security.HashUtils;
import com.securechat.service.ChatService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class UserController {
    
    private final UserRepository userRepository;
    private final ChatService chatService;
    private final HashUtils hashUtils;
    
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> request) {
        String username = request.get("username");
        
        if (username == null || username.trim().isEmpty()) {
            return ResponseEntity.badRequest()
                .body(Map.of("error", "Username required"));
        }
        
        if (username.length() > 20) {
            return ResponseEntity.badRequest()
                .body(Map.of("error", "Username too long"));
        }
        
        Optional<User> existingUser = userRepository.findByUsername(username);
        User user;
        
        if (existingUser.isPresent()) {
            user = existingUser.get();
        } else {
            user = new User(username);
            user.setEncryptedId(hashUtils.generateEncryptedId(username));
            user = userRepository.save(user);
        }
        
        chatService.markUserOnline(username);
        
        return ResponseEntity.ok(Map.of(
            "username", user.getUsername(),
            "encryptedId", user.getEncryptedId(),
            "id", user.getId()
        ));
    }
    
    @PostMapping("/logout")
    public ResponseEntity<?> logout(@RequestBody Map<String, String> request) {
        String username = request.get("username");
        chatService.markUserOffline(username);
        return ResponseEntity.ok(Map.of("status", "logged out"));
    }
}