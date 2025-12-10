import 'package:flutter/material.dart';

import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../home/presentation/home_page.dart';
import '../data/auth_repository.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String routeName = '/login';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final AuthRepository _authRepository;
  bool _isLoading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _authRepository = FirebaseAuthRepository();
  }

  Future<void> _handleSignIn() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    final result = await _authRepository.signInAnonymously();
    if (!mounted) return;

    setState(() => _isLoading = false);

    if (result is Success) {
      Navigator.of(context).pushReplacementNamed(HomePage.routeName);
    } else if (result is Failure) {
      setState(() => _error = result.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Welcome to Lingotune',
                  style: Theme.of(context).textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Sign in anonymously to explore the template. Swap this with your own auth flow.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                if (_error != null) ...[
                  Text(
                    _error!,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                ],
                PrimaryButton(
                  label: 'Continue',
                  isLoading: _isLoading,
                  onPressed: _handleSignIn,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
