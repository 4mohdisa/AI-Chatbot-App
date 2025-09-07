# ChatGennie 🤖💬

<div align="center">
  <img src="assets/Logo/logo.png" alt="ChatGennie Logo" width="120" height="120">
  
  **An AI-Powered Conversational Assistant with Image Generation**
  
  [![Flutter](https://img.shields.io/badge/Flutter-3.x-blue.svg)](https://flutter.dev/)
  [![Dart](https://img.shields.io/badge/Dart-2.18.5+-blue.svg)](https://dart.dev/)
  [![OpenAI](https://img.shields.io/badge/OpenAI-GPT--3.5--turbo-green.svg)](https://openai.com/)
  [![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE.md)
</div>

## 📱 Overview

ChatGennie is a sophisticated Flutter-based mobile application that harnesses the power of OpenAI's GPT-3.5-turbo and DALL-E APIs to deliver an intelligent conversational experience. The app combines advanced AI capabilities with an intuitive user interface, offering both text-based conversations and AI-generated images.

## ✨ Key Features

### 🧠 **AI Conversations**
- **Real-time Chat**: Powered by OpenAI's GPT-3.5-turbo model
- **Context-Aware Responses**: Maintains conversation history and context
- **Multi-language Support**: English, Arabic, Spanish, Bengali, and Hindi
- **Smart Message Management**: Share, regenerate, and clear conversations

### 🎨 **AI Image Generation**
- **Creative Image Creation**: Generate unique images from text descriptions
- **High-Quality Output**: Powered by DALL-E AI technology
- **Image Management**: Save, share, and download generated images
- **Gallery View**: Organized grid layout for browsing generated content

### 🎤 **Voice Integration**
- **Speech-to-Text**: Convert voice input to text messages
- **Text-to-Speech**: Listen to AI responses with natural voice synthesis
- **Multi-language Voice Support**: Voice input/output in multiple languages
- **Real-time Processing**: Instant voice recognition and conversion

### 🎨 **User Experience**
- **Adaptive Themes**: Dynamic light and dark mode switching
- **Responsive Design**: Optimized for various screen sizes and orientations
- **Smooth Animations**: Engaging transitions and loading states
- **Intuitive Navigation**: Clean, modern Material Design interface

### 💎 **Premium Features**
- **Usage Tracking**: Monitor message and image generation limits
- **Subscription Tiers**: Free (50 messages, 10 images) and Premium (unlimited)
- **Ad-Free Experience**: Premium users enjoy uninterrupted usage
- **Priority Support**: Enhanced customer support for premium subscribers

## 📸 Screenshots

<div align="center">
  <table>
    <tr>
      <td align="center">
        <img src="Screenshot5.png" alt="Image Generation Gallery" width="250">
        <br>
        <em>AI Image Generation Gallery</em>
      </td>
      <td align="center">
        <img src="Screenshot8.png" alt="Chat Interface" width="250">
        <br>
        <em>Conversational AI Interface</em>
      </td>
    </tr>
  </table>
</div>

## 🏗️ Technical Architecture

### **Framework & Tools**
- **Frontend**: Flutter 3.x with Dart 2.18.5+
- **State Management**: GetX for reactive state management
- **UI Framework**: Material Design with custom theming
- **Local Storage**: GetStorage for persistent data
- **Network Layer**: Dio HTTP client with interceptors

### **AI Integration**
- **Language Model**: OpenAI GPT-3.5-turbo for conversations
- **Image Generation**: DALL-E API for AI-powered image creation
- **Voice Processing**: Native speech-to-text and text-to-speech
- **API Management**: RESTful API integration with error handling

### **Key Dependencies**
```yaml
dependencies:
  flutter: sdk
  get: ^4.6.5                    # State management
  flutter_screenutil: ^5.5.4    # Responsive design
  speech_to_text: ^6.1.1        # Voice input
  flutter_tts: ^3.6.3           # Voice output
  dio: ^5.0.0                    # HTTP client
  google_fonts: ^4.0.0          # Typography
  simple_animations: ^5.0.0     # UI animations
  share_plus: ^6.3.0            # Content sharing
```

## 📁 Project Structure

```
lib/
├── main.dart                     # Application entry point
├── binding/                      # Dependency injection
│   └── splash_binding.dart
├── controller/                   # Business logic layer
│   ├── chat_controller.dart      # Chat functionality
│   ├── home_controller.dart      # Home screen logic
│   ├── image_controller.dart     # Image generation
│   └── splash_controller.dart    # App initialization
├── model/                        # Data models
│   ├── chat_model/              # Chat message structure
│   └── dalle_image_model/       # Image generation models
├── routes/                       # Navigation system
│   ├── pages.dart               # Page definitions
│   └── routes.dart              # Route constants
├── services/                     # External services
│   ├── api_services.dart        # OpenAI API integration
│   └── network_client.dart      # HTTP client wrapper
├── utils/                        # Utilities & constants
│   ├── assets.dart              # Asset path constants
│   ├── custom_color.dart        # Color palette
│   ├── dimensions.dart          # Responsive dimensions
│   ├── strings.dart             # Text constants
│   └── Flutter Theam/           # Theme configuration
├── views/                        # UI screens
│   ├── splash_screen/           # App launch screen
│   ├── home_screen.dart         # Main navigation
│   ├── chat_screen.dart         # Chat interface
│   └── image_screen.dart        # Image generation UI
└── widgets/                      # Reusable components
    ├── api/                     # API-related widgets
    ├── appbar/                  # Custom app bars
    ├── chat_message_widget.dart # Chat bubbles
    └── inputs_widgets/          # Input components
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or later)
- Dart SDK (2.18.5 or later)
- Android Studio / VS Code
- OpenAI API key

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/4mohdisa/chatgennie.git
   cd chatgennie
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API Keys**
   ```bash
   # Create a .env file in the root directory
   echo "OPENAI_API_KEY=your_openai_api_key_here" > .env
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

### Building for Production

#### Android
```bash
flutter build apk --release
# or for App Bundle
flutter build appbundle --release
```

#### iOS
```bash
flutter build ios --release
```

## 🔧 Configuration

### Environment Setup
Create a `.env` file in the project root:
```env
OPENAI_API_KEY=sk-your-openai-api-key
OPENAI_BASE_URL=https://api.openai.com/v1/
APP_VERSION=1.0.0
```

### Firebase Configuration (Optional)
For additional features like analytics and crash reporting:
```bash
flutter pub add firebase_core
flutterfire configure
```

## 📊 Features in Detail

### Chat Functionality
- **Real-time Messaging**: Instant responses with typing indicators
- **Message History**: Persistent conversation storage
- **Context Awareness**: Maintains conversation context across messages
- **Error Handling**: Graceful handling of network issues and API limits

### Image Generation
- **Text-to-Image**: Create images from descriptive text prompts
- **Style Variations**: Support for different artistic styles and formats
- **High Resolution**: Generate images up to 1024x1024 pixels
- **Batch Processing**: Generate multiple variations of the same prompt

### Voice Features
- **Multi-language Recognition**: Support for 5+ languages
- **Natural Voice Synthesis**: High-quality text-to-speech output
- **Noise Cancellation**: Advanced audio processing for clear input
- **Offline Capability**: Basic voice processing works offline

## 🔒 Security & Privacy

- **API Key Protection**: Secure storage of API credentials
- **Data Encryption**: Local data encrypted using platform security
- **Privacy First**: No conversation data stored on external servers
- **GDPR Compliant**: User data handling follows privacy regulations

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE.md](LICENSE.md) file for details.

## 🆘 Support

- **Documentation**: [Wiki](https://github.com/4mohdisa/chatgennie/wiki)
- **Issues**: [GitHub Issues](https://github.com/4mohdisa/chatgennie/issues)
- **Discussions**: [GitHub Discussions](https://github.com/4mohdisa/chatgennie/discussions)
- **Email**: mohdisa233@gmail.com

## 🎯 Roadmap

### Upcoming Features
- [ ] **Cloud Sync**: Cross-device conversation synchronization
- [ ] **Custom Models**: Support for different AI models
- [ ] **Plugin System**: Extensible functionality with plugins
- [ ] **Team Collaboration**: Shared workspaces and conversations
- [ ] **Advanced Analytics**: Usage insights and conversation analysis

### Version History
- **v1.0.0** - Initial release with core chat and image generation
- **v1.1.0** - Voice features and multi-language support
- **v1.2.0** - Premium subscriptions and advanced UI

## 🙏 Acknowledgments

- [OpenAI](https://openai.com/) for providing the GPT and DALL-E APIs
- [Flutter Team](https://flutter.dev/) for the amazing framework
- [GetX Community](https://github.com/jonataslaw/getx) for state management

---