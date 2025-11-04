import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/profile_details_image_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_details_header_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';

class ProfileDetailsHomeWidget extends ConsumerWidget {
  const ProfileDetailsHomeWidget({super.key});


@override
Widget build(BuildContext context, WidgetRef ref) {
  final state = ref.watch(profileDataProvider);

  return Container(
    height: MediaQuery.of(context).size.height * 0.74,
    padding: const EdgeInsets.only(bottom: 12, top: 12, left: 17, right: 16),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ProfileDetailsHeaderWidget(
          heading: "Profile Details",
          showEditIcon: false,
          showSaveIcon: false,
        ),
        const SizedBox(height: 16),
        if (!state.isLoading) const ProfileDetailsImageWidget(),
        if (state.isLoading)
          const Expanded(
            child: Center(
              child: BackdropLoader(),
            ),
          )
        else
          Expanded(
            child: ProfileDetailsWidget(
              profileDetailsEntity: state.profileDetailsEntity!,
              isEditMode: state.isEditMode,
              countries: state.countryList ?? [],
              selectedCountry: state.selectedCountry?.countryName ?? '',
              selectedDeparment: state.selectedDeparment ?? '',
              departments: state.departmentList ?? []
            ),
          ),
      ],
    ),
  );
}


  // @override
  // Widget build(BuildContext context, WidgetRef ref) {
  //   final state = ref.watch(profileDataProvider);

  //     return
  //      Container(
  //       height: MediaQuery.of(context).size.height * 0.74,
  //       padding: const EdgeInsets.only(bottom: 12,top: 12,left: 17,right: 16),
  //       child:    Column(
  //         mainAxisAlignment: MainAxisAlignment.start,
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //          const ProfileDetailsHeaderWidget(heading: "Profile Details", showEditIcon: false, showSaveIcon: false),
  //         const  SizedBox(height: 16,),
  //         if(!state.isLoading)
  //          const ProfileDetailsImageWidget(),
  //         state.isLoading? const Center(child: BackdropLoader()):
  //           Expanded(child:  ProfileDetailsWidget(profileDetailsEntity: state.profileDetailsEntity!,isEditMode: state.isEditMode,countries: state.countryList??[],selectedCountry: state.selectedCountry?.countryName??'',selectedDeparment: state.selectedDeparment??'',departments: state.departmentList??[],)),
  //         ],
  //       ),

  //     )
  //    ;
    
  // }

}
