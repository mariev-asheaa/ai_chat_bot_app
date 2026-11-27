import 'package:flutter/material.dart';
import 'package:ai_chat_bot/features/splash_feature/presentation/views/splash_view.dart';

import 'core/di/get_it_setup.dart';

void main() {
  runApp(const AiChatBot());
  getItSetup();
}

class AiChatBot extends StatelessWidget {
  const AiChatBot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1A1B23),
        primaryColor: const Color(0xFF10A37F),
      ),
      home: const SplashView(),
    );
  }
}
