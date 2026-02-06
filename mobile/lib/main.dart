import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/presentation/register_screen.dart';
import 'features/auth/presentation/auth_provider.dart';
import 'features/tasks/presentation/task_list_screen.dart';
import 'features/tasks/presentation/task_form_screen.dart';
import 'features/tasks/data/task_model.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

final routerProvider = Provider<GoRouter>((ref) {
  // Watch auth state to trigger redirect
  ref.watch(isLoggedInProvider);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: null, // Riverpod handles state changes
    redirect: (context, state) async {
      final isLoggedIn = await ref.read(isLoggedInProvider.future);
      final isLoggingIn = state.uri.path == '/login' || state.uri.path == '/register';

      if (!isLoggedIn && !isLoggingIn) return '/login';
      if (isLoggedIn && isLoggingIn) return '/tasks';

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/tasks',
        builder: (context, state) => const TaskListScreen(),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const TaskFormScreen(),
          ),
          GoRoute(
            path: 'edit',
            builder: (context, state) {
              final task = state.extra as Task?;
              return TaskFormScreen(task: task);
            },
          ),
        ],
      ),
    ],
  );
});

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
