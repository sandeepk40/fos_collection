import "dart:convert";
import "dart:developer" as developer;

import "package:firebase_core/firebase_core.dart";
import "package:firebase_remote_config/firebase_remote_config.dart";
import "package:fos_collection/features/common/services/remote_config/remote_config_interface.dart";



class RemoteConfigManager extends RemoteConfigInterface {
  static late FirebaseRemoteConfig _remoteConfig;
  static late final Map<String, dynamic> _remoteConfigDetails = <String, dynamic>{};
  static late FirebaseOptions _firebaseOptions;

  Future<void> _init() async {
    if (Firebase.apps.isEmpty) {
      // Firebase will be initialised if it empty
      (_firebaseOptions != null)
          ? await Firebase.initializeApp(options: _firebaseOptions)
          : await Firebase.initializeApp();
    }
    _remoteConfig = FirebaseRemoteConfig.instance;
    await _remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(minutes: 1),
      minimumFetchInterval: const Duration(hours: 12),
    ));
    await _remoteConfig.ensureInitialized();
    await _remoteConfig.fetchAndActivate();
    _fetchInitialDetails();
  }

  RemoteConfigManager._() {
    _init();
  }

  static final instance = RemoteConfigManager._();

  factory RemoteConfigManager({FirebaseOptions? options}) {
    (options != null) ? _firebaseOptions = options : null;
    return instance;
  }

  void _setRemoteConfigValues(remoteObjects) {
    for (var element in remoteObjects.keys) {
      dynamic value;
      try {
        value = json
            .decode((remoteObjects[element] as RemoteConfigValue).asString());
      } catch (e) {
        value = (remoteObjects[element] as RemoteConfigValue).asString();
      }
      _remoteConfigDetails[element] = value;
    }
  }

  void _fetchInitialDetails() {
    final remoteObjects = _remoteConfig.getAll();
    if (remoteObjects.isEmpty) {
      refresh();
    } else {
      _setRemoteConfigValues(remoteObjects);
    }
  }

  /// Gets the value for a given key
  ///
  /// Returns the value of the key if exist and  "null" if the key does not exist.
  @override
  dynamic get(String key) {
    return _remoteConfigDetails[key];
  }

  /// Returns a Map of all Remote Config parameters.
  @override
  Map<String, dynamic> getAll() {
    return _remoteConfigDetails;
  }

  /// Performs a fetch and activate operation and refresh the remote config details
  ///
  /// Returns a [bool] that is true if the config parameters
  /// were activated. Returns a [bool] that is false if the
  /// config parameters were already activated.
  ///
  ///  throws [FirebaseException] or [Exception] for any errors/exception
  Future<void> refresh() async {
    int numberOfRetries = 0;
    while (numberOfRetries <= 3) {
      try {
        await _remoteConfig.ensureInitialized();
        bool isRefreshed = await _remoteConfig.fetchAndActivate();
        if (isRefreshed) {
          final remoteObjectsRefresh = _remoteConfig.getAll();
          _remoteConfigDetails.clear();
          _setRemoteConfigValues(remoteObjectsRefresh);
          break;
        }
        numberOfRetries += 1;
      } on FirebaseException catch (e, st) {
        developer.log(
          'Unable to initialize Firebase Remote Config',
          error: e,
          stackTrace: st,
        );
        break;
      }
    }

  }
}
