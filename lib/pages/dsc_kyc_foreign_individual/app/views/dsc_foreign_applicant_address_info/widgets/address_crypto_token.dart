import 'package:em_signer_flutter/commons/components/radio_button/custom_radio_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:flutter/material.dart';

class AddressCryptoToken extends StatelessWidget {
  final CryptoTokenOption cryptoSelection;
  final Function(CryptoTokenOption) onCryptoChanged;

  const AddressCryptoToken({
    super.key,
    required this.cryptoSelection,
    required this.onCryptoChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CustomRadioGroupWidget<CryptoTokenOption>(
      title: 'Select crypto token option',
      groupValue: cryptoSelection,
      onChanged: (value) => onCryptoChanged(value!),
      options: const [
        RadioOption(
          value: CryptoTokenOption.noToken,
          label: 'No token (Remote storage)',
        ),
        RadioOption(
          value: CryptoTokenOption.mac,
          label: 'for Mac',
        ),
        RadioOption(
          value: CryptoTokenOption.windows,
          label: 'For Windows',
        ),
      ],
    );
  }
}
