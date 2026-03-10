package com.securechat.service;

import com.securechat.model.Message;
import lombok.RequiredArgsConstructor;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;

@Service
@RequiredArgsConstructor
public class WebSocketService {
    
    private final SimpMessagingTemplate messagingTemplate;
    private final Map<String, Boolean> userSessions = new ConcurrentHashMap<>();
    private final ConcurrentLinkedQueue<Message> offlineQueue = new ConcurrentLinkedQueue<>();
    
    public void sendMessage(String destination, Object payload) {
        messagingTemplate.convertAndSend(destination, payload);
    }
    
    public void sendToUser(String username, Object payload) {
        messagingTemplate.convertAndSendToUser(username, "/queue/messages", payload);
    }
    
    public void broadcastRoomUpdate(String roomId, Object update) {
        messagingTemplate.convertAndSend("/topic/room/" + roomId, update);
    }
    
    public void broadcastPresence(String username, boolean online) {
        messagingTemplate.convertAndSend("/topic/presence", 
            Map.of("user", username, "status", online ? "online" : "offline"));
    }
    
    public void queueOfflineMessage(Message message) {
        offlineQueue.offer(message);
    }
    
    public void processOfflineQueue(String username) {
        while (!offlineQueue.isEmpty()) {
            Message message = offlineQueue.poll();
            sendToUser(username, message);
        }
    }
}