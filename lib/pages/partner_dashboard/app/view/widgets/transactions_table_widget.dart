import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';

const double kRowHeight = 44.0;

class TransactionsTableWidget extends StatefulWidget {
  final List<Map<String, dynamic>> applications;

  const TransactionsTableWidget({
    super.key,
    required this.applications,
  });

  @override
  State<TransactionsTableWidget> createState() =>
      _TransactionsTableWidgetState();
}

class _TransactionsTableWidgetState extends State<TransactionsTableWidget> {
  final ScrollController _headerHorizontalController = ScrollController();
  final ScrollController _bodyHorizontalController = ScrollController();
  bool _isHeaderScrolling = false;
  bool _isBodyScrolling = false;

  @override
  void initState() {
    super.initState();

    _headerHorizontalController.addListener(() {
      if (_bodyHorizontalController.hasClients && !_isBodyScrolling) {
        _isHeaderScrolling = true;
        _bodyHorizontalController.jumpTo(_headerHorizontalController.offset);
        _isHeaderScrolling = false;
      }
    });

    _bodyHorizontalController.addListener(() {
      if (_headerHorizontalController.hasClients && !_isHeaderScrolling) {
        _isBodyScrolling = true;
        _headerHorizontalController.jumpTo(_bodyHorizontalController.offset);
        _isBodyScrolling = false;
      }
    });
  }

  @override
  void dispose() {
    _headerHorizontalController.dispose();
    _bodyHorizontalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.applications.isEmpty) {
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
              'No Pending Transactions',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    const columnWidths = [152.0, 108.0, 180.0, 77.0, 130.0, 120.0, 106.0];
    final totalWidth =
        columnWidths.reduce((a, b) => a + b) + (columnWidths.length - 1) * 0.5;

    final columns = [
      'Name',
      'Status',
      'Product Type',
      'Price (₹)',
      'Support Price (₹)',
      'KYC Status',
      'Created Date',
    ];

    Widget buildHeaderCell(String title, double width) {
      return Container(
        width: width,
        height: kRowHeight,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: const BoxDecoration(
          color: AppColors.accentIndigo50,
        ),
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.brandNeutral500,
          ),
        ),
      );
    }

    Widget buildDataCell(String content, double width,
        {bool isButton = false, VoidCallback? onPressed}) {
      Widget cellContent;

      if (isButton) {
        cellContent = ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1C64F2),
            minimumSize: const Size(90, 32),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            elevation: 0,
          ),
          onPressed: onPressed ?? () {},
          child: const Text(
            'View Status',
            style: TextStyle(
              color: Color(0xFFEBF5FF),
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        );

        return Container(
          width: width,
          height: kRowHeight,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          child: cellContent,
        );
      } else {
        cellContent = Tooltip(
          message: content,
          child: Text(
            content,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
            style: const TextStyle(fontSize: 14),
          ),
        );
      }

      return Container(
        width: width,
        height: kRowHeight,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: cellContent,
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.black.withOpacity(0.1),
            width: 0.5,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Column(
            children: [
              // Header (no scrollbar)
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black12,
                      width: 0.5,
                    ),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: _headerHorizontalController,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      for (int i = 0; i < columns.length; i++) ...[
                        buildHeaderCell(columns[i], columnWidths[i]),
                        if (i < columns.length - 1)
                          Container(
                            width: 0.5,
                            height: kRowHeight,
                            color: Colors.black12,
                          ),
                      ],
                    ],
                  ),
                ),
              ),

              // Body with horizontal scrollbar at bottom only
              Expanded(
                child: Scrollbar(
                  controller: _bodyHorizontalController,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: SingleChildScrollView(
                      controller: _bodyHorizontalController,
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children:
                            widget.applications.asMap().entries.map((entry) {
                          final index = entry.key;
                          final application = entry.value;

                          String valueOrDash(String? val) =>
                              (val?.isNotEmpty == true) ? val! : '-';

                          final values = [
                            application['name']?.toString() ?? '',
                            application['status']?.toString() ?? '',
                            application['productType']?.toString() ?? '',
                            valueOrDash(application['price']?.toString()),
                            valueOrDash(
                                application['supportPrice']?.toString()),
                            application['kycStatus']?.toString() ?? '',
                            application['createdDate']?.toString() ?? '',
                          ];

                          return Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: index % 2 == 0
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.9),
                                ),
                                child: Row(
                                  children: [
                                    for (int i = 0; i < values.length; i++) ...[
                                      buildDataCell(
                                        values[i],
                                        columnWidths[i],
                                        isButton: i == 1,
                                        onPressed: i == 1
                                            ? () {
                                                print(
                                                    'Status clicked for: ${application['name']}');
                                              }
                                            : null,
                                      ),
                                      if (i < values.length - 1)
                                        Container(
                                          width: 0.5,
                                          height: kRowHeight,
                                          color: Colors.black12,
                                        ),
                                    ],
                                  ],
                                ),
                              ),
                              if (index < widget.applications.length - 1)
                                Container(
                                  width: totalWidth,
                                  height: 0.5,
                                  color: Colors.black12,
                                ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
