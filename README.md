# 📝 Note & News App

A Flutter application that combines personal note management with the latest news updates. Users can manage their daily notes, attach images, and stay informed through a simple and user-friendly interface.

## 📱 Features

### 🔐 Authentication
- Sign up and login with Firebase Authentication.
- Google Sign-In.
- Forgot password functionality.
- User profile management.

### 📝 Notes Management
- Create new notes.
- Edit and delete notes.
- Attach images to notes.
- View and organize personal notes.
- Search through notes.
- Store notes securely using Cloud Firestore.

### 📰 News
- Browse the latest news.
- Fetch news data using API integration.
- Display news articles in an organized interface.

### 🎨 User Experience
- Clean and simple UI.
- Reusable Flutter widgets.
- Organized feature-based project structure.

## 🛠️ Tech Stack

| Technology | Usage |
|---|---|
| Flutter | Cross-platform development |
| Dart | Programming language |
| Firebase Authentication | User authentication |
| Cloud Firestore | Cloud database |
| Google Sign-In | Social authentication |
| Dio | API requests |
| REST API | News data integration |
| Image Picker | Image selection |
| Flutter Bloc / Cubit | State management |

## 📂 Project Structure

```text
lib/
├── core/
│   ├── func/
│   ├── handelerror/
│   ├── service/
│   ├── theme/
│   ├── validation/
│   └── widget/
│
├── feature/
│   ├── auth/
│   ├── home/
│   ├── newsPage/
│   ├── note/
│   ├── onboarding/
│   └── profile/
│
└── main.dart
```

## ⚙️ Installation & Setup

1. Clone the repository:

```bash
git clone https://github.com/IbrahimJamal1/Note-News-App.git
```

2. Navigate to the project directory:

```bash
cd Note-News-App
```

3. Install dependencies:

```bash
flutter pub get
```

4. Configure Firebase:
   - Create a Firebase project.
   - Register your Android/iOS application.
   - Configure Firebase Authentication.
   - Enable Google Sign-In.
   - Set up Cloud Firestore.
   - Add the required Firebase configuration files.

5. Run the application:

```bash
flutter run
```

## 👨‍💻 Developer

**Ibrahim Gamal Ibrahim**

Flutter Developer

- GitHub: [IbrahimJamal1](https://github.com/IbrahimJamal1)
- LinkedIn: [Ibrahim Gamal](https://www.linkedin.com/in/ibrahimgamal-/)

---

⭐ If you find this project useful, feel free to star the repository!
