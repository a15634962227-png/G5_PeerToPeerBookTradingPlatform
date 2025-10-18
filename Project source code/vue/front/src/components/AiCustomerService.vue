<template>
  <div class="customer-service">
    <!-- Floating Chat Button -->
    <div 
      v-if="!isOpen" 
      class="chat-button" 
      @click="toggleChat"
      :style="chatButtonStyle"
    >
      <i class="el-icon-service"></i>
      <span class="chat-text">Customer Support</span>
    </div>

    <!-- Chat Window -->
    <div v-if="isOpen" class="chat-window" :style="chatWindowStyle">
      <!-- Chat Header -->
      <div class="chat-header">
        <div class="header-info">
          <i class="el-icon-service"></i>
          <span>Customer Service</span>
        </div>
        <div class="header-actions">
          <i class="el-icon-minus" @click="minimizeChat"></i>
          <i class="el-icon-close" @click="closeChat"></i>
        </div>
      </div>

      <!-- Chat Messages -->
      <div class="chat-messages" ref="messagesContainer">
        <div 
          v-for="(message, index) in messages" 
          :key="index" 
          class="message-item"
          :class="{ 
            'user-message': message.isUser, 
            'ai-message': !message.isUser,
            'helpful-message': message.isHelpful 
          }"
        >
          <div class="message-avatar">
            <i :class="message.isUser ? 'el-icon-user' : 'el-icon-service'"></i>
          </div>
          <div class="message-content">
            <div class="message-bubble">
              {{ message.text }}
            </div>
            <div class="message-time">
              {{ formatTime(message.timestamp) }}
            </div>
          </div>
        </div>
        <div v-if="isTyping" class="message-item ai-message">
          <div class="message-avatar">
            <i class="el-icon-service"></i>
          </div>
          <div class="message-content">
            <div class="message-bubble typing">
              <span class="typing-indicator">
                <span></span>
                <span></span>
                <span></span>
              </span>
            </div>
          </div>
        </div>
      </div>

      <!-- Quick Reply Buttons -->
      <div v-if="showQuickReplies" class="quick-replies">
        <div class="quick-reply-title">Quick Questions:</div>
        <div class="quick-reply-buttons">
          <el-button 
            v-for="(reply, index) in quickReplies" 
            :key="index"
            size="mini"
            @click="sendQuickReply(reply)"
            class="quick-reply-btn"
          >
            {{ reply }}
          </el-button>
        </div>
      </div>

      <!-- Chat Input -->
      <div class="chat-input">
        <el-input
          v-model="currentMessage"
          placeholder="Type your message here..."
          @keyup.enter="sendMessage"
          @focus="hideQuickReplies"
          :disabled="isTyping"
        >
          <el-button 
            slot="append" 
            @click="sendMessage"
            :disabled="isTyping || !currentMessage.trim()"
            icon="el-icon-s-promotion"
          >
            Send
          </el-button>
        </el-input>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'CustomerService',
  data() {
    return {
      isOpen: false,
      currentMessage: '',
      isTyping: false,
      showQuickReplies: true,
      quickReplies: [
        "How to buy books?",
        "How to sell books?",
        "Track my order",
        "Payment issues",
        "Account help"
      ],
      messages: [
        {
          text: "Hello! I'm your customer service assistant for the P2P Book Trading Platform. How can I help you today?",
          isUser: false,
          timestamp: new Date()
        }
      ],
      // AI responses in English only - Enhanced for P2P Book Trading Platform
      aiResponses: {
        greeting: [
          "Hello! Welcome to our P2P Book Trading Platform! How can I assist you today?",
          "Hi there! I'm your AI assistant for book trading. What can I help you with?",
          "Welcome to the community of book lovers! I'm here to help you find, buy, or sell books."
        ],
        book: [
          "I can help you find second-hand books, check availability, or guide you through the buying process. What specific book or genre are you looking for?",
          "Our platform has thousands of second-hand books from various sellers. You can browse by category, search by title/author, or filter by price and condition.",
          "To purchase a book: 1) Find the book you want 2) Check the condition and price 3) Click 'Add to Cart' 4) Proceed to checkout. Simple as that!",
          "Looking for a specific textbook? Try using our advanced search with ISBN or exact title for better results."
        ],
        selling: [
          "Want to sell your books? Go to 'Personal Center' and click 'Add Book' to list your items for sale.",
          "When selling, make sure to: 1) Add clear photos 2) Describe the book condition honestly 3) Set a fair price 4) Respond quickly to buyer inquiries.",
          "You can manage all your listed books through the 'Personal Center' - edit prices, update availability, or remove listings."
        ],
        account: [
          "For account-related questions, access your profile through the 'Personal Center' menu in the top navigation.",
          "To update your account: Go to Personal Center → Profile Settings. You can change your name, contact info, and password there.",
          "Trouble logging in? Please check your username/password. If you forgot your password, use the 'Forgot Password' link on the login page.",
          "Your account dashboard shows your buying history, selling activity, and current balance."
        ],
        order: [
          "View your order history in 'Personal Center' → 'My Orders'. You'll see both your purchases and sales.",
          "Order status meanings: Pending (waiting for payment), Paid (payment received), Shipped (on the way), Completed (delivered).",
          "To cancel an order: Go to 'My Orders', find the order, and click 'Cancel' (only available before shipping).",
          "Having issues with an order? Contact the seller directly through the order details page or reach out to our support team."
        ],
        payment: [
          "We support secure payments through multiple methods. All transactions are protected by our buyer protection program.",
          "Payment process: Add items to cart → Checkout → Choose payment method → Complete payment. You'll receive confirmation emails.",
          "Your account balance can be used for purchases. Add funds through the 'Personal Center' → 'Add Balance' section.",
          "Payment issues? Check your payment method, ensure sufficient funds, or try a different payment option."
        ],
        shipping: [
          "Shipping is handled by individual sellers. Delivery time varies by location - typically 3-7 business days within the same country.",
          "Track your order: Go to 'My Orders' → Click order number → View tracking information (if provided by seller).",
          "Shipping costs are set by sellers and shown at checkout. Some sellers offer free shipping for orders above certain amounts.",
          "International shipping may take 1-3 weeks depending on the destination and shipping method chosen."
        ],
        safety: [
          "Safety tips: 1) Check seller ratings and reviews 2) Use our secure payment system 3) Report suspicious activity 4) Meet in public places for local pickups.",
          "Our platform monitors transactions and user behavior to ensure a safe trading environment for everyone.",
          "Never share personal financial information outside our secure payment system."
        ],
        platform: [
          "Our P2P Book Trading Platform connects book lovers worldwide. Buy and sell second-hand books easily and securely.",
          "Platform features: Advanced search, seller ratings, secure payments, buyer protection, community reviews, and mobile-friendly design.",
          "We have categories for textbooks, novels, academic books, rare books, and more. Something for every reader!"
        ],
        help: [
          "Need help navigating the site? Check our 'Help Center' in the footer for detailed guides and FAQs.",
          "Common actions: Browse books → Add to cart → Checkout → Pay → Wait for delivery. Or: List your books → Wait for buyers → Ship when sold.",
          "For technical issues or disputes, contact our support team through the 'Contact Us' page."
        ],
        general: [
          "I'm here to help with any questions about our book trading platform! Could you please provide more specific details?",
          "That's a great question! As an English-only AI assistant, I'm designed to help international users navigate our platform.",
          "I understand your concern. Here's what I can help you with: finding books, selling books, account issues, orders, payments, and platform features.",
          "For complex issues or disputes, our human support team is available through the 'Contact Us' page. They can assist in multiple languages."
        ]
      }
    }
  },
  computed: {
    chatButtonStyle() {
      return {
        position: 'fixed',
        bottom: '30px',
        right: '30px',
        zIndex: 9999
      }
    },
    chatWindowStyle() {
      return {
        position: 'fixed',
        bottom: '30px',
        right: '30px',
        zIndex: 9999
      }
    }
  },
  methods: {
    toggleChat() {
      this.isOpen = !this.isOpen;
    },
    closeChat() {
      this.isOpen = false;
    },
    minimizeChat() {
      this.isOpen = false;
    },
    sendQuickReply(reply) {
      this.currentMessage = reply;
      this.sendMessage();
    },
    hideQuickReplies() {
      this.showQuickReplies = false;
    },
    sendMessage() {
      if (!this.currentMessage.trim() || this.isTyping) return;

      // Hide quick replies after first message
      this.showQuickReplies = false;

      // Add user message
      this.messages.push({
        text: this.currentMessage,
        isUser: true,
        timestamp: new Date()
      });

      const userMessage = this.currentMessage.toLowerCase();
      this.currentMessage = '';
      
      // Show typing indicator
      this.isTyping = true;
      this.scrollToBottom();

      // Simulate AI response delay
      setTimeout(() => {
        const aiResponse = this.generateAiResponse(userMessage);
        this.messages.push({
          text: aiResponse,
          isUser: false,
          timestamp: new Date()
        });
        
        // Add helpful suggestions after certain responses
        if (userMessage.includes('book') || userMessage.includes('buy')) {
          setTimeout(() => {
            this.messages.push({
              text: "💡 Helpful tip: Use our advanced search filters to find books by condition, price range, or specific genres!",
              isUser: false,
              timestamp: new Date(),
              isHelpful: true
            });
            this.scrollToBottom();
          }, 500);
        }
        
        this.isTyping = false;
        this.scrollToBottom();
      }, 1000 + Math.random() * 2000); // Random delay between 1-3 seconds
    },
    generateAiResponse(userMessage) {
      // Enhanced keyword-based response system (English only)
      const keywords = {
        greeting: ['hello', 'hi', 'hey', 'good morning', 'good afternoon', 'good evening', 'greetings'],
        book: ['book', 'books', 'title', 'author', 'category', 'search', 'find', 'buy', 'purchase', 'novel', 'textbook', 'fiction', 'genre', 'isbn'],
        selling: ['sell', 'selling', 'list', 'listing', 'add book', 'upload', 'post', 'offer'],
        account: ['account', 'profile', 'login', 'register', 'password', 'username', 'settings', 'sign up', 'sign in'],
        order: ['order', 'orders', 'status', 'track', 'cancel', 'history', 'purchase history', 'my orders'],
        payment: ['payment', 'pay', 'credit', 'card', 'wallet', 'transaction', 'money', 'balance', 'checkout', 'billing'],
        shipping: ['shipping', 'delivery', 'ship', 'track', 'arrive', 'location', 'postal', 'address', 'tracking'],
        safety: ['safe', 'safety', 'secure', 'security', 'scam', 'fraud', 'protection', 'trust', 'reliable'],
        platform: ['platform', 'website', 'site', 'how it works', 'features', 'about', 'p2p', 'community'],
        help: ['help', 'support', 'assistance', 'guide', 'tutorial', 'faq', 'how to', 'instructions']
      };

      // Check for specific phrases first (more specific matches)
      const phrases = {
        'how to sell': 'selling',
        'how to buy': 'book',
        'forgot password': 'account',
        'track order': 'shipping',
        'cancel order': 'order',
        'payment failed': 'payment',
        'is it safe': 'safety',
        'how does this work': 'platform'
      };

      // Check phrases first
      for (const [phrase, category] of Object.entries(phrases)) {
        if (userMessage.includes(phrase)) {
          const responses = this.aiResponses[category];
          return responses[Math.floor(Math.random() * responses.length)];
        }
      }

      // Then check individual keywords
      let bestMatch = null;
      let maxMatches = 0;

      for (const [category, words] of Object.entries(keywords)) {
        const matches = words.filter(word => userMessage.includes(word)).length;
        if (matches > maxMatches) {
          maxMatches = matches;
          bestMatch = category;
        }
      }

      if (bestMatch && maxMatches > 0) {
        const responses = this.aiResponses[bestMatch];
        return responses[Math.floor(Math.random() * responses.length)];
      }

      // Default response
      const generalResponses = this.aiResponses.general;
      return generalResponses[Math.floor(Math.random() * generalResponses.length)];
    },
    formatTime(timestamp) {
      return timestamp.toLocaleTimeString('en-US', { 
        hour: '2-digit', 
        minute: '2-digit' 
      });
    },
    scrollToBottom() {
      this.$nextTick(() => {
        const container = this.$refs.messagesContainer;
        if (container) {
          container.scrollTop = container.scrollHeight;
        }
      });
    }
  },
  mounted() {
    // Auto-scroll to bottom on mount
    this.scrollToBottom();
  }
}
</script>

