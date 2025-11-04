import 'dart:convert';

import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/switch/app/views/custom_switch.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alphabetic_textfield_widget.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/country_list_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/department_list_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/departments_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../../commons/components/textfield/app/views/numeric_textfiled_wo_space_widget.dart';
import '../../providers/account_details_providers/account_detials_page_provider.dart';
import 'package:http/http.dart' as http;

class ProfileDetailsWidget extends ConsumerWidget {
  final ProfileDetailsEntity profileDetailsEntity;
  final bool isEditMode;
  final List<CountryEntity> countries;
  final List<DepartmentsEntity> departments;
  final String selectedCountry;
  final String selectedDeparment;

  const ProfileDetailsWidget({
    super.key,
    required this.profileDetailsEntity,
    required this.isEditMode,
    required this.countries,
    required this.selectedCountry,
    required this.departments,
    required this.selectedDeparment,
  });

  Future<Map<String, dynamic>> fetchProfileData() async {
    try {
      final response = await http.get(
        Uri.parse(''),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer your-auth-token', // Replace with actual token handling
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load profile data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('API call failed: $e');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            children: [
              // if(profileDetailsEntity.country != null && profileDetailsEntity.country!.isNotEmpty && profileDetailsEntity.country == 'India')
              //   FutureBuilder<Map<String, dynamic>>(
              //   future: fetchProfileData(),
              //   builder: (context, snapshot) {
              //     if (snapshot.connectionState == ConnectionState.waiting) {
              //       return const Center(child: CircularProgressIndicator());
              //     } else if (snapshot.hasError) {
              //       ScaffoldMessenger.of(context).showSnackBar(
              //                 const ErrorSnackbarWidget(
              //                         message:
              //                             'Something went wrong while fetching data')
              //                     .createSnackBar());
              //     } else if (snapshot.hasData) {
              //       return Padding(
              //         padding: const EdgeInsetsDirectional.all(12.0),
              //         child: ElevatedButton(onPressed: (){},
              //         style: ElevatedButton.styleFrom(
              //             disabledBackgroundColor: AppColors.brandPrimary300,
              //             backgroundColor: AppColors.brandPrimary600,
              //             shape: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(8.0),
              //         ),
              //     ),
                      
              //          child: B3Medium(text: 'Complete KYC')),
              //       );
              //     }
              //     return const SizedBox.shrink();
              //   },
              // ),
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: _buildProfileItems(context, ref),
              ),
              // Center(
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       Text(
              //         isSwitched ? 'Your Turned on location' : 'Location truned off',
              //         style: TextStyle(fontSize: 20),
              //       ),
              //       SizedBox(width: 16),
              //       Switch(
              //         value: isSwitched,
              //         onChanged: (value) async {
              //           if (!value) {
              //             // Can't turn OFF programmatically

              //             await Geolocator.openLocationSettings();
              //           }
              //         },
              //         activeColor: Colors.green,
              //         inactiveThumbColor: Colors.grey,
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildProfileItems(BuildContext context, WidgetRef ref) {
    final fields = [
      {"label": "Name", "value": profileDetailsEntity.fullName ?? ''},
      {"label": "Email", "value": profileDetailsEntity.emailId ?? ''},
      {"label": "Designation", "value": profileDetailsEntity.designation ?? ''},
      {"label": "Department", "value": selectedDeparment ?? ''},
      {"label": "Company", "value": profileDetailsEntity.organization ?? ''},
      {
        "label": "Mobile Number",
        "value": profileDetailsEntity.contactNumber ?? ''
      },
      {"label": "Address", "value": profileDetailsEntity.address ?? ''},
      {"label": "City", "value": profileDetailsEntity.city ?? ''},
      {"label": "State", "value": profileDetailsEntity.state ?? ''},
      {"label": "Country", "value": selectedCountry ?? ''}, //country
      {"label": "ZipCode", "value": profileDetailsEntity.zipCode ?? ''},
    ];

    return fields.map((field) {
      final isCountryField = field["label"] == "Country";
      final isDepartmentFeild = field["label"] == "Department";

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B3Medium(
            text: field["label"]!,
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 6),
          if (isCountryField || isDepartmentFeild)
            // Custom container for country field
            InkWell(
              onTap: () {
                if (isEditMode) {
                  openCustomBottomSheet(
                      context: context,
                      child: isCountryField
                          ? CountryListWidget(
                              countries: countries,
                              onCountrySelected: (String) {},
                            )
                          : DepartmentListWidget(
                              departments: departments,
                              onDepartmentSelected: (String) {},
                            ));
                }
              },
              child: IgnorePointer(
                child: AlphaNumericTextfieldWidget(
                  key: isCountryField
                      ? ValueKey(ref.watch(selectedCountryProvider))
                      : ValueKey(ref.watch(selectedDepartmentProvider)),
                  initialText:
                      isCountryField ? selectedCountry : selectedDeparment,
                  onTextChanged: (String value) {
                    if (isCountryField) {
                      ref
                          .read(profileDataProvider.notifier)
                          .updateProfieDetailsMap(field["label"]!, value, null);
                    }
                  },
                  enabled: isEditMode && field["label"] != "Email",
                ),
              ),
            )
          else
            _buildFormItems(field["label"]!, field["value"]!, ref, context),
          const SizedBox(height: 16),
        ],
      );
    }).toList();
  }

  Widget _buildFormItems(
      String label, String value, WidgetRef ref, BuildContext context) {
    if (label == 'Mobile Number' || label == 'ZipCode') {
      return NumericTextfiledWoSpaceWidget(
        initialText: value,
        onTextChanged: (String text) {
          ref
              .read(profileDataProvider.notifier)
              .updateProfieDetailsMap(label, text.trim(), null);
        },
        enabled: isEditMode && label != "Email",
      );
    } else {
      if (label == 'Name') {
        return TextFormField(
          initialValue: value,
          onChanged: (value) {
            if (value.startsWith(' ')) {
              final trimmedValue = value.trimLeft();
              WidgetsBinding.instance.addPostFrameCallback((_) {
                final controller = TextEditingController(text: trimmedValue);
                controller.selection = TextSelection.fromPosition(
                  TextPosition(offset: trimmedValue.length),
                );
                // You would need to use this controller with the TextFormField
              });

              value = trimmedValue;
            }

            // Standard update logic
            final validValue = value.trim();
            if (value.isEmpty || value.trim().isEmpty) {
              ref
                  .read(profileDataProvider.notifier)
                  .updateProfieDetailsMap(label, value.trim(), context);
            } else {
              ref
                  .read(profileDataProvider.notifier)
                  .updateProfieDetailsMap(label, value.trim(), context);
            }
          },
          enabled: isEditMode,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
          ],
          validator: (value) {
            if (value == null || value.isEmpty || value.trim().isEmpty) {
              return 'Name should not be empty';
            }
            return null;
          },
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            // labelText: label,
            errorStyle: const TextStyle(color: AppColors.stateRed700),
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.stateRed700),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.stateRed700),
            ),
          ),
        );
      }
      return AlphabeticTextfieldWidget(
        initialText: value,
        onTextChanged: (String text) {
          if (label != 'Name') {
            ref
                .read(profileDataProvider.notifier)
                .updateProfieDetailsMap(label, text.trim(), context);
          }
        },
        enabled: isEditMode && label != "Email",
      );
    }
  }
}
