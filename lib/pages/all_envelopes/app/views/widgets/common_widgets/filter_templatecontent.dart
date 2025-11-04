import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

final templatesTextProvider = StateProvider<String>((ref) => "");

class TemplatesContent extends ConsumerStatefulWidget {
  const TemplatesContent({Key? key}) : super(key: key);

  @override
  _TemplatesContentState createState() => _TemplatesContentState();
}

class _TemplatesContentState extends ConsumerState<TemplatesContent> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the TextEditingController with the current provider value
    _controller = TextEditingController(
      text: ref.read(templatesTextProvider),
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
              hintText: AppLocalizations.of(context)?.enter_template_name ??
                  "Enter template name",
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
              ref.read(templatesTextProvider.notifier).state = value;
            },
            inputFormatters: [LengthLimitingTextInputFormatter(200)],
          ),
        ],
      ),
    );
  }
}



// class TemplatesContent extends StatelessWidget {
//   const TemplatesContent({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//         padding: const EdgeInsets.all(
//             8.0), // Padding from top to position it at the top
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             TextField(
//               decoration: InputDecoration(
//                 hintText: "Enter template name",
//                 hintStyle: const TextStyle(color: Colors.grey),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(
//                     color: Colors.grey, // Set the border color to grey
//                   ),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(
//                     color: Colors
//                         .grey, // Keep the same color when focused, if needed
//                   ),
//                 ),
//               ),
//               onChanged: (value) {
//                 // Update the provider when the text changes
//                 //ref.read(initiatedByTextProvider.notifier).state = value;
//               },
//             ),
//           ],
//         ));
//   }
// }
