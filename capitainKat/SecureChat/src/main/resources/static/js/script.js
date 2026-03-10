// Updated JavaScript to work with Java backend
class SecureChat {
    constructor() {
        this.stompClient = null;
        this.connected = false;
        this.init();
    }
    
    async init() {
        await this.connectWebSocket();
        this.setupEventListeners();
    }
    
    async connectWebSocket() {
        const socket = new SockJS('/ws');
        this.stompClient = Stomp.over(socket);
        
        this.stompClient.connect({}, (frame) => {
            console.log('Connected: ' + frame);
            this.connected = true;
            this.updateConnectionStatus('online');
            
            // Subscribe to topics
            this.stompClient.subscribe('/topic/public', (message) => {
                this.handleIncomingMessage(JSON.parse(message.body));
            });
            
            this.stompClient.subscribe('/topic/presence', (message) => {
                this.handlePresence(JSON.parse(message.body));
            });
            
            this.stompClient.subscribe('/topic/typing', (message) => {
                this.handleTyping(JSON.parse(message.body));
            });
            
            // Subscribe to user-specific queue
            this.stompClient.subscribe('/user/queue/messages', (message) => {
                this.handleIncomingMessage(JSON.parse(message.body));
            });
            
        }, (error) => {
            console.error('Connection error: ', error);
            this.updateConnectionStatus('offline');
            setTimeout(() => this.connectWebSocket(), 5000);
        });
    }
    
    sendMessage(message) {
        if (this.connected && this.stompClient) {
            this.stompClient.send("/app/chat.send", {}, JSON.stringify(message));
        } else {
            this.queueOfflineMessage(message);
        }
    }
    
    sendTypingStatus(roomId, isTyping) {
        if (this.connected && this.stompClient) {
            this.stompClient.send("/app/chat.typing", {}, JSON.stringify({
                roomId: roomId,
                user: this.state.currentUser,
                isTyping: isTyping
            }));
        }
    }
    
    // Rest of the methods remain similar but use the new backend APIs
    // ...
}

// Initialize when document is ready
document.addEventListener('DOMContentLoaded', () => {
    window.chatApp = new SecureChat();
});