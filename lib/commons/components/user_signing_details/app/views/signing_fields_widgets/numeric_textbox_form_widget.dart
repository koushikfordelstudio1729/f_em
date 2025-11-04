import 'package:country_code_picker/country_code_picker.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

// Define a map for mobile number lengths by country code
const Map<String, int> countryCodeToMobileLength = {
  '+1': 10, // United States/Canada
  '+7': 10, // Russia
  '+20': 10, // Egypt
  '+27': 9, // South Africa
  '+30': 10, // Greece
  '+31': 9, // Netherlands
  '+32': 9, // Belgium
  '+33': 9, // France
  '+34': 9, // Spain
  '+36': 9, // Hungary
  '+39': 10, // Italy
  '+40': 10, // Romania
  '+41': 9, // Switzerland
  '+43': 10, // Austria
  '+44': 10, // United Kingdom
  '+45': 8, // Denmark
  '+46': 9, // Sweden
  '+47': 8, // Norway
  '+48': 9, // Poland
  '+49': 10, // Germany
  '+51': 9, // Peru
  '+52': 10, // Mexico
  '+53': 8, // Cuba
  '+54': 10, // Argentina
  '+55': 11, // Brazil
  '+56': 9, // Chile
  '+57': 10, // Colombia
  '+58': 10, // Venezuela
  '+60': 10, // Malaysia
  '+61': 9, // Australia
  '+62': 10, // Indonesia
  '+63': 10, // Philippines
  '+64': 9, // New Zealand
  '+65': 8, // Singapore
  '+66': 9, // Thailand
  '+81': 10, // Japan
  '+82': 10, // South Korea
  '+84': 9, // Vietnam
  '+86': 11, // China
  '+90': 10, // Turkey
  '+91': 10, // India
  '+92': 10, // Pakistan
  '+93': 9, // Afghanistan
  '+94': 9, // Sri Lanka
  '+95': 9, // Myanmar
  '+98': 10, // Iran
  '+212': 9, // Morocco
  '+213': 9, // Algeria
  '+216': 8, // Tunisia
  '+218': 9, // Libya
  '+220': 8, // Gambia
  '+221': 9, // Senegal
  '+233': 9, // Ghana
  '+234': 10, // Nigeria
  '+237': 9, // Cameroon
  '+251': 9, // Ethiopia
  '+254': 10, // Kenya
  '+255': 10, // Tanzania
  '+256': 9, // Uganda
  '+260': 9, // Zambia
  '+263': 9, // Zimbabwe
  '+351': 9, // Portugal
  '+352': 9, // Luxembourg
  '+353': 9, // Ireland
  '+354': 7, // Iceland
  '+355': 9, // Albania
  '+356': 8, // Malta
  '+357': 8, // Cyprus
  '+358': 9, // Finland
  '+359': 9, // Bulgaria
  '+370': 8, // Lithuania
  '+371': 8, // Latvia
  '+372': 8, // Estonia
  '+373': 8, // Moldova
  '+374': 9, // Armenia
  '+375': 9, // Belarus
  '+376': 6, // Andorra
  '+377': 8, // Monaco
  '+378': 9, // San Marino
  '+380': 9, // Ukraine
  '+381': 9, // Serbia
  '+382': 8, // Montenegro
  '+385': 9, // Croatia
  '+386': 9, // Slovenia
  '+387': 8, // Bosnia and Herzegovina
  '+420': 9, // Czech Republic
  '+421': 9, // Slovakia
  '+423': 7, // Liechtenstein
  '+501': 7, // Belize
  '+502': 8, // Guatemala
  '+503': 8, // El Salvador
  '+504': 8, // Honduras
  '+505': 8, // Nicaragua
  '+506': 8, // Costa Rica
  '+507': 7, // Panama
  '+591': 8, // Bolivia
  '+593': 9, // Ecuador
  '+595': 9, // Paraguay
  '+598': 9, // Uruguay
  '+673': 7, // Brunei
  '+852': 8, // Hong Kong
  '+853': 8, // Macau
  '+855': 9, // Cambodia
  '+856': 8, // Laos
  '+880': 10, // Bangladesh
  '+886': 9, // Taiwan
  '+960': 7, // Maldives
  '+961': 8, // Lebanon
  '+962': 9, // Jordan
  '+963': 9, // Syria
  '+964': 10, // Iraq
  '+965': 8, // Kuwait
  '+966': 9, // Saudi Arabia
  '+967': 9, // Yemen
  '+968': 8, // Oman
  '+971': 9, // United Arab Emirates
  '+972': 9, // Israel
  '+973': 8, // Bahrain
  '+974': 8, // Qatar
  '+975': 8, // Bhutan
  '+976': 8, // Mongolia
  '+977': 10, // Nepal
  '+992': 9, // Tajikistan
  '+993': 8, // Turkmenistan
  '+994': 9, // Azerbaijan
  '+995': 9, // Georgia
  '+996': 9, // Kyrgyzstan
  '+998': 9, // Uzbekistan
};

