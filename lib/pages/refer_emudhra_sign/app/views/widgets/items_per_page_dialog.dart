import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/viewmodels/refer_emudhra_sign_viewmodels.dart';
import 'package:flutter/material.dart';

void showItemsPerPageDialog(
  BuildContext context,
  ReferEmudhraSignViewmodels viewModel,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Items per page'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [5, 10, 20, 50].map((int value) {
            return ListTile(
              title: Text('$value'),
              onTap: () {
                viewModel.changeItemsPerPage(value);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      );
    },
  );
}
