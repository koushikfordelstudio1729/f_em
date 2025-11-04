import 'package:em_signer_flutter/pages/claim_commission/app/providers/claim_commission_provider.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/viewmodels/partner_dashboard_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void showItemsPerPageDialog(
  BuildContext context,
  PartnerDashboardViewmodel viewModel,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(claimCommissionProvider);
          return AlertDialog(
            title: const Text('Items per page'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [5, 10, 20, 50].map((int value) {
                return ListTile(
                  title: Text('$value'),
                  leading: Radio<int>(
                    value: value,
                    groupValue: state.itemsPerPage,
                    onChanged: (int? selectedValue) {
                      if (selectedValue != null) {
                        viewModel.setItemsPerPage(selectedValue);
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                  onTap: () {
                    viewModel.setItemsPerPage(value);
                    Navigator.of(context).pop();
                  },
                );
              }).toList(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
            ],
          );
        },
      );
    },
  );
}
