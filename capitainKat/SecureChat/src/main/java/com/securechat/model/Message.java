package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "messages")
@Data
@NoArgsConstructor
public class Message {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @ManyToOne
    @JoinColumn(name = "room_id", nullable = false)
    private Room room;
    
    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @Column(length = 5000)
    private String content;
    
    private String encryptedContent;
    private String iv;
    private boolean encrypted;
    
    private LocalDateTime timestamp;
    private String status; // pending, sent, delivered, read
    
    @ManyToOne
    @JoinColumn(name = "reply_to_id")
    private Message replyTo;
    
    public Message(Room room, User user, String content) {
        this.room = room;
        this.user = user;
        this.content = content;
        this.timestamp = LocalDateTime.now();
        this.status = "pending";
    }
}