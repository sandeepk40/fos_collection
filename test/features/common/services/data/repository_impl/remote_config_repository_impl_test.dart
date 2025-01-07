import "package:database/collection/remote_config/remote_config_db_source_impl.dart";
import "package:database/collection/remote_config/tables/remote_config_data.dart";
import "package:fos_collection/features/common/services/data/respository_impl/remote_config_repository_impl.dart";
import "package:fos_collection/features/common/services/domain/entity/remote_config_entity.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/services/remote_config/remote_config_manager_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:flutter_test/flutter_test.dart";
import "package:realm/realm.dart";

RemoteConfigData remoteConfigData = RemoteConfigData(
  ObjectId(),
  refreshCollectionData: true,
  fosAppVersion: "",
  fosAppMaintanceMode: true,
  forceUpdateTitle: "",
  enableRootDetection: false,
  forceUpdate: false,
  maintanceTitle: "",
  offlineMode: false,
  enableDaemonApp: false,
  demonAppVersion: 2,
  cashDueDayMaxLimit: 200,
  chequeDdDueDayMaxLimit: 200,
  isAppInaccessible: false,
);

RemoteConfigEntity remoteConfigEntity = RemoteConfigEntity(
  refreshCollectionData: true,
  fosAppVersion: "",
  fosAppMaintanceMode: true,
  forceUpdateTitle: "",
  enableRootDetection: false,
  forceUpdate: false,
  maintanceTitle: "",
  offlineMode: false,
  enableDaemonApp: false,
  demonAppVersion: 2,
  cashDueDayMaxLimit: 200,
  chequeDdDueDayMaxLimit: 200,
  isAppInaccessible: false,
);

class MockRemoteConfigManagerImpl extends Mock
    implements RemoteConfigManagerImpl {
  @override
  Future<Map<String, dynamic>> getAll() async {
    return {"ForceUpdate": false, "OtpTimeOut": 1, "daemon_rsa_key": "key"};
  }
}

class MockRemoteConfigDataDBSource extends Mock
    implements RemoteConfigDataDBSource {
  @override
  RemoteConfigData? getRemoteConfigData() {
    final value = remoteConfigData;
    return value;
  }

  @override
  Future<bool> storeRemoteConfigData(
      {required RemoteConfigData remoteConfigData}) async {
    return false;
  }
}

class MockRemoteConfigDataDBSourceFail extends Mock
    implements RemoteConfigDataDBSource {
  @override
  RemoteConfigData? getRemoteConfigData() {
    return throw Exception();
  }
}

// class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {
//   @override
//   Future<void> write({
//     required String key,
//     required String? value,
//     IOSOptions? iOptions,
//     AndroidOptions? aOptions,
//     LinuxOptions? lOptions,
//     WebOptions? webOptions,
//     MacOsOptions? mOptions,
//     WindowsOptions? wOptions,
//   }) async {}
// }

// class MockSecureStorage extends Mock implements SecureStorage {
//   // final MockFlutterSecureStorage secureStorage = MockFlutterSecureStorage();
//   // MockSecureStorage();

//   @override
//   Future<void> setItem({required String key, required dynamic value}) async {
//     await FlutterSecureStorage().write(key: key, value: value);
//   }
// }

// class MockStorageFactory extends Mock implements StorageFactory {
//   static Storage getStorage({
//     required bool isSecure,
//     String? boxName,
//   }) {
//     return MockSecureStorage();
//   }
// }

// abstract class MockStorage extends Mock implements Storage {
//   @override
//   Future getItem({required String key}) {
//     return Future.value("");
//   }

//   static Storage secureManager = MockStorageFactory.getStorage(isSecure: true);
// }

void main() {
  setUpAll(() {
    registerFallbackValue(MockRemoteConfigDataDBSource());
  });

  group("Remote Config repository impl", () {
    test("getRemoteConfigData: success", () async {
      late RemoteConfigRepository remoteConfigRepository =
          RemoteConfigRepositoryImpl(
              remoteConfigManager: MockRemoteConfigManagerImpl(),
              remoteConfigDataDBSource: MockRemoteConfigDataDBSource());
      remoteConfigRepository.getRemoteConfigData();
    });

    test("getRemoteConfigData: fail ", () async {
      late RemoteConfigRepository remoteConfigRepository =
          RemoteConfigRepositoryImpl(
              remoteConfigManager: MockRemoteConfigManagerImpl(),
              remoteConfigDataDBSource: MockRemoteConfigDataDBSourceFail());
      remoteConfigRepository.getRemoteConfigData();
    });

    test("storeRemoteConfigData: success", () async {
      // when(() => MockStorage.secureManager
      //     .setItem(key: RemoteConfigConstants.kDemonRSAKey, value: "value"));

      late RemoteConfigRepository remoteConfigRepository =
          RemoteConfigRepositoryImpl(
              remoteConfigManager: MockRemoteConfigManagerImpl(),
              remoteConfigDataDBSource: MockRemoteConfigDataDBSource());
      remoteConfigRepository.storeRemoteConfigData();
    });
  });
}
