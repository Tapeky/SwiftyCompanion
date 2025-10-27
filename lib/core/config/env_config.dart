import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  // Load env
  static Future<void> load() async {
    await dotenv.load(fileName: ".env");
  }

  // Parse env variables
  static String get clientId {
    final id = dotenv.env['CLIENT_ID'];
    if (id == null || id.isEmpty) {
      throw Exception('CLIENT_ID is not set in .env');
    }
    return id;
  }

  static String get clientSecret {
    final secret = dotenv.env ['CLIENT_SECRET'];
    if (secret == null || secret.isEmpty) {
      throw Exception('CLIENT_SECRET is not set in .env');
    }
    return secret;
  }

  static String get redirectUri =>
    dotenv.env['REDIRECT_URI'] ?? 'com.ecole42.swiftycompanion://callback';

  static String get baseUrl =>
    dotenv.env['BASE_URL'] ?? 'https://api.intra.42.fr';

  static String get authorizeUrl =>
    dotenv.env['AUTHORIZE_URL'] ?? 'https://api.intra.42.fr/oauth/authorize';

  static String get tokenUrl =>
    dotenv.env['TOKEN_URL'] ?? 'https://api.intra.42.fr/oauth/token';

  // Future env helpers
  static bool get is production =>
    dotenv.env['ENV']?.toLowerCase() == 'production';

  static bool get is development =>
    dotenv.env['ENV']?.toLowerCase() == 'development';
}