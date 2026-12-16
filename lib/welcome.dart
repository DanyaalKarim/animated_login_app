import 'package:flutter/material.dart';

import 'login.dart';
import 'signup.dart';

// Topic: AnimationController and staggered animations.
// One controller runs three animations, one after the other:
// the logo grows, then the title slides up, then the buttons fade in.
class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _buttonsFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2400),
      vsync: this,
    );

    // 0% to 45% of the time: logo
    _logoScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.elasticOut),
    );

    // 40% to 70% of the time: title
    final titleCurve = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.40, 0.70, curve: Curves.easeOut),
    );
    _titleFade = titleCurve;
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.8),
      end: Offset.zero,
    ).animate(titleCurve);

    // 70% to 100% of the time: buttons
    _buttonsFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.70, 1.0, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              children: [
                ScaleTransition(
                  scale: _logoScale,
                  child: const CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.indigo,
                    child: Icon(
                      Icons.flutter_dash,
                      size: 76,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                FadeTransition(
                  opacity: _titleFade,
                  child: SlideTransition(
                    position: _titleSlide,
                    child: const Column(
                      children: [
                        Text(
                          'Animated Login App',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Week 08 - Adding Animation to an App',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                FadeTransition(
                  opacity: _buttonsFade,
                  child: Column(
                    children: [
                      FilledButton(
                        onPressed: () => _openPage(const LoginPage()),
                        child: const Text('Login'),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () => _openPage(const SignUpPage()),
                        child: const Text('Sign Up'),
                      ),
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: () => _controller.forward(from: 0),
                        icon: const Icon(Icons.replay),
                        label: const Text('Replay animation'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
