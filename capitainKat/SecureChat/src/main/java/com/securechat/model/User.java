package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @Column(unique = true, nullable = false)
    private String username;
    
    @Column(unique = true)
    private String encryptedId;
    
    private String sessionId;
    private boolean online;
    private LocalDateTime lastSeen;
    
    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
    private Set<UserRoomKey> roomKeys = new HashSet<>();
    
    @ManyToMany
    @JoinTable(
        name = "user_rooms",
        joinColumns = @JoinColumn(name = "user_id"),
        inverseJoinColumns = @JoinColumn(name = "room_id")
    )
    private Set<Room> rooms = new HashSet<>();
    
    public User(String username) {
        this.username = username;
        this.online = false;
        this.lastSeen = LocalDateTime.now();
    }
}