import 'package:em_signer_flutter/commons/constants/signature_constants.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/profile_details_state.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SubscriptionDetialsViewmodel extends ChangeNotifier{
  final ProfileDetailsState state;

  SubscriptionDetialsViewmodel(this.state);
  
  String getSignatureTypes({required bool isInternalUser, required BuildContext context})
  {
      String signatureType =isInternalUser ?state.profileDetailsEntity!.signatureType??'':state.profileDetailsEntity!.adhocSignatureType??'';
      List<String> splitted =signatureType.split(',');
     List<String> result=[];
      for(String signatureType in splitted)
      {
       if(signatureType != null && signatureType.isNotEmpty){
       result.add(getSignType(signatureType, context));
       }else{
        result.add('-');
       }
       
      }
    return result.join(', ');

  }
  
  String getSignType(String signatureType, BuildContext context)
  {
      int index = int.parse(signatureType);
      String result = '';
      switch(index)
      {
        case SignatureConstants.dSign:
        {
          result= AppLocalizations.of(context)?.dsign ?? 'dsign';
          break;
          
        }
        case SignatureConstants.PANAadhaarKYCBasedESignV3:
        {
          result = AppLocalizations.of(context)?.pan_aadhar_kyc_based_esign_v3 ?? 'PAN/Aadhaar KYC based eSign v3';
          break;

        }
        case SignatureConstants.AadhaarBasedESignV2:
        {
          result = AppLocalizations.of(context)?.aadhaar_based_eSign_v2 ?? 'Aadhaar based eSign v2';
          break;
        }
        case SignatureConstants.eSign21Verasys:
        {
          // result = AppLocalizations.of(context)?.esign_2_1_verasys ?? 'eSign 2.1 verasys';
          break;
        }
        case SignatureConstants.eSignature:
        {
          result =  AppLocalizations.of(context)?.eSignature ?? 'eSignature';
          break;
        } 
        case SignatureConstants.emudhraDigitalSignature:
        {
          result = AppLocalizations.of(context)?.emdha_digital_dignature ?? 'emudhra digital signature';
          break;
        } 
         case SignatureConstants.esign21Cdsl:
        {
          result = AppLocalizations.of(context)?.esign_2_1_cdsl ??'esign 2.1 cdsl';
          break;
        } 

      }
     
    return result;
  }
  String getexipryDate()
  { 

   DateTime parsedDate = DateFormat("M/d/yyyy h:mm:ss a").parse(state.profileDetailsEntity!.expiresOn??'');
    String dateFormated = DateFormat('MMM dd,yyyy').format(parsedDate);
    return dateFormated;
  }

  String getPlanName() {
    return state.profileDetailsEntity!.planName ?? '';
  }
}
