import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/placeholder_options_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/signing_option_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class PlaceholderOptionsList extends ConsumerWidget {
  final List<PlaceholderOptionsEntity> options;
  final GlobalKey? signingOptionsKey;
  final bool hasWhiteBorder;
  final GlobalKey documentPreviewPageKey;
  final TransformationController transformationController;
  final bool enableDrag;

  const PlaceholderOptionsList({
    super.key,
    required this.options,
    this.signingOptionsKey,
    this.hasWhiteBorder = false,
    required this.documentPreviewPageKey,
    required this.transformationController,
    this.enableDrag = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      key: signingOptionsKey,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: IntrinsicWidth(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    options.length,
                    (index) => Padding(
                      padding: EdgeInsets.only(left: index == 0 ? 0 : 16),
                      child: _buildOptionItem(context, options[index], ref),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionItem(
    BuildContext context,
    PlaceholderOptionsEntity option,
    WidgetRef ref,
  ) {
    if (!enableDrag || option.onTap != null) {
      return _buildTappableOption(option);
    }
    return _buildDraggableOption(context, option, ref);
  }

  Widget _buildTappableOption(PlaceholderOptionsEntity option) {
    return InkWell(
      onTap: option.onTap,
      splashColor: AppColors.accentPurple200,
      child: _buildOptionContent(option),
    );
  }

  Widget _buildDraggableOption(
    BuildContext context,
    PlaceholderOptionsEntity option,
    WidgetRef ref,
  ) {
    final state = ref.watch(documentPreviewPageProvider);
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final scrollOffset = ref.read(pdfViewerProvider).scrollOffset;

    return LongPressDraggable<String>(
      data: option.name,
      feedback: _buildDragFeedback(option),
      onDragEnd: (details) {
        double adjustedYOffset = details.offset.dy + scrollOffset;
        if (option.type != null) {
          viewModel.addDraggableWidget(
            signingOption: SigningOption(
              name: option.name,
              icon: option.icon,
              type: option.type!,
              iconColor: option.iconColor,
              backgroundColor: option.backgroundColor,
              textColor: option.textColor,
            ),
            position: Offset(details.offset.dx, adjustedYOffset),
            documentPreviewPageKey: documentPreviewPageKey,
            ref: ref,
          );
        }
      },
      childWhenDragging: Opacity(
        opacity: 0.5,
        child: _buildOptionContent(option),
      ),
      child: InkWell(
        onTap: () {
          if (option.type != null) {
            viewModel.addDraggableWidget(
              signingOption: SigningOption(
                name: option.name,
                icon: option.icon,
                type: option.type!,
                iconColor: option.iconColor,
                backgroundColor: option.backgroundColor,
                textColor: option.textColor,
              ),
              documentPreviewPageKey: documentPreviewPageKey,
              ref: ref,
            );
          }
        },
        splashColor: AppColors.accentPurple200,
        child: _buildOptionContent(option),
      ),
    );
  }

  Widget _buildOptionContent(PlaceholderOptionsEntity option) {
    return Container(
      constraints: const BoxConstraints(minWidth: 50),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: option.backgroundColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SvgPicture.asset(
              option.icon,
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(
                option.iconColor,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(height: 6),
          B4Medium(
            text: option.name,
            color: option.textColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDragFeedback(PlaceholderOptionsEntity option) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 88,
        height: 40,
        constraints: const BoxConstraints(minWidth: 88, minHeight: 40),
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: AppColors.accentPurple100,
              offset: Offset(0, 0),
              blurRadius: 12,
              spreadRadius: 0,
            ),
          ],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Container(
          decoration: ShapeDecoration(
            shape: DashedBorder(
              color: AppColors.accentPurple600,
              dashWidth: 4,
              dashSpace: 4,
              strokeWidth: 1,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          width: 88,
          height: 40,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              option.name,
              style: const TextStyle(
                color: Color.fromRGBO(0, 0, 0, 1),
                fontSize: 10,
                fontWeight: FontWeight.w500,
                height: 1.4,
                fontFamily: 'DM Sans',
                letterSpacing: -0.41,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
