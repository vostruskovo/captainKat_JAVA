#!/bin/bash

# SecureChat Project Organization Script
# This script creates the complete project structure and organizes all files

# Configuration
PROJECT_NAME="SecureChat"
BASE_DIR="./$PROJECT_NAME"
CURRENT_DIR=$(pwd)
HOST="http://localhost:8080"
SCRIPT="organize_project.sh"

if [[ ! -d ${BASE_DIR} ]]; then

    set -e  # Exit on error

    # Colors for output
    RED='\033[0;31m'
    GREEN='\033[0;32m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    NC='\033[0m' # No Color

    # Print banner
    echo -e "${BLUE}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║         SecureChat Project Organization Script               ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"

    # Function to print section headers
    print_section() {
        echo -e "\n${YELLOW}► $1${NC}"
    }

    # Function to print success messages
    print_success() {
        echo -e "${GREEN}✓ $1${NC}"
    }

    # Function to print info messages
    print_info() {
        echo -e "${BLUE}ℹ $1${NC}"
    }

    # Function to print error messages
    print_error() {
        echo -e "${RED}✗ $1${NC}"
    }

    # Function to create directory if it doesn't exist
    create_dir() {
        if [ ! -d "$1" ]; then
            mkdir -p "$1"
            print_success "Created directory: $1"
        else
            print_info "Directory already exists: $1"
        fi
    }

    # Function to create file with content
    create_file() {
        local file_path="$1"
        local content="$2"
        
        # Create directory if it doesn't exist
        mkdir -p "$(dirname "$file_path")"
        
        if [ ! -f "$file_path" ]; then
            echo "$content" > "$file_path"
            print_success "Created file: $file_path"
        else
            print_info "File already exists: $file_path"
        fi
    }

    # Function to copy file if source exists
    copy_file() {
        local src="$1"
        local dest="$2"
        
        if [ -f "$src" ]; then
            cp "$src" "$dest"
            print_success "Copied: $(basename "$src") → $dest"
        else
            print_info "Source file not found: $src"
        fi
    }

    # Ask for confirmation
    echo -e "${YELLOW}This script will create the SecureChat project structure in: ${BASE_DIR}${NC}"
    read -p "Continue? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${RED}Operation cancelled.${NC}"
        exit 1
    fi

    # Create base directory
    print_section "Creating base directory structure"
    create_dir "$BASE_DIR"

    # Navigate to project directory
    cd "$BASE_DIR"

    # Create Maven project structure
    print_section "Creating Maven project structure"

    # Source directories
    CONSTANT="${CONSTANT}"
    create_dir "${CONSTANT}/main/java/com/securechat/controller"
    create_dir "${CONSTANT}/main/java/com/securechat/service"
    create_dir "${CONSTANT}/main/java/com/securechat/model"
    create_dir "${CONSTANT}/main/java/com/securechat/repository"
    create_dir "${CONSTANT}/main/java/com/securechat/security"
    create_dir "${CONSTANT}/main/java/com/securechat/config"
    create_dir "${CONSTANT}/main/resources/static/css"
    create_dir "${CONSTANT}/main/resources/static/js"
    create_dir "${CONSTANT}/main/resources/static/icon"
    create_dir "${CONSTANT}/test/java/com/securechat"

    # Create pom.xml
    print_section "Creating pom.xml"
    create_file "pom.xml" '<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 
         https://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    
    <parent>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-parent</artifactId>
        <version>3.1.5</version>
    </parent>
    
    <groupId>com.securechat</groupId>
    <artifactId>securechat</artifactId>
    <version>1.0.0</version>
    <name>SecureChat</name>
    <description>End-to-End Encrypted Messaging Application</description>
    
    <properties>
        <java.version>17</java.version>
    </properties>
    
    <dependencies>
        <!-- Spring Boot Starters -->
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-web</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-websocket</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-data-jpa</artifactId>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-security</artifactId>
        </dependency>
        
        <!-- Database -->
        <dependency>
            <groupId>com.h2database</groupId>
            <artifactId>h2</artifactId>
            <scope>runtime</scope>
        </dependency>
        <dependency>
            <groupId>org.postgresql</groupId>
            <artifactId>postgresql</artifactId>
            <scope>runtime</scope>
        </dependency>
        
        <!-- Encryption -->
        <dependency>
            <groupId>org.bouncycastle</groupId>
            <artifactId>bcprov-jdk15on</artifactId>
            <version>1.70</version>
        </dependency>
        
        <!-- Utilities -->
        <dependency>
            <groupId>org.projectlombok</groupId>
            <artifactId>lombok</artifactId>
            <optional>true</optional>
        </dependency>
        <dependency>
            <groupId>com.fasterxml.jackson.core</groupId>
            <artifactId>jackson-databind</artifactId>
        </dependency>
        
        <!-- Testing -->
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-starter-test</artifactId>
            <scope>test</scope>
        </dependency>
    </dependencies>
    
    <build>
        <plugins>
            <plugin>
                <groupId>org.springframework.boot</groupId>
                <artifactId>spring-boot-maven-plugin</artifactId>
                <configuration>
                    <excludes>
                        <exclude>
                            <groupId>org.projectlombok</groupId>
                            <artifactId>lombok</artifactId>
                        </exclude>
                    </excludes>
                </configuration>
            </plugin>
        </plugins>
    </build>
</project>'

    # Create application.properties
    print_section "Creating application.properties"
    create_file "${CONSTANT}/main/resources/application.properties" '# Server Configuration
server.port=8080

# Database Configuration
spring.datasource.url=jdbc:h2:file:./data/securechat;DB_CLOSE_DELAY=-1
spring.datasource.driverClassName=org.h2.Driver
spring.datasource.username=sa
spring.datasource.password=

# JPA Configuration
spring.jpa.database-platform=org.hibernate.dialect.H2Dialect
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true

# H2 Console
spring.h2.console.enabled=true
spring.h2.console.path=/h2-console

# Logging
logging.level.com.securechat=DEBUG
logging.level.org.springframework.web=INFO

# Security
jwt.secret=secureChatSecretKey2024
jwt.expiration=86400000

# File Storage
storage.location=./uploads

# Encryption
encryption.key-size=256
encryption.algorithm=AES/GCM/NoPadding'

    # Create Java source files
    print_section "Creating Java source files"

    # Main Application
    create_file "${CONSTANT}/main/java/com/securechat/SecureChatApplication.java" 'package com.securechat;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
public class SecureChatApplication {
    public static void main(String[] args) {
        SpringApplication.run(SecureChatApplication.class, args);
    }
}'

    # Model classes
    create_file "${CONSTANT}/main/java/com/securechat/model/User.java" 'package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @Column(unique = true, nullable = false)
    private String username;
    
    @Column(unique = true)
    private String encryptedId;
    
    private String sessionId;
    private boolean online;
    private LocalDateTime lastSeen;
    
    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
    private Set<UserRoomKey> roomKeys = new HashSet<>();
    
    @ManyToMany
    @JoinTable(
        name = "user_rooms",
        joinColumns = @JoinColumn(name = "user_id"),
        inverseJoinColumns = @JoinColumn(name = "room_id")
    )
    private Set<Room> rooms = new HashSet<>();
    
    public User(String username) {
        this.username = username;
        this.online = false;
        this.lastSeen = LocalDateTime.now();
    }
}'

    create_file "${CONSTANT}/main/java/com/securechat/model/Room.java" 'package com.securechat.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "rooms")
