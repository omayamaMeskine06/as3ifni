import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:as3ifni/features/first_aid/data/first_aid_data.dart';

// State is a plain Map (same pattern as the other Cubits):
//   'status'  -> 'loading' | 'done' | 'error'
//   'data'    -> {
//       'location'      : 'granted' | 'denied' | 'deniedForever' | 'serviceOff',
//       'offlineGuides' : how many first-aid guides work offline
//     }
//   'message' -> unused (the screens show translated texts)
class SettingsCubit extends Cubit<Map<String, dynamic>> {
  SettingsCubit()
      : super({
          'status': 'loading',
          'data': <String, dynamic>{
            'location': 'denied',
            // The guides are bundled in the app, so all of them work offline.
            // This is the same list FirstAidCubit filters.
            'offlineGuides': firstAidGuides.length,
          },
          'message': '',
        }) {
    checkPermissions();
  }

  Map<String, dynamic> get _data =>
      Map<String, dynamic>.from(state['data'] as Map);

  // Reads the current phone permissions. Call it again when the user
  // comes back from the system settings.
  Future<void> checkPermissions() async {
    try {
      final serviceOn = await Geolocator.isLocationServiceEnabled();
      final permission = await Geolocator.checkPermission();

      String result;
      if (permission == LocationPermission.deniedForever) {
        result = 'deniedForever';
      } else if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        result = 'denied';
      } else if (!serviceOn) {
        result = 'serviceOff';
      } else {
        result = 'granted';
      }

      emit({
        'status': 'done',
        'data': {..._data, 'location': result},
        'message': '',
      });
    } catch (_) {
      emit({'status': 'error', 'data': _data, 'message': ''});
    }
  }

  // Asks the system for permission, then reads the result again.
  Future<void> requestLocation() async {
    await Geolocator.requestPermission();
    await checkPermissions();
  }

  Future<void> openAppSettings() => Geolocator.openAppSettings();

  Future<void> openLocationSettings() => Geolocator.openLocationSettings();
}