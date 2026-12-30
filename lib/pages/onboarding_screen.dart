import 'package:material_ui/material_ui.dart';
import 'package:room_vision/theme/decorai_theme.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({
    required this.heading,
    required this.description,
    required this.image,
    required this.page,
    required this.buttonLabel,
    required this.onNext,
    required this.onSkip,
    super.key,
  });

  final String heading;
  final String description;
  final String image;
  final int page;
  final String buttonLabel;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DecorAIColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/decorai_house_logo.png',
                        width: 30,
                        height: 30,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'DecorAI',
                        style: TextStyle(
                          color: DecorAIColors.darkBrown,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      backgroundColor: DecorAIColors.surface,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: const Text('Skip'),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'STEP 0${page + 1}  /  03',
                style: DecorAITextStyles.eyebrow.copyWith(
                  color: DecorAIColors.brown,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                heading,
                style: DecorAITextStyles.heading.copyWith(fontSize: 29),
              ),
              const SizedBox(height: 10),
              Text(description, style: DecorAITextStyles.body),
              const SizedBox(height: 22),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: DecorAIColors.surface,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: DecorAIColors.darkBrown.withValues(alpha: 0.08),
                        blurRadius: 28,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(image, fit: BoxFit.cover),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: 120,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Colors.transparent, Color(0x66000000)],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.auto_awesome_rounded,
                                  color: DecorAIColors.brown,
                                  size: 15,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Thoughtful spaces, made simple',
                                  style: TextStyle(
                                    color: DecorAIColors.darkBrown,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == page ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == page
                          ? DecorAIColors.brown
                          : DecorAIColors.beige,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onNext,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: Text(buttonLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
