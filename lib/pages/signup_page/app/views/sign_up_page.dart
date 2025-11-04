import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/signup_page/app/providers/signup_page_provider.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/widgets/create_account_form.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/widgets/sign_up_footer_widget.dart';
import 'package:em_signer_flutter/pages/signup_page/app/views/widgets/sign_up_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignUpPage extends ConsumerWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        ref.invalidate(signupPageProvider);
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: 16.0,
                  end: 16.0,
                  top: 40.0,
                  bottom: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SignUpHeaderWidget(),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            H1Medium(
                                text: AppLocalizations.of(context)
                                        ?.create_an_account ??
                                    'Create an account'),
                            const SizedBox(height: 4.0),
                            B3Medium(
                              text: AppLocalizations.of(context)
                                      ?.access_all_features_and_start_your_journey_with_us ??
                                  'Access all features and start your journey with us.',
                              color: AppColors.brandNeutral600,
                            ),
                            const SizedBox(height: 24.0),
                            const CreateAccountForm(),
                            const SizedBox(height: 12.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                B3Regular(
                                    text: AppLocalizations.of(context)
                                            ?.already_have_an_account ??
                                        'Already have an account? ',
                                    color: AppColors.brandNeutral600),
                                GestureDetector(
                                  onTap: () {
                                    context.pushReplacementNamed('LoginPage');
                                  },
                                  child: B3Medium(
                                    text: AppLocalizations.of(context)?.login ??
                                        'Login',
                                    color: AppColors.brandPrimary600,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 28.0),
                            const SignUpFooterWidget(),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              if (ref.watch(signupPageProvider).isLoading)
                const BackdropLoader(),
            ],
          ),
        ),
      ),
    );
  }
}
