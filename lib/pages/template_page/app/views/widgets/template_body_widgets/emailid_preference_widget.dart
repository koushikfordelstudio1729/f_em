import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmailIdPreferenceWidget extends StatelessWidget {
  const EmailIdPreferenceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            _showEmailPreferenceModal(context);
          },
          child:  Text(AppLocalizations.of(context)?.set_email_id_preference ??  'Set Email ID Preference'),
        ),
      ),
    );
  }

  void _showEmailPreferenceModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
               Text(
                AppLocalizations.of(context)?.email_id_preference ??  'Email ID Preference',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                title:  Text(
                    AppLocalizations.of(context)?.primary ?? 'Primary'),
                subtitle:
                     Text(
                    AppLocalizations.of(context)?.send_the_notification_to_primary_email_address ??
                        'Send the notification to primary email address'),
                trailing: const Icon(Icons.check, color: Colors.blue),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title:  Text(
                    AppLocalizations.of(context)?.secondary ??
                        'Secondary'),
                subtitle:
                     Text(
                    AppLocalizations.of(context)?.send_the_notification_to_alternate_email_address ??
                        'Send the notification to alternate email address'),
                trailing: const Icon(Icons.check, color: Colors.blue),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title:  Text(
                    AppLocalizations.of(context)?.both ?? 'Both'),
                subtitle:  Text(
                    AppLocalizations.of(context)?.send_the_notification_to_both_email_address ??
                        'Send the notification to both email addresses'),
                trailing: const Icon(Icons.check, color: Colors.blue),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: EmailIdPreferenceWidget(),
  ));
}
