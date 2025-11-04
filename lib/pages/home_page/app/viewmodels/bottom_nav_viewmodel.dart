import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/envelope_actions_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomNavViewModel extends ChangeNotifier {
  bool _isHomeSelected = true; // Default selected is Home
  bool _isEnvelopesSelected = false;

  bool get isHomeSelected => _isHomeSelected;
  bool get isEnvelopesSelected => _isEnvelopesSelected;

  // Function to handle home button press
  void onHomePressed(BuildContext context) {
    _isHomeSelected = true;
    _isEnvelopesSelected = false;
    notifyListeners();
    context.goNamed('HomePage');
  }

  // Function to handle envelopes button press
  void onEnvelopesPressed(BuildContext context) {
    _isHomeSelected = false;
    _isEnvelopesSelected = true;

    notifyListeners();
    context.goNamed('AllEnvelopesPage');
  }

  void onAddButtonPressed(BuildContext context) {
    openCustomBottomSheet(
        context: context, child: const EnvelopeActionsWidget());
  }
}
