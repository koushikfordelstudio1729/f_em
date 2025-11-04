import 'package:em_signer_flutter/pages/sign_pending_requests/app/providers/sign_pending_requests_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class SignPendingRequestsFilters extends ConsumerWidget {
  const SignPendingRequestsFilters({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(signPendingRequestsProvider.notifier);
    final state = ref.watch(signPendingRequestsProvider);

    return Padding(
      padding: const EdgeInsets.only(left: 20.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            // Filter icon button
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: AppColors.brandSecondary100,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                AppIcons.filtersIcon,
                width: 16,
                height: 16,
              ),
            ),

            const SizedBox(width: 8),

            // Reviewed by pill
            GestureDetector(
              onTap: () => viewModel.filterByReviewedBy("Rajiv Kakati"),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.brandSecondary100,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    B4Medium(text: "Last signed / reviewed by"),
                    const SizedBox(width: 4),
                    SvgPicture.asset(
                      AppIcons.downArrowIcon,
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandSecondary500,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Initiated by pill
            GestureDetector(
              onTap: () => viewModel.filterByInitiatedBy("Amit Sharma"),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.brandSecondary100,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    B4Medium(text: "Initiated by"),
                    const SizedBox(width: 4),
                    SvgPicture.asset(
                      AppIcons.downArrowIcon,
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandSecondary500,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Initiated by pill
            GestureDetector(
              onTap: () => viewModel.filterByInitiatedBy("Amit Sharma"),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.brandSecondary100,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    B4Medium(text: "Initiated on"),
                    const SizedBox(width: 4),
                    SvgPicture.asset(
                      AppIcons.downArrowIcon,
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandSecondary500,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
