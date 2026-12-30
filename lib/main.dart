import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:room_vision/pages/dashboard_page.dart';
import 'package:room_vision/pages/splash_page.dart';
import 'package:room_vision/theme/decorai_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const DecorAI());

  // Hide system navigation and status bars
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
}

class DecorAI extends StatelessWidget {
  const DecorAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: DecorAITheme.light,
      home: const SplashPage(),
    );
  }
}
