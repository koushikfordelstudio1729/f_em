import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:hive_flutter/hive_flutter.dart'; // Import Hive for Flutter
import 'package:logger/logger.dart';

import 'commons/app/app_initializer.dart';
import 'commons/environment/global_environment.dart';
import 'commons/utils/global_error_handler.dart';

final Logger _logger = Logger(); // Initialize logger
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);

  

  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  // Initialize Hive
  await Hive.initFlutter();
  // Load environment variables
  await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();
  // Load the appropriate environment configuration
  GlobalEnvironment.loadEnvironment();
  if(GlobalEnvironment.apiBaseUrl.startsWith('https://Mobapi.emSigner.com') || GlobalEnvironment.apiBaseUrl.startsWith('https://api.emsigner.com')){
    Stripe.publishableKey = AppConstants.STRIPE_PROD_PUBLISHABLE_KEY;
  }else{
    Stripe.publishableKey = AppConstants.STRIPE_QA_PUBLISHABLE_KEY;
  }
  // Set up global error handling
  GlobalErrorHandler().setupGlobalErrorHandler();

  // Open the Hive box for biometric settings
  await Hive.openBox('settings');

  FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
    if (message != null) {
      
      _logger.d('App launched from terminated state by notification');
      // This will be handled later by PushNotificationService
    }
  });

  // Run the app within the error-handling zone
  runApp(
    ProviderScope(
      child: AppInitializer(navigatorKey: navigatorKey),
    ),
  );
}
