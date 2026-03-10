package com.securechat.controller;

import com.securechat.model.Message;
import com.securechat.model.Room;
import com.securechat.model.User;
import com.securechat.service.ChatService;
import com.securechat.service.EncryptionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.Map;

@Controller
@RequiredArgsConstructor
public class ChatController {
    
    private final ChatService chatService;
    private final EncryptionService encryptionService;
    
    @MessageMapping("/chat.send")
    @SendTo("/topic/public")
    public Message sendMessage(@Payload Map<String, Object> message) {
        String roomId = (String) message.get("roomId");
        String userId = (String) message.get("userId");
        String content = (String) message.get("content");
        String replyToId = (String) message.get("replyTo");
        boolean encrypted = (boolean) message.getOrDefault("encrypted", false);
        
        return chatService.sendMessage(roomId, userId, content, replyToId, encrypted);
    }
    
    @MessageMapping("/chat.typing")
    @SendTo("/topic/typing")
    public Map<String, Object> typing(@Payload Map<String, Object> typingData) {
        return typingData;
    }
    
    @GetMapping("/api/rooms")
    @ResponseBody
    public ResponseEntity<List<Room>> getRooms(@RequestParam String username) {
        // Get rooms for user
        return ResponseEntity.ok(List.of());
    }
    
    @GetMapping("/api/rooms/{roomId}/messages")
    @ResponseBody
    public ResponseEntity<List<Message>> getRoomMessages(@PathVariable String roomId) {
        return ResponseEntity.ok(chatService.getRoomMessages(roomId));
    }
    
    @PostMapping("/api/rooms")
    @ResponseBody
    public ResponseEntity<Room> createRoom(@RequestBody Map<String, Object> request) {
        String name = (String) request.get("name");
        boolean isPrivate = (boolean) request.getOrDefault("private", false);
        String username = (String) request.get("username");
        
        // Create room logic
        return ResponseEntity.ok(new Room());
    }
}