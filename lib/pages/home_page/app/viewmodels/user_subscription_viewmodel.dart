import 'package:flutter/material.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/home_page_state.dart';
import 'package:go_router/go_router.dart';

class UserSubscriptionViewModel extends ChangeNotifier {
  final HomePageState _homePageState;

  UserSubscriptionViewModel(this._homePageState);

  int get daysRemaining =>
      _homePageState.user?.subscription?.daysRemaining ?? 0;

  bool hasActivePlan() {
    return _homePageState.user?.subscription?.isActive ?? false;
  }

  void onUpgradePressed(BuildContext context) {
    // context.push( 'subscriptionPlanAndPricePage', pathParameters: {
    //             'RequestType': 3.toString()
    //             });
    context.pushNamed('subscriptionPlanAndPricePage', pathParameters: {
                'RequestType': '3'
              });


  }

  Future<void> refreshTrialPeriod() async {
    await Future.delayed(const Duration(seconds: 1));
    notifyListeners();
  }
}
