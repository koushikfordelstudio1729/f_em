import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_numeric_field.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/placeholder_more_option_widgets/widgets/more_option_toggle.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BoxViewWidget extends ConsumerStatefulWidget {
  final bool boxViewEnabled;
  final int? boxCount;
  final DraggableElementEntity draggableElement;

  const BoxViewWidget({
    super.key,
    required this.boxViewEnabled,
    required this.boxCount,
    required this.draggableElement,
  });

  @override
  ConsumerState<BoxViewWidget> createState() => _BoxViewWidgetState();
}

class _BoxViewWidgetState extends ConsumerState<BoxViewWidget> {
  late bool boxViewEnabled;
  late int? boxCount;

  @override
  void initState() {
    super.initState();
    boxCount = widget.boxCount;
    boxViewEnabled = widget.boxCount != null && widget.boxCount != 0;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Toggle for Box View
          MoreOptionToggle(
            label: AppLocalizations.of(context)?.box_view ?? 'Box view',
            value: boxViewEnabled,
            onChanged: (value) {
              setState(() {
                boxViewEnabled = value;
                if (!value) {
                  boxCount = 0;
                }
              });

              // Update through provider with the proper function
              ref
                  .read(documentPreviewPageProvider.notifier)
                  .updateDraggableElement(
                    draggableElement: widget.draggableElement,
                    boxCount: !value ? 0 : boxCount,
                  );
            },
          ),
          const SizedBox(height: 16),

          // Box Count Field - Enabled only when boxViewEnabled is true
          Opacity(
            opacity: boxViewEnabled ? 1.0 : 0.5,
            child: IgnorePointer(
              ignoring: !boxViewEnabled,
              child: MoreOptionNumericField(
                label: AppLocalizations.of(context)?.box_count ?? 'Box count',
                hintText: AppLocalizations.of(context)?.enter_box_count ?? 'Enter box count',
                initialValue: boxCount?.toString() ?? '',
                onChanged: (value) {
                  final parsedValue = int.tryParse(value);
                  setState(() => boxCount = parsedValue ?? 0);

                  // Update through provider with the proper function
                  ref
                      .read(documentPreviewPageProvider.notifier)
                      .updateDraggableElement(
                        draggableElement: widget.draggableElement,
                        boxCount: parsedValue ?? 0,
                      );
                },
                isInfo: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
