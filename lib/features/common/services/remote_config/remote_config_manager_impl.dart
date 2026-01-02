import "dart:convert";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_remote_config/firebase_remote_config.dart";
import "remote_config_manager.dart";

class RemoteConfigManagerImpl extends RemoteConfigManager {
  final FirebaseRemoteConfig remoteConfig;
  RemoteConfigManagerImpl({required this.remoteConfig}) {
    _initializeFirebase();
  }

  Future<void> _initializeFirebase() async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp();
    }
    await remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: Duration.zero,
      minimumFetchInterval: Duration.zero,
    ));
    await remoteConfig.ensureInitialized();
  }

  @override
  Future<Map<String, dynamic>> getAll() async {
    await remoteConfig.fetchAndActivate();

    final Map<String, dynamic> remoteConfigDetails = <String, dynamic>{};
    final remoteObjects = remoteConfig.getAll();
    for (var key in remoteObjects.keys) {
      dynamic value;
      if (["DMS_SITE_ID", "DMS_VOLUME_ID"].contains(key)) {
        value = remoteObjects[key]?.asString() ?? "1";
      } else {
        try {
          value = json.decode(remoteObjects[key]!.asString());
        } catch (e) {
          value = remoteObjects[key]!.asString();
        }
      }

      remoteConfigDetails[key] = value;
    }
    return remoteConfigDetails;
  }
}
