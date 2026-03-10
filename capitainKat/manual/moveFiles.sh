#!/bin/bash

# Root directory
PROJECT_ROOT="SecureChat"

# Function to safely create a directory if it doesn't exist
safe_mkdir() {
  if [ ! -d "$1" ]; then
    mkdir -p "$1"
    echo "Created directory: $1"
  else
    echo "Directory already exists: $1"
  fi
}

# Function to safely move a file if it exists
safe_mv() {
  if [ -f "$1" ]; then
    mv "$1" "$2"
    echo "Moved $1 -> $2"
  else
    echo "File not found, skipped: $1"
  fi
}

# Ensure directories exist
:'
safe_mkdir "$PROJECT_ROOT/src/main/java/com/securechat/controller"
safe_mkdir "$PROJECT_ROOT/src/main/java/com/securechat/service"
safe_mkdir "$PROJECT_ROOT/src/main/java/com/securechat/model"
safe_mkdir "$PROJECT_ROOT/src/main/java/com/securechat/repository"
safe_mkdir "$PROJECT_ROOT/src/main/java/com/securechat/security"
safe_mkdir "$PROJECT_ROOT/src/main/java/com/securechat/config"
safe_mkdir "$PROJECT_ROOT/src/main/resources/static/css"
safe_mkdir "$PROJECT_ROOT/src/main/resources/static/js"
safe_mkdir "$PROJECT_ROOT/src/main/resources/static/icon"
safe_mkdir "$PROJECT_ROOT/src/test/java/com/securechat"
'


# Move Java files
safe_mv "$PROJECT_ROOT/SecureChatApplication.java" "$PROJECT_ROOT/src/main/java/com/securechat/"
safe_mv "$PROJECT_ROOT/ChatController.java" "$PROJECT_ROOT/src/main/java/com/securechat/controller/"
safe_mv "$PROJECT_ROOT/RoomController.java" "$PROJECT_ROOT/src/main/java/com/securechat/controller/"
safe_mv "$PROJECT_ROOT/UserController.java" "$PROJECT_ROOT/src/main/java/com/securechat/controller/"

safe_mv "$PROJECT_ROOT/ChatService.java" "$PROJECT_ROOT/src/main/java/com/securechat/service/"
safe_mv "$PROJECT_ROOT/EncryptionService.java" "$PROJECT_ROOT/src/main/java/com/securechat/service/"
safe_mv "$PROJECT_ROOT/DatabaseService.java" "$PROJECT_ROOT/src/main/java/com/securechat/service/"
safe_mv "$PROJECT_ROOT/WebSocketService.java" "$PROJECT_ROOT/src/main/java/com/securechat/service/"
safe_mv "$PROJECT_ROOT/TabSyncService.java" "$PROJECT_ROOT/src/main/java/com/securechat/service/"

safe_mv "$PROJECT_ROOT/User.java" "$PROJECT_ROOT/src/main/java/com/securechat/model/"
safe_mv "$PROJECT_ROOT/Room.java" "$PROJECT_ROOT/src/main/java/com/securechat/model/"
safe_mv "$PROJECT_ROOT/Message.java" "$PROJECT_ROOT/src/main/java/com/securechat/model/"
safe_mv "$PROJECT_ROOT/RoomKey.java" "$PROJECT_ROOT/src/main/java/com/securechat/model/"
safe_mv "$PROJECT_ROOT/Permission.java" "$PROJECT_ROOT/src/main/java/com/securechat/model/"

safe_mv "$PROJECT_ROOT/UserRepository.java" "$PROJECT_ROOT/src/main/java/com/securechat/repository/"
safe_mv "$PROJECT_ROOT/RoomRepository.java" "$PROJECT_ROOT/src/main/java/com/securechat/repository/"
safe_mv "$PROJECT_ROOT/MessageRepository.java" "$PROJECT_ROOT/src/main/java/com/securechat/repository/"

safe_mv "$PROJECT_ROOT/AESEncryption.java" "$PROJECT_ROOT/src/main/java/com/securechat/security/"
safe_mv "$PROJECT_ROOT/HashUtils.java" "$PROJECT_ROOT/src/main/java/com/securechat/security/"

safe_mv "$PROJECT_ROOT/WebSocketConfig.java" "$PROJECT_ROOT/src/main/java/com/securechat/config/"

# Move resources
safe_mv "$PROJECT_ROOT/index.html" "$PROJECT_ROOT/src/main/resources/static/"
safe_mv "$PROJECT_ROOT/style.css" "$PROJECT_ROOT/src/main/resources/static/css/"
safe_mv "$PROJECT_ROOT/style02.css" "$PROJECT_ROOT/src/main/resources/static/css/"
safe_mv "$PROJECT_ROOT/script.js" "$PROJECT_ROOT/src/main/resources/static/js/"
safe_mv "$PROJECT_ROOT/settings.js" "$PROJECT_ROOT/src/main/resources/static/js/"
safe_mv "$PROJECT_ROOT/capt'nKat.png" "$PROJECT_ROOT/src/main/resources/static/icon/"
safe_mv "$PROJECT_ROOT/pirat'Kat.png" "$PROJECT_ROOT/src/main/resources/static/icon/"
safe_mv "$PROJECT_ROOT/application.properties" "$PROJECT_ROOT/src/main/resources/"

# Move test files
safe_mv "$PROJECT_ROOT/SecureChatApplicationTests.java" "$PROJECT_ROOT/src/test/java/com/securechat/"