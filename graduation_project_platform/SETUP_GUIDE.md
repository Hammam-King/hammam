# Setup Guide for Graduation Project Platform

This guide will help you set up and run the graduation project platform on your local machine.

## Prerequisites

### Required Software
1. **Flutter SDK** (3.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Add Flutter to your PATH

2. **Dart SDK** (3.0 or higher)
   - Comes bundled with Flutter

3. **IDE** (Choose one)
   - Android Studio (recommended)
   - VS Code with Flutter extensions
   - IntelliJ IDEA

4. **Platform-Specific Requirements**
   - **Android**: Android Studio with Android SDK
   - **iOS**: Xcode (Mac only) with CocoaPods

## Step-by-Step Setup

### 1. Clone and Navigate
```bash
cd graduation_project_platform
```

### 2. Verify Flutter Installation
```bash
flutter doctor
```
This command checks your Flutter installation and displays any issues.

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Generate Required Files
The project uses code generation for Hive and JSON serialization:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Download and Add Cairo Font

#### Option A: Download Manually
1. Go to [Google Fonts - Cairo](https://fonts.google.com/specimen/Cairo)
2. Download the font family
3. Extract the ZIP file
4. Copy these files to `assets/fonts/`:
   - `Cairo-Regular.ttf`
   - `Cairo-Bold.ttf`
   - `Cairo-SemiBold.ttf`

#### Option B: Use Command Line
```bash
# Create fonts directory
mkdir -p assets/fonts

# Download Cairo fonts (you'll need to download from Google Fonts manually)
# or use a package manager if available
```

### 6. Configure Backend API

Open `lib/services/api_client.dart` and update the base URL:

```dart
static const String baseUrl = 'https://your-api-url.com';
```

Replace `'https://your-api-url.com'` with your actual backend API URL.

### 7. Platform-Specific Setup

#### Android Setup

1. **Update App ID** (Optional)

   Edit `android/app/build.gradle`:
   ```gradle
   defaultConfig {
       applicationId "com.yourcompany.graduation_project_platform"
       minSdkVersion 21
       targetSdkVersion 33
   }
   ```

2. **Update App Name**

   Edit `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <application
       android:label="منصة مشاريع التخرج"
       ...>
   ```

3. **Permissions**

   The app needs these permissions (already configured):
   - Internet access
   - Camera (for photo capture)
   - Storage (for file uploads)

#### iOS Setup (Mac Only)

1. **Install CocoaPods**
   ```bash
   sudo gem install cocoapods
   ```

2. **Install iOS Dependencies**
   ```bash
   cd ios
   pod install
   cd ..
   ```

3. **Update Bundle ID**

   Open `ios/Runner.xcworkspace` in Xcode and update:
   - Bundle Identifier
   - Display Name

4. **Update Info.plist**

   Add required permissions in `ios/Runner/Info.plist`:
   ```xml
   <key>NSCameraUsageDescription</key>
   <string>نحتاج للوصول للكاميرا لالتقاط صور المشروع</string>
   <key>NSPhotoLibraryUsageDescription</key>
   <string>نحتاج للوصول للصور لرفع صور المشروع</string>
   ```

### 8. Run the App

#### Run on Android Emulator
```bash
flutter run
```

#### Run on iOS Simulator (Mac Only)
```bash
flutter run -d ios
```

#### Run on Physical Device
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

### 9. Build for Production

#### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

#### Android App Bundle (for Play Store)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

#### iOS (Mac Only)
```bash
flutter build ios --release
```
Then use Xcode to archive and upload to App Store.

## Environment Configuration

### Development Environment
For development, you can use mock data. The app includes mock data in screens for testing.

### Production Environment
1. Set up your backend API
2. Update API endpoints in `lib/services/api_client.dart`
3. Configure authentication tokens
4. Set up push notifications (Firebase)
5. Configure analytics

## Backend API Requirements

Your backend should implement these endpoints:

### Authentication
- `POST /api/auth/login` - User login
- `POST /api/auth/register` - User registration
- `POST /api/auth/logout` - User logout
- `POST /api/auth/forgot-password` - Request password reset
- `POST /api/auth/reset-password` - Reset password with token

### Users
- `GET /api/users/:id` - Get user profile
- `PUT /api/users/:id` - Update user profile
- `GET /api/users/:id/projects` - Get user's projects

### Projects
- `GET /api/projects` - List projects (with pagination and filters)
- `GET /api/projects/:id` - Get project details
- `POST /api/projects` - Create new project
- `PUT /api/projects/:id` - Update project
- `DELETE /api/projects/:id` - Delete project
- `POST /api/projects/:id/rate` - Rate a project
- `POST /api/projects/:id/comment` - Comment on a project

### Media Upload
- `POST /api/upload/image` - Upload image
- `POST /api/upload/video` - Upload video
- `POST /api/upload/document` - Upload document

## Troubleshooting

### Common Issues

#### 1. "Flutter command not found"
**Solution**: Add Flutter to your PATH:
```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

#### 2. "Pod install failed"
**Solution**:
```bash
cd ios
pod repo update
pod install
cd ..
```

#### 3. "Build failed with exception"
**Solution**: Clean and rebuild:
```bash
flutter clean
flutter pub get
flutter run
```

#### 4. "MissingPluginException"
**Solution**: Restart the app:
```bash
flutter clean
flutter pub get
# Stop the app
flutter run
```

#### 5. Font not displaying correctly
**Solution**:
- Verify font files are in `assets/fonts/`
- Run `flutter clean && flutter pub get`
- Check `pubspec.yaml` font configuration

#### 6. API connection errors
**Solution**:
- Verify backend URL in `api_client.dart`
- Check network connectivity
- Verify API endpoints are accessible
- Check CORS configuration on backend

### Debug Mode Issues

If you encounter issues in debug mode:
```bash
flutter run --debug
flutter logs
```

### Performance Issues

If the app is slow:
```bash
# Run in profile mode
flutter run --profile

# Or release mode
flutter run --release
```

## Testing

### Run Unit Tests
```bash
flutter test
```

### Run Integration Tests
```bash
flutter test integration_test
```

### Run Widget Tests
```bash
flutter test test/widget_test.dart
```

## Additional Configuration

### Firebase Setup (Optional)
For push notifications and analytics:

1. Create a Firebase project
2. Add Android and iOS apps
3. Download configuration files:
   - `google-services.json` → `android/app/`
   - `GoogleService-Info.plist` → `ios/Runner/`
4. Update `pubspec.yaml` with Firebase packages

### Deep Linking (Optional)
Configure deep links for sharing projects:

#### Android
Update `android/app/src/main/AndroidManifest.xml`

#### iOS
Update `ios/Runner/Info.plist`

## Code Generation

When you modify models with annotations:
```bash
# Watch for changes and auto-generate
flutter pub run build_runner watch

# Generate once
flutter pub run build_runner build --delete-conflicting-outputs
```

## Database Setup (Hive)

Hive is automatically initialized in `main.dart`. No additional setup required.

To clear local data during development:
```bash
# Android
adb shell run-as com.yourcompany.graduation_project_platform rm -rf /data/data/com.yourcompany.graduation_project_platform/app_flutter

# iOS
# Delete app and reinstall
```

## Continuous Integration

### GitHub Actions Example
Create `.github/workflows/flutter.yml`:
```yaml
name: Flutter CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    - uses: subosito/flutter-action@v2
      with:
        flutter-version: '3.0.0'
    - run: flutter pub get
    - run: flutter test
    - run: flutter build apk
```

## Next Steps

After setup:
1. Customize the app colors and theme in `lib/constants/`
2. Implement additional screens as needed
3. Connect to your backend API
4. Test all features thoroughly
5. Configure app signing for release builds
6. Submit to app stores

## Support

For issues and questions:
- Check the main README.md
- Review Flutter documentation: https://flutter.dev/docs
- Open an issue in the repository

---

**Happy Coding! 🚀**
