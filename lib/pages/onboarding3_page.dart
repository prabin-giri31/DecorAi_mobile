import 'package:material_ui/material_ui.dart';
import 'package:room_vision/pages/login_page.dart';
import 'package:room_vision/pages/onboarding_screen.dart';

class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScreen(
      heading: 'AI Recommendations',
      description: 'Get personalized product suggestions for your space.',
      image: 'assets/images/onboarding3.jpg',
      page: 2,
      buttonLabel: 'Get Started',
      onNext: () => _openLogin(context),
      onSkip: () => _openLogin(context),
    );
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }
}
