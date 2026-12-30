import 'package:material_ui/material_ui.dart';
import 'package:room_vision/pages/login_page.dart';
import 'package:room_vision/pages/onboarding3_page.dart';
import 'package:room_vision/pages/onboarding_screen.dart';

class Onboarding2Page extends StatelessWidget {
  const Onboarding2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingScreen(
      heading: 'Visualize Before You Buy',
      description: 'See how our products look in your own room.',
      image: 'assets/images/onboarding2.png',
      page: 1,
      buttonLabel: 'Next',
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding3Page()),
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
