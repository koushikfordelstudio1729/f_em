import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/center_add_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../../../../commons/components/snackbar/app/views/error_snackbar_widget.dart';
import '../../../../all_envelopes/app/providers/envelope_count_provider.dart';

class BottomNavWidget extends StatelessWidget {
  final bool isHomeSelected;
  final bool isEnvelopesSelected;
  final GlobalKey buttonKey;

  const BottomNavWidget({
    super.key,
    required this.isHomeSelected,
    required this.isEnvelopesSelected,
    required this.buttonKey,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final navViewModel = ref.read(bottomNavProvider);
        final authState = ref.read(authProvider);

        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromRGBO(255, 255, 255, 0.3),
                Color(0xFFFFFFFF),
              ],
            ),
          ),
          alignment: Alignment.center,
          padding: const EdgeInsets.only(top: 8.0),
          child: Container(
            height: 64.0,
            width:
                // (authState.user!.profileDetailsEntity!.parentId == 0 ||
                //         authState.user!.profileDetailsEntity!.isAdmin! ||
                //         authState.user!.profileDetailsEntity!.isCreateEnvelope!)
                292.0,
            margin: const EdgeInsetsDirectional.only(
              bottom: 40,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.brandNeutral200,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Home Button
                _buildNavItem(
                  selectedIcon: AppIcons.homeFillIcon,
                  unselectedIcon: AppIcons.homeIcon,
                  label: AppLocalizations.of(context)?.home ?? 'Home',
                  isSelected: isHomeSelected, // Use the passed parameter
                  onTap: () {
                    if (isEnvelopesSelected) {
                      ref.invalidate(homePageProvider);
                      navViewModel.onHomePressed(context);
                      ref.invalidate(envelopePageProvider);
                    }
                  },
                ),
                // '+' Button (Floating Action)
                if (
                    // (authState.user!.profileDetailsEntity!.parentId == 0 ||
                    //   authState.user!.profileDetailsEntity!.isAdmin! ||
                    //   (authState.user != null && authState.user!.profileDetailsEntity != null && authState.user?.profileDetailsEntity?.isCreateEnvelope == true))
                    //    &&
                    (authState.user!.profileDetailsEntity!.expiresOn != null &&
                        compareDates(authState
                                .user!.profileDetailsEntity!.expiresOn!) >
                            0))
                  CenterAddButtonWidget(
                    navViewModel: navViewModel,
                    buttonKey: buttonKey,
                  ),

                // Envelopes Button
                _buildNavItem(
                  selectedIcon: AppIcons.docStoreFillIcon,
                  unselectedIcon: AppIcons.docStoreIcon,
                  label: AppLocalizations.of(context)?.envelopes ?? 'Envelopes',

                  isSelected: isEnvelopesSelected, // Use the passed parameter
                  onTap: () {
                    if (isHomeSelected &&
                        authState.user!.permissionId == '11') {
                      const errorSnackbar = ErrorSnackbarWidget(
                        message:
                            'You are not authorized to access Dashboard. please contact administrator.',
                        duration: Duration(seconds: 5),
                      );
                      ScaffoldMessenger.of(context)
                          .showSnackBar(errorSnackbar.createSnackBar());
                    } else {
                      ref.invalidate(envelopePageProvider);
                      navViewModel.onEnvelopesPressed(context);
                      ref.invalidate(homePageProvider);
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  int compareDates(String expiredDate) {
    try {
      // First, try to parse the input format "MM/dd/yyyy hh:mm:ss a"
      final inputFormat = DateFormat('MM/dd/yyyy hh:mm:ss a');
      DateTime? expiryDateTime;

      try {
        expiryDateTime = inputFormat.parse(expiredDate);
      } catch (e) {
        // If the first format fails, try alternative formats
        final List<String> formatPatterns = [
          'MMM dd,yyyy at H', // Jan 22,2026 at 8
          'MMM dd,yyyy', // Jan 22,2026
          'MMM dd, yyyy', // Jan 22, 2026
          'MMM dd, yyyy at H', // Jan 22, 2026 at 8
          'MM/dd/yyyy HH:mm:ss', // 03/19/2025 10:21:05
        ];

        String cleanedDate = expiredDate.replaceAll(RegExp(r'[^\w\s,:]'), '');

        for (String pattern in formatPatterns) {
          try {
            final dateFormat = DateFormat(pattern);
            expiryDateTime = dateFormat.parse(cleanedDate);
            break;
          } catch (e) {
            continue;
          }
        }
      }

      if (expiryDateTime == null) {
        print('Error: Could not parse date: $expiredDate');
        return 0;
      }

      // Get current date
      final now = DateTime.now();

      // Calculate difference in days, ignoring time component
      final difference = DateTime(
        expiryDateTime.year,
        expiryDateTime.month,
        expiryDateTime.day,
      ).difference(DateTime(
        now.year,
        now.month,
        now.day,
      ));

      return difference.inDays;
    } catch (e) {
      print('Error while comparing dates: $e');
      return 0;
    }
  }

  // Nav item button
  Widget _buildNavItem({
    required String selectedIcon,
    required String unselectedIcon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 88,
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              isSelected ? selectedIcon : unselectedIcon,
              colorFilter: isSelected
                  ? const ColorFilter.mode(
                      AppColors.brandNeutral900, BlendMode.srcIn)
                  : const ColorFilter.mode(
                      AppColors.brandNeutral500, BlendMode.srcIn),
            ),
            const SizedBox(height: 4),
            isSelected
                ? B4Bold(
                    text: label,
                    color: AppColors.brandNeutral900,
                  )
                : B4Medium(
                    text: label,
                    color: AppColors.brandNeutral500,
                  ),
          ],
        ),
      ),
    );
  }
}
