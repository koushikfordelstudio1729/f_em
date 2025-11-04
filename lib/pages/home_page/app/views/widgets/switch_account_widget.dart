import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/views/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../commons/components/biometric_credential/app/provider/biometric_provider.dart';
import '../../../../../commons/constants/app_colors.dart';
import '../../../../../commons/utils/services/auth_notifier.dart';
import '../../../../../commons/utils/services/centralized_local_storage_service.dart';
import '../../../../login_page/app/views/login_page.dart';

class SwitchAccount extends ConsumerStatefulWidget {
  const SwitchAccount({super.key});
  @override
  _SwitchAccountState createState() => _SwitchAccountState();
}

class _SwitchAccountState extends ConsumerState<SwitchAccount> {
  late CentralizedLocalStorageService _localStorageService;
  static const String userStorageKey = 'user_profile';

  @override
  void initState() {
    super.initState();
    _localStorageService = CentralizedLocalStorageService();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: B1Medium(
        text: 'Different Account Detected',
        color: AppColors.brandNeutral800,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B2Medium(
            text: "Looks like you're signed in with another account.",
            color: AppColors.brandNeutral800,
          ),
          const SizedBox(height: 16),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: B3Bold(
            text: 'Cancel',
            color: AppColors.brandNeutral600,
          ),
        ),
        ElevatedButton(
          onPressed: () async {
            print("Button pressed - starting operations");
            try {
              // First handle all storage operations
              await _localStorageService.deleteData('CURRENTSUBSCRIBERID');
              await _localStorageService.deleteData(userStorageKey);
              await _localStorageService.deleteData('selectedRegion');

              // Save the current context before state changes
              final navigatorContext = context;

              // Then handle state management
              await ref.read(authProvider.notifier).logout();

              // Check if context is still valid after state changes
              if (navigatorContext.mounted) {
                // Use a different navigation approach that's more robust
                Navigator.pushAndRemoveUntil(
                    navigatorContext,
                    MaterialPageRoute(
                        builder: (context) => const WelcomePage()),
                    (route) => false);
                print("Navigation call completed");
              } else {
                print("Context is no longer mounted after state changes");
              }
            } catch (e) {
              print("Error in button press handler: $e");
            }
          },
          child: B3Bold(text: 'Switch', color: AppColors.brandPrimary600),
        ),
      ],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}