@Data
@NoArgsConstructor
public class Room {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private String id;
    
    @Column(nullable = false)
    private String name;
    
    private boolean isPrivate;
    private LocalDateTime createdAt;
    
    @ManyToOne
    @JoinColumn(name = "created_by")
    private User createdBy;
    
    @OneToMany(mappedBy = "room", cascade = CascadeType.ALL)
    private Set<Message> messages = new HashSet<>();
    
    @OneToMany(mappedBy = "room", cascade = CascadeType.ALL)
    private Set<UserRoomKey> roomKeys = new HashSet<>();
    
    @OneToMany(mappedBy = "room", cascade = CascadeType.ALL)
    private Set<RoomMember> members = new HashSet<>();
    
    public Room(String name, boolean isPrivate, User createdBy) {
        this.name = name;
        this.isPrivate = isPrivate;
        this.createdBy = createdBy;
        this.createdAt = LocalDateTime.now();
    }
}'

    create_file "${CONSTANT}/main/java/com/securechat/model/Message.java" 'package com.securechat.model;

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
    private String status;
    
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
}'

    create_file "${CONSTANT}/main/java/com/securechat/model/RoomKey.java" 'package com.securechat.model;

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
}'

    # Repository classes
    create_file "${CONSTANT}/main/java/com/securechat/repository/UserRepository.java" 'package com.securechat.repository;

