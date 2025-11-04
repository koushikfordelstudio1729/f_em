import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/providers/welcome_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'language_tile_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LanguagesListBottomSheetWidget extends ConsumerWidget {
  const LanguagesListBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languages = ref.watch(welcomePageProvider).languages;
    final selectedLanguage = ref.watch(welcomePageProvider).selectedLanguage;
    final viewModel = ref.read(welcomePageProvider.notifier);

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.88,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          vertical: 12.0,
          horizontal: 16.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            H3Medium(text: "Select language"),
            const SizedBox(height: 20.0),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: languages.map(
                    (language) {
                      return LanguageTileWidget(
                        language: language.name,
                        isSelected: language.name == selectedLanguage?.name,
                        onTap: () {
                          viewModel.onLanguageSelected(language);
                        },
                      );
                    },
                  ).toList(),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            SizedBox(
              width: double.infinity,
              child: SolidButtonWidget(
                label: AppLocalizations.of(context)?.next ?? 'Next',
                onPressed:
                    ref.watch(welcomePageProvider).selectedLanguage != null
                        ? () {
                            viewModel.onNext();
                            Navigator.pop(context); 
                          }
                        : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
