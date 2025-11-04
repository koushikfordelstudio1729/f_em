import 'dart:convert';

import 'package:em_signer_flutter/commons/app/app_router.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/biometric_credential/app/provider/biometric_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/environment/global_environment.dart';
import 'package:em_signer_flutter/commons/presenters/providers/language_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/theming/app_theme.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/geo_fence_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class AppInitializer extends ConsumerStatefulWidget {
  final GlobalKey<NavigatorState>? navigatorKey;
  const AppInitializer({super.key, this.navigatorKey});

  @override
  ConsumerState<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends ConsumerState<AppInitializer>
    with WidgetsBindingObserver {
  late Future<void> _initFuture;
  bool _initialized = false;
  bool _shouldCheckForUpdate = false;
  String? _latestVersion;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    print('AppInitializer initState called');
    _initAuth();
    _checkForUpdates(); // Check for updates without showing dialog immediately
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (_initialized) {
        ref.invalidate(locationControllerProvider);
        ref.invalidate(currentLocationProvider);
        ref.invalidate(geofenceStatusProvider);

        ref.read(locationControllerProvider.notifier).reinitializeLocation();
      }
    }
  }

  Future<void> _initAuth() async {
    print('Starting auth initialization');

    // Initialize authentication
    _initFuture = ref.read(authProvider.notifier).checkAuthState();
    ref.read(biometricProvider.notifier);

    final authState = ref.read(biometricProvider);
    print('Biometric state: ${authState.isEnabled}');

    // Wait for auth to complete
    await _initFuture;

    // Check if user has geofences configured before requesting location permission
    // final authState = ref.read(authProvider);
    // final hasGeofences = (authState.user?.geofencingDetails ?? []).isNotEmpty;

    // Only request location permission if user has geofences configured
    // if (hasGeofences) {
    //   await ref.read(locationInitProvider.notifier).requestPermission();
    // }

    setState(() {
      _initialized = true;
    });

    // Show update dialog after app is fully initialized
    if (_shouldCheckForUpdate && _latestVersion != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showUpdateDialog(context, _latestVersion!);
      });
    }

    print('Auth initialization completed');
  }

  // Check for updates without showing dialog immediately
  Future<void> _checkForUpdates() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String currentVersion = packageInfo.version;

      String latestVersion = await fetchLatestVersion();

      if (isUpdateAvailable(currentVersion, latestVersion)) {
        _shouldCheckForUpdate = true;
        _latestVersion = latestVersion;
      }
    } catch (e) {
      print('Error checking for updates: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    print('AppInitializer build called. Initialized: $_initialized');

    if (!_initialized) {
      print('Showing loading screen');
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: BackdropLoader(),
          ),
        ),
      );
    }

    print('Building main app');

    return Consumer(
      builder: (context, ref, child) {
        final language = ref.watch(languageProvider);
        final notificationService = ref.watch(notificationServiceProvider);
        final isAuthenticated = ref.watch(authProvider);
        print(
            '***********************************Current Language: ${(language ?? AppConstants.defaultLanguage).languageCode}');
        print('Auth state in build: $isAuthenticated');

        return MaterialApp.router(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          routerConfig: AppRouter(ref).router,
          scaffoldMessengerKey: notificationService.scaffoldMessengerKey,
          locale: language?.locale ?? AppConstants.defaultLanguage.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppConstants.supportedLanguages
              .map((lang) => lang.locale)
              .toList(),
        );
      },
    );
  }

  void showSoftUpdatePrompt(BuildContext context, String newVersion) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Update Available'),
          content: Text(
              'Version $newVersion is now available. Would you like to update?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Not Now'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text('Update'),
              onPressed: () {
                _launchAppStore();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<String> fetchLatestVersion() async {
    try {
      String versionUrl = AppConstants.VERSION_PROD_UPDATE_URL;
      final response = await http.get(Uri.parse(versionUrl));
      if (response.statusCode == 200) {
        final versionData = json.decode(response.body);
        print('Version from the link is ${versionData['IOSappversion']}');
        return versionData['IOSappversion'] ?? '';
      }
    } catch (e) {
      print('Error fetching latest version: $e');
    }

    return ''; // Fallback version
  }

  void _showUpdateDialog(BuildContext context, String newVersion) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Update Available'),
          content: Text(
              'A new version ($newVersion) of the app is available. Please update to continue using the app.'),
          actions: <Widget>[
            TextButton(
              child: const Text('Update Now'),
              onPressed: () {
                // Open app store link
                _launchAppStore();
              },
            ),
          ],
        );
      },
    );
  }

  void _launchAppStore() async {
    // Replace with your app's store URL
    const String androidStoreUrl = AppConstants.ANDROID_STORE_URL;
    const String iosStoreUrl = AppConstants.iOS_STORE_URL;

    final url = Theme.of(context).platform == TargetPlatform.iOS
        ? iosStoreUrl
        : androidStoreUrl;

    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  bool isUpdateAvailable(String currentVersion, String latestVersion) {
    if (latestVersion.isEmpty) return false;

    List<int> currentParts = currentVersion.split('.').map(int.parse).toList();
    List<int> latestParts = latestVersion.split('.').map(int.parse).toList();

    // Ensure both lists have the same length
    int maxLength = currentParts.length > latestParts.length
        ? currentParts.length
        : latestParts.length;

    while (currentParts.length < maxLength) currentParts.add(0);
    while (latestParts.length < maxLength) latestParts.add(0);

    for (int i = 0; i < maxLength; i++) {
      if (latestParts[i] > currentParts[i]) return true;
      if (latestParts[i] < currentParts[i]) return false;
    }
    return false;
  }
}