import com.securechat.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, String> {
    Optional<User> findByUsername(String username);
    
    @Query("SELECT u FROM User u WHERE u.online = true")
    List<User> findOnlineUsers();
    
    @Query("SELECT u FROM User u WHERE u.username LIKE %:searchTerm%")
    List<User> searchUsers(@Param("searchTerm") String searchTerm);
}'

    create_file "${CONSTANT}/main/java/com/securechat/repository/RoomRepository.java" 'package com.securechat.repository;

import com.securechat.model.Room;
import com.securechat.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface RoomRepository extends JpaRepository<Room, String> {
    
    @Query("SELECT r FROM Room r WHERE r.isPrivate = false AND r.id NOT IN " +
           "(SELECT rm.room.id FROM RoomMember rm WHERE rm.user = :user AND rm.banned = true)")
    List<Room> findPublicRoomsForUser(@Param("user") User user);
    
    @Query("SELECT r FROM Room r JOIN r.members m WHERE m.user = :user")
    List<Room> findUserRooms(@Param("user") User user);
    
    @Query("SELECT r FROM Room r WHERE r.isPrivate = true AND r.name LIKE %:searchTerm%")
    List<Room> searchPrivateRooms(@Param("searchTerm") String searchTerm);
}'

    create_file "${CONSTANT}/main/java/com/securechat/repository/MessageRepository.java" 'package com.securechat.repository;

import com.securechat.model.Message;
import com.securechat.model.Room;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface MessageRepository extends JpaRepository<Message, String> {
    
    List<Message> findByRoomOrderByTimestampAsc(Room room);
    
    @Query("SELECT m FROM Message m WHERE m.room = :room ORDER BY m.timestamp DESC LIMIT 50")
    List<Message> findRecentMessages(@Param("room") Room room);
}'

    # Security classes
    create_file "${CONSTANT}/main/java/com/securechat/security/AESEncryption.java" 'package com.securechat.security;

import org.springframework.stereotype.Component;
import javax.crypto.*;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import java.security.*;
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
}'

    create_file "${CONSTANT}/main/java/com/securechat/security/HashUtils.java" 'package com.securechat.security;

import org.springframework.stereotype.Component;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

@Component
public class HashUtils {
    
    public String hashString(String input) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(input.getBytes(StandardCharsets.UTF_8));
            
            StringBuilder hexString = new StringBuilder();
            for (int i = 0; i < Math.min(12, hash.length); i++) {
                String hex = Integer.toHexString(0xff & hash[i]);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            
            return "#" + hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Hashing failed", e);
        }
    }
    
    public String generateEncryptedId(String username) {
        String data = username + "-" + System.currentTimeMillis() + 
                      "-" + Math.random();
        return hashString(data).substring(1, 13);
    }
}'

    # Config classes
    create_file "${CONSTANT}/main/java/com/securechat/config/WebSocketConfig.java" 'package com.securechat.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.messaging.simp.config.MessageBrokerRegistry;
import org.springframework.web.socket.config.annotation.EnableWebSocketMessageBroker;
import org.springframework.web.socket.config.annotation.StompEndpointRegistry;
import org.springframework.web.socket.config.annotation.WebSocketMessageBrokerConfigurer;

@Configuration
@EnableWebSocketMessageBroker
public class WebSocketConfig implements WebSocketMessageBrokerConfigurer {
    
