import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final initiatedByTextProvider = StateProvider<String>((ref) => "");

class InitiatedByContent extends ConsumerStatefulWidget {
  final String filter;

  const InitiatedByContent({super.key, required this.filter});

  @override
  InitiatedByContentState createState() => InitiatedByContentState();
}

class InitiatedByContentState extends ConsumerState<InitiatedByContent> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the TextEditingController with the current provider value
    _controller = TextEditingController(
      text: ref.read(initiatedByTextProvider),
    );
  }

  @override
  void dispose() {
    // Dispose of the TextEditingController when the widget is removed
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hintTexts = {
      AppLocalizations.of(context)!.recalled_by ?? 'Recalled by':
          AppLocalizations.of(context)!.enter_recalled_by_name ??
              "Enter recalled by name",
      AppLocalizations.of(context)!.declined_by ?? "Declined by":
          AppLocalizations.of(context)!.enter_decliner_name ??
              "Enter decliner name",
      AppLocalizations.of(context)!.inactived_by ?? "Inactived by":
          AppLocalizations.of(context)!.enter_inactivator_name ??
              "Enter inactivator name",
    };

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)?.enter_initiator_name ??
                  "Enter initiator name",
              hintStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.brandNeutral400,
                  fontSize: 14,
                  fontFamily: 'DM Sans'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: Colors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: Colors.grey),
              ),
            ),
            onChanged: (value) {
              // Update the provider when the text changes
              ref.read(initiatedByTextProvider.notifier).state = value;
            },
            inputFormatters: [LengthLimitingTextInputFormatter(200)],
          ),
        ],
      ),
    );
  }
}
