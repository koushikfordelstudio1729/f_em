import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/views/custom_authentication_pin_create_page.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/views/device_authentication_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SelectAuthenticationModeBottomsheet extends StatelessWidget {
  const SelectAuthenticationModeBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          H1Medium(
            text: "Select authentication mode",
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              context.pop(); // Close the bottom sheet first
              context.pushNamed('DeviceAuthentication');
            },
            child: const _OptionTile(
              title: 'Device authentication',
              subtitle:
                  'By enabling device authentication, you can use \n the device credentials to access the Application',
            ),
          ),
          const Divider(
            thickness: 0.4,
            color: AppColors.brandNeutral600,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const CustomAuthenticationPinCreatePage(),
                ),
              );
            },
            child: const _OptionTile(
              title: 'Custom authentication',
              subtitle:
                  'By enabling custom authentication, you can\n define your PIN & enable fingerprint to access \nthe Application',
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _OptionTile({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B2Bold(text: title),
          const SizedBox(height: 8),
          B3Medium(
            text: subtitle,
            color: AppColors.brandNeutral600,
          ),
        ],
      ),
    );
  }
}