    @Override
    public void configureMessageBroker(MessageBrokerRegistry config) {
        config.enableSimpleBroker("/topic", "/queue");
        config.setApplicationDestinationPrefixes("/app");
        config.setUserDestinationPrefix("/user");
    }
    
    @Override
    public void registerStompEndpoints(StompEndpointRegistry registry) {
        registry.addEndpoint("/ws")
                .setAllowedOriginPatterns("*")
                .withSockJS();
    }
}'

    # Controller classes
    create_file "${CONSTANT}/main/java/com/securechat/controller/ChatController.java" 'package com.securechat.controller;

import com.securechat.model.Message;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@Controller
public class ChatController {
    
    @MessageMapping("/chat.send")
    @SendTo("/topic/public")
    public Message sendMessage(@Payload Map<String, Object> message) {
        // Implementation
        return new Message();
    }
    
    @MessageMapping("/chat.typing")
    @SendTo("/topic/typing")
    public Map<String, Object> typing(@Payload Map<String, Object> typingData) {
        return typingData;
    }
}'

    create_file "${CONSTANT}/main/java/com/securechat/controller/UserController.java" 'package com.securechat.controller;

import com.securechat.model.User;
import com.securechat.repository.UserRepository;
import com.securechat.security.HashUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class UserController {
    
    private final UserRepository userRepository;
    private final HashUtils hashUtils;
    
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> request) {
        String username = request.get("username");
        
        if (username == null || username.trim().isEmpty()) {
            return ResponseEntity.badRequest()
                .body(Map.of("error", "Username required"));
        }
        
        Optional<User> existingUser = userRepository.findByUsername(username);
        User user;
        
        if (existingUser.isPresent()) {
            user = existingUser.get();
        } else {
            user = new User(username);
            user.setEncryptedId(hashUtils.generateEncryptedId(username));
            user = userRepository.save(user);
        }
        
        return ResponseEntity.ok(Map.of(
            "username", user.getUsername(),
            "encryptedId", user.getEncryptedId(),
            "id", user.getId()
        ));
    }
}'

    # Create test class
    create_file "${CONSTANT}/test/java/com/securechat/SecureChatApplicationTests.java" 'package com.securechat;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class SecureChatApplicationTests {
    
    @Test
    void contextLoads() {
    }
}'

    # Create a simple HTML file
    create_file "${CONSTANT}/main/resources/static/index.html" '<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SecureChat</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <h1>SecureChat</h1>
    <p>End-to-End Encrypted Messaging</p>
    <script src="js/script.js"></script>
</body>
</html>'

    # Create placeholder CSS files
    create_file "${CONSTANT}/main/resources/static/css/style.css" '/* Main styles */
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
    background: linear-gradient(to right, #2b5876, #4e4376);
    color: white;
}'

    create_file "${CONSTANT}/main/resources/static/css/style02.css" '/* Additional styles */
:root {
    --primary: #2563eb;
    --primary-dark: #1d4ed8;
}'

    # Create placeholder JS files
    create_file "${CONSTANT}/main/resources/static/js/script.js" '// Main application script
class SecureChat {
    constructor() {
        console.log("SecureChat initialized");
    }
}

document.addEventListener("DOMContentLoaded", () => {
    new SecureChat();
});'

    create_file "${CONSTANT}/main/resources/static/js/settings.js" '// Application settings
var system = "capt'\''n Kat";
var pathFromIcon = "./icon";

function setLogo(e) {
    if (e == "capt'\''n Kat") {
        document.write(`<img src="${pathFromIcon}/capt'\''nKat.png" alt="CAPT'\''NKAT" class="h-64 mx-auto mb-2">`);
    } else if (e == "pirat'\'' Kat") {
        document.write(`<img src="${pathFromIcon}/pirat'\''Kat.png" alt="PIRAT'\''KAT" class="h-64 mx-auto mb-2">`);
    }
}'

    # Create icon directory and placeholder files
    create_dir "${CONSTANT}/main/resources/static/icon"
    create_file "${CONSTANT}/main/resources/static/icon/capt'nKat.png" "CAPT'NKAT\n\nEND-TO-END ENCRYPTED"
    create_file "${CONSTANT}/main/resources/static/icon/pirat'Kat.png" "PIRATKAT\n\nEND-TO-END ENCRYPTED"

    # Create README
    create_file "README.md" "# SecureChat Pro

