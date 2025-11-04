import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_folder_page.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class TemplateFolderCard extends ConsumerWidget {
  final TemplateFolderEntity folder;
  const TemplateFolderCard({
    super.key,
    required this.folder,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templatePageViewModel = ref.read(templatePageProvider.notifier);


    return GestureDetector(
      onTap: () {
        templatePageViewModel.resetSearch();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TemplateFolderPage(
              folder: folder,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(
            color: AppColors.brandNeutral200,
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.templateFolder),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: Text(
                      folder.name,
                      style: const TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                        color: AppColors.brandNeutral900,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(AppIcons.rightArrowIcon),
          ],
        ),
      ),
    );
  }
}
