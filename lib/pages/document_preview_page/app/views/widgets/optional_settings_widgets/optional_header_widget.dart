import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OptionalHeaderWidget extends StatelessWidget {
  final String title; // Header title

  const OptionalHeaderWidget({
    super.key,
    required this.title, // Accepting title as a parameter
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
          ),
          Expanded(
            child: H2Medium(
              text: title,
            ),
          ),
        ],
      ),
    );
  }
}
