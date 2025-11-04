import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/departments_entity.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class DepartmentListWidget extends ConsumerWidget{
  final List<DepartmentsEntity> departments;
  final Function(String) onDepartmentSelected;
  const DepartmentListWidget({super.key,required this.departments,required this.onDepartmentSelected});

  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
  

  return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.30,
          ),
         
          child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              H2Medium(text: 'Select Department'),
              Expanded(
                child:
                ListView.builder(
                  shrinkWrap: true, 
                  itemCount: departments.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Center(child: 
                      B2Regular(text:departments[index].departmentName)),
                      onTap: () {
                        onDepartmentSelected(departments[index].departmentName);
                        ref.read(profileDataProvider.notifier).updateProfieDetailsMap('DepartmentID',departments[index].departmentID, null);
                       
                        ref.read(profileDataProvider.notifier).updateDepartment(departments[index].departmentName,ref);
                      
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
  }
  

}