package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "rooms")
@Data
@NoArgsConstructor
public class Room {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @Column(nullable = false)
    private String name;
    
    private boolean isPrivate;
    private LocalDateTime createdAt;
    
    @ManyToOne
    @JoinColumn(name = "created_by")
    private User createdBy;
    
    @OneToMany(mappedBy = "room", cascade = CascadeType.ALL)
    private Set<Message> messages = new HashSet<>();
    
    @OneToMany(mappedBy = "room", cascade = CascadeType.ALL)
    private Set<UserRoomKey> roomKeys = new HashSet<>();
    
    @OneToMany(mappedBy = "room", cascade = CascadeType.ALL)
    private Set<RoomMember> members = new HashSet<>();
    
    public Room(String name, boolean isPrivate, User createdBy) {
        this.name = name;
        this.isPrivate = isPrivate;
        this.createdBy = createdBy;
        this.createdAt = LocalDateTime.now();
    }
}