import 'package:courseclub/core/config/firebase_config.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/config/app_config.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  appConfig = AppConfig.staging;

  await Firebase.initializeApp(
    options: FirebaseConfig.currentOptions,
  );

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
