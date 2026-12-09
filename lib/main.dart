import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_fonts.dart';
import 'core/network/api_client.dart';
import 'core/routes/app_routes.dart';
import 'providers/auth_provider.dart';
import 'providers/loan_application_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock the application to Portrait mode
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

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

    // Retrieve FCM registration token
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

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    ApiClient.instance.setSessionExpiredHandler(_handleSessionExpired);
  }

  Future<void> _handleSessionExpired() async {
    final context = _navigatorKey.currentContext;

    if (context != null) {
      await context.read<AuthProvider>().logout();
    }

    _navigatorKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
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
