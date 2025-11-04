import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DocumentUploadCard extends ConsumerWidget {
  final String title;
  final String? description;
  final String iconPath;
  final VoidCallback? onTap;

  const DocumentUploadCard({
    super.key,
    required this.title,
    this.description,
    required this.iconPath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(docInitiationPageProvider);
    final viewModel = ref.watch(docInitiationPageProvider.notifier);

    final bool isDocumentLimitReached = viewModel.isDocumentLimitReached;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 155,
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
        decoration: BoxDecoration(
          color: Colors.white, // Background color of the box
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(28, 100, 242, 0.06),
              offset: Offset(0, 4),
              blurRadius: 12,
            ),
          ],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.brandNeutral200,
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.brandPrimary50,
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.all(10.0),
              child: Opacity(
                opacity: isDocumentLimitReached
                    ? 0.5
                    : 1.0, // Apply 50% opacity if condition is met, otherwise no opacity
                child: SvgPicture.asset(
                  iconPath,
                  height: 32,
                  width: 32,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary700,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            B3Medium(
              text: title,
              color: isDocumentLimitReached
                  ? AppColors.brandNeutral500
                  : AppColors.brandNeutral900,
            ),
            if (description != null) const SizedBox(height: 4),
            if (description != null)
              FittedBox(
                child: B4Regular(
                  text: description!,
                  color: isDocumentLimitReached
                      ? AppColors.brandNeutral400
                      : AppColors.brandNeutral500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
