import 'dart:async';
import 'dart:convert';
import 'dart:math';

/// Fake API service that simulates network calls
class FakeApiService {
  /// Simulates a login API call
  /// Returns a Future that resolves after a delay
  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    // Simulate network delay (1-2 seconds)
    await Future<void>.delayed(
      Duration(milliseconds: 1000 + Random().nextInt(1000)),
    );

    // Validate credentials (simple check for demo)
    if (username == 'user' && password == 'password') {
      // Return success response with mock data
      return {
        'success': true,
        'data': {
          'user': {
            'id': '123',
            'username': username,
            'email': '$username@example.com',
          },
          'token': {
            'accessToken': _generateMockToken(),
            'refreshToken': _generateMockToken(),
            'expiresIn': 3600, // 1 hour
          },
        },
      };
    } else {
      // Return error response
      throw Exception('Invalid credentials');
    }
  }

  /// Generate a mock JWT-like token
  String _generateMockToken() {
    final random = Random();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomPart = random.nextInt(1000000);
    final tokenData = {
      'sub': 'user123',
      'iat': timestamp,
      'exp': timestamp + 3600000,
      'rand': randomPart,
    };
    return base64Encode(utf8.encode(jsonEncode(tokenData)));
  }
}
