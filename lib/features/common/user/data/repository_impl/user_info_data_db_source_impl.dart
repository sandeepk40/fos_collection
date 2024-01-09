import "package:realm/realm.dart";

import "../../../../../core/constants/app_constants.dart";
import "../models/user_info_data.dart";

abstract class UserInfoDataDBSource {
  Future<bool> storeUserInfoData(UserInfoData userInfoDataDB);

  UserInfoData? getUserInfoData();
}

class UserInfoDataDBSourceImpl implements UserInfoDataDBSource {
  late Realm realm;

  UserInfoDataDBSourceImpl({int? buildNumber, Realm? realm}) {
    this.realm = realm ??
        Realm(Configuration.local(
          [
            UserInfoData.schema,
          ],
          schemaVersion: buildNumber ?? databaseSchemaVersion,
        ));
  }
  @override
  Future<bool> storeUserInfoData(UserInfoData userInfoDataDB) async{
    try {
      await realm.writeAsync(() {
        realm.add(userInfoDataDB, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  UserInfoData? getUserInfoData() {
    try{
      var userInfoData = realm.all<UserInfoData>().first;
      return userInfoData;
    }catch(err){
      return null;
    }

  }
}
