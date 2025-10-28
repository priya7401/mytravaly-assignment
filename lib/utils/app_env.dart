import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppEnv {
  static String get googleClientId => dotenv.get('GOOGLE_CLIENT_ID');
}