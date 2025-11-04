import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardStatsWidget extends StatelessWidget {
  final String title;
  final String value;
  final String ytd;
  final String mtd;
  final bool isCurrency;
  final bool showInfo;

  const DashboardStatsWidget({
    super.key,
    required this.title,
    required this.value,
    required this.ytd,
    required this.mtd,
    this.isCurrency = false,
    this.showInfo = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: const Color(0x1A56DB26), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1C1B4BB9),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and optional info icon
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF758295),
                    fontWeight: FontWeight.w400,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (showInfo)
                Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: SvgPicture.asset(
                    AppIcons.infoIcon,
                    width: 16,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 8),

          // Value
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'DM Sans',
              color: Color(0xFF2C405D),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 12),

          // YTD / MTD box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F9FC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLabelRow('YTD:', ytd),
                const SizedBox(height: 4),
                _buildLabelRow('MTD:', mtd),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Row for YTD and MTD labels + values with overflow protection
  Widget _buildLabelRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF758295),
          ),
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              fontFamily: 'DM Sans',
              color: Color(0xFF2C405D),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
          ),
        ),
      ],
    );
  }
}
