// import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
// import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/format_button.dart';
// import 'package:flutter/material.dart';
// import 'package:em_signer_flutter/commons/constants/app_colors.dart';
// import 'package:em_signer_flutter/commons/constants/app_icons.dart';
// import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown.dart';

// class FontSettingsWidget extends StatelessWidget {
//   final bool isBold;
//   final bool isItalic;
//   final TextAlign textAlign;
//   final String fontSize;
//   final String fontFamily;
//   final String fontColor;
//   final Function(bool) onBoldChanged;
//   final Function(bool) onItalicChanged;
//   final Function(TextAlign) onTextAlignChanged;
//   final Function(String) onFontSizeChanged;
//   final Function(String) onFontFamilyChanged;
//   final Function(String) onFontColorChanged;

//   const FontSettingsWidget({
//     Key? key,
//     required this.isBold,
//     required this.isItalic,
//     required this.textAlign,
//     required this.fontSize,
//     required this.fontFamily,
//     required this.fontColor,
//     required this.onBoldChanged,
//     required this.onItalicChanged,
//     required this.onTextAlignChanged,
//     required this.onFontSizeChanged,
//     required this.onFontFamilyChanged,
//     required this.onFontColorChanged,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: AppColors.brandNeutral100),
//         borderRadius: BorderRadius.circular(8),
//         color: Colors.white,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             B3Medium(text: "Font settings"),
//             const SizedBox(height: 8),
//             Row(
//               children: [
//                 FormatButton(
//                   icon: AppIcons.boldIcon,
//                   isSelected: isBold,
//                   onPressed: () => onBoldChanged(!isBold),
//                 ),
//                 const SizedBox(width: 12),
//                 FormatButton(
//                   icon: AppIcons.italicIcon,
//                   isSelected: isItalic,
//                   onPressed: () => onItalicChanged(!isItalic),
//                 ),
//                 const SizedBox(width: 12),
//                 FormatButton(
//                   icon: AppIcons.alignCenterIcon,
//                   isSelected: textAlign == TextAlign.center,
//                   onPressed: () => onTextAlignChanged(TextAlign.center),
//                 ),
//                 const SizedBox(width: 12),
//                 FormatButton(
//                   icon: AppIcons.alignLeftIcon,
//                   isSelected: textAlign == TextAlign.left,
//                   onPressed: () => onTextAlignChanged(TextAlign.left),
//                 ),
//                 const SizedBox(width: 12),
//                 FormatButton(
//                   icon: AppIcons.alignRightIcon,
//                   isSelected: textAlign == TextAlign.right,
//                   onPressed: () => onTextAlignChanged(TextAlign.right),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 MoreOptionDropdown<String>(
//                   label: 'Font size',
//                   selectedValue: fontSize,
//                   items: const ['12', '14', '16', '18', '20', '24', '28', '32'],
//                   onItemSelected: onFontSizeChanged,
//                   getDisplayText: (value) => value,
//                 ),
//                 const SizedBox(height: 12),
//                 MoreOptionDropdown<String>(
//                   label: 'Font family',
//                   selectedValue: fontFamily,
//                   items: const [
//                     'Arial',
//                     'Helvetica',
//                     'Times New Roman',
//                     'Roboto'
//                   ],
//                   onItemSelected: onFontFamilyChanged,
//                   getDisplayText: (value) => value,
//                 ),
//                 const SizedBox(height: 12),
//                 MoreOptionDropdown<String>(
//                   label: 'Font color',
//                   selectedValue: fontColor,
//                   items: const [
//                     'Red',
//                     'Green',
//                     'Yellow',
//                     'Pink',
//                     'Maroon',
//                     'White',
//                     'Purple'
//                   ],
//                   onItemSelected: onFontColorChanged,
//                   getDisplayText: (value) => value,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/format_button.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_dropdown.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FontSettingsWidget extends ConsumerWidget {
  final DraggableElementEntity element;

  const FontSettingsWidget({
    Key? key,
    required this.element,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);

    // Convert AlignmentType to TextAlign
    TextAlign getTextAlignFromAlignment(AlignmentType? alignment) {
      switch (alignment) {
        case AlignmentType.left:
          return TextAlign.left;
        case AlignmentType.center:
          return TextAlign.center;
        case AlignmentType.right:
          return TextAlign.right;
        default:
          return TextAlign.left;
      }
    }

    // Convert TextAlign to AlignmentType
    AlignmentType getAlignmentFromTextAlign(TextAlign align) {
      switch (align) {
        case TextAlign.left:
          return AlignmentType.left;
        case TextAlign.center:
          return AlignmentType.center;
        case TextAlign.right:
          return AlignmentType.right;
        default:
          return AlignmentType.left;
      }
    }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.brandNeutral100),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Medium(
              text: AppLocalizations.of(context)?.font_settings ??
                  'Font settings',
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                FormatButton(
                  icon: AppIcons.boldIcon,
                  isSelected: element.isBold ?? false,
                  onPressed: () {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      isBold: !(element.isBold ?? false),
                    );
                  },
                ),
                const SizedBox(width: 12),
                FormatButton(
                  icon: AppIcons.italicIcon,
                  isSelected: element.isItalic ?? false,
                  onPressed: () {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      isItalic: !(element.isItalic ?? false),
                    );
                  },
                ),
                const SizedBox(width: 12),
                FormatButton(
                  icon: AppIcons.alignCenterIcon,
                  isSelected: getTextAlignFromAlignment(element.alignment) ==
                      TextAlign.center,
                  onPressed: () {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      alignment: AlignmentType.center,
                    );
                  },
                ),
                const SizedBox(width: 12),
                FormatButton(
                  icon: AppIcons.alignLeftIcon,
                  isSelected: getTextAlignFromAlignment(element.alignment) ==
                      TextAlign.left,
                  onPressed: () {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      alignment: AlignmentType.left,
                    );
                  },
                ),
                const SizedBox(width: 12),
                FormatButton(
                  icon: AppIcons.alignRightIcon,
                  isSelected: getTextAlignFromAlignment(element.alignment) ==
                      TextAlign.right,
                  onPressed: () {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      alignment: AlignmentType.right,
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MoreOptionDropdown<String>(
                  label: AppLocalizations.of(context)?.font_size ?? 'Font size',
                  selectedValue: element.fontSize?.toString() ?? '14',
                  items: const ['12', '14', '16', '18', '20', '24', '28', '32'],
                  onItemSelected: (String newSize) {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      fontSize: int.tryParse(newSize),
                    );
                  },
                  getDisplayText: (value) => value,
                ),
                const SizedBox(height: 12),
                MoreOptionDropdown<String>(
                  label: AppLocalizations.of(context)?.font_family ??
                      'Font family',
                  selectedValue: element.font ?? 'Arial',
                  items: const [
                    'Arial',
                    'Amble',
                    'Amble Light',
                    'Amble Light Condensed',
                    'Bodoni MT',
                    'Bodoni Book',
                    'Bodoni SSK Regular',
                    'Calibri',
                    'Candida BT',
                    'Chaucer',
                    'Courier New',
                    'Edwardian',
                    'Mariage',
                    'Tahoma',
                    'Tampus Sans itc',
                    'Trajan Pro',
                    'Times New Roman',
                  ],
                  onItemSelected: (String newFont) {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      font: newFont,
                    );
                  },
                  getDisplayText: (value) => value,
                ),
                const SizedBox(height: 12),
                MoreOptionDropdown<String>(
                  label:
                      AppLocalizations.of(context)?.font_color ?? 'Font color',
                  selectedValue: element.fontColor ?? 'Black',
                  items: const [
                    'Red',
                    'Green',
                    'Yellow',
                    'Pink',
                    'Maroon',
                    'White',
                    'Purple'
                  ],
                  onItemSelected: (String newColor) {
                    viewModel.updateDraggableElement(
                      draggableElement: element,
                      fontColor: newColor,
                    );
                  },
                  getDisplayText: (value) => value,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
