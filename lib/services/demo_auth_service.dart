class DemoAuthService {
  // Demo user database - in a real app, this would be in a secure backend
  static const Map<String, String> _demoUsers = {
    'ridhimatalki@gmail.com': 'motichoti',
    'demo@smartinventory.com': 'demo123',
    'test@example.com': 'password',
    'admin@inventory.com': 'admin123',
  };

  static bool validateCredentials(String email, String password) {
    return _demoUsers.containsKey(email.toLowerCase()) && 
           _demoUsers[email.toLowerCase()] == password;
  }

  static List<String> getAllUserEmails() {
    return _demoUsers.keys.toList();
  }

  static bool userExists(String email) {
    return _demoUsers.containsKey(email.toLowerCase());
  }

  // Get user info for successful login
  static Map<String, dynamic> getUserInfo(String email) {
    if (userExists(email)) {
      return {
        'email': email,
        'displayName': _getDisplayName(email),
        'role': _getUserRole(email),
        'loginTime': DateTime.now().toIso8601String(),
      };
    }
    return {};
  }

  static String _getDisplayName(String email) {
    switch (email.toLowerCase()) {
      case 'ridhimatalki@gmail.com':
        return 'Ridhima Talki';
      case 'demo@smartinventory.com':
        return 'Demo User';
      case 'test@example.com':
        return 'Test User';
      case 'admin@inventory.com':
        return 'Admin User';
      default:
        return email.split('@')[0];
    }
  }

  static String _getUserRole(String email) {
    switch (email.toLowerCase()) {
      case 'admin@inventory.com':
        return 'Administrator';
      case 'ridhimatalki@gmail.com':
        return 'Manager';
      default:
        return 'User';
    }
  }
}