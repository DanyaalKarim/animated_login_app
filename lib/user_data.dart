// Keeps the signed up users in memory while the app is running.
// This is only for practice, a real app would use a database.
class AppUser {
  final String name;
  final String email;
  final String password;

  const AppUser({
    required this.name,
    required this.email,
    required this.password,
  });
}

class UserData {
  static final List<AppUser> _users = [];

  // Returns false if this email is already used.
  static bool signUp(AppUser user) {
    if (_find(user.email) != null) return false;
    _users.add(user);
    return true;
  }

  // Returns the user if the email and password are correct.
  static AppUser? login(String email, String password) {
    final user = _find(email);
    if (user == null || user.password != password) return null;
    return user;
  }

  static AppUser? _find(String email) {
    for (final user in _users) {
      if (user.email.toLowerCase() == email.toLowerCase()) return user;
    }
    return null;
  }
}

// Validators used by both the login and the sign up forms.
String? validateEmail(String? value) {
  final email = (value ?? '').trim();
  if (email.isEmpty) return 'Email is required';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return 'Enter a valid email';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Password is required';
  if (value.length < 6) return 'Password must be at least 6 characters';
  return null;
}
