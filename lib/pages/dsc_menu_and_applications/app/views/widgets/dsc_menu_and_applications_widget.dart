import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class DscMenuAndApplicationsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> applications;
  final ScrollController _verticalController = ScrollController();
  final ScrollController _horizontalController = ScrollController();

  DscMenuAndApplicationsWidget({
    super.key,
    required this.applications,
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
      'Name',
      'Product Type',
      'Category',
      'Price (₹)',
      'Support Price (₹)',
      'Commission (₹)',
      'Created Date',
      'Order no.',
      'Application ID',
      'Status',
    ];
    const columnWidth = 150.0;

    Widget buildRow(Map<String, dynamic> application) {
      String valueOrDash(String val) => val.isNotEmpty ? val : '-';

      final values = [
        application['name'] ?? '',
        application['productType'] ?? '',
        application['category'] ?? '',
        application['price'] ?? '',
        valueOrDash(application['supportPrice']?.toString() ?? ''),
        valueOrDash(application['commission']?.toString() ?? ''),
        application['createdDate'] ?? '',
        application['orderNo'] ?? '',
        application['applicationId'] ?? '',
        application['status'] ?? '',
      ];

      return Row(
        children: values.asMap().entries.map((entry) {
          final index = entry.key;
          final value = entry.value;

          Widget cellContent = Center(child: Text(value, style: cellTextStyle));

          if (index == 9) {
            final status = application['status']?.toString() ?? '';

            cellContent = Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: SolidButtonWidget(
                label: status,
                onPressed: () {},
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

    if (applications.isEmpty) {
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
              'No applications found',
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
                            child: Center(
                                child: Text(title, style: headerTextStyle)),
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
                          children: applications.map(buildRow).toList(),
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
