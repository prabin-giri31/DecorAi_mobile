import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:room_vision/theme/decorai_theme.dart';

import 'onboarding1_page.dart';

// Splash Screen
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _navigationTimer = Timer(const Duration(seconds: 1), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onboarding1Page()),
      );
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DecorAIColors.background,
      body: Stack(
        children: [
          Positioned(
            top: -90,
            right: -75,
            child: Container(
              width: 260,
              height: 260,
              decoration: const BoxDecoration(
                color: DecorAIColors.paleGreen,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -125,
            left: -85,
            child: Container(
              width: 290,
              height: 290,
              decoration: const BoxDecoration(
                color: DecorAIColors.beige,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 142,
                  height: 142,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: DecorAIColors.surface,
                    borderRadius: BorderRadius.circular(42),
                    boxShadow: [
                      BoxShadow(
                        color: DecorAIColors.darkBrown.withValues(alpha: 0.1),
                        blurRadius: 30,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/images/decorai_house_logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'DecorAI',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.2,
                    color: DecorAIColors.darkBrown,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'MAKE ROOM FOR BEAUTIFUL',
                  style: DecorAITextStyles.eyebrow,
                ),
                const SizedBox(height: 40),
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: DecorAIColors.brown,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
