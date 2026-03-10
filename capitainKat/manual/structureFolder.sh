#mkdir -p SecureChat/src/main/{test/java/com/securechat,resources/static/js/css/icon,java/com/securechat/{controler,service,model,repository,security,config}}
#mkdir -p SecureChat/src/main/{java/com/securechat/{controller,service,model,repository,security,config},resources/static/{js,css,icon}} SecureChat/src/test/java/com/securechat
mkdir -p SecureChat/{src/main/java/com/securechat/{controller,service,model,repository,security,config},src/main/resources/static/{css,js,icon},src/test/java/com/securechat}




<<mapAbove

SecureChat/
├── pom.xml
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── securechat/
│   │   │           ├── SecureChatApplication.java
│   │   │           ├── controller/
│   │   │           │   ├── ChatController.java
│   │   │           │   ├── RoomController.java
│   │   │           │   └── UserController.java
│   │   │           ├── service/
│   │   │           │   ├── ChatService.java
│   │   │           │   ├── EncryptionService.java
│   │   │           │   ├── DatabaseService.java
│   │   │           │   ├── WebSocketService.java
│   │   │           │   └── TabSyncService.java
│   │   │           ├── model/
│   │   │           │   ├── User.java
│   │   │           │   ├── Room.java
│   │   │           │   ├── Message.java
│   │   │           │   ├── RoomKey.java
│   │   │           │   └── Permission.java
│   │   │           ├── repository/
│   │   │           │   ├── UserRepository.java
│   │   │           │   ├── RoomRepository.java
│   │   │           │   └── MessageRepository.java
│   │   │           ├── security/
│   │   │           │   ├── AESEncryption.java
│   │   │           │   └── HashUtils.java
│   │   │           └── config/
│   │   │               └── WebSocketConfig.java
│   │   └── resources/
│   │       ├── static/
│   │       │   ├── index.html
│   │       │   ├── css/
│   │       │   │   ├── style.css
│   │       │   │   └── style02.css
│   │       │   ├── js/
│   │       │   │   ├── script.js
│   │       │   │   └── settings.js
│   │       │   └── icon/
│   │       │       ├── capt'nKat.png
│   │       │       └── pirat'Kat.png
│   │       └── application.properties
│   └── test/
│       └── java/
│           └── com/
│               └── securechat/
│                   └── SecureChatApplicationTests.java


mapAbove