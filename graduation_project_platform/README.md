# منصة مشاريع التخرج | Graduation Project Platform

A comprehensive Flutter-based platform for documenting graduation projects, enabling student collaboration, and connecting with companies and investors.

## 🎯 Project Goals

- **Digital Documentation**: Professionally document graduation projects
- **Student Collaboration**: Enable teamwork and knowledge sharing
- **Industry Connection**: Connect students with companies and investors
- **Portfolio Building**: Create impressive graduate portfolios

## 👥 Target Users

1. **Final-Year Students**: Upload and showcase projects
2. **Early-Year Students**: Learn from existing ideas and projects
3. **Academic Supervisors**: Evaluate and guide projects
4. **Companies/Investors**: Discover talent and innovative ideas

## ✨ Core Features

### 1. User System
- Multiple user types (Students, Supervisors, Companies, Investors)
- Complete profile management
- Skills and academic information tracking
- Authentication with email/password

### 2. Project Management
- Upload projects with rich media (images, videos, documents)
- Categorization by field and technology
- Advanced search and filtering
- Ratings and comments system
- GitHub and live demo links

### 3. Competitions System
- Internal university contests
- Public voting mechanisms
- Expert judging panels
- Prize distribution

### 4. Collaboration System
- Project chat rooms
- Join requests for teams
- Collaboration opportunities board

## 🛠 Technologies

### Frontend
- **Framework**: Flutter 3.0+
- **State Management**: Bloc/Cubit
- **Local Storage**: Hive
- **Navigation**: Go Router
- **UI**: Material Design 3 with RTL support

### Backend & APIs
- RESTful API endpoints:
  - `/api/auth/*` - Authentication
  - `/api/users/*` - User management
  - `/api/projects/*` - Project operations
  - `/api/comments/*` - Comments and ratings
  - `/api/competitions/*` - Competition management
  - `/api/chat/*` - Real-time messaging

### Database Structure

#### Projects Table
```json
{
  "id": "string",
  "title": "string",
  "description": "string",
  "category": "enum",
  "tech_stack": ["string"],
  "team_members": [{
    "user_id": "string",
    "name": "string",
    "role": "string"
  }],
  "images": ["url"],
  "videos": ["url"],
  "documents": ["url"],
  "ratings": "number",
  "comments_count": "number",
  "views_count": "number",
  "supervisor_id": "string",
  "academic_year": "number",
  "created_at": "timestamp"
}
```

#### Users Table
```json
{
  "id": "string",
  "name": "string",
  "email": "string",
  "type": "enum",
  "college": "string",
  "department": "string",
  "skills": ["string"],
  "projects_ids": ["string"],
  "role": "string",
  "rating": "number",
  "created_at": "timestamp"
}
```

## 🎨 Design System

### Colors
- **Primary Blue**: `#2D5BFF` - Main brand color
- **Primary Green**: `#00C897` - Success and secondary actions
- **Accent Orange**: `#FF6B35` - Highlights
- **Accent Purple**: `#9B51E0` - Special features

### Typography
- **Font Family**: Cairo (Arabic support)
- **Material Design 3** components
- **Full RTL support** for Arabic language

### Responsive Design
- Mobile-first approach
- Tablet and desktop optimizations
- Adaptive layouts for all screen sizes

## 📱 Main Screens

### 1. LoginScreen
- Email/password authentication
- Forgot password functionality
- Link to registration
- Error handling
- Session persistence with Hive

**Location**: `lib/screens/login_screen.dart`

### 2. HomeScreen
- Search bar with filters
- Featured projects carousel
- Latest projects list
- Active competitions
- Collaboration opportunities
- Tab navigation

**Location**: `lib/screens/home_screen.dart`

### 3. ProjectDetailScreen
- Media gallery (images, videos)
- Full project description
- Team members information
- Comments and ratings
- Download attachments
- Share functionality

**Location**: `lib/screens/project_detail_screen.dart`

### 4. AddProjectScreen
- Basic information form
- Technology stack input
- Team member management
- Media upload (images, videos, documents)
- Privacy settings
- Category selection

**Location**: `lib/screens/add_project_screen.dart`

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart 3.0 or higher
- Android Studio / VS Code
- iOS development setup (for iOS builds)

### Installation

1. **Clone the repository**
```bash
cd graduation_project_platform
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Generate code (for Hive and JSON serialization)**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Configure API endpoint**
   - Open `lib/services/api_client.dart`
   - Update the `baseUrl` constant with your API URL:
   ```dart
   static const String baseUrl = 'YOUR_API_URL_HERE';
   ```

5. **Add Cairo font**
   - Download Cairo font from Google Fonts
   - Place font files in `assets/fonts/`
   - Ensure `pubspec.yaml` is configured correctly

6. **Run the app**
```bash
flutter run
```

## 📂 Project Structure

```
lib/
├── main.dart                    # App entry point
├── constants/
│   ├── app_colors.dart         # Color palette
│   └── app_theme.dart          # Theme configuration
├── models/
│   ├── user.dart               # User model
│   └── project.dart            # Project model
├── screens/
│   ├── login_screen.dart       # Login screen
│   ├── home_screen.dart        # Home screen
│   ├── project_detail_screen.dart
│   └── add_project_screen.dart
├── widgets/
│   ├── project_card.dart       # Project card widget
│   └── search_bar_widget.dart  # Search bar widget
├── cubits/
│   └── auth_cubit.dart         # Authentication state management
├── services/
│   ├── api_client.dart         # HTTP client
│   └── auth_service.dart       # Authentication service
└── utils/
    └── app_router.dart         # Routing configuration
```

## 🔧 Configuration

### API Configuration
Update the API base URL in `lib/services/api_client.dart`:
```dart
static const String baseUrl = 'https://your-api-domain.com';
```

### Authentication
The app uses JWT-based authentication. Token is stored in SharedPreferences and automatically added to all API requests.

### Local Storage
Hive is used for:
- User session persistence
- Offline data caching
- App settings storage

## 📋 Development Phases

### Phase 1: MVP (6 weeks)
- [x] Project setup and architecture
- [x] User authentication system
- [x] Basic UI with Material Design 3
- [x] Project listing and detail views
- [x] Core navigation

### Phase 2: Advanced Features (4 weeks)
- [ ] Advanced search and filtering
- [ ] Ratings and comments system
- [ ] Media upload functionality
- [ ] User profiles
- [ ] Notifications

### Phase 3: Full Platform (4 weeks)
- [ ] Competitions system
- [ ] Real-time chat
- [ ] Collaboration requests
- [ ] Push notifications
- [ ] Analytics dashboard

## 🎯 Success Metrics

- Project count and growth rate
- User engagement and active users
- Number of funded projects
- Company partnerships
- Student job placements

## 🔒 Security Features

- JWT-based authentication
- Secure password storage
- Input validation
- XSS protection
- SQL injection prevention
- Rate limiting on API calls

## 🌐 Localization

Currently supports:
- **Arabic (ar)**: Primary language with full RTL support
- **English (en)**: Secondary language

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support and questions:
- Open an issue in the repository
- Contact the development team
- Check the documentation wiki

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for design guidelines
- All contributors and testers

---

**Built with ❤️ using Flutter**
