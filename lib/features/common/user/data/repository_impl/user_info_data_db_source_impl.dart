import "package:realm/realm.dart";

import "../../../../../core/constants/app_constants.dart";
import "../models/user_info_data_db.dart";

abstract class UserInfoDataDBSource {
  bool storeUserInfoData(UserInfoDataDB userInfoDataDB);

  UserInfoDataDB getAUserInfoDataDB();
}

class UserInfoDataDBSourceImpl implements UserInfoDataDBSource {
  late Realm realm;

  UserInfoDataDBSourceImpl({Realm? realm}) {
    this.realm = realm ??
        Realm(Configuration.local(
          [
            UserInfoDataDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }
  @override
  bool storeUserInfoData(UserInfoDataDB userInfoDataDB) {
    try {
      realm.writeAsync(() {
        realm.add(userInfoDataDB, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  UserInfoDataDB getAUserInfoDataDB() {
    var userInfoData = realm.all<UserInfoDataDB>().single;
    return userInfoData;
  }
}
