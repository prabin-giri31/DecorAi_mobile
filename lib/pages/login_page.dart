import 'package:material_ui/material_ui.dart';
import 'package:room_vision/pages/dashboard_page.dart';
import 'package:room_vision/pages/singup_page.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/decorai_components.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _passwordVisible = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _submitLogin() {
    final email = _emailController.text.trim();
    if (email.isEmpty || _passwordController.text.isEmpty) {
      _showMessage('Enter your email and password.');
      return;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _showMessage('Enter a valid email address.');
      return;
    }

    FocusScope.of(context).unfocus();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => DashboardPage(customerEmail: email)),
      (route) => false,
    );
  }

  void _openSignup() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const SignupPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DecorAIColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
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
              const SizedBox(height: 30),
              Text(
                'YOUR HOME, YOUR WAY',
                style: DecorAITextStyles.eyebrow.copyWith(
                  color: DecorAIColors.brown,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                'Welcome Back',
                style: DecorAITextStyles.heading.copyWith(fontSize: 30),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sign in to find something lovely for your home.',
                style: DecorAITextStyles.body,
              ),
              const SizedBox(height: 24),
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
                      label: 'EMAIL ADDRESS',
                      controller: _emailController,
                      hint: 'Enter your email',
                      icon: Icons.mail_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),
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
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () =>
                            _showMessage('Forgot Password page coming soon.'),
                        child: const Text('Forgot Password?'),
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submitLogin,
                        child: const Text('Log In  →'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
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
              const SizedBox(height: 16),
              Center(
                child: OutlinedButton(
                  onPressed: () => _showMessage('Google sign-in coming soon.'),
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
              const SizedBox(height: 18),
              Center(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: DecorAITextStyles.body,
                    ),
                    TextButton(
                      onPressed: _openSignup,
                      child: const Text('Sign Up'),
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
