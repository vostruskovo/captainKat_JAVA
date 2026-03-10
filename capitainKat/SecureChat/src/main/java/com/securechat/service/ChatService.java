package com.securechat.service;

import com.securechat.model.*;
import com.securechat.repository.MessageRepository;
import com.securechat.repository.RoomRepository;
import com.securechat.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class ChatService {
    
    private final MessageRepository messageRepository;
    private final RoomRepository roomRepository;
    private final UserRepository userRepository;
    private final EncryptionService encryptionService;
    private final SimpMessagingTemplate messagingTemplate;
    
    @Transactional
    public Message sendMessage(String roomId, String userId, String content, 
                               String replyToId, boolean encrypted) {
        Room room = roomRepository.findById(roomId)
                .orElseThrow(() -> new RuntimeException("Room not found"));
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        
        Message message = new Message(room, user, content);
        message.setEncrypted(encrypted);
        
        if (replyToId != null) {
            messageRepository.findById(replyToId).ifPresent(message::setReplyTo);
        }
        
        message = messageRepository.save(message);
        
        // Send via WebSocket
        messagingTemplate.convertAndSend("/topic/room/" + roomId, message);
        
        return message;
    }
    
    @Transactional
    public Room createRoom(String name, boolean isPrivate, User creator) {
        Room room = new Room(name, isPrivate, creator);
        room = roomRepository.save(room);
        
        RoomMember member = new RoomMember(room, creator, "owner");
        // Save member
        
        if (isPrivate) {
            String roomKey = encryptionService.generateRoomKey();
            // Store room key
        }
        
        messagingTemplate.convertAndSend("/topic/rooms", room);
        
        return room;
    }
    
    public List<Message> getRoomMessages(String roomId) {
        Room room = roomRepository.findById(roomId)
                .orElseThrow(() -> new RuntimeException("Room not found"));
        return messageRepository.findByRoomOrderByTimestampAsc(room);
    }
    
    @Transactional
    public void markUserOnline(String username) {
        userRepository.findByUsername(username).ifPresent(user -> {
            user.setOnline(true);
            user.setLastSeen(LocalDateTime.now());
            userRepository.save(user);
            
            messagingTemplate.convertAndSend("/topic/presence", 
                Map.of("user", username, "status", "online"));
        });
    }
    
    @Transactional
    public void markUserOffline(String username) {
        userRepository.findByUsername(username).ifPresent(user -> {
            user.setOnline(false);
            user.setLastSeen(LocalDateTime.now());
            userRepository.save(user);
            
            messagingTemplate.convertAndSend("/topic/presence", 
                Map.of("user", username, "status", "offline"));
        });
    }
}