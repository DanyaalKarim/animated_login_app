import 'package:flutter/material.dart';

import 'form_card.dart';
import 'home.dart';
import 'signup.dart';
import 'user_data.dart';

// Topic: AnimatedOpacity.
// The card fades in when the page opens, and the error message
// fades in and out when the login is wrong.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  double _cardOpacity = 0.0;
  double _errorOpacity = 0.0;
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
    // Change the opacity after the first frame, so the fade can be seen.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _cardOpacity = 1.0);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _hideError() {
    if (_errorOpacity != 0.0) setState(() => _errorOpacity = 0.0);
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    final user = UserData.login(
      _emailController.text.trim(),
      _passwordController.text,
    );
    if (user == null) {
      setState(() => _errorOpacity = 1.0);
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => HomePage(user: user)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: AnimatedOpacity(
        opacity: _cardOpacity,
        duration: const Duration(milliseconds: 900),
        child: FormCard(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(Icons.lock_outline, size: 56, color: Colors.indigo),
                const SizedBox(height: 8),
                const Text(
                  'Welcome Back',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                  validator: validateEmail,
                  onChanged: (_) => _hideError(),
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_showPassword,
                  autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                  validator: validatePassword,
                  onChanged: (_) => _hideError(),
                  onFieldSubmitted: (_) => _login(),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.key_outlined),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() => _showPassword = !_showPassword);
                      },
                      icon: Icon(
                        _showPassword ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedOpacity(
                  opacity: _errorOpacity,
                  duration: const Duration(milliseconds: 500),
                  child: const Text(
                    'Wrong email or password',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(onPressed: _login, child: const Text('Login')),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpPage(),
                      ),
                    );
                  },
                  child: const Text("Don't have an account? Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
