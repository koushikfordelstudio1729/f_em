import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

final inactivatedByTextProvider = StateProvider<String>((ref) => "");

class InactivatedByContent extends ConsumerStatefulWidget {
  final String filter;

  const InactivatedByContent({Key? key, required this.filter})
      : super(key: key);

  @override
  _InactivatedByContentState createState() => _InactivatedByContentState();
}

class _InactivatedByContentState extends ConsumerState<InactivatedByContent> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the TextEditingController with the current provider value
    _controller = TextEditingController(
      text: ref.read(inactivatedByTextProvider),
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
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)?.enter_inactivator_name ??
                  "Enter inactivator name",
              hintStyle: const TextStyle(fontWeight: FontWeight.w500,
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
              ref.read(inactivatedByTextProvider.notifier).state = value;
            },
            inputFormatters: [LengthLimitingTextInputFormatter(200)],
          ),
        ],
      ),
    );
  }
}
