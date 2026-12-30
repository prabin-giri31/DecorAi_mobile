import 'package:material_ui/material_ui.dart';
import 'package:room_vision/pages/dashboard_page.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/decorai_components.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _submitSignup() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      _showMessage('Please fill all fields.');
      return;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _showMessage('Enter a valid email address.');
      return;
    }
    if (password != _confirmPasswordController.text) {
      _showMessage('Passwords do not match.');
      return;
    }

    FocusScope.of(context).unfocus();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => DashboardPage(customerName: name, customerEmail: email),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DecorAIColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: DecorAIColors.surface,
                      foregroundColor: DecorAIColors.darkBrown,
                    ),
                  ),
                  const Spacer(),
                  Image.asset(
                    'assets/images/decorai_house_logo.png',
                    width: 30,
                    height: 30,
                  ),
                  const SizedBox(width: 7),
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
              const SizedBox(height: 24),
              Text(
                'MAKE YOUR SPACE YOURS',
                style: DecorAITextStyles.eyebrow.copyWith(
                  color: DecorAIColors.brown,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                'Create Account',
                style: DecorAITextStyles.heading.copyWith(fontSize: 29),
              ),
              const SizedBox(height: 8),
              const Text(
                'Join DecorAI and find pieces that feel like home.',
                style: DecorAITextStyles.body,
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: DecorAIColors.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: DecorAIColors.border),
                ),
                child: Column(
                  children: [
                    DecorFormField(
                      label: 'FULL NAME',
                      controller: _nameController,
                      hint: 'Enter your name',
                      icon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: 15),
                    DecorFormField(
                      label: 'EMAIL ADDRESS',
                      controller: _emailController,
                      hint: 'Enter your email',
                      icon: Icons.mail_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 15),
                    DecorFormField(
                      label: 'PASSWORD',
                      controller: _passwordController,
                      hint: 'Enter your password',
                      icon: Icons.lock_outline_rounded,
                      obscureText: !_passwordVisible,
                      suffix: IconButton(
                        onPressed: () => setState(
                          () => _passwordVisible = !_passwordVisible,
                        ),
                        icon: Icon(
                          _passwordVisible
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    DecorFormField(
                      label: 'CONFIRM PASSWORD',
                      controller: _confirmPasswordController,
                      hint: 'Confirm your password',
                      icon: Icons.lock_outline_rounded,
                      obscureText: !_confirmPasswordVisible,
                      suffix: IconButton(
                        onPressed: () => setState(
                          () => _confirmPasswordVisible =
                              !_confirmPasswordVisible,
                        ),
                        icon: Icon(
                          _confirmPasswordVisible
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submitSignup,
                        child: const Text('Sign Up  →'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'OR CONTINUE WITH',
                      style: DecorAITextStyles.label,
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 14),
              Center(
                child: OutlinedButton(
                  onPressed: () => _showMessage('Google sign-up coming soon.'),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: DecorAIColors.border),
                    minimumSize: const Size(54, 50),
                  ),
                  child: const Text(
                    'G',
                    style: TextStyle(
                      color: Color(0xFF4285F4),
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Already have an account? ',
                      style: DecorAITextStyles.body,
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Log In'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
