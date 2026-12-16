import 'package:flutter/material.dart';

import 'form_card.dart';
import 'user_data.dart';
import 'welcome.dart';

// Shown after a successful login.
// AnimatedOpacity is used to show or hide the account details.
class HomePage extends StatefulWidget {
  final AppUser user;

  const HomePage({super.key, required this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _showDetails = false;

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const WelcomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: FormCard(
        child: Column(
          children: [
            const CircleAvatar(
              radius: 44,
              backgroundColor: Colors.indigo,
              child: Icon(Icons.person, size: 52, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              'Hello, ${widget.user.name}!',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('You are logged in.'),
            const SizedBox(height: 16),
            AnimatedOpacity(
              opacity: _showDetails ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 700),
              child: ListTile(
                leading: const Icon(Icons.email_outlined),
                title: const Text('Email'),
                subtitle: Text(widget.user.email),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => setState(() => _showDetails = !_showDetails),
              child: Text(_showDetails ? 'Hide Details' : 'Show Details'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: _logout, child: const Text('Logout')),
          ],
        ),
      ),
    );
  }
}
