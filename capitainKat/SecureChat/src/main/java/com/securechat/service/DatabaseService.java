package com.securechat.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.securechat.model.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Service
@RequiredArgsConstructor
public class DatabaseService {
    
    private final ObjectMapper objectMapper;
    
    // In-memory cache for faster access
    private final Map<String, Room> roomCache = new ConcurrentHashMap<>();
    private final Map<String, User> userCache = new ConcurrentHashMap<>();
    private final Map<String, List<Message>> messageCache = new ConcurrentHashMap<>();
    
    public void saveRoom(Room room) {
        roomCache.put(room.getId(), room);
        // Also save to persistent storage
    }
    
    public Room getRoom(String roomId) {
        return roomCache.get(roomId);
    }
    
    public List<Room> getAllRooms() {
        return List.copyOf(roomCache.values());
    }
    
    public void deleteRoom(String roomId) {
        roomCache.remove(roomId);
        messageCache.remove(roomId);
    }
    
    public void saveMessage(Message message) {
        messageCache.computeIfAbsent(message.getRoom().getId(), 
            k -> new java.util.ArrayList<>()).add(message);
    }
    
    public List<Message> getRoomMessages(String roomId) {
        return messageCache.getOrDefault(roomId, List.of());
    }
    
    public void saveUser(User user) {
        userCache.put(user.getId(), user);
    }
    
    public User getUser(String userId) {
        return userCache.get(userId);
    }
    
    public User getUserByUsername(String username) {
        return userCache.values().stream()
                .filter(u -> u.getUsername().equals(username))
                .findFirst()
                .orElse(null);
    }
}