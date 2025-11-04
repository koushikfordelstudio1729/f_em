import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/domain/repositories/centralized_data_repository.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/provider/hash_service.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/initiate_payment.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/payment_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart' as stripe;
import 'package:flutter_stripe/flutter_stripe.dart' hide Card;
// import 'package:flutter_stripe/flutter_stripe.dart' hide Color;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:payu_checkoutpro_flutter/PayUConstantKeys.dart';
import 'package:payu_checkoutpro_flutter/payu_checkoutpro_flutter.dart';
import 'package:http/http.dart' as http;

import '../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../commons/components/connectivity/connectivity_provider.dart';
import '../../../../commons/components/snackbar/app/views/error_snackbar_widget.dart';
import '../../../../commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import '../../../../commons/constants/app_constants.dart';
import '../../../../commons/constants/app_icons.dart';
import '../../../../commons/environment/global_environment.dart';
import '../../../../commons/presenters/providers/notification_service_provider.dart';
import '../../../../commons/utils/services/auth_notifier.dart';
import '../../../../commons/utils/services/centralized_local_storage_service.dart';
import '../provider/subscription_plan_and_price_provider.dart';

class TaxCalculationScreen extends ConsumerStatefulWidget {
  final String selectedPlan;
  final String price;
  final String requestType;

  const TaxCalculationScreen({
    super.key,
    required this.selectedPlan,
    required this.price,
    required this.requestType,
  });

  @override
  TaxCalculationScreenState createState() => TaxCalculationScreenState();
}

