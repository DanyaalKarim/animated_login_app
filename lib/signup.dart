import 'package:flutter/material.dart';

import 'form_card.dart';
import 'login.dart';
import 'user_data.dart';

// Topic: AnimatedCrossFade.
// The sign up form cross-fades into a success message.
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _accountCreated = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signUp() {
    if (!_formKey.currentState!.validate()) return;

    final added = UserData.signUp(
      AppUser(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
    if (!added) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This email is already registered')),
      );
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => _accountCreated = true);
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          const Icon(
            Icons.person_add_alt_1_outlined,
            size: 56,
            color: Colors.indigo,
          ),
          const SizedBox(height: 8),
          const Text(
            'Create Account',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: _nameController,
            autovalidateMode: AutovalidateMode.onUserInteractionIfError,
            validator: (value) =>
                (value ?? '').trim().isEmpty ? 'Name is required' : null,
            decoration: const InputDecoration(
              labelText: 'Full Name',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            autovalidateMode: AutovalidateMode.onUserInteractionIfError,
            validator: validateEmail,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email_outlined),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _passwordController,
            obscureText: true,
            autovalidateMode: AutovalidateMode.onUserInteractionIfError,
            validator: validatePassword,
            onFieldSubmitted: (_) => _signUp(),
            decoration: const InputDecoration(
              labelText: 'Password',
              prefixIcon: Icon(Icons.key_outlined),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: _signUp, child: const Text('Sign Up')),
          const SizedBox(height: 8),
          TextButton(
            onPressed: _goToLogin,
            child: const Text('Already have an account? Login'),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccess() {
    return Column(
      children: [
        const Icon(Icons.check_circle, size: 96, color: Colors.green),
        const SizedBox(height: 16),
        const Text(
          'Account Created!',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('You can login to your account now.'),
        const SizedBox(height: 24),
        FilledButton(onPressed: _goToLogin, child: const Text('Go to Login')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: FormCard(
        child: AnimatedCrossFade(
          duration: const Duration(milliseconds: 900),
          sizeCurve: Curves.easeInOut,
          crossFadeState: _accountCreated
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: _buildForm(),
          secondChild: _buildSuccess(),
        ),
      ),
    );
  }
}