End-to-End Encrypted Messaging Application

## Features
- End-to-end encryption for private rooms
- Public and private chat rooms
- Real-time messaging with WebSockets
- User presence and typing indicators
- Message reply functionality
- Room management (create, edit, delete)
- User permissions (kick, silence)

## Technology Stack
- Java 17
- Spring Boot 3.1.5
- Spring WebSocket
- Spring Data JPA
- H2/PostgreSQL Database
- AES-256 Encryption
- Maven

## Building and Running

### Prerequisites
- Java 17 or higher
- Maven 3.8+

### Build
\`\`\`bash
mvn clean package
\`\`\`

### Run
\`\`\`bash
mvn spring-boot:run
\`\`\`

### Access
- Application: http://localhost:8080
- H2 Console: http://localhost:8080/h2-console

## Project Structure
- `controller/` - REST and WebSocket controllers
- `service/` - Business logic
- `model/` - JPA entities
- `repository/` - Data access layer
- `security/` - Encryption and security utilities
- `config/` - Spring configuration
- `resources/` - Static files and configuration"

    # Create .gitignore
    create_file ".gitignore" '# Java
*.class
target/
*.log
*.jar
*.war
*.ear

# IDE
.idea/
*.iml
*.iws
*.ipr
.classpath
.project
.settings/
.vscode/
.metadata

# Maven
log/
target/

# Database
data/
*.db
*.h2.db

# Environment
.env
application-local.properties

# Node
node_modules/
npm-debug.log

# OS
.DS_Store
Thumbs.db'

    print_section "Creating Maven wrapper"
    cd "$BASE_DIR"
    mvn -N io.takari:maven:wrapper

    print_section "Making scripts executable"
    chmod +x mvnw

    print_section "Project creation complete!"
    echo -e "${GREEN}"
    echo "═══════════════════════════════════════════════════════════════"
    echo "  SecureChat project has been successfully created!"
    echo "═══════════════════════════════════════════════════════════════"
    echo -e "${NC}"
    echo "Project location: ${BASE_DIR}"
    echo ""
    echo "Next steps:"
    echo "  cd ${PROJECT_NAME}"
    echo "  ./mvnw spring-boot:run"
    echo ""
    echo "Access the application at: http://localhost:8080"
    echo "H2 Console: http://localhost:8080/h2-console"
    echo ""

    # Ask if user wants to copy existing files
    if [ -d "$CURRENT_DIR" ]; then
        echo -e "${YELLOW}Would you like to copy your existing files into the new structure?${NC}"
        read -p "Copy existing files? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            print_section "Copying existing files"
            
            # Look for original files in parent directory
            ORIGINAL_FILES=$(find "$CURRENT_DIR" -maxdepth 1 -type f -name "*.html" -o -name "*.css" -o -name "*.js" -o -name "*.png" 2>/dev/null)
            
            for file in $ORIGINAL_FILES; do
                filename=$(basename "$file")
                case "$filename" in
                    *.html)
                        cp "$file" "${CONSTANT}/main/resources/static/$filename"
                        print_success "Copied: $filename"
                        ;;
                    *.css)
                        cp "$file" "${CONSTANT}/main/resources/static/css/$filename"
                        print_success "Copied: $filename"
                        ;;
                    *.js)
                        cp "$file" "${CONSTANT}/main/resources/static/js/$filename"
                        print_success "Copied: $filename"
                        ;;
                    *.png)
                        cp "$file" "${CONSTANT}/main/resources/static/icon/$filename"
                        print_success "Copied: $filename"
                        ;;
                esac
            done
        fi
    fi

    print_success "Organization complete!"

    chmod +x ${SCRIPT}
    bash ${SCRIPT}
    cd ${BASE_DIR}
    ./mvnw spring-boot:run
    gnome-open ${HOST}

fi