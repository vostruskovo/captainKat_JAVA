package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "room_members")
@Data
@NoArgsConstructor
public class RoomMember {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @ManyToOne
    @JoinColumn(name = "room_id", nullable = false)
    private Room room;
    
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    private String role; // owner, admin, member
    private boolean silenced;
    private boolean banned;
    private LocalDateTime joinedAt;
    
    public RoomMember(Room room, User user, String role) {
        this.room = room;
        this.user = user;
        this.role = role;
        this.joinedAt = LocalDateTime.now();
    }
}