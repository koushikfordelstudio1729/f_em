import 'package:em_signer_flutter/pages/all_envelopes/app/providers/signing_order_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/signing_orders/signining_order_card.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/signing_orders/vertical_dotted_line_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signatories_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../../commons/constants/app_colors.dart';
import '../../../../../../../commons/theming/text_styles.dart';
import '../../../../../domain/entities/signing_order_entities/initiator_entity.dart';

class SigningOrdersPage extends ConsumerStatefulWidget {
  final List<SignatoriesEntity> recalledSignatories;
  final List<SignatoriesEntity> otherSignatories;
  final String workflowType;
  final InitiatorEntity? initiatorEntity;
  String? declinedDate;
  SigningOrdersPage(
      {super.key,
      required this.initiatorEntity,
      required this.recalledSignatories,
      required this.otherSignatories,
      required this.workflowType,
      this.declinedDate = ''});

  @override
  ConsumerState<SigningOrdersPage> createState() {
    return SigningOrdersPageState();
  }
}

class SigningOrdersPageState extends ConsumerState<SigningOrdersPage> {
  late GlobalKey _section2Key = GlobalKey<State>();
  late GlobalKey _finalKey = GlobalKey<State>();
  double _barHeight = 0.0;

  @override
  void initState() {
    super.initState();
    _section2Key = GlobalKey();
    _finalKey = GlobalKey();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateBarHeight();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _updateBarHeight() {
    if (!mounted) return;

    final renderBox =
        _section2Key.currentContext?.findRenderObject() as RenderBox?;
    final renderBox1 =
        _finalKey.currentContext?.findRenderObject() as RenderBox?;

    if (renderBox != null && renderBox1 != null) {
      if (mounted) {
        setState(() {
          _barHeight = renderBox.size.height - renderBox1.size.height - 20;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child:
            // Timeline + Content
            SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Timeline and content
          Container(decoration: BoxDecoration(
            color: AppColors.brandNeutral100,
            borderRadius: BorderRadius.circular(8)
          ),
          child:Padding(padding: const EdgeInsetsDirectional.all(20), 
         child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: widget.initiatorEntity!.name!,
                    style: TextStyles.b3Bold()
                        .copyWith(color: AppColors.brandNeutral900),
                  ),
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
                B4Medium(text: widget.initiatorEntity!.email!),
              ],
            ),
          ),
          const SizedBox(width: 8),
            Container(
              height: 30,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                color: AppColors.stateGreen100,
              ),
              child: Center(
                child: B4Medium(
                  text: 'Initiator',
                ),
              ),
            ),
        ],
      ),
         ),
          ),
          const SizedBox(height: 16,),
          Stack(
            children: [
              // Timeline vertical bar
              if (widget.workflowType == 'Serial')
                Positioned.fill(
                  left: 10, // Adjust to align the bar properly
                  child: Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        margin: const EdgeInsets.only(top: 20, bottom: 20),
                        height: _barHeight,
                        child: CustomPaint(
                          painter: VerticalDottedLineWidget(),
                        ),
                      )),
                ),
              Column(
                key: _section2Key,
                children: widget.otherSignatories.asMap().entries.map((entry) {
                  final isLastEntry = entry.key ==
                      widget.otherSignatories.length -
                          1; // Check if it's the last entry
                  return Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: _buildTimelineSection(
                          signatoryEntity: entry.value,
                          key: isLastEntry ? _finalKey : ValueKey(entry.key),
                          declinedDate: widget.declinedDate!));
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    ));
  }

// Helper method to build a timeline section
  Widget _buildTimelineSection(
      {required SignatoriesEntity signatoryEntity,
      Key? key,
      String? declinedDate}) {
    final viewmodel = ref.read(signingOrderPageProvider.notifier);
    Color color1 = viewmodel.getOuterCircleColor(signatoryEntity.status ?? '');
    Color color2 = viewmodel.getInnerCircleColor(signatoryEntity.status ?? '');
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(top: 15),
          child: _buildTimelinePointer(color1, color2, key: key),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            key: key,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

            
          const SizedBox(width: 8),
              SigniningOrderCard(
                  initiatorEntity: widget.initiatorEntity,
                  signatoriesEntity: signatoryEntity,
                  declinedDate: declinedDate)
            ],
          ),
        ),
      ],
    );
  }

  // Builds a timeline point (number inside a circle)
  Widget _buildTimelinePointer(Color color1, Color color2, {Key? key}) {
    return Container(
      key: key,
      width: 20,
      height: 20,
      decoration:
          BoxDecoration(color: color1, borderRadius: BorderRadius.circular(10)),
      child: Center(
          child: Container(
        height: 12,
        width: 12,
        decoration: BoxDecoration(
            color: color2, borderRadius: BorderRadius.circular(10)),
      )),
    );
  }

  // Builds the text content (heading and description) for each timeline point
}
