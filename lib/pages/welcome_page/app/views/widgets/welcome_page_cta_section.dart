import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WelcomePageCtaSection extends StatelessWidget {
  const WelcomePageCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: AppLocalizations.of(context)?.create_an_account ??
                      'Create an account',
                  onPressed: () {
                    context.pushNamed('SignUpPage');
                  },
                ),
              ),
              const SizedBox(
                width: 12.0,
              ),
              Expanded(
                child: SolidButtonWidget(
                  label: AppLocalizations.of(context)?.login ?? 'Login',
                  onPressed: () {
                    context.pushNamed('LoginPage');
                  },
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 12.0,
          ),
        ],
      ),
    );
  }
}
