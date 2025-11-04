import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';

const double kRowHeight = 44.0;

class ActiveSubscriptionTable extends StatefulWidget {
  final List<Map<String, dynamic>> subscriptions;

  const ActiveSubscriptionTable({
    super.key,
    required this.subscriptions,
  });

  @override
  State<ActiveSubscriptionTable> createState() =>
      _TransactionsTableWidgetState();
}

class _TransactionsTableWidgetState extends State<ActiveSubscriptionTable> {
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

    const columnWidths = [188.0, 100.0, 104.0, 76.0];
    final totalWidth =
        columnWidths.reduce((a, b) => a + b) + (columnWidths.length - 1) * 0.5;

    final columns = [
      'Plan name',
      'Valid from',
      'Valid till',
      'Status',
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
        {VoidCallback? onPressed}) {
      Widget cellContent;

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

      return Container(
        width: width,
        height: kRowHeight,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: cellContent,
      );
    }

    return Container(
      padding: const EdgeInsets.only(left: 0, right: 16, top: 16, bottom: 16),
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
                            widget.subscriptions.asMap().entries.map((entry) {
                          final index = entry.key;
                          final application = entry.value;

                          String valueOrDash(String? val) =>
                              (val?.isNotEmpty == true) ? val! : '-';

                          final values = [
                            application['planName']?.toString() ?? '',
                            application['startDate']?.toString() ?? '',
                            application['endDate']?.toString() ?? '',
                            valueOrDash(application['status']?.toString()),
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
                              if (index < widget.subscriptions.length - 1)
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
