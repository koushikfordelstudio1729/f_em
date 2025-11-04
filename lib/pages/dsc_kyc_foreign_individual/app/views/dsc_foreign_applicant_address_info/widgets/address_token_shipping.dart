import 'package:em_signer_flutter/commons/components/radio_button/custom_radio_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:flutter/material.dart';

class AddressTokenShipping extends StatelessWidget {
  final TokenShipping shippingSelection;
  final Function(TokenShipping) onShippingChanged;

  const AddressTokenShipping({
    super.key,
    required this.shippingSelection,
    required this.onShippingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomRadioGroupWidget<TokenShipping>(
      title: 'Token Shipping Address',
      groupValue: shippingSelection,
      onChanged: (value) => onShippingChanged(value!),
      options: const [
        RadioOption(
          value: TokenShipping.sameAsBilling,
          label: 'Same as billing address',
        ),
        RadioOption(
          value: TokenShipping.enterNew,
          label: 'Enter new address',
        ),
      ],
    );
  }
}
