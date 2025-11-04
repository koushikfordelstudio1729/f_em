import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../commons/constants/app_icons.dart';

class Envelopesheader extends ConsumerWidget {
  final GlobalKey? editButtonKey;
  final bool isBulkSignNeeded;
  final String header_status;
  final List<EnvelopeDataEntity> entities;
  final List<AllEnvelopeDataEntity> allEntities;
  final bool? isSearchActive;
  final TextEditingController? searchController;
  final VoidCallback? onSearchTap;
  final VoidCallback? onPressed;

  // ignore: non_constant_identifier_names
  const Envelopesheader(
      {super.key,
      required this.isBulkSignNeeded,
      required this.header_status,
      required this.entities,
      required this.allEntities,
      required this.editButtonKey,
      this.isSearchActive,
      this.searchController,
      this.onPressed,
      this.onSearchTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    bool enableBulkSigning = ref.watch(isBulkSignEnabled);

    return Container(
      decoration: const BoxDecoration(color: Color(0xFFE0EFFF)),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                context.pop();
                ref.read(countProvider.notifier).reset();
                ClearDataUtility.clearFilterData(ref);
              },
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 20,
                height: 20,
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            // Header or Search Bar
            if (isSearchActive == true && searchController != null)
              Expanded(
                child: Container(
                  height: 40, // Fixed height for the search bar
                  decoration: BoxDecoration(
                    color: Colors.white, // Background color
                    borderRadius: BorderRadius.circular(8), // Rounded corners
                    border: Border.all(color: Colors.blue), // Border styling
                  ),
                  child: TextField(
                    controller: searchController,
                    autofocus: true, // Automatically focus when active
                    inputFormatters: [LengthLimitingTextInputFormatter(200)],
                    decoration: InputDecoration(
                      hintText:
                          AppLocalizations.of(context)?.search ?? "Search...",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none, // Remove default border
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      prefixIcon: const Icon(Icons.search,
                          color: Colors.grey), // Search icon
                      suffixIcon: GestureDetector(
                        onTap: () {
                          searchController!.clear(); // Clear search field
                          onSearchTap?.call(); // Exit search mode
                        },
                        child: const Icon(Icons.close,
                            color: Colors.grey), // Close icon
                      ),
                    ),
                  ),
                ),
              )
            else
              Expanded(
                child: H3Medium(
                  text: header_status,
                  textAlign: TextAlign.start,
                ),
              ),
            // Search Icon
            if (isSearchActive != true)
              GestureDetector(
                onTap: onSearchTap,
                child: SvgPicture.asset(
                  AppIcons.searchIcon,
                  width: 20,
                  height: 20,
                ),
              ),
            Row(
              children: [
                if (header_status ==
                        AppLocalizations.of(context)!.need_your_signature &&
                    entities.length != 0)
                  isBulkSignNeeded
                      ? Padding(
                          padding: const EdgeInsetsDirectional.all(4),
                          child: GestureDetector(
                              onTap: () {
                                ref.read(isBulkSignEnabled.notifier).state =
                                    !enableBulkSigning;
                              },
                              key: editButtonKey,
                              child: Container(
                                height: 32,
                                width: 32,
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.center,
                                      child: SvgPicture.asset(
                                        AppIcons.bulkSignIcon,
                                        width: 20,
                                        height: 20,
                                      ),
                                    ),
                                    if (enableBulkSigning)
                                      Align(
                                          alignment: Alignment.topRight,
                                          child: Container(
                                            width:
                                                9, // Set the width of the container
                                            height:
                                                9, // Set the height of the container
                                            decoration: const BoxDecoration(
                                              color: Colors
                                                  .red, // Fill the container with red color
                                              shape: BoxShape
                                                  .circle, // Make the container round
                                            ),
                                          ))
                                  ],
                                ),
                              )))
                      : const SizedBox.shrink(),
                const SizedBox(
                  width: 12,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