class NumericTextboxFormWidget extends ConsumerStatefulWidget {
  final String label;
  final String initialText;
  final String hintText;
  final bool isMobileNumber;
  final Function(String) onApplyPressed;
  final Function(String)? onCountryCodeChanged;

  const NumericTextboxFormWidget({
    super.key,
    required this.label,
    required this.hintText,
    this.initialText = '',
    this.isMobileNumber = false,
    required this.onApplyPressed,
    this.onCountryCodeChanged,
  });

  @override
  ConsumerState<NumericTextboxFormWidget> createState() =>
      _NumericTextboxFormWidgetState();
}

class _NumericTextboxFormWidgetState
    extends ConsumerState<NumericTextboxFormWidget> {
  late TextEditingController _textController;
  final FocusNode _focusNode = FocusNode();
  bool _isApplyEnabled = false;
  String _selectedCountryCode = '+91'; // Default to India
  int _maxLength = 10; // Default max length

  @override
  void initState() {
    super.initState();

    // Extract country code if initialText starts with "+" and has a space
    if (widget.initialText.startsWith('+') &&
        widget.initialText.contains(' ')) {
      final parts = widget.initialText.split(' ');
      if (parts.length > 1) {
        _selectedCountryCode = parts[0]; // Assign country code
        _textController = TextEditingController(
            text: parts.sublist(1).join(' ')); // Keep only the number part
      } else {
        _textController = TextEditingController(text: widget.initialText);
      }
    } else {
      _textController = TextEditingController(text: widget.initialText);
    }

    // Set the max length based on the initial country code
    _maxLength = countryCodeToMobileLength[_selectedCountryCode] ?? 10;

    // Notify the parent if the country code is changed due to parsing
    if (widget.onCountryCodeChanged != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onCountryCodeChanged!(_selectedCountryCode);
      });
    }

    _textController.addListener(_updateButtonState);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _updateButtonState() {
    setState(() {
      _isApplyEnabled = _textController.text.isNotEmpty;
    });
  }

  void _handleReset() {
    _textController.clear();
    _updateButtonState();
  }

  void _onCountryChange(CountryCode countryCode) {
    setState(() {
      _selectedCountryCode = countryCode.dialCode ?? '+91';
      _maxLength = countryCodeToMobileLength[_selectedCountryCode] ??
          10; // Update max length
      _textController.clear(); // Clear the input field
    });

    if (widget.onCountryCodeChanged != null) {
      widget.onCountryCodeChanged!(_selectedCountryCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    const double fieldHeight = 44.0; // Total height including border
    const double internalPadding = 12.0; // Vertical padding inside fields

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Medium(text: widget.label),
          const SizedBox(height: 16),
          Row(
            children: [
              if (widget.isMobileNumber)
                Container(
                  height: fieldHeight,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.brandPrimary600,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IntrinsicWidth(
                    child: Center(
                      child: CountryCodePicker(
                        onChanged: _onCountryChange,
                        initialSelection: _selectedCountryCode,
                        showCountryOnly: false,
                        showOnlyCountryWhenClosed: false,
                        alignLeft: false,
                        textStyle: TextStyles.b3Medium(),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        boxDecoration: const BoxDecoration(
                          color: Colors.transparent,
                        ),
                        flagWidth: 24,
                      ),
                    ),
                  ),
                ),
              if (widget.isMobileNumber) const SizedBox(width: 8),
              Expanded(
                child: SizedBox(
                  height: fieldHeight,
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    controller: _textController,
                    focusNode: _focusNode,
                    style: TextStyles.b3Medium(),
                    enabled: true,
                    readOnly: false,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(
                          _maxLength), // Limit input length
                      FilteringTextInputFormatter
                          .digitsOnly, // Allow only digits
                    ],
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.transparent,
                      isCollapsed: true,
                      contentPadding: const EdgeInsetsDirectional.symmetric(
                        vertical: internalPadding,
                        horizontal: 16.0,
                      ),
                      hintText: widget.hintText,
                      hintStyle: TextStyles.b3Medium(
                        color: AppColors.brandNeutral400,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: AppColors.brandNeutral200,
                          width: 1.0,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: AppColors.brandNeutral200,
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: AppColors.brandPrimary600,
                          width: 1.0,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: AppColors.stateRed400,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: 'Reset',
                  onPressed: _handleReset,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SolidButtonWidget(
                  label: 'Apply',
                  onPressed: _isApplyEnabled
                      ? () {
                          final completeNumber = widget.isMobileNumber
                              ? '$_selectedCountryCode ${_textController.text}'
                              : _textController.text;
                          widget.onApplyPressed(completeNumber);
                        }
                      : null,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
