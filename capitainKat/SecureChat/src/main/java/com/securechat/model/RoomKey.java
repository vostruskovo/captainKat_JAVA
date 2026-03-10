package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "room_keys")
@Data
@NoArgsConstructor
public class RoomKey {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @ManyToOne
    @JoinColumn(name = "room_id", nullable = false)
    private Room room;
    
    private String keyValue;
    private boolean active;
    private LocalDateTime createdAt;
    private LocalDateTime expiresAt;
    
    public RoomKey(Room room, String keyValue) {
        this.room = room;
        this.keyValue = keyValue;
        this.active = true;
        this.createdAt = LocalDateTime.now();
        this.expiresAt = LocalDateTime.now().plusDays(30);
    }
}