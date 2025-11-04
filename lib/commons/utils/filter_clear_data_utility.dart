import 'package:em_signer_flutter/pages/all_envelopes/app/providers/all_envelopes_search_provder.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/common_row_for_first_view_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_completeddatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_declinedbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_declineddatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_expiry_datecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_inactivebycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_inactivedatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_initiationbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_initiationdatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_lastsigned/reviewedbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_recalledbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_recalleddatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_statuscontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_templatecontent.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ClearDataUtility {
  // Clears the necessary states
  static void clearFilterData(WidgetRef ref) {
    ref.read(initiatedByTextProvider.notifier).state = "";
    ref.read(statusTextProvider.notifier).state = "";
    ref.read(templatesTextProvider.notifier).state = "";
    ref.read(declinedByTextProvider.notifier).state = "";
    ref.read(inactivatedByTextProvider.notifier).state = "";
    ref.read(recalledByTextProvider.notifier).state="";
    ref.read(inactivatedByTextProvider.notifier).state="";
    ref.read(lastSignedByTextProvider.notifier).state="";
    ref.read(showInitiationDateRangeProvider.notifier).state = false;
    ref.read(showExpiryDateRangeProvider.notifier).state=false;
    ref.read(showCompletedDateRangeProvider.notifier).state=false;
    ref.read(showDeclinedDateRangeProvider.notifier).state=false;
    ref.read(showRecalledDateRangeProvider.notifier).state=false;
    ref.read(showInactiveDateRangeProvider.notifier).state=false;
    


    //initiation
    ref.read(initiationFromDateTextProvider.notifier).state = 'Select date';
    ref.read(initiationFromDateProvider.notifier).state = DateTime.now();
    ref.read(initiationToDateProvider.notifier).state = DateTime.now();
    ref.read(initiationToDateTextProvider.notifier).state = 'Select date';

    //expiry
    ref.read(expiryFromDateTextProvider.notifier).state = 'Select date';
    ref.read(expiryFromDateProvider.notifier).state = DateTime.now();
    ref.read(expiryToDateProvider.notifier).state = DateTime.now();
    ref.read(expiryToDateTextProvider.notifier).state = 'Select date';

    //completed
    ref.read(completedFromDateTextProvider.notifier).state = 'Select date';
    ref.read(completedFromDateProvider.notifier).state = DateTime.now();
    ref.read(completedToDateProvider.notifier).state = DateTime.now();
    ref.read(completedToDateTextProvider.notifier).state = 'Select date';

    //declined
    ref.read(declinedFromDateTextProvider.notifier).state = 'Select date';
    ref.read(declinedFromDateProvider.notifier).state = DateTime.now();
    ref.read(declinedToDateProvider.notifier).state = DateTime.now();
    ref.read(declinedToDateTextProvider.notifier).state = 'Select date';

    //inactive
    ref.read(inactiveFromDateTextProvider.notifier).state = 'Select date';
    ref.read(inactiveFromDateProvider.notifier).state = DateTime.now();
    ref.read(inactiveToDateProvider.notifier).state = DateTime.now();
    ref.read(inactiveToDateTextProvider.notifier).state = 'Select date';

    //recalled
    ref.read(recalledFromDateTextProvider.notifier).state = 'Select date';
    ref.read(recalledFromDateProvider.notifier).state = DateTime.now();
    ref.read(recalledToDateProvider.notifier).state = DateTime.now();
    ref.read(recalledToDateTextProvider.notifier).state = 'Select date';


    ref.read(searchProvider.notifier).updateSearchQuery("");
    ref.read(isStatusChangedProvider.notifier).state = false;

    ref.read(countProvider.notifier).reset();
  }
}
