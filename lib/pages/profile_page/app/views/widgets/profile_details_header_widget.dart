import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class ProfileDetailsHeaderWidget extends ConsumerWidget {
  final bool showEditIcon;
  final bool showSaveIcon;
  final String heading;

  const ProfileDetailsHeaderWidget(
      {super.key,
      required this.heading,
      required this.showEditIcon,
      required this.showSaveIcon});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileDataProvider);
    final viewModel = ref.read(profileDataProvider.notifier);

    return SizedBox(
      height: 28,
      child: Row(
        children: [
          // Back button
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16,),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 36,
                height: 36,
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180, minHeight: 28),
            child: H2Medium(
              text: heading,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const Spacer(),

          // Edit/Save button with fixed width container
          GestureDetector(
            onTap: () {
              viewModel.updateEditmode(!state.isEditMode, context, ref);
            },
            child: Container(
              constraints:
                  const BoxConstraints(maxWidth: 70), // Limit maximum width
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: SvgPicture.asset(
                      !state.isEditMode
                          ? AppIcons.editIcon
                          : AppIcons.checkIcon,
                      color: AppColors.brandPrimary600,
                    ),
                  ),
                  Flexible(
                    // Make text flexible
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: B1Bold(
                        text: !state.isEditMode ? 'Edit' : 'Save',
                        color: AppColors.brandPrimary600,
                        textAlign: TextAlign.end,
                        overflow: TextOverflow.ellipsis, // Handle text overflow
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
