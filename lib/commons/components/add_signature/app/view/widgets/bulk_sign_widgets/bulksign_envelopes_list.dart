import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class BulksignEnvelopesList extends StatelessWidget {
  final List<String> bulkSignEnvelopes;

  const BulksignEnvelopesList({super.key, required this.bulkSignEnvelopes});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Envelopes selected',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 1.4,
              fontFamily: 'DM Sans',
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          _buildEnvelopeSelectedWidget()
        ],
      ),
    );
  }

  Widget _buildEnvelopeSelectedWidget() {
    return Container(
      padding: const EdgeInsets.only(left: 12),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: bulkSignEnvelopes.map(
            (e) {
              return SizedBox(
                height: 68,
                child: Row(
                  children: [
                    SvgPicture.asset(AppIcons.envelopeIcon),
                    const SizedBox(
                      width: 12,
                    ),
                    H4Regular(
                      text: e,
                      color: AppColors.brandNeutral900,
                      softWrap: true,
                    )
                  ],
                ),
              );
            },
          ).toList()),
    );
  }
}
