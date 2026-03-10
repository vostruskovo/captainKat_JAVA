package com.securechat.service;

import com.securechat.model.Room;
import com.securechat.model.User;
import com.securechat.model.UserRoomKey;
import com.securechat.repository.UserRoomKeyRepository;
import com.securechat.security.AESEncryption;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import javax.crypto.SecretKey;
import java.util.Map;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class EncryptionService {
    
    private final AESEncryption aesEncryption;
    private final UserRoomKeyRepository userRoomKeyRepository;
    
    public String generateRoomKey() {
        Map<String, String> keyData = aesEncryption.generateKey();
        return keyData.get("key");
    }
    
    public SecretKey importKey(String keyStr) {
        return aesEncryption.importKey(keyStr);
    }
    
    public Map<String, String> encryptMessage(String message, SecretKey key) {
        return aesEncryption.encrypt(message, key);
    }
    
    public String decryptMessage(String ciphertext, String iv, SecretKey key) {
        return aesEncryption.decrypt(ciphertext, iv, key);
    }
    
    public void storeUserRoomKey(User user, Room room, String key) {
        String encryptedKey = encryptUserKey(key, user);
        UserRoomKey userRoomKey = new UserRoomKey(user, room, encryptedKey);
        userRoomKeyRepository.save(userRoomKey);
    }
    
    public Optional<String> getUserRoomKey(User user, Room room) {
        return userRoomKeyRepository.findByUserAndRoom(user, room)
                .map(UserRoomKey::getEncryptedKey)
                .map(key -> decryptUserKey(key, user));
    }
    
    public void removeUserRoomKey(User user, Room room) {
        userRoomKeyRepository.findByUserAndRoom(user, room)
                .ifPresent(userRoomKeyRepository::delete);
    }
    
    private String encryptUserKey(String key, User user) {
        // In production, encrypt with user's public key
        return Base64.getEncoder().encodeToString(key.getBytes());
    }
    
    private String decryptUserKey(String encryptedKey, User user) {
        // In production, decrypt with user's private key
        return new String(Base64.getDecoder().decode(encryptedKey));
    }
}