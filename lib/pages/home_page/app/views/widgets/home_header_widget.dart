import 'dart:convert';
import 'dart:typed_data';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/profile_home_widget.dart';
import 'package:em_signer_flutter/pages/search/app/providers/search_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeHeaderWidget extends ConsumerWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homePageState = ref.watch(homePageProvider);
    final homePageViewModel = ref.watch(homePageProvider.notifier);
    final authState = ref.watch(authProvider);
    final searchPageViewmodel = ref.watch(searchPageProvider.notifier);

    if (homePageState.isLoading || authState.user == null) {
      return Container(
        decoration: const BoxDecoration(
          color: Color(0xFFE0EFFF),
        ),
        padding: const EdgeInsetsDirectional.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              AppImages.appLogo,
              height: 24,
            ),
            const SizedBox(
              width: 100,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ShimmerLoading(
                    width: 32,
                    height: 32,
                    shape: BoxShape.circle,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    Uint8List? imageBytes;
    String? profileImage =
        homePageState.user?.profileDetailsEntity!.profileImage;
    if (profileImage!.isNotEmpty) {
      imageBytes = base64Decode(
          homePageState.user?.profileDetailsEntity!.profileImage ?? '');
    }

    final hasDrawer = Scaffold.maybeOf(context)?.hasDrawer ?? false;

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFE0EFFF),
      ),
      padding: const EdgeInsetsDirectional.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
            Row(
            children: [
              if (hasDrawer)
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.black87),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
              Image.asset(
              AppImages.emudhraLogo,
              height: 30,
              ),
            ],
            ),
          Row(
            children: [
              // Stack(
              //   children: [
              //     SizedBox(
              //       width: 32.0,
              //       height: 32.0,
              //       child: IconButton(
              //         style: IconButton.styleFrom(
              //           padding: const EdgeInsetsDirectional.all(6.0),
              //         ),
              //         icon: SvgPicture.asset(
              //           AppIcons.notificationIcon,
              //           height: 20.0,
              //           width: 20.0,
              //         ),
              //         onPressed: () {
              //           if (authState.user!.permissionId != '11') {
              //             context.pushNamed('NotificationPage');
              //           }
              //         },
              //       ),
              //     ),
              //     if (homePageState.notifications.isNotEmpty)
              //       Positioned(
              //         top: 6.0,
              //         right: 6.0,
              //         child: Container(
              //           width: 8.0,
              //           height: 8.0,
              //           decoration: const BoxDecoration(
              //             color: AppColors.brandSecondary500,
              //             shape: BoxShape.circle,
              //           ),
              //         ),
              //       )
              //   ],
              // ),
              // const SizedBox(width: 8.0),
              SizedBox(
                width: 32.0,
                height: 32.0,
                child: IconButton(
                  style: IconButton.styleFrom(
                    padding: const EdgeInsetsDirectional.all(6.0),
                  ),
                  icon: SvgPicture.asset(
                    AppIcons.searchIcon,
                    height: 20.0,
                    width: 20.0,
                  ),
                  onPressed: () async {
                    if (authState.user!.permissionId != '11') {
                      //homePageViewModel.startLoading();
                      await searchPageViewmodel.goToEnvelopesSearch(
                          ref, context);
                      //homePageViewModel.stopLoading();
                    }
                  },
                ),
              ),
              const SizedBox(width: 8.0),
              GestureDetector(
                onTap: () {
                  if (authState.user!.permissionId != '11') {
                    ref.invalidate(profileDataProvider);
                    ref.read(profileDetailsProvider.notifier).state =
                        homePageState.user!.profileDetailsEntity!;
                    openCustomBottomSheet(
                        context: context,
                        child: ProfileHomeWidget(
                            profileDetailsEntity:
                                homePageState.user!.profileDetailsEntity!));
                  }
                },
                child: Container(
                  width: 32.0,
                  height: 32.0,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBDBFF),
                    borderRadius: BorderRadius.circular(32.0),
                  ),
                  child: imageBytes != null
                      ? ClipOval(
                          child: Image.memory(
                            imageBytes,
                            height: 32,
                            width: 32, 
                            fit: BoxFit.cover, gaplessPlayback: true,
                          ),
                        )
                      : Center(
                          child: B4Bold(
                            text: Utils.getInitials(
                                homePageState.user!.name!.trim() ?? ''),
                            color: const Color(0xFF0034AC),
                          ),
                        ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final BoxShape shape;

  const ShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.shape = BoxShape.circle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: shape,
      ),
    );
  }
}
