import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/active_applications_subscriptions_provider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/active_applications_subscriptions_viewmodel.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/providers/claim_commission_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void showItemsPerPageDialog(
  BuildContext context,
  bool isForApplications,
  ActiveApplicationsSubscriptionsViewmodel viewModel,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(activeApplicationsSubscriptionsProvider);
          return AlertDialog(
            title: const Text('Items per page'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [5, 10, 20, 50].map((int value) {
                return ListTile(
                  title: Text('$value'),
                  leading: Radio<int>(
                    value: value,
                    groupValue: isForApplications ? state.applicationsItemsPerPage : state.activeSubscriptionsItemsPerPage,
                    onChanged: (int? selectedValue) {
                      if (selectedValue != null) {
                        isForApplications
                            ? viewModel.setApplicationsItemsPerPage(selectedValue)
                            : viewModel.setActiveSubscriptionsItemsPerPage(selectedValue);
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                  onTap: () {
                    isForApplications
                        ? viewModel.setApplicationsItemsPerPage(value)
                        : viewModel.setActiveSubscriptionsItemsPerPage(value);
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
