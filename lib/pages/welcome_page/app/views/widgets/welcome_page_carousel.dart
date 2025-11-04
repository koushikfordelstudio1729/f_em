import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/views/widgets/carousel_indicator.dart';
import 'package:em_signer_flutter/pages/welcome_page/app/views/widgets/welcome_page_carousel_card.dart';
import 'package:em_signer_flutter/pages/welcome_page/domain/entities/carousel_entity.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WelcomePageCarousel extends StatefulWidget {
  const WelcomePageCarousel({super.key});

  @override
  WelcomePageCarouselState createState() => WelcomePageCarouselState();
}

class WelcomePageCarouselState extends State<WelcomePageCarousel> {
  int currentIndex = 0;


  @override
  Widget build(BuildContext context) {
  final List<CarouselEntity> carousels = [
    CarouselEntity(
      'assets/images/HomePageCaousel1.svg',
       TextSpan(
        text: AppLocalizations.of(context)?.electronically,
        style: const TextStyle(
          fontSize: 32.0,
          fontFamily: 'DM Sans',
          height: 1.24,
          color: AppColors.brandNeutral600,
        ),
        children:  <TextSpan>[
          TextSpan(
            text: AppLocalizations.of(context)?.sign_documents ?? 'sign documents',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.brandNeutral900,
            ),
          ),
           TextSpan(
            text: AppLocalizations.of(context)?.in_minutes ?? ' in minutes',
            style: const TextStyle(
              fontSize: 32.0,
            ),
          ),
        ],
      ),
    ),
    CarouselEntity(
      'assets/images/HomePageCaousel2.svg',
       TextSpan(
        text: 'Sign, send & manage documents ',
        style: const TextStyle(
          fontSize: 32.0,
          fontFamily: 'DM Sans',
          height: 1.24,
          color: AppColors.brandNeutral600,
        ),
        children: <TextSpan>[
          TextSpan(
            text: AppLocalizations.of(context)?.in_minutes ?? 'effortlessly',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.brandNeutral900,
            ),
          ),
        ],
      ),
    ),
  ];
    // final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 36.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: CarouselSlider(
              options: CarouselOptions(
                autoPlay: true,
                height: double.maxFinite,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
                },
              ),
              items: carousels.map((carousel) {
                return Builder(
                  builder: (BuildContext context) {
                    return WelcomePageCarouselCard(
                      carousel: carousel,
                    );
                  },
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12.0),
          CarouselIndicator(
            carousels: carousels,
            currentIndex: currentIndex,
          ), //Custom Indicator for Carousel
        ],
      ),
    );
  }
}
