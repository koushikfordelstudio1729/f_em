import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/helper_widget_provider.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/empty_widgets/instruction_widget.dart';

class HelperWidget extends ConsumerWidget {
  final String heading;
  final String description;
  final String buttonText;
  final String buttonIcon;
  final String svgBelowContainer;

  const HelperWidget({
    required this.heading,
    required this.description,
    required this.buttonText,
    required this.buttonIcon,
    required this.svgBelowContainer,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isVisible = ref.watch(helperWidgetProvider);

    if (!isVisible) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Container(
          width: 340,
          padding: const EdgeInsets.fromLTRB(16, 16, 24, 16),
          decoration: ShapeDecoration(
            color: const Color(0xFFFFF8F1),
            shape: AppBorders.dashedBorder(
              dashWidth: 8.0,
              dashSpace: 6.0,
              strokeWidth: 1.0,
              color: AppColors.brandSecondary500,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  H4Medium(text: heading),
                  const SizedBox(height: 4),
                  B4Medium(text: description),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      ref
                          .read(helperWidgetProvider.notifier)
                          .hideHelperWidget();

                      openCustomBottomSheet(
                        context: context,
                        child: const InstructionWidget(),
                      );
                    },
                    child: Row(
                      children: [
                        B4Bold(
                          text: buttonText,
                          color: AppColors.brandSecondary500,
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          buttonIcon,
                          width: 10,
                          height: 10,
                          colorFilter: const ColorFilter.mode(
                            AppColors.brandSecondary500,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: const Alignment(-0.1, 0),
          child: SvgPicture.asset(
            svgBelowContainer,
            height: 58,
          ),
        ),
      ],
    );
  }
}
