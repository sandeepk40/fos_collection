import "dart:convert";
import "dart:developer" as developer;
import "dart:ffi";

import "package:firebase_core/firebase_core.dart";
import "package:firebase_remote_config/firebase_remote_config.dart";
import "package:fos_collection/features/common/services/remote_config/remote_config_interface.dart";

class RemoteConfigService extends RemoteConfigInterface {
  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;
  final Map<String, dynamic> _remoteConfigDetails = <String, dynamic>{};

  RemoteConfigService({FirebaseOptions? options}) {
    _initializeFirebase(options);
  }



  Future<void> _initializeFirebase(FirebaseOptions? options) async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: options);
    }
    await _remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: Duration(seconds: 0),
      minimumFetchInterval: Duration.zero,
    ));
    await _remoteConfig.ensureInitialized();
    await _remoteConfig.fetchAndActivate();
    _updateRemoteConfigDetails();
  }

  void _updateRemoteConfigDetails() {
    final remoteObjects = _remoteConfig.getAll();
    _remoteConfigDetails.clear();
    for (var key in remoteObjects.keys) {
      dynamic value;
      try {
        value = json.decode(remoteObjects[key]!.asString());
      } catch (e) {
        value = remoteObjects[key]!.asString();
      }
      _remoteConfigDetails[key] = value;
    }
  }

  @override
  dynamic get(String key) {
    return _remoteConfigDetails[key];
  }

  @override
  Map<String, dynamic> getAll() {
    return _remoteConfigDetails;
  }
}


