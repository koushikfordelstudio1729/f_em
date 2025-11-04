// import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
// import 'package:em_signer_flutter/commons/components/button/app/views/text_button_widget.dart';
// import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
// import 'package:em_signer_flutter/commons/constants/app_colors.dart';
// import 'package:em_signer_flutter/commons/constants/app_icons.dart';
// import 'package:em_signer_flutter/pages/profile_page/app/providers/account_details_providers/account_detials_page_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_svg/svg.dart';

// class BiometricBottomsheetWidget extends ConsumerWidget {
//   const BiometricBottomsheetWidget({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final viewModel = ref.watch(accountDeatilsProvider.notifier);
//     final state = ref.watch(accountDeatilsProvider);

//     return Container(
//       width: double.maxFinite,
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           SizedBox(
//             height: 124.0,
//             child: SvgPicture.asset(
//               AppIcons.biometricIcon,
//             ),
//           ),
//           const SizedBox(height: 25.0),
//           H2Medium(text: 'Enable Biometric/Face ID'),
//           const SizedBox(height: 4.0),
//           B3Medium(
//             text: 'Fast and easy access to your account',
//             color: AppColors.brandNeutral600,
//           ),
//           const SizedBox(height: 17.0),
//           SizedBox(
//             width: double.infinity,
//             child: SolidButtonWidget(
//               label: "Yes, enable",
//               onPressed: () => viewModel.updateBiometricStatus(context, ref),
//             ),
//           ),
//           const SizedBox(
//             height: 4,
//           ),
//           SizedBox(
//             width: double.infinity,
//             child: TextButtonWidget(
//               label: "No, I'll do it later",
//               labelColor: AppColors.brandPrimary600,
//               onPressed: () => Navigator.pop(context, false),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
