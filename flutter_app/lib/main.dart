import 'package:flutter/material.dart';

import 'constants/app_theme.dart';
import 'screens/ai_chatbot_screen.dart';
import 'screens/app_shell_screen.dart';
import 'screens/login_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/place_details_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/splash_screen.dart';
import 'services/firebase_startup_service.dart';
import 'widgets/mobile_frame.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseStartupService.initialize();
  runApp(const ZhambylJourneyFlutterApp());
}

class ZhambylJourneyFlutterApp extends StatelessWidget {
  const ZhambylJourneyFlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Жамбыл Journey',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/',
      routes: <String, WidgetBuilder>{
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignUpScreen(),
        '/app': (_) => const AppShellScreen(),
        '/notifications': (_) => const NotificationsScreen(),
        '/ai-chat': (_) => const AiChatbotScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/place') {
          final placeId = settings.arguments as String?;
          if (placeId == null || placeId.isEmpty) {
            return MaterialPageRoute<void>(
              builder: (_) => const PlaceDetailsScreen(placeId: ''),
              settings: settings,
            );
          }
          return MaterialPageRoute<void>(
            builder: (_) => PlaceDetailsScreen(placeId: placeId),
            settings: settings,
          );
        }
        return null;
      },
      builder: (context, child) {
        return MobileFrame(child: child ?? const SizedBox.shrink());
      },
    );
  }
}
