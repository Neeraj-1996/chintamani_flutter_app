import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_fonts.dart';
import 'core/routes/app_routes.dart';
import 'providers/auth_provider.dart';
import 'providers/loan_application_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LoanApplicationProvider()),
      ],
      child: const MyApp(),
    ),
  );
  unawaited(_logFirebaseMessagingToken());
}

Future<void> _logFirebaseMessagingToken() async {
  try {
    await Firebase.initializeApp();
    final messaging = FirebaseMessaging.instance;
    // The FCM registration token is needed here, not the newer installation ID.
    // ignore: deprecated_member_use
    final token = await messaging.getToken();

    if (kDebugMode) {
      debugPrint('[FCM] Token: ${token ?? 'Unavailable'}');
    }
  } catch (error, stackTrace) {
    if (kDebugMode) {
      debugPrint('[FCM] Token retrieval failed: $error\n$stackTrace');
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chintamani',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF004C8D)),
        fontFamily: AppFonts.family,
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
