# Quick Start Guide

Get your Graduation Project Platform up and running in minutes!

## Prerequisites Checklist

- [ ] Flutter SDK installed (3.0+)
- [ ] Android Studio or VS Code with Flutter extensions
- [ ] Git installed

## 5-Minute Setup

### 1. Get Dependencies
```bash
cd graduation_project_platform
flutter pub get
```

### 2. Generate Code
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Add Fonts
Download Cairo font from [Google Fonts](https://fonts.google.com/specimen/Cairo) and place in `assets/fonts/`:
- Cairo-Regular.ttf
- Cairo-Bold.ttf
- Cairo-SemiBold.ttf

### 4. Configure API
Edit `lib/services/api_client.dart`:
```dart
static const String baseUrl = 'YOUR_API_URL';
```

### 5. Run!
```bash
flutter run
```

## Default Credentials (Development)

For testing with mock backend:
- Email: `student@university.edu`
- Password: `password123`

## What's Included

✅ **Login Screen** with authentication
✅ **Home Screen** with project listings
✅ **Project Detail** with full information
✅ **Add Project** with media upload
✅ **Material Design 3** theme
✅ **RTL Arabic** support
✅ **Bloc/Cubit** state management
✅ **Go Router** navigation

## Project Structure

```
lib/
├── main.dart                 # Entry point
├── screens/                  # UI screens
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── project_detail_screen.dart
│   └── add_project_screen.dart
├── models/                   # Data models
│   ├── user.dart
│   └── project.dart
├── cubits/                   # State management
│   └── auth_cubit.dart
├── services/                 # API & business logic
│   ├── api_client.dart
│   └── auth_service.dart
├── widgets/                  # Reusable components
│   ├── project_card.dart
│   └── search_bar_widget.dart
├── constants/               # App constants
│   ├── app_colors.dart
│   └── app_theme.dart
└── utils/                   # Utilities
    └── app_router.dart
```

## Key Features

### 1. Authentication System
- Email/password login
- Session persistence with Hive
- Forgot password functionality
- JWT token management

### 2. Project Management
- Create projects with rich media
- Upload images, videos, documents
- Categorize by field
- Add tech stack and tags
- Privacy settings

### 3. User Interface
- Material Design 3
- Dark mode support
- RTL Arabic language
- Responsive layouts
- Smooth animations

### 4. Search & Discovery
- Advanced search
- Filter by category, tech, year
- Featured projects
- Sort by rating, views, date

## Common Commands

```bash
# Clean build
flutter clean && flutter pub get

# Run in release mode
flutter run --release

# Build APK
flutter build apk

# Run tests
flutter test

# Generate code
flutter pub run build_runner build
```

## Testing the App

### Mock Data
The app includes mock data in screens for testing without a backend.

### Test Users
- **Student**: student@university.edu
- **Supervisor**: supervisor@university.edu
- **Company**: company@example.com

### Test Features
1. ✅ Login with email/password
2. ✅ Browse featured projects
3. ✅ Search and filter projects
4. ✅ View project details
5. ✅ Add new project
6. ✅ Upload media (images, videos, documents)
7. ✅ Rate and comment on projects

## Customization

### Colors
Edit `lib/constants/app_colors.dart`:
```dart
static const Color primaryBlue = Color(0xFF2D5BFF);
static const Color primaryGreen = Color(0xFF00C897);
```

### App Name
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<application android:label="Your App Name">
```

### Package Name
Edit `android/app/build.gradle`:
```gradle
applicationId "com.yourcompany.yourapp"
```

## Backend Integration

### Required Endpoints
- `POST /api/auth/login` - User login
- `POST /api/auth/register` - User registration
- `GET /api/projects` - List projects
- `POST /api/projects` - Create project
- `GET /api/projects/:id` - Project details
- `POST /api/upload/image` - Upload image

See [API_DOCUMENTATION.md](API_DOCUMENTATION.md) for complete API specs.

## Troubleshooting

### "Flutter not found"
```bash
# Add to PATH
export PATH="$PATH:/path/to/flutter/bin"
```

### "Build failed"
```bash
flutter clean
flutter pub get
flutter run
```

### "Font not showing"
- Verify fonts are in `assets/fonts/`
- Check `pubspec.yaml` configuration
- Run `flutter clean`

### "API errors"
- Check API URL in `api_client.dart`
- Verify network connectivity
- Check API endpoint availability

## Next Steps

1. **Set up backend API** - See API_DOCUMENTATION.md
2. **Add Firebase** - For push notifications
3. **Configure signing** - For release builds
4. **Add more features**:
   - Competitions system
   - Real-time chat
   - Collaboration requests
   - Analytics dashboard

## Resources

- 📚 [Full README](README.md)
- 🔧 [Setup Guide](SETUP_GUIDE.md)
- 🌐 [API Documentation](API_DOCUMENTATION.md)
- 📱 [Flutter Docs](https://flutter.dev/docs)
- 🎨 [Material Design 3](https://m3.material.io/)

## Support

Need help?
- Check [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed instructions
- Review [API_DOCUMENTATION.md](API_DOCUMENTATION.md) for backend specs
- Open an issue on GitHub
- Contact the development team

## Development Tips

### Hot Reload
Press `r` in terminal for hot reload during development.

### Debug Mode
```bash
flutter run --debug
```

### Profile Mode (Performance Testing)
```bash
flutter run --profile
```

### Release Mode
```bash
flutter run --release
```

### View Logs
```bash
flutter logs
```

### Generate Icons
Use [flutter_launcher_icons](https://pub.dev/packages/flutter_launcher_icons) package.

### Generate Splash Screen
Use [flutter_native_splash](https://pub.dev/packages/flutter_native_splash) package.

## Production Checklist

Before deploying:
- [ ] Update API base URL
- [ ] Configure Firebase (if using)
- [ ] Set up app signing
- [ ] Test on physical devices
- [ ] Review privacy policy
- [ ] Update app version in pubspec.yaml
- [ ] Generate release build
- [ ] Test release build thoroughly
- [ ] Prepare store assets (icon, screenshots)
- [ ] Write app store description

## License

This project is licensed under the MIT License.

---

**Happy Coding! 🚀**

Need help? Check the detailed [SETUP_GUIDE.md](SETUP_GUIDE.md)
