package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "user_room_keys")
@Data
@NoArgsConstructor
public class UserRoomKey {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @ManyToOne
    @JoinColumn(name = "room_id", nullable = false)
    private Room room;
    
    private String encryptedKey;
    private LocalDateTime createdAt;
    
    public UserRoomKey(User user, Room room, String encryptedKey) {
        this.user = user;
        this.room = room;
        this.encryptedKey = encryptedKey;
        this.createdAt = LocalDateTime.now();
    }
}