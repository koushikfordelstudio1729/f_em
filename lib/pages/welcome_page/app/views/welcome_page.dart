import 'package:em_signer_flutter/pages/welcome_page/app/views/widgets/welcome_page_carousel.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/views/widgets/welcome_page_cta_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../commons/utils/services/centralized_local_storage_service.dart';
import 'widgets/welcome_page_footer.dart';
import 'widgets/welcome_page_header.dart';
import 'package:flutter/services.dart';

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});
  

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    late CentralizedLocalStorageService _storageService;

    _storageService = CentralizedLocalStorageService();
    removeRegionIfExists(_storageService);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return const Scaffold(
      backgroundColor: Color(0xFFFFFBF1),
      body: SafeArea(
        child: Padding(
          padding:
              EdgeInsetsDirectional.only(start: 16.0, end: 16.0, top: 43.5),
          child: Column(
            children: [
              WelcomePageHeader(), // Header that handles language selection
              Expanded(child: WelcomePageCarousel()),
              WelcomePageCtaSection(),
              WelcomePageFooter(),
            ],
          ),
        ),
      ),
    );
  }
  
  void removeRegionIfExists(CentralizedLocalStorageService _storageService) async{
    final selectedRegion = await _storageService.getData('selectedRegion');
    if(selectedRegion != null){
      await _storageService.deleteData('selectedRegion');
    }
  }
}
