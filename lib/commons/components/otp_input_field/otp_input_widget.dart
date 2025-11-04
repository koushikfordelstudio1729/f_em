import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class OtpInputWidget extends StatefulWidget {
  final List<TextEditingController> controllers;
  final int length;
  final double? width;
  final double? height;
  final bool obscureText;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback? onChanged;
  final Function(String)? onCompleted;

  const OtpInputWidget({
    super.key,
    required this.controllers,
    this.length = 4,
    this.width = 80,
    this.height = 63,
    this.obscureText = true,
    this.hasError = false,
    this.errorMessage,
    this.onChanged,
    this.onCompleted,
  }) : assert(controllers.length == length,
            'Controllers length must match the specified length');

  @override
  State<OtpInputWidget> createState() => _OtpInputWidgetState();
}

class _OtpInputWidgetState extends State<OtpInputWidget> {
  late List<FocusNode> _focusNodes;
  late List<String> _previousValues;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
    _previousValues = List.generate(widget.length, (_) => '');
  }

  @override
  void dispose() {
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _handleTextChange(String value, int index) {
    // Move to next field when digit is entered
    if (value.length == 1 && index < widget.length - 1) {
      FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
    }
    // Move to previous field when deleting
    else if (value.isEmpty && _previousValues[index].isNotEmpty && index > 0) {
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
    }

    _previousValues[index] = value;

    // Call the onChanged callback
    widget.onChanged?.call();

    // Check if OTP is complete and call onCompleted
    final otp = widget.controllers.map((c) => c.text).join();
    if (otp.length == widget.length && widget.onCompleted != null) {
      widget.onCompleted!(otp);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        widget.length,
        (index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: SizedBox(
            width: widget.width,
            height: widget.height,
            child: TextField(
              controller: widget.controllers[index],
              focusNode: _focusNodes[index],
              obscureText: widget.obscureText,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              style: const TextStyle(fontSize: 20),
              decoration: InputDecoration(
                counterText: '',
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: widget.hasError
                        ? Colors.red
                        : AppColors.brandNeutral200,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: widget.hasError
                        ? Colors.red
                        : AppColors.brandPrimary600,
                    width: 1.5,
                  ),
                ),
              ),
              onChanged: (value) => _handleTextChange(value, index),
            ),
          ),
        ),
      ),
    );
  }
}
