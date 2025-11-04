import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ClaimReportTableWidget extends StatelessWidget {
  final List<Map<String, dynamic>> claims;
  final ScrollController _verticalController = ScrollController();
  final ScrollController _horizontalController = ScrollController();

  ClaimReportTableWidget({
    super.key,
    required this.claims,
  });

  @override
  Widget build(BuildContext context) {
    const headerHeight = 56.0;
    const cellPadding = EdgeInsets.symmetric(horizontal: 12, vertical: 16);
    const headerTextStyle = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: AppColors.brandNeutral500,
    );
    const cellTextStyle = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
    );

    final columns = <String>[
      'Order reference no.',
      'Created date',
      'Claim amount (₹)',
      'Balance (₹)',
      'Approval status',
      'Approved date',
      'Approval remarks',
      'Paid',
    ];
    const columnWidth = 150.0;

    Widget buildRow(Map<String, dynamic> claim) {
      String valueOrDash(String val) => val.isNotEmpty ? val : '-';

      final values = [
        claim['orderRef']?.toString() ?? '',
        claim['createdDate']?.toString() ?? '',
        claim['claimAmount']?.toString() ?? '',
        valueOrDash(claim['balance']?.toString() ?? ''),
        claim['status']?.toString() ?? '',
        claim['approvedDate']?.toString() ?? '',
        valueOrDash(claim['remarks']?.toString() ?? ''),
        (claim['paid'] == true) ? 'Yes' : 'No',
      ];

      return Row(
        children: values.asMap().entries.map((entry) {
          final index = entry.key;
          final value = entry.value;

          Widget cellContent = Text(value, style: cellTextStyle);

          if (index == 4) {
            final status = claim['status']?.toString() ?? '';

            cellContent = Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                status,
              ),
            );
          }

          return SizedBox(
            width: columnWidth,
            child: Padding(
              padding: cellPadding,
              child: cellContent,
            ),
          );
        }).toList(),
      );
    }

    if (claims.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No claims found',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Scrollbar(
          controller: _horizontalController,
          thumbVisibility: true,
          trackVisibility: true,
          notificationPredicate: (notif) =>
              notif.metrics.axis == Axis.horizontal,
          child: SingleChildScrollView(
            controller: _horizontalController,
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: columns.length * columnWidth,
              height: constraints.maxHeight,
              child: Column(
                children: [
                  Container(
                    height: headerHeight,
                    color: AppColors.accentIndigo50,
                    child: Row(
                      children: columns.map((title) {
                        return SizedBox(
                          width: columnWidth,
                          child: Padding(
                            padding: cellPadding,
                            child: Text(title, style: headerTextStyle),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Expanded(
                    child: Scrollbar(
                      controller: _verticalController,
                      thumbVisibility: true,
                      trackVisibility: true,
                      notificationPredicate: (notif) =>
                          notif.metrics.axis == Axis.vertical,
                      child: SingleChildScrollView(
                        controller: _verticalController,
                        child: Column(
                          children: claims.map(buildRow).toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
