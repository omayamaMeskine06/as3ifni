import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:as3ifni/core/models/return_result.dart';
import 'package:as3ifni/features/contacts/data/models/contact.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

// State is a plain Map (same pattern as the other Cubits):
//   'status'  -> 'idle' | 'sending' | 'sent' | 'failed'
//   'message' -> the last error text (already translated)
class SosCubit extends Cubit<Map<String, dynamic>> {
  SosCubit() : super({'status': 'idle', 'message': ''});

  void reset() => emit({'status': 'idle', 'message': ''});

  ReturnResult _fail(String message) {
    emit({'status': 'failed', 'message': message});
    return ReturnResult(state: false, message: message);
  }

  // Builds the emergency message and opens the phone's SMS app.
  // No internet is needed: the SMS app does the sending.
  Future<ReturnResult> prepareEmergencySms({
    required List<Contact> contacts,
    required Position? position,
    required AppLocalizations l10n,
  }) async {
    if (state['status'] == 'sending') {
      return ReturnResult(state: false, message: '');
    }

    if (contacts.isEmpty) {
      return _fail(l10n.sos_noTrustedContacts);
    }

    final recipients = contacts
        .map((contact) => contact.phone)
        .where((phone) => phone.isNotEmpty)
        .toList();

    if (recipients.isEmpty) {
      return _fail(l10n.sos_noValidNumbers);
    }

    emit({'status': 'sending', 'message': ''});

    try {
      final message = StringBuffer(l10n.sos_emergencySmsMessage);

      if (position != null) {
        final mapsLink =
            'https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}';
        message.write('\n\n${l10n.sos_currentLocation}\n$mapsLink');
      } else {
        message.write('\n\n${l10n.sos_locationUnavailable}');
      }

      final smsUri = Uri(
        scheme: 'sms',
        path: recipients.join(','),
        query: 'body=${Uri.encodeComponent(message.toString())}',
      );

      final opened = await launchUrl(
        smsUri,
        mode: LaunchMode.externalApplication,
      );

      if (!opened) {
        return _fail(l10n.sos_smsOpenFailed);
      }

      emit({'status': 'sent', 'message': ''});
      return ReturnResult(state: true, message: l10n.sos_smsOpened);
    } catch (_) {
      return _fail(l10n.sos_smsError);
    }
  }
}