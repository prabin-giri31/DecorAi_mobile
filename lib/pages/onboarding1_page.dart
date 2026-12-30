import 'package:material_ui/material_ui.dart';
import 'package:room_vision/pages/login_page.dart';
import 'package:room_vision/pages/onboarding2_page.dart';
import 'package:room_vision/pages/onboarding_screen.dart';

class Onboarding1Page extends StatelessWidget {
  const Onboarding1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScreen(
      heading: 'Beautiful Home Starts Here',
      description: 'Explore and shop home decor with the power of AI.',
      image: 'assets/images/onboarding1.jpg',
      page: 0,
      buttonLabel: 'Next',
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding2Page()),
      ),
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
