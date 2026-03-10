package com.securechat.service;

import com.securechat.model.Room;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Service
@RequiredArgsConstructor
public class TabSyncService {
    
    private final Map<String, String> roomLocks = new ConcurrentHashMap<>();
    private final Map<String, Long> lastSync = new ConcurrentHashMap<>();
    
    public boolean acquireLock(String roomId, String sessionId) {
        return roomLocks.putIfAbsent(roomId, sessionId) == null;
    }
    
    public void releaseLock(String roomId) {
        roomLocks.remove(roomId);
    }
    
    public boolean isLockOwner(String roomId, String sessionId) {
        return sessionId.equals(roomLocks.get(roomId));
    }
    
    public void syncRoomUpdate(Room room) {
        lastSync.put(room.getId(), System.currentTimeMillis());
        // Broadcast update to all tabs
    }
    
    public void syncMessageUpdate(com.securechat.model.Message message) {
        // Sync message across tabs
    }
    
    public void syncPresenceUpdate(String username, boolean online) {
        // Sync presence across tabs
    }
    
    public long getLastSyncTime(String roomId) {
        return lastSync.getOrDefault(roomId, 0L);
    }
}