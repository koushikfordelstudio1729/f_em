import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/checkbox_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/initials_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/name_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/photo_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/qr_code_disclaimer_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/qr_code_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/radio_button_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/signature_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/stamp_more_option_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/more_option_varients/textbox_more_option_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MoreOptionsWidget extends ConsumerWidget {
  const MoreOptionsWidget({Key? key}) : super(key: key);

  // Define widget mappings using a Map
  static final Map<PlaceholderType, Widget> _widgetMappings = {
    PlaceholderType.checkbox: const CheckboxMoreOptionsWidget(),
    PlaceholderType.radio: const RadioButtonOptionsWidget(),
    PlaceholderType.name: const TextFieldMoreOptionsWidget(),
    PlaceholderType.department: const TextFieldMoreOptionsWidget(),
    PlaceholderType.designation: const TextFieldMoreOptionsWidget(),
    PlaceholderType.mobile: const TextFieldMoreOptionsWidget(),
    PlaceholderType.email: const TextFieldMoreOptionsWidget(),
    PlaceholderType.idNumber: const TextFieldMoreOptionsWidget(),
    PlaceholderType.textbox: const TextboxOptionsWidget(),
    PlaceholderType.signature: const SignatureOptionsWidget(),
    PlaceholderType.initials: const InitialsOptionsWidget(), // Correctly mapped
    PlaceholderType.photo: const PhotoMoreOptionsWidget(),
    PlaceholderType.stamp: const StampOptionsWidget(),
    PlaceholderType.qrCode: const QrCodeOptionsWidget(),
    PlaceholderType.qrDisclaimer: const QrDisclaimerMoreOptionsWidget(),
  };

  // Group similar types together for easier maintenance
  static final Map<PlaceholderType, PlaceholderType> _typeRedirects = {
    PlaceholderType.department: PlaceholderType.name,
    PlaceholderType.designation: PlaceholderType.name,
    PlaceholderType.mobile: PlaceholderType.name,
    PlaceholderType.email: PlaceholderType.name,
    PlaceholderType.idNumber: PlaceholderType.name,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(documentPreviewPageProvider);
    final selectedElement = state.selectedElement;

    if (selectedElement == null || selectedElement.id == 'null') {
      return  Center(
        child: Text( ' ${AppLocalizations.of(context)?.no_element_selected_to_delete ?? "No element selected to delete"} '),
      );
    }

    return SizedBox(
      height: MediaQuery.of(context).size.height *
          (selectedElement.type == PlaceholderType.qrCode ? 0.35 : 0.8),
      child: _buildContentBasedOnType(selectedElement.type, context),
    );
  }

  Widget _buildContentBasedOnType(PlaceholderType type, BuildContext context) {
    // Check if type should be redirected
    final effectiveType = _typeRedirects[type] ?? type;

    // Get widget from mapping
    final widget = _widgetMappings[effectiveType];

    if (widget != null) {
      return widget;
    }

    // Fallback for unknown types
    return Center(
      child: Text('${AppLocalizations.of(context)?.options_not_available_for_type ?? "Options not available for type"}: ${type.toString()}'),
    );
  }

  // Helper method to show the bottom sheet
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) => const MoreOptionsWidget(),
    );
  }
}

// Extension to check if a type uses text field options
extension PlaceholderTypeExtension on PlaceholderType {
  bool get usesTextFieldOptions {
    return [
      PlaceholderType.name,
      PlaceholderType.department,
      PlaceholderType.designation,
      PlaceholderType.mobile,
      PlaceholderType.email,
      PlaceholderType.idNumber,
    ].contains(this);
  }

  bool get usesPhotoOptions {
    return [
      PlaceholderType.photo,
      PlaceholderType.stamp,
      PlaceholderType.qrCode,
    ].contains(this);
  }
}
