import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../services/auth_service.dart';

/// Application routing configuration using Go Router
class AppRouter {
  final AuthService authService;

  AppRouter(this.authService);

  late final GoRouter router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoggedIn = authService.isLoggedIn();
      final isLoginRoute = state.matchedLocation == '/login';

      // Redirect to home if logged in and trying to access login
      if (isLoggedIn && isLoginRoute) {
        return '/home';
      }

      // Redirect to login if not logged in and trying to access protected routes
      if (!isLoggedIn && !isLoginRoute) {
        return '/login';
      }

      return null;
    },
    routes: [
      // Login Route
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      // Home Route
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),

      // Project Detail Route
      GoRoute(
        path: '/project/:id',
        name: 'projectDetail',
        builder: (context, state) {
          final projectId = state.pathParameters['id']!;
          // TODO: Create ProjectDetailScreen
          return Scaffold(
            appBar: AppBar(title: const Text('تفاصيل المشروع')),
            body: Center(child: Text('Project ID: $projectId')),
          );
        },
      ),

      // Add Project Route
      GoRoute(
        path: '/add-project',
        name: 'addProject',
        builder: (context, state) {
          // TODO: Create AddProjectScreen
          return Scaffold(
            appBar: AppBar(title: const Text('إضافة مشروع جديد')),
            body: const Center(child: Text('Add Project Screen')),
          );
        },
      ),

      // Profile Route
      GoRoute(
        path: '/profile/:id',
        name: 'profile',
        builder: (context, state) {
          final userId = state.pathParameters['id']!;
          // TODO: Create ProfileScreen
          return Scaffold(
            appBar: AppBar(title: const Text('الملف الشخصي')),
            body: Center(child: Text('User ID: $userId')),
          );
        },
      ),

      // Search Route
      GoRoute(
        path: '/search',
        name: 'search',
        builder: (context, state) {
          final query = state.uri.queryParameters['q'] ?? '';
          // TODO: Create SearchScreen
          return Scaffold(
            appBar: AppBar(title: const Text('نتائج البحث')),
            body: Center(child: Text('Search Query: $query')),
          );
        },
      ),

      // Competitions Route
      GoRoute(
        path: '/competitions',
        name: 'competitions',
        builder: (context, state) {
          // TODO: Create CompetitionsScreen
          return Scaffold(
            appBar: AppBar(title: const Text('المسابقات')),
            body: const Center(child: Text('Competitions Screen')),
          );
        },
      ),

      // Collaboration Route
      GoRoute(
        path: '/collaboration',
        name: 'collaboration',
        builder: (context, state) {
          // TODO: Create CollaborationScreen
          return Scaffold(
            appBar: AppBar(title: const Text('فرص التعاون')),
            body: const Center(child: Text('Collaboration Screen')),
          );
        },
      ),

      // Notifications Route
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) {
          // TODO: Create NotificationsScreen
          return Scaffold(
            appBar: AppBar(title: const Text('الإشعارات')),
            body: const Center(child: Text('Notifications Screen')),
          );
        },
      ),

      // Settings Route
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) {
          // TODO: Create SettingsScreen
          return Scaffold(
            appBar: AppBar(title: const Text('الإعدادات')),
            body: const Center(child: Text('Settings Screen')),
          );
        },
      ),

      // Chat Route
      GoRoute(
        path: '/chat/:projectId',
        name: 'chat',
        builder: (context, state) {
          final projectId = state.pathParameters['projectId']!;
          // TODO: Create ChatScreen
          return Scaffold(
            appBar: AppBar(title: const Text('محادثة المشروع')),
            body: Center(child: Text('Project Chat: $projectId')),
          );
        },
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        appBar: AppBar(title: const Text('خطأ')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'الصفحة غير موجودة',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                state.uri.toString(),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go('/home'),
                child: const Text('العودة للرئيسية'),
              ),
            ],
          ),
        ),
      );
    },
  );
}
