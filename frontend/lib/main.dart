import 'package:flutter/material.dart';
import 'package:frontend/providers/text_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'providers/auth_provider.dart';
import 'home.dart';
import 'login.dart';
import 'secret.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TextProvider()),
      ],
      child: MaterialApp(
        title: 'Simple Auth Demo',
        routes: {
          '/': (_) => const Home(),
          '/login': (_) => const Login(),
          '/secret': (_) => Secret(),
        },
      ),
    ),
  );
}
