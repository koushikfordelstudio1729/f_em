import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../commons/constants/app_icons.dart';

class CommonCardWidget extends ConsumerWidget {
  final int count;
  final VoidCallback onTap;
  final String title;
  const CommonCardWidget({
    super.key,
    required this.title,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return 
    Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
              vertical: 12, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                SvgPicture.asset(AppIcons.documentIcon),
                const SizedBox(width: 12),
                B3Medium(text: title),
              ]),
              // Right section with count and chevron
              Row(
                children: [
                  Container(
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: B4Medium(text: count.toString())),
                  const SizedBox(width: 10),
                  SvgPicture.asset(AppIcons.rightArrowIcon),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
