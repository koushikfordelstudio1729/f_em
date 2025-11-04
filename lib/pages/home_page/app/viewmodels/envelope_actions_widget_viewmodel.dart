import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EnvelopeActionsWidgetViewModel extends StateNotifier<bool> {
  EnvelopeActionsWidgetViewModel() : super(true);

  navigateToCreateEnveloe(BuildContext context) {
    context.pushNamed('DocInitPage');
  }

  navigateToTemplatesPage(BuildContext context) {
    context.pushNamed('TemplatePage');
  }
}
