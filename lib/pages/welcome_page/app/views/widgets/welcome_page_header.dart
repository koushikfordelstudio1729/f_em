import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/presenters/providers/language_provider.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/providers/welcome_page_provider.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/views/widgets/languages_list_bottomsheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WelcomePageHeader extends ConsumerWidget {
  const WelcomePageHeader({super.key});

  // String truncatedText(String text, int maxLength) {
  //   if (text.length > maxLength) {
  //     print("Texz" + text.substring(0, maxLength));
  //     return '${text.substring(0, maxLength)}...';
  //   } else {
  //     return text;
  //   }
  // }

  String truncatedText(String text, int maxLength) {
    return text.substring(0, maxLength.clamp(0, text.length));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(welcomePageProvider.notifier);

    final state = ref.watch(welcomePageProvider);
    final selectedLanguage = state.selectedLanguage;
    final isLanguageSelectionOpened = state.isLanguageSelectionOpened;
    final isLoading = state.isLoading;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(languageProvider.notifier)
          .selectLanguage(language: AppConstants.defaultLanguage);
      if (!isLoading &&
          selectedLanguage == null &&
          !isLanguageSelectionOpened) {
        viewModel.updateLanguageSelectionOpened(true);

        openCustomBottomSheet(
          context: context,
          enableTapToClose: false,
          enableSwipeDownToClose: false,
          child: const LanguagesListBottomSheetWidget(),
        );
      }
    });

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                // Wrap H2Bold in Flexible to handle its overflow
                child: H2Bold(
                  text: AppLocalizations.of(context)?.welcome ?? "Welcome to ",
                  softWrap: true,
                  overflow:
                      TextOverflow.ellipsis, // Add ellipsis if text overflows
                ),
              ),
              const SizedBox(width: 4.0),
              Image.asset(AppImages.appLogo, height: 28.0),
            ],
          ),
        ),
        // const SizedBox(width: 16),
        // ConstrainedBox(
        //   // Constrain the button's maximum width
        //   constraints: const BoxConstraints(
        //       maxWidth: 120.0), // Adjust this value based on your needs
        //   child: SizedBox(
        //     height: 28.0,
        //     // Language selection on click of button has been removed

        //     // child: OutlinedButton(
        //     //   style: OutlinedButton.styleFrom(
        //     //     foregroundColor: AppColors.brandNeutral500,
        //     //     side: const BorderSide(color: AppColors.brandNeutral300),
        //     //     padding: const EdgeInsetsDirectional.symmetric(horizontal: 8.0),
        //     //   ),
        //     //   onPressed: () =>
        //     //   openCustomBottomSheet(
        //     //     context: context,
        //     //     child: const LanguagesListBottomSheetWidget(),
        //     //   ),
        //     //   child: Row(
        //     //     mainAxisSize: MainAxisSize.min,
        //     //     children: [
        //     //       SvgPicture.asset(
        //     //         AppIcons.languagesIcon,
        //     //         colorFilter: const ColorFilter.mode(
        //     //           AppColors.brandNeutral400,
        //     //           BlendMode.srcIn,
        //     //         ),
        //     //         width: 20.0,
        //     //       ),
        //     //       const SizedBox(width: 4.0),
        //     //       Flexible(
        //     //         // Wrap the text in Flexible
        //     //         child: B3Medium(
        //     //           text: selectedLanguage?.name ??
        //     //               "", // Remove truncatedText function
        //     //           color: AppColors.brandNeutral500,
        //     //           overflow: TextOverflow
        //     //               .ellipsis, // Add ellipsis if text overflows
        //     //           maxLines: 1, // Ensure single line
        //     //         ),
        //     //       ),
        //     //     ],
        //     //   ),
        //     // ),
        //   ),
        // ),
      ],
    );
  }
}
