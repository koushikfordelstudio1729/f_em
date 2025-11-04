import 'package:flutter/material.dart';

import 'customer_table_header.dart';
import 'customer_table_row.dart';

class CustomerDataTable extends StatelessWidget {
  final List<Map<String, dynamic>> customers;
  final bool isResendingEmail;
  final Function(String) onResendEmail;

  const CustomerDataTable({
    super.key,
    required this.customers,
    required this.isResendingEmail,
    required this.onResendEmail,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 900,
        child: Column(
          children: [
            const CustomerTableHeader(),
            Expanded(
              child: ListView.builder(
                itemCount: customers.length,
                itemBuilder: (context, index) {
                  final customer = customers[index];
                  return CustomerTableRow(
                    customer: customer,
                    isResendingEmail: isResendingEmail,
                    onResendEmail: onResendEmail,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
