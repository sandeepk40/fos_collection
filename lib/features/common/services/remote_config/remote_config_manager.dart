import "package:firebase_remote_config/firebase_remote_config.dart";
import "remote_config_manager_impl.dart";

abstract class RemoteConfigManager {
  static RemoteConfigManager shared =
      RemoteConfigManagerImpl(remoteConfig: FirebaseRemoteConfig.instance);

  dynamic getAll();
}