<style scoped>
.ai-customer-service {
  font-family: Arial, sans-serif;
}

/* Chat Button */
.chat-button {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 50px;
  padding: 15px 20px;
  cursor: pointer;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
  min-width: 120px;
}

.chat-button:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
}

.chat-button i {
  font-size: 20px;
}

.chat-text {
  font-size: 14px;
  font-weight: 500;
}

/* Chat Window */
.chat-window {
  width: 350px;
  height: 500px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

/* Chat Header */
.chat-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 15px 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.header-info {
  display: flex;
  align-items: center;
  gap: 10px;
  font-weight: 500;
}

.header-info i {
  font-size: 18px;
}

.header-actions {
  display: flex;
  gap: 10px;
}

.header-actions i {
  cursor: pointer;
  padding: 5px;
  border-radius: 4px;
  transition: background 0.2s;
}

.header-actions i:hover {
  background: rgba(255, 255, 255, 0.2);
}

/* Chat Messages */
.chat-messages {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
  background: #f8f9fa;
}

.message-item {
  display: flex;
  margin-bottom: 15px;
  align-items: flex-start;
  gap: 10px;
}

.user-message {
  flex-direction: row-reverse;
}

.message-avatar {
  width: 35px;
  height: 35px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 16px;
  flex-shrink: 0;
}

.user-message .message-avatar {
  background: #007bff;
  color: white;
}

.ai-message .message-avatar {
  background: #6c757d;
  color: white;
}

.message-content {
  max-width: 70%;
}

.message-bubble {
  background: white;
  padding: 12px 16px;
  border-radius: 18px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  word-wrap: break-word;
}

.user-message .message-bubble {
  background: #007bff;
  color: white;
}

.helpful-message .message-bubble {
  background: linear-gradient(135deg, #28a745, #20c997);
  color: white;
  border-left: 4px solid #ffc107;
  font-size: 13px;
}

.message-time {
  font-size: 12px;
  color: #6c757d;
  margin-top: 5px;
  text-align: center;
}

/* Typing Indicator */
.typing {
  padding: 15px 20px;
}

.typing-indicator {
  display: flex;
  gap: 4px;
}

.typing-indicator span {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #6c757d;
  animation: typing 1.4s infinite ease-in-out;
}

.typing-indicator span:nth-child(1) {
  animation-delay: -0.32s;
}

.typing-indicator span:nth-child(2) {
  animation-delay: -0.16s;
}

@keyframes typing {
  0%, 80%, 100% {
    transform: scale(0);
    opacity: 0.5;
  }
  40% {
    transform: scale(1);
    opacity: 1;
  }
}

/* Quick Replies */
.quick-replies {
  padding: 15px 20px;
  background: #f8f9fa;
  border-top: 1px solid #e9ecef;
}

.quick-reply-title {
  font-size: 12px;
  color: #6c757d;
  margin-bottom: 10px;
  font-weight: 500;
}

.quick-reply-buttons {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.quick-reply-btn {
  font-size: 12px !important;
  padding: 6px 12px !important;
  height: auto !important;
  line-height: 1.2 !important;
  background: white !important;
  border: 1px solid #dee2e6 !important;
  color: #495057 !important;
  border-radius: 15px !important;
  transition: all 0.2s ease !important;
}

.quick-reply-btn:hover {
  background: #007bff !important;
  border-color: #007bff !important;
  color: white !important;
  transform: translateY(-1px);
}

/* Chat Input */
.chat-input {
  padding: 15px 20px;
  border-top: 1px solid #e9ecef;
  background: white;
}

.chat-input .el-input-group__append {
  background: #007bff;
  border-color: #007bff;
  color: white;
}

.chat-input .el-button:hover {
  background: #0056b3;
  border-color: #0056b3;
}

.chat-input .el-button:disabled {
  background: #6c757d;
  border-color: #6c757d;
}

/* Scrollbar Styling */
.chat-messages::-webkit-scrollbar {
  width: 6px;
}

.chat-messages::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.chat-messages::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.chat-messages::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

/* Responsive Design */
@media (max-width: 768px) {
  .chat-window {
    width: calc(100vw - 20px);
    height: calc(100vh - 100px);
    bottom: 10px;
    right: 10px;
    max-width: 350px;
    max-height: 500px;
  }
  
  .chat-button {
    min-width: 80px;
    padding: 10px 14px;
    bottom: 20px;
    right: 20px;
  }
  
  .chat-text {
    font-size: 11px;
  }
  
  .quick-reply-buttons {
    flex-direction: column;
  }
  
  .quick-reply-btn {
    width: 100%;
    margin-bottom: 5px;
  }
  
  .message-content {
    max-width: 85%;
  }
  
  .chat-input {
    padding: 10px 15px;
  }
  
  .chat-header {
    padding: 10px 15px;
  }
}
</style>
