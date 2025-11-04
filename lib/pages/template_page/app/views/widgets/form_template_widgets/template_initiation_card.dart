import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/document_view_modal_widget.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

final isExpandedProvider = StateProvider<bool>((ref) => false);

class TemplateInitiationCard extends ConsumerWidget {
  const TemplateInitiationCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isExpanded = ref.watch(isExpandedProvider);
    final templateState = ref.watch(templatePageProvider);
    final sampleDocuments = templateState.templateDetails;
    final visibleDocuments =
        isExpanded ? sampleDocuments : sampleDocuments.take(3).toList();

    return Container(
      constraints: sampleDocuments.length > 2 && !isExpanded
          ? const BoxConstraints(maxHeight: 154)
          : null,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.brandPrimary50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              B4Medium(
                text: AppLocalizations.of(context)?.template ?? 'Template: ',
                color: AppColors.brandNeutral500,
              ),
              B4Medium(
                text: (templateState.formTemplateFlowState.currentTemplate ??
                        TemplateEntity(id: 0, name: '', type: 0))
                    .name,
                color: AppColors.brandNeutral800,
              ),
              const SizedBox(
                height: 11,
              )
            ],
          ),
          const SizedBox(height: 11),
          if (sampleDocuments.length <= 2)
            ...sampleDocuments.asMap().entries.map(
                  (entry) => Column(
                    children: [
                      _DocumentItem(
                        templateDetailsEntity: entry.value,
                        onTap: () {},
                      ),
                      if (entry.key != sampleDocuments.length - 1)
                        const SizedBox(height: 16),
                    ],
                  ),
                )
          else
            Flexible(
              child: Stack(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ...visibleDocuments.map(
                        (doc) => Column(
                          children: [
                            _DocumentItem(
                              templateDetailsEntity: doc,
                              onTap: () {},
                            ),
                            if (doc != visibleDocuments.last)
                              const SizedBox(height: 16),
                          ],
                        ),
                      ),
                      if (isExpanded)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: GestureDetector(
                            onTap: () {
                              ref
                                  .read(isExpandedProvider.notifier)
                                  .update((state) => !state);
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                B3Medium(
                                  text:
                                      AppLocalizations.of(context)?.view_less ??
                                          'View less',
                                  color: AppColors.brandPrimary600,
                                ),
                                const SizedBox(width: 4),
                                SvgPicture.asset(
                                  AppIcons.upArrowIcon,
                                  width: 16,
                                  height: 16,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.brandPrimary600,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (!isExpanded)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 36,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              const Color(0xFFEBF5FF).withOpacity(0.8),
                              const Color(0xFFEBF5FF),
                            ],
                          ),
                        ),
                        child: GestureDetector(
                          onTap: () {
                            ref
                                .read(isExpandedProvider.notifier)
                                .update((state) => !state);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              B3Medium(
                                text: AppLocalizations.of(context)?.view_all ??
                                    'View all',
                                color: AppColors.brandPrimary600,
                              ),
                              const SizedBox(width: 4),
                              SvgPicture.asset(
                                AppIcons.downArrowIcon,
                                width: 16,
                                height: 16,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.brandPrimary600,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DocumentItem extends StatelessWidget {
  const _DocumentItem({
    required this.templateDetailsEntity,
    required this.onTap,
  });

  final FlexiFormTemplateDetailsEntity templateDetailsEntity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: H4Medium(
            text: templateDetailsEntity.documentName ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return DocumentViewModalWidget(
                    templateDetailsEntity: templateDetailsEntity);
              },
            );
          },
          child: SvgPicture.asset(AppIcons.documentEyeIcon),
        )
      ],
    );
  }
}
