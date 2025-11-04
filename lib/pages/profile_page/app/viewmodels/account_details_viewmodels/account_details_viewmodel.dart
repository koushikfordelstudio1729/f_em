//import 'package:em_signer_flutter/pages/account_details_page/app/views/mychange_password.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/home_page_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:local_auth/local_auth.dart';

final isBiometricAuthenticated = StateProvider<bool>((ref) => false);

final isBiometricEnabledProvider =
    StateNotifierProvider<BiometricNotifier, bool>((ref) {
  return BiometricNotifier();
});

class BiometricNotifier extends StateNotifier<bool> {
  BiometricNotifier() : super(_loadBiometricEnabled());

  static bool _loadBiometricEnabled() {
    final box = Hive.box('settings');
    return box.get('isBiometricEnabled',
        defaultValue: false); // Load value from Hive
  }

  void setBiometricEnabled(bool value) {
    state = value;
    Hive.box('settings').put('isBiometricEnabled', value); // Save to Hive
  }
}

class AccountDetailsViewmodel extends StateNotifier<HomePageState> {
  final HomePageState? homePageState;
  final CentralizedLocalStorageService? local_storage_provider;
  static const String userStorageKey = 'user_profile';
  AccountDetailsViewmodel(this.homePageState, this.local_storage_provider)
      : super(homePageState!);

  Future<bool> authenticateUserWithBiometrics(
    BuildContext context, {
    /// whether to suppress the plugin’s built-in error dialogs
    bool useErrorDialogs = true,

    /// whether the authentication should remain active across app lifecycle changes
    bool stickyAuth = false,
  }) async {
    try {
      final LocalAuthentication auth = LocalAuthentication();

      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      if (!canAuthenticateWithBiometrics) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Biometric authentication is not available')),
        );
        return false;
      }

      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to continue to emSigner app',
        options: AuthenticationOptions(
          useErrorDialogs: useErrorDialogs,
          stickyAuth: stickyAuth,
          biometricOnly: true,
        ),
      );

      return didAuthenticate;
    } on PlatformException catch (e) {
      print("Authentication error: ${e.message}");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Authentication error: ${e.message}')),
      // );
      return false;
    } catch (e) {
      print("Unexpected error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('An unexpected error occurred')),
      );
      return false;
    }
  }

  void updateBiometricStatus(BuildContext context, WidgetRef ref) async {
    try {
      final bool isAuthenticated =
          await authenticateUserWithBiometrics(context);

      if (isAuthenticated) {
        ref.read(isBiometricEnabledProvider.notifier).setBiometricEnabled(true);
        ref.read(isBiometricAuthenticated.notifier).state = true;
        Navigator.pop(context);
        print(
            "Authentication successful==========================> $isAuthenticated");

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Biometric authentication enabled successfully")),
        );
      }
    } on PlatformException catch (e) {
      print("Biometric authentication error: ${e.message}");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Biometric authentication failed")),
      );
    } catch (e) {
      print("Unexpected error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("An unexpected error occurred")),
      );
    }
  }
}
