import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MoreOptionFooter extends StatelessWidget {
  final VoidCallback onApply;

  const MoreOptionFooter({
    Key? key,
    required this.onApply,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(28, 100, 242, 0.06),
            blurRadius: 16,
            spreadRadius: 0,
            offset: Offset(0, -8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: SizedBox(
        width: double.maxFinite,
        child: SolidButtonWidget(
          label: AppLocalizations.of(context)?.apply ?? 'Apply',
          onPressed: onApply,
        ),
      ),
    );
  }
}