class TaxCalculationScreenState extends ConsumerState<TaxCalculationScreen>
    implements PayUCheckoutProProtocol {
  final _formKey = GlobalKey<FormState>();
  String? selectedPlan;
  String? billingFrequency;
  int numberOfUsers = 1;
  bool taxDeducted = false;
  String? promoCode;
  late String? promoCodeStr;
  late double double_price;
  late double totalPrice;
  late double tdsAmount;
  late CentralizedLocalStorageService _storageService;
  double discountedPrice = 0.0;
  int? noofusers;
  String? countryCode;
  late PayUCheckoutProFlutter _checkoutPro;
  Map<String, dynamic>? paymentIntent;

  bool _isProcessingPayment = false;
  bool _isChecked = false;
  final _tanController = TextEditingController();
  static final RegExp _tanRegex = RegExp(r'^[A-Z]{4}[0-9]{5}[A-Z]$');
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  String? regionUrl = '';

  String? _validateTAN(String? value) {
    if (value == null || value.isEmpty) {
      return 'TAN number is required';
    }
    if (!_tanRegex.hasMatch(value)) {
      return 'Invalid TAN format. Example: AAAA12345B';
    }
    return null;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    double_price = double.parse(widget.price);
    _storageService = CentralizedLocalStorageService();

    _initializeData();
    selectedPlan = widget.selectedPlan;

    billingFrequency = selectedPlan != 'Bharat' ? 'Annually' : 'Monthly';
    if (ref.read(authProvider).user!.profileDetailsEntity!.noofUsers != null) {
      noofusers = int.parse(
          ref.read(authProvider).user!.profileDetailsEntity!.noofUsers!);
      numberOfUsers = int.parse(
          ref.read(authProvider).user!.profileDetailsEntity!.noofUsers!);
      if (numberOfUsers > 1) {
        noofusers = 1;
      }
    } else {
      noofusers = 1;
    }
    totalPrice = selectedPlan == 'Bharat'
        ? double_price * noofusers!
        : double_price * noofusers! * 12;
    discountedPrice = selectedPlan != 'Bharat' ? totalPrice * 0.1 : 0.0;
    _checkoutPro = PayUCheckoutProFlutter(this);
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _tanController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(homePageProvider.notifier);
    final state = ref.watch(subscriptionPlanAndPriceProvider);

    final subtotalString = (totalPrice - discountedPrice).toString();
    final subtotal = double.parse(subtotalString);
    countryCode =
        ref.watch(authProvider).user?.profileDetailsEntity?.country == 'India'
            ? 'IN'
            : 'US';
    final taxAmount =
        countryCode == 'IN' ? (subtotal * 0.18).toString() : '0.0';
    final tdsAmount = _isChecked ? totalPrice * 0.1 : 0.0;

    final totalDueAmount = countryCode == 'IN'
        ? (subtotal + subtotal * 0.18 - tdsAmount).toString()
        : subtotal.toString();
    final isConnected = ref.watch(connectivityNotifierProvider);

    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
          context,
          onRetry: () {
            print('Retrying connection...');
          },
        );
      });
    }

    // final gstAmount =
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: state.isLoading
            ? const Center(child: BackdropLoader())
            : Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with back button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            color: Colors.transparent,
                            padding: const EdgeInsets.only(right: 16),
                            child: SvgPicture.asset(
                              AppIcons.leftArrowIcon,
                              width: 24,
                              height: 24,
                            ),
                          ),
                        ),
                        H2Medium(text: 'Subscription to emSigner'),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Billing Cycle Section
                              _buildSectionTitle('Billing Cycle'),
                              Card(
                                elevation: 0,
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    children: [
                                      // Plan Dropdown
                                      _buildDropdownField(
                                          label: 'Selected Plan*',
                                          value: selectedPlan,
                                          items: [
                                            'Essential',
                                            'Advanced',
                                            'Professional',
                                            'Bharat'
                                          ],
                                          onChanged: (value) {
                                            setState(() {
                                              selectedPlan = value;

                                              if (countryCode == 'IN') {
                                                double_price = value ==
                                                        'Advanced'
                                                    ? 1500.0
                                                    : value == 'Professional'
                                                        ? 3000.0
                                                        : 750.0;
                                              } else {
                                                // USD prices
                                                double_price = value ==
                                                        'Advanced'
                                                    ? 18.0
                                                    : value == 'Professional'
                                                        ? 36.0
                                                        : 9.0;
                                              }
                                              totalPrice = double_price *
                                                  noofusers! *
                                                  (billingFrequency ==
                                                          'Annually'
                                                      ? 12
                                                      : 1);
                                            });
                                          }),
                                      const SizedBox(height: 16),

                                      // Billing Frequency Dropdown
                                      _buildDropdownField(
                                          label: 'Billing Frequency*',
                                          value: billingFrequency,
                                          items: selectedPlan == 'Bharat'
                                              ? ['Monthly']
                                              : ['Monthly', 'Annually'],
                                          onChanged: (value) {
                                            if (value == 'Annually') {
                                              setState(() {
                                                totalPrice = double_price *
                                                    noofusers! *
                                                    12;
                                                discountedPrice =
                                                    totalPrice * 0.1;
                                                billingFrequency = value;
                                              });
                                            } else if (value == 'Monthly') {
                                              setState(() {
                                                totalPrice =
                                                    double_price * noofusers!;
                                                discountedPrice = 0.0;
                                                billingFrequency = value;
                                              });
                                            }
                                          }),
                                      const SizedBox(height: 16),

                                      // Number of Users
                                      // B3Medium(text: 'Number of Users*', textAlign: TextAlign.left,),
                                      _buildTextField(
                                        label: 'Number of Users*',
                                        initialValue: noofusers != null
                                            ? noofusers.toString()
                                            : '',
                                        keyboardType: TextInputType.number,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Checkbox(
                                    value: _isChecked,
                                    onChanged: (bool? value) {
                                      setState(() {
                                        _isChecked = value ?? false;
                                      });
                                    },
                                  ),
                                  B3Medium(text: 'Tax Deducted at Source'),
                                ],
                              ),

                              if (_isChecked)
                                Padding(
                                  padding: const EdgeInsets.only(top: 16.0),
                                  child: TextFormField(
                                    controller: _tanController,
                                    textCapitalization:
                                        TextCapitalization.characters,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                          RegExp(r'[A-Za-z0-9]')),
                                      LengthLimitingTextInputFormatter(10),
                                    ],
                                    validator: _validateTAN,
                                    decoration: InputDecoration(
                                      labelText: 'TAN NO*',
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        borderSide: const BorderSide(
                                            color: Colors.blue, width: 2.0),
                                      ),
                                      contentPadding: const EdgeInsets.all(16),
                                      isDense: true,
                                      errorMaxLines: 2,
                                    ),
                                  ),
                                ),

                              // Order Summary Card
                              Card(
                                elevation: 2,
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      B2Bold(text: 'Order Summary'),
                                      // Text(
                                      //   'Order Summary',
                                      //   style: TextStyle(
                                      //     fontSize: 20,
                                      //     fontWeight: FontWeight.bold,
                                      //   ),
                                      // ),
                                      const SizedBox(height: 16),

                                      _buildOrderRow(
                                          selectedPlan!,
                                          billingFrequency == 'Monthly'
                                              ? (double_price * noofusers!)
                                                  .toString()
                                              : (double_price * noofusers! * 12)
                                                  .toString()),
                                      _buildOrderRow(
                                          'No of Users', '$noofusers User(s)'),
                                      _buildOrderforBoldRow(
                                          'Billed', billingFrequency!),

                                      if (_isChecked)
                                        _buildOrderRow(
                                            'TDS',
                                            billingFrequency == 'Monthly'
                                                ? (double_price *
                                                        noofusers! *
                                                        0.1)
                                                    .toString()
                                                : (double_price *
                                                        noofusers! *
                                                        12 *
                                                        0.1)
                                                    .toString()),
                                      if (billingFrequency == 'Annually' &&
                                          selectedPlan != 'Bharat')
                                        _buildOrderRow(
                                            '10% Discount',
                                            (totalPrice * 0.1)
                                                .toStringAsFixed(2)),

                                      const SizedBox(height: 16),

                                      _buildOrderRow(
                                          'Sub total',
                                          (totalPrice - discountedPrice)
                                              .toString()),

                                      if (countryCode == 'IN')
                                        _buildOrderRow(
                                            'GST 18%',
                                            ((totalPrice - discountedPrice) *
                                                    0.18)
                                                .toString()),
                                      if (countryCode == 'IN')
                                        _buildOrderRow(
                                            'Total Due',
                                            ((totalPrice - discountedPrice) +
                                                    (totalPrice -
                                                            discountedPrice) *
                                                        0.18)
                                                .toString(),
                                            isTotal: true),

                                      if (countryCode != 'IN')
                                        _buildOrderRow(
                                            'Total Due',
                                            ((totalPrice - discountedPrice))
                                                .toString(),
                                            isTotal: true),
                                      const SizedBox(height: 16),

                                      SizedBox(
                                        width: double.infinity,
                                        child: SolidButtonWidget(
                                            label: 'Purchase',
                                            onPressed: () {
                                              if (_isChecked) {
                                                final tanValue =
                                                    _tanController.text;
                                                if (tanValue.isEmpty) {
                                                  const errorSnackbar =
                                                      ErrorSnackbarWidget(
                                                    message:
                                                        'Please enter TAN No',
                                                    duration:
                                                        Duration(seconds: 4),
                                                  );
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(errorSnackbar
                                                          .createSnackBar());
                                                }
                                              }
                                              if (_controller.text.isEmpty ||
                                                  noofusers! < 1) {
                                                final errorSnackbar =
                                                    ErrorSnackbarWidget(
                                                  message:
                                                      'Minimum user count should be 1',
                                                  duration: const Duration(
                                                      seconds: 2),
                                                );
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(errorSnackbar
                                                        .createSnackBar());
                                              } else {
                                                initiatePaymentCall(
                                                    ref,
                                                    context,
                                                    subtotalString,
                                                    billingFrequency!,
                                                    selectedPlan!,
                                                    taxAmount,
                                                    tdsAmount,
                                                    totalDueAmount);
                                              }
                                            }),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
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

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
          vertical: 8.0, horizontal: 16.0),
      child: B2Bold(text: title),
    );
  }

  Widget _buildTextField({
    required String label,
    required String initialValue,
    TextInputType? keyboardType,
    Widget? prefixIcon,
  }) {
    // Ensure the controller is initialized only if it's empty
    if (_controller.text.isEmpty) {
      _controller.text = initialValue;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // Align text to the start
      children: [
        TextField(
          maxLines: 1,
          focusNode: _focusNode, // Assign the focus node
          controller: _controller,
          keyboardType: keyboardType ?? TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(color: AppColors.brandNeutral700),
            prefixIcon: prefixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(color: Colors.blue, width: 2.0),
            ),
          ),
          onChanged: (value) {
            setState(() {
              noofusers = int.tryParse(value);
              // Calculate total price
              totalPrice = billingFrequency == 'Annually'
                  ? double_price * noofusers! * 12
                  : double_price * noofusers!;
            });

            // Ensure focus is not lost after each input
            _focusNode.requestFocus();
          },
        ),

        const SizedBox(height: 2), // Add spacing between TextField and Text

        Text(
          'Minimum user count should be $noofusers',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Future<void> initiatePaymentCall(
      WidgetRef ref,
      BuildContext context,
      String subtotalString,
      String billingFrequency,
      String selectedPlan,
      String taxAmount,
      double tdsAmount,
      String totalAmounttobePaid) async {
    final viewModel = ref.read(subscriptionPlanAndPriceProvider.notifier);
    final initiatePayment = InitiatePayment(
        plan: selectedPlan,
        actualCost: subtotalString,
        subscription: billingFrequency,
        countryCode: countryCode,
        taxableAmount: countryCode == 'IN' ? taxAmount : '0.0',
        totalAmount: totalAmounttobePaid,
        emailId: ref.watch(authProvider).user!.email!,
        tdsAmount: tdsAmount.toString(),
        requestType: widget.requestType,
        tan_no: _tanController.text ?? '',
        noofusers: noofusers!);

    final response =
        await viewModel.initiateThePayment(initiatePayment, context);

    // Post receiving response from the API
    if (countryCode == 'IN') {
      _initializePayment(
          double.parse(totalAmounttobePaid),
          ref.watch(authProvider),
          response!.paymentEntity!.paymentRefCode!,
          selectedPlan,
          totalPrice,
          response.paymentEntity!.emailId!,
          context);
    } else {
      makePayment(totalAmounttobePaid);
    }
  }

  Future<void> _initializePayment(
      double price,
      AuthState authState,
      String paymentRefCode,
      String planName,
      double totalAmount,
      String emailId,
      BuildContext context) async {
    if (_isProcessingPayment) return;

    if (Platform.isIOS) {
      print('Running on iOS - configuring iOS-specific parameters');
    }

    try {
      setState(() => _isProcessingPayment = true);

      final environment =
          GlobalEnvironment.apiBaseUrl.contains("https://api.emsigner.com") ||
                  GlobalEnvironment.apiBaseUrl
                      .contains('https://Mobapi.emSigner.com')
              ? '0'
              : '1';
      String successUrl, failureUrl, merchantKey, merchantSalt;
      if (!GlobalEnvironment.apiBaseUrl.contains('https://api.emsigner.com') &&
          !GlobalEnvironment.apiBaseUrl
              .contains('https://Mobapi.emSigner.com')) {
        successUrl = 'https://qa-int.emsigner.com/areas/payment/success';
        failureUrl = 'https://qa-int.emsigner.com/areas/payment/failure';
        merchantKey = AppConstants.QA_MerchantKey;
      } else {
        successUrl = 'https://www.emsigner.com/areas/payment/success';
        failureUrl = 'https://www.emsigner.com/areas/payment/failure';
        merchantKey = AppConstants.PROD_MerchantKey;
      }
      var additionalParam = {
        PayUAdditionalParamKeys.udf1: "udf1",
        PayUAdditionalParamKeys.udf2: "udf2",
        PayUAdditionalParamKeys.udf3: "udf3",
        PayUAdditionalParamKeys.udf4: "udf4",
        PayUAdditionalParamKeys.udf5: "udf5",
      };

      final paymentParams = {
        PayUPaymentParamKey.key: merchantKey,
        PayUPaymentParamKey.transactionId: paymentRefCode,
        PayUPaymentParamKey.amount: price.toString(),
        PayUPaymentParamKey.productInfo: "emSigner Subscription",
        PayUPaymentParamKey.firstName: authState.user?.name ?? '',
        PayUPaymentParamKey.email: authState.user?.email ?? '',
        PayUPaymentParamKey.phone:
            authState.user?.profileDetailsEntity?.contactNumber ?? '9999999999',
        PayUPaymentParamKey.ios_surl: successUrl,
        PayUPaymentParamKey.ios_furl: failureUrl,
        PayUPaymentParamKey.android_surl: successUrl,
        PayUPaymentParamKey.android_furl: failureUrl,
        PayUPaymentParamKey.environment: environment,
        PayUPaymentParamKey.userCredential: authState.user?.email ?? '',
        PayUPaymentParamKey.additionalParam: additionalParam,
      };
      if (Platform.isIOS) {
        print('PayUparameters::::::::::::  $paymentParams');
      }

      final checkoutConfig = {
        PayUCheckoutProConfigKeys.merchantName: "emSigner",
        PayUCheckoutProConfigKeys.showExitConfirmationOnCheckoutScreen: true,
        PayUCheckoutProConfigKeys.merchantResponseTimeout: 30000,
        PayUCheckoutProConfigKeys.autoApprove: Platform.isIOS ? true : false,
        PayUCheckoutProConfigKeys.autoSelectOtp: Platform.isIOS ? true : false,
      };

      await _checkoutPro.openCheckoutScreen(
        payUPaymentParams: paymentParams,
        payUCheckoutProConfig: checkoutConfig,
      );
    } catch (e, stackTrace) {
      print('Error initializing payment: $e');
      print('Stack trace: $stackTrace');
      _showError('Failed to initialize payment');
    } finally {
      setState(() => _isProcessingPayment = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  generateHash(Map response) {
    try {
      print("Generating hash for params: $response");
      final hashResponse = HashService.generateHash(response);
      print("Hash generated: $hashResponse");
      _checkoutPro.hashGenerated(hash: hashResponse);
    } catch (e, stackTrace) {
      print('Error generating hash: $e');
      print('Stack trace: $stackTrace');
      _showError('Payment initialization failed');
    }
  }

  @override
  onError(Map? response) {
    // TODO: implement onError
    print('Payment error: $response');
    setState(() {
      _isProcessingPayment = false;
    });

    _showError('Payment failed: ${response?['error'] ?? 'Unknown error'}');
  }

  @override
  onPaymentCancel(Map? response) {
    // TODO: implement onPaymentCancel
    print('Payment cancelled: $response');
    setState(() {
      _isProcessingPayment = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment was cancelled')),
    );
  }

  @override
  onPaymentFailure(response) {
    // TODO: implement onPaymentFailure
    print('Payment failed: $response');
    setState(() {
      _isProcessingPayment = false;
    });
  }

  @override
  onPaymentSuccess(response) {
    // TODO: implement onPaymentSuccess
    try {
      print('Payment successful: $response');
      setState(() {
        _isProcessingPayment = false;
      });
      if (response is! Map<String, dynamic>) {
        print('Error: Response is not a Map - Type: ${response.runtimeType}');
        response = Map<String, dynamic>.from(response);
      }
      print('About to send response to server...');
      sendPayUresponsetoserver(ref, response, context);
      print('Server response method called successfully');
    } catch (e, stackTrace) {
      print('Error in onPaymentSuccess: $e');
      print('Stack trace: $stackTrace');
    }
  }

  void sendPayUresponsetoserver(
      WidgetRef ref, Map<String, dynamic> response, BuildContext context) {
    try {
      print('Starting server response processing...');

      // Validate required values
      if (selectedPlan == null) {
        print('Error: selectedPlan is null');
        return;
      }
      if (billingFrequency == null) {
        print('Error: billingFrequency is null');
        return;
      }

      final authData = ref.watch(authProvider);
      if (authData.user?.profileDetailsEntity?.emailId == null) {
        print('Error: emailId is null');
        return;
      }
      final payuResponse = PaymentResponse.fromJson(
          response,
          selectedPlan!,
          billingFrequency!,
          authData.user!.profileDetailsEntity!.emailId!,
          countryCode!);
      final viewModel = ref.read(subscriptionPlanAndPriceProvider.notifier);
      viewModel.getPaymentResponse(payuResponse, context, ref);
      print('Server request completed');
    } catch (e, stackTrace) {
      print('Error in sendPayUresponsetoserver: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: B3Medium(text: value),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildOrderRow(String label, String amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [B3Medium(text: label), B3Medium(text: amount)],
      ),
    );
  }

  Widget _buildPromoCodeField() {
    return Row(
      children: [
        Expanded(
          child: AlphaNumericTextfieldWidget(
              initialText: 'Promo code',
              onTextChanged: (String value) {
                promoCodeStr = value;
              }),
        ),
        const SizedBox(width: 8),
        SolidButtonWidget(label: 'Verify', onPressed: () {}),
      ],
    );
  }

  Widget _buildOrderforBoldRow(String billed, String subcriptiontype) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          B3Bold(text: billed),
          B3Medium(text: subcriptiontype),
        ],
      ),
    );
  }

  Future<String> getRegionURL() async {
    final region = await _storageService.getData('selectedRegion');
    return region;
  }

  void _getRegionUrlforCompare() {
    getRegionURL().then((result) {
      // Handle the String value here
      regionUrl = result;
      print(regionUrl);
    });
  }

  Future<void> _initializeData() async {
    // Get region URL
    regionUrl = await getRegionURL();
    print("Region URL initialized: $regionUrl");

    // Now set country code based on region
    setState(() {
      if (regionUrl!.contains('us') ||
          regionUrl!.contains('eu') ||
          regionUrl!.contains('uae') ||
          regionUrl!.contains('id')) {
        countryCode = 'US';
      } else {
        countryCode = 'IN';
      }
    });
  }

  Future<void> makePayment(String totalAmounttobePaid) async {
    try {
      paymentIntent = createPaymentIntent(totalAmounttobePaid, 'USD');

      await Stripe.instance
          .initPaymentSheet(
              paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: paymentIntent!['client_secret'],
            style: ThemeMode.light,
            merchantDisplayName: 'emSigner',
          ))
          .then((value) {});
      displaypaymentSheet();
    } catch (e) {
      throw CustomException(message: '$e.toString()');
    }
  }

  createPaymentIntent(String totalAmounttobePaid, String currency) async {
    try {
      Map<String, dynamic> body = {
        'amount': (double.parse(totalAmounttobePaid) * 100).toString(),
        'currency': currency,
      };
      String stripe_secret_key;
      if (GlobalEnvironment.apiBaseUrl.contains('https://api.emsigner.com') ||
          GlobalEnvironment.apiBaseUrl
              .contains('https://Mobapi.emSigner.com')) {
        stripe_secret_key = AppConstants.STRIPE_PROD_SECRET_KEY;
      } else {
        stripe_secret_key = AppConstants.STRIPE_QA_SECRET_KEY;
      }

      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        body: body,
        headers: {
          'Authorization': 'Bearer ${AppConstants.STRIPE_QA_SECRET_KEY}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
      return jsonDecode(response.body);
    } catch (e) {
      throw CustomException(message: '$e.toString()');
    }
  }

  void displaypaymentSheet() async {
    try {
      await Stripe.instance.presentPaymentSheet().then((value) {
        print('Payment successful');
        showDialog(
            context: context,
            builder: (_) => AlertDialog(
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.stateGreen700,
                        size: 100,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      B3Regular(
                        text: 'Payment successful',
                      ),
                    ],
                  ),
                ));
        paymentIntent = null;
      }).onError((error, stackTrace) {
        print('Error in displaying payment sheet: $error');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $error')),
        );
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          ErrorSnackbarWidget(message: '${e.toString()}').createSnackBar());
    }
  }
}
