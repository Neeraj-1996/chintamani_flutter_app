import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

const supportPhoneNumber = '9212132955';

Future<void> dialPhoneNumber(BuildContext context, String phoneNumber) async {
  try {
    final launched = await launchUrl(
      Uri(scheme: 'tel', path: phoneNumber),
      mode: LaunchMode.externalApplication,
    );
    if (!launched && context.mounted) {
      _showDialerError(context);
    }
  } on PlatformException {
    if (context.mounted) _showDialerError(context);
  } on MissingPluginException {
    if (context.mounted) _showDialerError(context);
  }
}

void _showDialerError(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        'Could not open the dialer. Restart the app and try again.',
      ),
    ),
  );
}
