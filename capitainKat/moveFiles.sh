#!/bin/bash

# Root directory
PROJECT_ROOT="SecureChat"


# Move Java files
mv $PROJECT_ROOT/SecureChatApplication.java $PROJECT_ROOT/src/main/java/com/securechat/
mv $PROJECT_ROOT/ChatController.java $PROJECT_ROOT/src/main/java/com/securechat/controller/
mv $PROJECT_ROOT/RoomController.java $PROJECT_ROOT/src/main/java/com/securechat/controller/
mv $PROJECT_ROOT/UserController.java $PROJECT_ROOT/src/main/java/com/securechat/controller/

mv $PROJECT_ROOT/ChatService.java $PROJECT_ROOT/src/main/java/com/securechat/service/
mv $PROJECT_ROOT/EncryptionService.java $PROJECT_ROOT/src/main/java/com/securechat/service/
mv $PROJECT_ROOT/DatabaseService.java $PROJECT_ROOT/src/main/java/com/securechat/service/
mv $PROJECT_ROOT/WebSocketService.java $PROJECT_ROOT/src/main/java/com/securechat/service/
mv $PROJECT_ROOT/TabSyncService.java $PROJECT_ROOT/src/main/java/com/securechat/service/

mv $PROJECT_ROOT/User.java $PROJECT_ROOT/src/main/java/com/securechat/model/
mv $PROJECT_ROOT/Room.java $PROJECT_ROOT/src/main/java/com/securechat/model/
mv $PROJECT_ROOT/Message.java $PROJECT_ROOT/src/main/java/com/securechat/model/
mv $PROJECT_ROOT/RoomKey.java $PROJECT_ROOT/src/main/java/com/securechat/model/
mv $PROJECT_ROOT/Permission.java $PROJECT_ROOT/src/main/java/com/securechat/model/

mv $PROJECT_ROOT/UserRepository.java $PROJECT_ROOT/src/main/java/com/securechat/repository/
mv $PROJECT_ROOT/RoomRepository.java $PROJECT_ROOT/src/main/java/com/securechat/repository/
mv $PROJECT_ROOT/MessageRepository.java $PROJECT_ROOT/src/main/java/com/securechat/repository/

mv $PROJECT_ROOT/AESEncryption.java $PROJECT_ROOT/src/main/java/com/securechat/security/
mv $PROJECT_ROOT/HashUtils.java $PROJECT_ROOT/src/main/java/com/securechat/security/

mv $PROJECT_ROOT/WebSocketConfig.java $PROJECT_ROOT/src/main/java/com/securechat/config/

# Move resources
mv $PROJECT_ROOT/index.html $PROJECT_ROOT/src/main/resources/static/
mv $PROJECT_ROOT/style.css $PROJECT_ROOT/src/main/resources/static/css/
mv $PROJECT_ROOT/style02.css $PROJECT_ROOT/src/main/resources/static/css/
mv $PROJECT_ROOT/script.js $PROJECT_ROOT/src/main/resources/static/js/
mv $PROJECT_ROOT/settings.js $PROJECT_ROOT/src/main/resources/static/js/
mv $PROJECT_ROOT/capt'nKat.png $PROJECT_ROOT/src/main/resources/static/icon/
mv $PROJECT_ROOT/pirat'Kat.png $PROJECT_ROOT/src/main/resources/static/icon/
mv $PROJECT_ROOT/application.properties $PROJECT_ROOT/src/main/resources/

# Move test files
mv $PROJECT_ROOT/SecureChatApplicationTests.java $PROJECT_ROOT/src/test/java/com/securechat/
