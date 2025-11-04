import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class ProfilePageHeaderWidget extends ConsumerWidget {
  final String heading;
  const ProfilePageHeaderWidget({
    super.key,
    required this.heading,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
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
        H2Medium(text: heading)
      ],
    );
  }
}
