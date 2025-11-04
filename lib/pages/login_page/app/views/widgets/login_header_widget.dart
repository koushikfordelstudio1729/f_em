import 'package:em_signer_flutter/pages/login_page/app/providers/login_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:em_signer_flutter/commons/constants/app_icons.dart';

class LoginHeaderWidget extends ConsumerWidget {
  const LoginHeaderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        ref.watch(loginPageProvider).isPasswordFieldVisible
            ? ref.read(loginPageProvider.notifier).closePasswordField()
            : context.pop();
      },
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.only(right: 16, bottom: 16),
        child: SvgPicture.asset(
          AppIcons.leftArrowIcon,
          width: 24.0,
          height: 24.0,
        ),
      ),
    );
  }
}
