import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpInputField extends StatefulWidget {
  const OtpInputField({
    super.key,
    this.otpLength = 4,
    this.isEnabled = true,
    this.isVerifying = false,
    this.isError = false,
    this.obscureText = false,
    this.initialOtp,
    required this.onOtpChanged,
  });

  final int otpLength;
  final bool isEnabled;
  final bool isVerifying;
  final bool isError;
  final bool obscureText;
  final String? initialOtp;

  final void Function(String) onOtpChanged;

  @override
  State<OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<OtpInputField>
    with SingleTickerProviderStateMixin {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  late final AnimationController _cursorAnimationController;
  late final Animation<double> _cursorAnimation;

  String _otpValue = '';
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();

    // Initialize cursor animation
    _cursorAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _cursorAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _cursorAnimationController,
      curve: Curves.bounceInOut,
    ));

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });

      // Start or stop cursor animation based on focus
      if (_isFocused) {
        _cursorAnimationController.repeat(reverse: true);
      } else {
        _cursorAnimationController.stop();
      }
    });

    _controller.addListener(_handleTextChange);

    if (widget.initialOtp != null) {
      final initialValue = widget.initialOtp!.replaceAll(RegExp(r'\D'), '');
      final trimmedInitial = initialValue.length > widget.otpLength
          ? initialValue.substring(0, widget.otpLength)
          : initialValue;

      _otpValue = trimmedInitial;
      _controller.text = trimmedInitial;

      // Call the callback with initial value
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onOtpChanged(trimmedInitial);
      });
    }
  }

  @override
  void didUpdateWidget(OtpInputField oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Handle changes to initialOtp
    if (widget.initialOtp != oldWidget.initialOtp) {
      if (widget.initialOtp != null) {
        final initialValue = widget.initialOtp!.replaceAll(RegExp(r'\D'), '');
        final trimmedInitial = initialValue.length > widget.otpLength
            ? initialValue.substring(0, widget.otpLength)
            : initialValue;

        if (trimmedInitial != _otpValue) {
          setState(() {
            _otpValue = trimmedInitial;
          });
          _controller.text = trimmedInitial;
          widget.onOtpChanged(trimmedInitial);
        }
      } else if (oldWidget.initialOtp != null && widget.initialOtp == null) {
        // Clear the field if initialOtp is set to null
        setState(() {
          _otpValue = '';
        });
        _controller.text = '';
        widget.onOtpChanged('');
      }
    }
  }

  void _handleTextChange() {
    final raw = _controller.text.replaceAll(RegExp(r'\D'), '');
    final trimmed = raw.length > widget.otpLength
        ? raw.substring(0, widget.otpLength)
        : raw;

    if (trimmed != _otpValue) {
      setState(() {
        _otpValue = trimmed;
      });
      widget.onOtpChanged(trimmed);
    }

    // Unfocus when OTP is complete
    if (trimmed.length == widget.otpLength) {
      _focusNode.unfocus();
    }
  }

  Color _getBorderColor(int index) {
    if (widget.isError) return AppColors.stateRed600;
    if (_isFocused) return AppColors.brandPrimary600;
    if (_otpValue.length > index) return AppColors.brandNeutral400;
    return AppColors.brandNeutral200;
  }

  Widget _buildCursor() {
    return AnimatedBuilder(
      animation: _cursorAnimation,
      builder: (context, child) {
        return Container(
          width: 1.5,
          height: 16,
          decoration: BoxDecoration(
            color: _cursorAnimation.value > 0.5
                ? AppColors.brandNeutral500
                : Colors.transparent,
            borderRadius: BorderRadius.circular(1),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _cursorAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    const spacing = 8.0;
    final totalSpacing = spacing * (widget.otpLength - 1);
    final fieldWidth = (screenWidth - 32 - totalSpacing) / widget.otpLength;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: () => FocusScope.of(context).requestFocus(_focusNode),
          child: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  widget.otpLength,
                  (index) => Container(
                    width: fieldWidth,
                    height: 64,
                    margin: index < widget.otpLength - 1
                        ? const EdgeInsets.only(right: spacing)
                        : null,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _getBorderColor(index),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: _otpValue.length > index
                          ? B3Medium(
                              text: widget.obscureText ? '•' : _otpValue[index],
                            )
                          : (_otpValue.length == index && _isFocused)
                              ? _buildCursor()
                              : const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: Opacity(
                  opacity: 0.000001,
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(widget.otpLength),
                    ],
                    enabled: widget.isEnabled && !widget.isVerifying,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      counterText: '',
                    ),
                    style: const TextStyle(color: Colors.black),
                    cursorColor: Colors.black,
                    showCursor: false,
                    onTapOutside: (event) {
                      _focusNode.unfocus();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
