import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DataRegionField extends StatelessWidget {
  final ValueChanged<DataRegionEntity> onRegionSelected;
  final DataRegionEntity region;
  final List<DataRegionEntity> regions;
  final bool isDisabled;

  const DataRegionField({
    super.key,
    required this.onRegionSelected,
    required this.region,
    required this.regions,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextfieldDropdown<DataRegionEntity>(
      label: AppLocalizations.of(context)?.data_region ?? 'Data region',
      hintText: AppLocalizations.of(context)?.region_ex ?? 'e.g. India',
      selectedItem: region,
      items: regions ,
      onItemSelected: onRegionSelected,
      getDisplayText: (region) => region.name ?? region.regionCode ?? '',
      isDisabled: isDisabled,
    );
  }

  // void _openRegionPicker(BuildContext context) {
  //   openCustomBottomSheet(
  //     context: context,
  //     child: regions.isNotEmpty
  //         ? Padding(
  //             padding: const EdgeInsetsDirectional.only(
  //               start: 16.0,
  //               end: 16.0,
  //               top: 12.0,
  //             ),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: regions.map((region) {
  //                 return Column(
  //                   children: [
  //                     SizedBox(
  //                       width: double.infinity,
  //                       child: GestureDetector(
  //                         onTap: () {
  //                           onRegionSelected(region);
  //                           Navigator.pop(context);
  //                         },
  //                         child: Padding(
  //                           padding: const EdgeInsets.symmetric(vertical: 12.0),
  //                           child: H4Medium(text: region.name!),
  //                         ),
  //                       ),
  //                     ),
  //                     const SizedBox(height: 12.0),
  //                   ],
  //                 );
  //               }).toList(),
  //             ),
  //           )
  //         : SizedBox(
  //             height: MediaQuery.of(context).size.height * 0.1,
  //             child: Center(
  //               child: H4Bold(
  //                 text: 'Enter Email First',
  //                 color: AppColors.brandNeutral500,
  //               ),
  //             ),
  //           ),
  //   );
  // }

  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       B3Medium(text: 'Data region'),
  //       const SizedBox(height: 8),
  //       TextFormField(
  //         controller: TextEditingController(text: region.name),
  //         readOnly: true,
  //         enabled: !isDisabled,
  //         onTap: () => _openRegionPicker(context),
  //         style: TextStyles.b3Medium(),
  //         decoration: InputDecoration(
  //           isCollapsed: true,
  //           contentPadding: const EdgeInsetsDirectional.symmetric(
  //             vertical: 12.0,
  //             horizontal: 16.0,
  //           ),
  //           hintText: 'e.g. India',
  //           hintStyle: TextStyles.b3Medium(
  //             color: AppColors.brandNeutral400,
  //           ),
  //           border: OutlineInputBorder(
  //             borderRadius: BorderRadius.circular(8.0),
  //             borderSide: const BorderSide(
  //               color: AppColors.brandNeutral200,
  //               width: 1.0,
  //             ),
  //           ),
  //           enabledBorder: OutlineInputBorder(
  //             borderRadius: BorderRadius.circular(8.0),
  //             borderSide: const BorderSide(
  //               color: AppColors.brandNeutral200,
  //               width: 1.0,
  //             ),
  //           ),
  //           focusedBorder: OutlineInputBorder(
  //             borderRadius: BorderRadius.circular(8.0),
  //             borderSide: const BorderSide(
  //               color: AppColors.brandPrimary600,
  //               width: 1.0,
  //             ),
  //           ),
  //           errorBorder: OutlineInputBorder(
  //             borderRadius: BorderRadius.circular(8.0),
  //             borderSide: const BorderSide(
  //               color: AppColors.stateRed400,
  //               width: 1.0,
  //             ),
  //           ),
  //           suffixIcon: Padding(
  //             padding: const EdgeInsetsDirectional.only(end: 16.0),
  //             child: SizedBox(
  //               width: 18.0,
  //               height: 18.0,
  //               child: SvgPicture.asset(
  //                 AppIcons.downArrowIcon,
  //                 height: 18.0,
  //                 width: 18.0,
  //               ),
  //             ),
  //           ),
  //           suffixIconConstraints: const BoxConstraints(
  //             maxHeight: 18.0,
  //             maxWidth: 34.0,
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
