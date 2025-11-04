import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_widgets/placeholder_content_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/signing_option_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SigningOptionsList extends ConsumerWidget {
  final GlobalKey? signingOptionsKey;
  final bool hasWhiteBorder;
  final GlobalKey documentPreviewPageKey;
  final TransformationController transformationController;
  final Function(SigningOption)? onOptionSelected;

  const SigningOptionsList({
    super.key,
    this.signingOptionsKey,
    this.hasWhiteBorder = false,
    required this.documentPreviewPageKey,
    required this.transformationController,
    this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<SigningOption> options = [
      SigningOption(
        name: AppLocalizations.of(context)?.signature ?? 'Signature',
        icon: AppIcons.quillPenIcon,
        type: PlaceholderType.signature,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.name ?? 'Name',
        icon: AppIcons.textIcon,
        type: PlaceholderType.name,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.department ?? 'Department',
        icon: AppIcons.jobIcon,
        type: PlaceholderType.department,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.designation ?? 'Designation',
        icon: AppIcons.educationIcon,
        type: PlaceholderType.designation,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.mobile ?? 'Mobile',
        icon: AppIcons.phoneIcon,
        type: PlaceholderType.mobile,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.email ?? 'Email',
        icon: AppIcons.envelopeSimpleIcon,
        type: PlaceholderType.email,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.id_number ?? 'ID Number',
        icon: AppIcons.identificationBadgeIcon,
        type: PlaceholderType.idNumber,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.textbox ?? 'Textbox',
        icon: AppIcons.rectangleDashedIcon,
        type: PlaceholderType.textbox,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.checkbox ?? 'Checkbox',
        icon: AppIcons.checkSquareIcon,
        type: PlaceholderType.checkbox,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.radio_button ?? 'Radio Button',
        icon: AppIcons.radioButtonIcon,
        type: PlaceholderType.radio,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.initials ?? 'Initials',
        icon: AppIcons.initialsIcon,
        type: PlaceholderType.initials,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.photo ?? 'Photo',
        icon: AppIcons.cameraPlusIcon,
        type: PlaceholderType.photo,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.stamp ?? 'Stamp',
        icon: AppIcons.stampIcon,
        type: PlaceholderType.stamp,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.qr_code ?? 'QR Code',
        icon: AppIcons.qrCodeIcon,
        iconColor: AppColors.brandNeutral900,
        backgroundColor: AppColors.brandNeutral200,
        type: PlaceholderType.qrCode,
      ),
      SigningOption(
        name: AppLocalizations.of(context)?.qr_disclaimer ?? 'QR Disclaimer',
        icon: AppIcons.qrCodeIcon,
        iconColor: AppColors.brandNeutral900,
        backgroundColor: AppColors.brandNeutral200,
        type: PlaceholderType.qrDisclaimer,
      ),
    ];

    List<SigningOption> getFilteredOptions(bool eStampingEnabled) {
      final currentParticipant =
          ref.read(globalEnvelopeProvider).envelope.participants?[
              ref.read(documentPreviewPageProvider).currentParticipantIndex];

      var filtered = options
          .where((option) =>
              !(currentParticipant?.role == ParticipantRole.reviewer &&
                  option.type == PlaceholderType.signature))
          .toList();

      if (eStampingEnabled) {
        filtered = filtered
            .where((option) =>
                option.name == 'Signature' || option.name == 'QR Code')
            .toList();
      }

      return filtered;
    }

    final state = ref.watch(documentPreviewPageProvider);
    final filteredOptions = getFilteredOptions(state.eStampingEnabled);

    return Container(
      key: signingOptionsKey,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: hasWhiteBorder ? AppColors.brandNeutral100 : Colors.transparent,
      ),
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
                    filteredOptions.length,
                    (index) {
                      final option = filteredOptions[index];
                      return Padding(
                        padding: EdgeInsets.only(left: index == 0 ? 0 : 16),
                        child:
                            _buildSigningOptionListItem(context, option, ref),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSigningOptionListItem(
      BuildContext context, SigningOption option, WidgetRef ref) {
    final state = ref.watch(documentPreviewPageProvider);
    final viewModel = ref.read(documentPreviewPageProvider.notifier);

    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);

    final scrollOffset = ref.read(pdfViewerProvider).scrollOffset;

    final participant = globalEnvelopeState
        .envelope.participants?[state.currentParticipantIndex];

    final colorSet = (option.type == PlaceholderType.qrCode ||
            option.type == PlaceholderType.qrDisclaimer)
        ? (
            background: option.backgroundColor,
            border: option.textColor,
          )
        : (
            background: participant?.backgroundColor ?? Colors.transparent,
            border: participant?.borderColor ?? Colors.black,
          );

    return LongPressDraggable<String>(
      data: option.name,
      feedback: _buildFeedbackItem(option, ref),
      onDragEnd: (details) {
        final adjustedYOffset = details.offset.dy + scrollOffset;
        final finalPosition = Offset(details.offset.dx, adjustedYOffset);

        viewModel.addDraggableWidget(
          signingOption: option,
          position: finalPosition,
          documentPreviewPageKey: documentPreviewPageKey,
          ref: ref,
        );
      },
      childWhenDragging: Opacity(
        opacity: 0.5,
        child: _buildOptionItem(option, colorSet),
      ),
      child: InkWell(
        onTap: () {
          if (onOptionSelected != null) {
            onOptionSelected!(option);
          } else {
            viewModel.addDraggableWidget(
              signingOption: option,
              documentPreviewPageKey: documentPreviewPageKey,
              ref: ref,
            );
          }
        },
        splashColor: colorSet.background.withOpacity(0.5),
        child: _buildOptionItem(option, colorSet),
      ),
    );
  }

  Widget _buildFeedbackItem(SigningOption option, WidgetRef ref) {
    final state = ref.watch(documentPreviewPageProvider);

    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);

    final participant = globalEnvelopeState
        .envelope.participants?[state.currentParticipantIndex];

    final currentUser = ref.watch(authProvider).user;
    final isCurrentUser = currentUser?.email == participant?.email;

    final userSignatures = ref.watch(userSignatureProvider).base64Signatures;
    final userSignatureVersion = ref.watch(userSignatureProvider).version;
    final v2OrV3Enabled = ref.watch(userSignatureProvider).v2OrV3Enabled;
    final hasSignature = v2OrV3Enabled || userSignatures.isNotEmpty;

    final id = '${option.name}_${DateTime.now().millisecondsSinceEpoch}';
    final pageIndex = ref.watch(pdfViewerProvider).currentPageIndex;
    final position = Offset(100, (pageIndex + 1) * 100);

    final envelope = ref.watch(globalEnvelopeProvider).envelope;
    final previewViewModel = ref.read(documentPreviewPageProvider.notifier);

    bool signatureNeeded = previewViewModel.isSignatureNeeded(
        envelope.participants!, currentUser!.email!, envelope.workflowtype);

    Size getMinSize() {
      switch (option.type) {
        case PlaceholderType.signature:
          if (isCurrentUser && signatureNeeded) {
            return const Size(54, 40);
          } else {
            return const Size(44, 40);
          }
        case PlaceholderType.qrCode:
        case PlaceholderType.photo:
        case PlaceholderType.stamp:
          return const Size(40, 40);
        case PlaceholderType.checkbox:
          return const Size(15, 15);
        case PlaceholderType.radio:
          return const Size(15, 15);
        case PlaceholderType.qrDisclaimer:
          return const Size(80, 12);
        default:
          return const Size(44, 12);
      }
    }

    Color getBackgroundColor() {
      if (option.type == PlaceholderType.qrCode ||
          option.type == PlaceholderType.qrDisclaimer) {
        return AppColors.brandNeutral200;
      }
      return participant?.backgroundColor ?? Colors.transparent;
    }

    Color getBorderColor() {
      if (option.type == PlaceholderType.qrCode ||
          option.type == PlaceholderType.qrDisclaimer) {
        return AppColors.brandNeutral400;
      }
      return participant?.borderColor ?? Colors.transparent;
    }

    return Material(
      color: Colors.transparent,
      child: Container(
        color: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: getMinSize().width,
                  height: getMinSize().height,
                  constraints: BoxConstraints(
                    minWidth: getMinSize().width,
                    minHeight: getMinSize().height,
                  ),
                  decoration: BoxDecoration(
                    color: getBackgroundColor(),
                    boxShadow: [
                      BoxShadow(
                        color: getBackgroundColor(),
                        offset: const Offset(0, 0),
                        blurRadius: 12,
                        spreadRadius: 0,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Container(
                    decoration: ShapeDecoration(
                      shape: DashedBorder(
                        color: getBorderColor(),
                        dashWidth: 4,
                        dashSpace: 4,
                        strokeWidth: 1,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Center(
                      child: SingleChildScrollView(
                        child: PlaceholderContentWidget(
                          type: option.type,
                          hasSignature: hasSignature,
                          userSignatureVersion: userSignatureVersion,
                          base64Signature: '',
                          scale: 1.0,
                          scaledWidth: getMinSize().width,
                          scaledHeight: getMinSize().height,
                          participant: participant,
                          element: DraggableElementEntity(
                            id: id,
                            label: option.name,
                            pageIndex: pageIndex,
                            position: position,
                            size: getMinSize(),
                            participant: participant!,
                            type: option.type,
                          ),
                          signatureNeeded: false,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionItem(
      SigningOption option, ({Color background, Color border}) colorSet) {
    return Container(
      constraints: const BoxConstraints(minWidth: 50),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: colorSet.background,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SvgPicture.asset(
              option.icon,
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(colorSet.border, BlendMode.srcIn),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            option.name,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
