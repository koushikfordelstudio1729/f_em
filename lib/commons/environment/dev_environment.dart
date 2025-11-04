import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'global_environment.dart';

class DevEnvironment {
  static void load() {
    GlobalEnvironment.apiBaseUrl = dotenv.env['DEV_API_BASE_URL'] ?? '';
    GlobalEnvironment.apiKey = dotenv.env['DEV_API_KEY'] ?? '';
    GlobalEnvironment.enableLogging =
        dotenv.env['DEV_ENABLE_LOGGING']?.toLowerCase() == 'true';
  }
}
