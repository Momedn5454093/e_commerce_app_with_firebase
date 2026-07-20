# E-Commerce App 🛒

A modern, full-featured E-Commerce application built with Flutter and Firebase. This app demonstrates a robust architecture using BLoC (Cubit) for state management and follows a clean MVVM-like structure.

## 🚀 Features

- **Authentication**: Secure Login and Registration using Firebase Authentication.
- **Product Browsing**: Dynamic home page with featured products and categories.
- **Product Details**: Comprehensive view of product information, pricing, and images.
- **Cart Management**: Add/remove items, update quantities, and real-time subtotal calculation.
- **Favorites**: Save your favorite products for quick access.
- **Checkout Flow**: 
  - Location selection.
  - Payment method management (Add/Select Cards).
  - Order summary and completion.
- **User Profile**: Manage account details and preferences.
- **Splash Screen**: Custom native splash screen for a polished start.
- **Persistent Navigation**: Smooth bottom navigation bar that persists across screens.

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc) (Cubit)
- **Backend**: [Firebase](https://firebase.google.com/) (Auth, Core)
- **Navigation**: [persistent_bottom_nav_bar_v2](https://pub.dev/packages/persistent_bottom_nav_bar_v2)
- **Image Loading**: [cached_network_image](https://pub.dev/packages/cached_network_image)
- **Architecture**: MVVM (Model-View-ViewModel)

## 📁 Project Structure

```text
lib/
├── models/             # Data models
├── services/           # External API/Firebase services
├── utilies/            # Helper classes, constants, routes
├── view_models/        # Cubits (Business Logic)
│   ├── auth_cubit/
│   ├── cart_cubit/
│   ├── home_cubit/
│   └── ...
└── views/              # UI Components
    ├── pages/          # Full screen pages
    └── widgets/        # Reusable UI components
```

## 🏁 Getting Started

### Prerequisites

- Flutter SDK (latest stable version recommended)
- Firebase Account
- Android Studio / VS Code

### Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup:**
   - Create a new Firebase project in the [Firebase Console](https://console.firebase.google.com/).
   - Add Android/iOS apps to your Firebase project.
   - Download and place `google-services.json` (for Android) and `GoogleService-Info.plist` (for iOS) in their respective directories, or use `flutterfire configure` to generate `lib/firebase_options.dart`.

4. **Run the app:**
   ```bash
   flutter run
   ```

## 📸 Screenshots

*(Add screenshots here after running the app)*

## 🤝 Contributing

Feel free to fork this project and contribute by submitting pull requests. For major changes, please open an issue first to discuss what you would like to change.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
