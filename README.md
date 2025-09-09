# 🎯 Smart Inventory Management System

A modern, feature-rich Flutter application for intelligent inventory management with Material 3 design and advanced user experience.

![Flutter](https://img.shields.io/badge/Flutter-3.35.1-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.9.0-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/Material%203-6750A4?style=for-the-badge&logo=material-design&logoColor=white)

## ✨ Features

### 🔐 **Advanced Authentication System**
- **Secure Login**: User credential validation with demo database
- **Guest Mode**: Explore app functionality without creating an account
- **Session Management**: Remember me functionality and persistent login
- **Role-based Access**: Different user roles (Manager, User, Guest, Admin)

### 🎨 **Modern UI/UX Design**
- **Material 3 Design System**: Latest design principles and components
- **Smooth Animations**: Advanced transitions and interactive elements
- **Glass Morphism Effects**: Modern visual effects and blur backgrounds
- **Responsive Layout**: Optimized for web, mobile, and desktop platforms
- **Dark/Light Theme Support**: Comprehensive theming system

### 📦 **Product Management**
- **Product Groups**: Categorized inventory organization
- **Visual Cards**: Modern card-based interface with hover effects
- **Search & Filter**: Real-time search functionality
- **Statistics Dashboard**: Overview of inventory metrics
- **Interactive Components**: Engaging user interactions

### 🎪 **Enhanced User Experience**
- **Animated Splash Screen**: Professional app loading experience
- **Smart Navigation**: Intuitive page transitions and routing
- **Error Handling**: User-friendly error messages and validation
- **Loading States**: Visual feedback during operations
- **Accessibility**: WCAG compliant design elements

## 🚀 Demo Credentials

### **Primary User Account**
```
Email: ridhimatalki@gmail.com
Password: motichoti
Role: Manager
```

### **Additional Demo Accounts**
```
Email: demo@smartinventory.com
Password: demo123
Role: Demo User

Email: admin@inventory.com
Password: admin123
Role: Administrator

Email: test@example.com
Password: password
Role: User
```

### **Guest Mode**
- Click "Continue as Guest" on login screen
- Explore app with limited functionality
- No account required

## 🏗️ Technical Architecture

### **Frontend Framework**
- **Flutter 3.35.1**: Cross-platform development
- **Dart 3.9.0**: Modern programming language
- **Material 3**: Latest UI design system

### **State Management**
- **StatefulWidget**: Local state management
- **SharedPreferences**: Persistent data storage
- **Animation Controllers**: Smooth UI transitions

### **Design Patterns**
- **Mixin Classes**: Reusable color palettes
- **Service Classes**: Authentication logic separation
- **Widget Composition**: Modular UI components

### **Dependencies**
```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  animate_do: ^3.1.2
  double_back_to_close_app: ^2.1.0
  cached_network_image: ^3.4.1
  http: ^1.3.0
  shared_preferences: ^2.4.0
```

## 📱 Screenshots & Features

### **Authentication Flow**
- Modern splash screen with animated logo
- Professional login interface with validation
- Guest mode option for instant access

### **Home Dashboard**
- Interactive product group cards
- Real-time search functionality
- Statistics overview
- Role-based user information

### **Product Management**
- Visual product cards with images
- Category-based organization
- Hover effects and animations
- Add/Edit functionality (authenticated users)

## 🛠️ Installation & Setup

### **Prerequisites**
- Flutter SDK 3.35.1 or higher
- Dart SDK 3.9.0 or higher
- Chrome browser (for web development)

### **Installation Steps**

1. **Clone the Repository**
```bash
git clone https://github.com/Priyanshuzz/INVENTORY-MANAGEMENT-SYSTEM-APP.git
cd INVENTORY-MANAGEMENT-SYSTEM-APP
```

2. **Install Dependencies**
```bash
flutter pub get
```

3. **Run the Application**
```bash
# For Web (Recommended)
flutter run -d chrome

# For Android
flutter run -d android

# For iOS
flutter run -d ios
```

## 🎯 Usage Guide

### **Getting Started**
1. Launch the application
2. Choose login method:
   - **Sign In**: Use demo credentials
   - **Continue as Guest**: Explore without account

### **Navigation**
- **Home Screen**: View product groups and statistics
- **Product Groups**: Organize inventory by categories
- **Search**: Find specific products or categories
- **Profile**: User information and settings

### **Guest Mode Limitations**
- View-only access to product groups
- Cannot add or edit inventory items
- Limited personalization options
- Upgrade prompts for full functionality

## 🔧 Development Features

### **Code Quality**
- **Type Safety**: Full Dart null safety implementation
- **Error Handling**: Comprehensive error management
- **Code Documentation**: Well-documented components
- **Responsive Design**: Multi-platform compatibility

### **Performance Optimizations**
- **Lazy Loading**: Efficient resource management
- **Animation Optimization**: Smooth 60fps animations
- **Memory Management**: Proper disposal of controllers
- **Asset Optimization**: Optimized images and resources

## 🌟 Key Enhancements

### **Modern UI Improvements**
- Material 3 color system implementation
- Advanced animation controllers
- Glass morphism visual effects
- Responsive grid layouts
- Interactive hover states

### **Authentication Enhancements**
- Demo user database system
- Session persistence
- Role-based access control
- Guest mode functionality
- Secure credential validation

### **User Experience**
- Smooth page transitions
- Loading state management
- Error message optimization
- Accessibility improvements
- Multi-platform support

## 📋 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   └── Product.dart
├── screens/                  # UI screens
│   ├── splash_screen/
│   ├── login_screen/
│   ├── home_screen/
│   ├── product_screen/
│   └── ...
├── widgets/                  # Reusable components
│   ├── product_card.dart
│   ├── product_group_card.dart
│   └── ...
├── services/                 # Business logic
│   └── demo_auth_service.dart
├── utils/                    # Utilities
│   └── color_palette.dart
└── functions/               # Helper functions
    └── confirm_dialog.dart
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for the design system
- Open source community for packages and support

## 📞 Contact

**Developer**: Priyanshu
**Repository**: [https://github.com/Priyanshuzz/INVENTORY-MANAGEMENT-SYSTEM-APP](https://github.com/Priyanshuzz/INVENTORY-MANAGEMENT-SYSTEM-APP)

---

⭐ **Star this repository if you found it helpful!** ⭐