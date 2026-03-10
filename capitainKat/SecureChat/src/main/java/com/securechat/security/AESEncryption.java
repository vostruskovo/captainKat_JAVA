package com.securechat.security;

import org.springframework.stereotype.Component;
import javax.crypto.*;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import java.security.*;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.KeySpec;
import java.util.Base64;
import java.util.HashMap;
import java.util.Map;

@Component
public class AESEncryption {
    
    private static final String ALGORITHM = "AES";
    private static final String CIPHER = "AES/GCM/NoPadding";
    private static final int GCM_TAG_LENGTH = 128;
    private static final int IV_LENGTH = 12;
    
    public Map<String, String> generateKey() {
        try {
            KeyGenerator keyGen = KeyGenerator.getInstance(ALGORITHM);
            keyGen.init(256);
            SecretKey key = keyGen.generateKey();
            
            String encodedKey = Base64.getEncoder().encodeToString(key.getEncoded());
            
            Map<String, String> keyData = new HashMap<>();
            keyData.put("key", encodedKey);
            keyData.put("algorithm", ALGORITHM);
            
            return keyData;
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Failed to generate key", e);
        }
    }
    
    public SecretKey importKey(String keyStr) {
        try {
            byte[] decodedKey = Base64.getDecoder().decode(keyStr);
            return new SecretKeySpec(decodedKey, 0, decodedKey.length, ALGORITHM);
        } catch (Exception e) {
            throw new RuntimeException("Failed to import key", e);
        }
    }
    
    public Map<String, String> encrypt(String plaintext, SecretKey key) {
        try {
            Cipher cipher = Cipher.getInstance(CIPHER);
            byte[] iv = new byte[IV_LENGTH];
            SecureRandom random = new SecureRandom();
            random.nextBytes(iv);
            
            GCMParameterSpec spec = new GCMParameterSpec(GCM_TAG_LENGTH, iv);
            cipher.init(Cipher.ENCRYPT_MODE, key, spec);
            
            byte[] ciphertext = cipher.doFinal(plaintext.getBytes());
            
            Map<String, String> result = new HashMap<>();
            result.put("iv", Base64.getEncoder().encodeToString(iv));
            result.put("ciphertext", Base64.getEncoder().encodeToString(ciphertext));
            
            return result;
        } catch (Exception e) {
            throw new RuntimeException("Encryption failed", e);
        }
    }
    
    public String decrypt(String ciphertext, String iv, SecretKey key) {
        try {
            Cipher cipher = Cipher.getInstance(CIPHER);
            GCMParameterSpec spec = new GCMParameterSpec(
                GCM_TAG_LENGTH, 
                Base64.getDecoder().decode(iv)
            );
            
            cipher.init(Cipher.DECRYPT_MODE, key, spec);
            byte[] plaintext = cipher.doFinal(Base64.getDecoder().decode(ciphertext));
            
            return new String(plaintext);
        } catch (Exception e) {
            throw new RuntimeException("Decryption failed", e);
        }
    }
}