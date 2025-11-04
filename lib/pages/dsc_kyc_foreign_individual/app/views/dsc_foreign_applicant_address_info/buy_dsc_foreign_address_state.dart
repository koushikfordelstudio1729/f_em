import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/domain/entities/address_entity.dart';

class BuyDscForeignAddressState {
  final String email;
  final String name;
  final String mobileNumber;
  final bool isCheckboxChecked;
  final TokenShipping shippingSelection;
  final CryptoTokenOption cryptoSelection;
  final CurrencyOption currencySelection;
  final AddressEntity billingAddress;
  final AddressEntity shippingAddress;
  final bool isLoading;
  final bool isPaymentProcessing;

  // Price map by currency
  final Map<CurrencyOption, double> certificateCostMap;
  final Map<CurrencyOption, double> tokenCostMap;
  final Map<CurrencyOption, double> courierCostMap;
  final double totalPrice;

  const BuyDscForeignAddressState({
    this.email = '',
    this.name = '',
    this.mobileNumber = '',
    this.isCheckboxChecked = false,
    this.shippingSelection = TokenShipping.sameAsBilling,
    this.cryptoSelection = CryptoTokenOption.noToken,
    this.currencySelection = CurrencyOption.usd,
    this.billingAddress = const AddressEntity(),
    this.shippingAddress = const AddressEntity(),
    this.isLoading = true,
    this.isPaymentProcessing = false,

    // Price map by currency
    this.certificateCostMap = const {},
    this.tokenCostMap = const {},
    this.courierCostMap = const {},
    this.totalPrice = 0,
  });

  BuyDscForeignAddressState copyWith({
    String? email,
    String? name,
    String? mobileNumber,
    bool? isCheckboxChecked,
    TokenShipping? shippingSelection,
    CryptoTokenOption? cryptoSelection,
    CurrencyOption? currencySelection,
    AddressEntity? billingAddress,
    AddressEntity? shippingAddress,
    bool? isLoading,
    bool? isPaymentProcessing,

    // Price maps by currency
    Map<CurrencyOption, double>? certificateCostMap,
    Map<CurrencyOption, double>? tokenCostMap,
    Map<CurrencyOption, double>? courierCostMap,
    double? totalPrice,
  }) {
    return BuyDscForeignAddressState(
      email: email ?? this.email,
      name: name ?? this.name,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isCheckboxChecked: isCheckboxChecked ?? this.isCheckboxChecked,
      shippingSelection: shippingSelection ?? this.shippingSelection,
      cryptoSelection: cryptoSelection ?? this.cryptoSelection,
      currencySelection: currencySelection ?? this.currencySelection,
      billingAddress: billingAddress ?? this.billingAddress,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      isLoading: isLoading ?? this.isLoading,
      isPaymentProcessing: isPaymentProcessing ?? this.isPaymentProcessing,

      // Price maps by currency
      certificateCostMap: certificateCostMap ?? this.certificateCostMap,
      tokenCostMap: tokenCostMap ?? this.tokenCostMap,
      courierCostMap: courierCostMap ?? this.courierCostMap,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }
}