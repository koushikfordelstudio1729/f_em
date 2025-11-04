import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/country_entity.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class CountryListWidget extends ConsumerWidget{
  final List<CountryEntity> countries;
  final Function(String) onCountrySelected;
  const CountryListWidget({super.key,required this.countries,required this.onCountrySelected});

  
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
              H2Medium(text: 'Select Country'),
              Expanded(
                child:
                ListView.builder(
                  shrinkWrap: true, 
                  itemCount: countries.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Center(child: 
                      B2Regular(text:countries[index].countryName)),
                      onTap: () {
                        onCountrySelected(countries[index].countryName);
                        ref.read(profileDataProvider.notifier).updateProfieDetailsMap('Country',countries[index].countryName, null);
                        ref.read(profileDataProvider.notifier).updateProfieDetailsMap('CountryCode',countries[index].countryCode, null);
                        ref.read(profileDataProvider.notifier).updateCountry(countries[index],ref);
                      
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