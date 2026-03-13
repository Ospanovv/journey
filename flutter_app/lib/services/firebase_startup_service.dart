import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseStartupService {
  const FirebaseStartupService._();

  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
    } catch (error, stackTrace) {
      debugPrint('Firebase initialization skipped: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
