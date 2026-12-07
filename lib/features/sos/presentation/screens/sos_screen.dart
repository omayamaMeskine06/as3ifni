
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/features/emergency/presentation/widgets/emergency_numbers_section.dart';

import 'package:as3ifni/features/sos/presentation/widgets/sos_hero.dart';
import 'package:as3ifni/features/sos/presentation/widgets/sos_status_card.dart';
import 'package:as3ifni/features/sos/presentation/widgets/sos_emergency_helper_header.dart';

import 'package:as3ifni/core/services/location_service.dart';
import 'package:as3ifni/features/contacts/data/contacts_service.dart';
import 'package:as3ifni/features/contacts/data/models/contact.dart';

class SOSScreen extends StatefulWidget {
  const SOSScreen({super.key});

  @override
  State<SOSScreen> createState() => _SOSScreenState();
}

class _SOSScreenState extends State<SOSScreen>
    with WidgetsBindingObserver {
  static const Color background = Color(0xFFF6F7FB);

  final LocationService _locationService = LocationService();
  final ContactsService _contactsService = ContactsService();

  LocationResult? _locationResult;
  bool _isLoadingLocation = true;
  bool _waitingForSettings = false;

  List<Contact> _contacts = [];
  bool _isLoadingContacts = true;

  bool _isOpeningSms = false;
  String _smsStatus = 'Tap to prepare emergency SMS';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    _retrieveLocation();
    _loadContacts();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _waitingForSettings) {
      _waitingForSettings = false;
      _retrieveLocation();
    }
  }

  Future<void> _loadContacts() async {
    try {
      final contacts = await _contactsService.getContacts();

      if (!mounted) return;

      setState(() {
        _contacts = contacts;
        _isLoadingContacts = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _contacts = [];
        _isLoadingContacts = false;
      });
    }
  }

  Future<void> _retrieveLocation() async {
    if (!mounted) return;

    setState(() {
      _isLoadingLocation = true;
    });

    final result = await _locationService.getCurrentLocation();

    if (!mounted) return;

    setState(() {
      _locationResult = result;
      _isLoadingLocation = false;
    });
  }

  Future<void> _handleLocationAction() async {
    final status = _locationResult?.status;

    switch (status) {
      case LocationStatus.serviceDisabled:
        _waitingForSettings = true;
        final opened = await Geolocator.openLocationSettings();

        if (!opened && mounted) {
          _waitingForSettings = false;
        }
        break;

      case LocationStatus.permissionDeniedForever:
        _waitingForSettings = true;
        final opened = await Geolocator.openAppSettings();

        if (!opened && mounted) {
          _waitingForSettings = false;
        }
        break;

      case LocationStatus.permissionDenied:
      case LocationStatus.failed:
        await _retrieveLocation();
        break;

      case LocationStatus.success:
      case null:
        break;
    }
  }

  String _getLocationStatus(AppLocalizations l10n) {
    if (_isLoadingLocation) {
      return l10n.sos_locationRetrieving;
    }

    final result = _locationResult;

    if (result == null) {
      return l10n.sos_locationFailed;
    }

    switch (result.status) {
      case LocationStatus.success:
        final accuracy = result.position!.accuracy.round();
        return l10n.sos_locationRetrieved(accuracy.toString());

      case LocationStatus.serviceDisabled:
        return l10n.sos_locationServiceDisabled;

      case LocationStatus.permissionDenied:
        return l10n.sos_locationPermissionDenied;

      case LocationStatus.permissionDeniedForever:
        return l10n.sos_locationPermissionDeniedForever;

      case LocationStatus.failed:
        return l10n.sos_locationFailed;
    }
  }

  String? _getLocationActionLabel(AppLocalizations l10n) {
    if (_isLoadingLocation || _locationResult == null) {
      return null;
    }

    switch (_locationResult!.status) {
      case LocationStatus.success:
        return null;

      case LocationStatus.serviceDisabled:
        return l10n.sos_openLocationSettings;

      case LocationStatus.permissionDeniedForever:
        return l10n.sos_openAppSettings;

      case LocationStatus.permissionDenied:
      case LocationStatus.failed:
        return l10n.sos_retryLocation;
    }
  }

  String _getContactsStatus() {
    if (_isLoadingContacts) {
      return 'Loading contacts...';
    }

    if (_contacts.isEmpty) {
      return 'No contacts saved';
    }

    return '${_contacts.length} contact${_contacts.length == 1 ? '' : 's'} ready';
  }

  Future<void> _prepareEmergencySms() async {
    if (_isOpeningSms) return;

    if (_isLoadingContacts) {
      _showMessage('Please wait while contacts are loading.');
      return;
    }

    if (_contacts.isEmpty) {
      _showMessage('No trusted contacts saved. Add contacts first.');
      return;
    }

    setState(() {
      _isOpeningSms = true;
    });

    try {
      final recipients = _contacts
          .map((contact) => contact.phone)
          .where((phone) => phone.isNotEmpty)
          .toList();

      if (recipients.isEmpty) {
        _showMessage('No valid phone numbers found.');
        return;
      }

      final position = _locationResult?.status == LocationStatus.success
          ? _locationResult!.position
          : null;

      final message = StringBuffer(
        'EMERGENCY! I need help. Please contact me as soon as possible.',
      );

      if (position != null) {
        final mapsLink =
            'https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}';

        message.write('\n\nMy current location:\n$mapsLink');
      } else {
        message.write('\n\nMy current location is unavailable.');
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

      if (!mounted) return;

      if (opened) {
        setState(() {
          _smsStatus = 'SMS composer opened - review and send';
        });
      } else {
        _showMessage('Could not open the messaging app.');
      }
    } catch (_) {
      if (mounted) {
        _showMessage('Something went wrong while preparing the SMS.');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isOpeningSms = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            const AppTopBar(
              title: 'Emergency Status',
            ),

            const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFE9EAF2),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 16),

                    const SosHero(),

                    const SizedBox(height: 22),

                    SosStatusCard(
                      locationSubtitle: _getLocationStatus(l10n),
                      locationActionLabel:
                          _getLocationActionLabel(l10n),
                      onLocationAction: _handleLocationAction,
                      contactsSubtitle: _getContactsStatus(),
                      smsSubtitle: _isOpeningSms
                          ? 'Preparing SMS...'
                          : _smsStatus,
                      onSmsTap: _prepareEmergencySms,
                    ),

                    const SizedBox(height: 24),

                    const SosEmergencyHelpHeader(),

                    const SizedBox(height: 14),

                    const EmergencyNumbersSection(),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
