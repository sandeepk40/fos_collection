import "package:database/collection/user_location/tables/user_location_data.dart";
import "package:database/collection/user_location/user_location_db_source_impl.dart";

import "../../../../../core/constants/app_constants.dart";

abstract class UserLocationDbDataSource {
  UserLocationData? getUserLocationData();
  Future<bool> storeUserLocationData(
      {required double latitude,
      required double longitude,
      required DateTime currentDate});
  Future<bool> clearLandingPageDB();
}

class UserLocationDbDataSourceImpl extends UserLocationDbDataSource {
  late UserLocationDataDBSource _userLocationDataDBSource;
  UserLocationDbDataSourceImpl(
      {UserLocationDataDBSource? userLocationDataDBSource}) {
    _userLocationDataDBSource = userLocationDataDBSource ??
        UserLocationDataDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  UserLocationData? getUserLocationData() {
    return _userLocationDataDBSource.getUserLocationData();
  }

  @override
  Future<bool> storeUserLocationData(
      {required double latitude,
      required double longitude,
      required DateTime currentDate}) async {
    return _userLocationDataDBSource.storeUserLocationData(UserLocationData(
        dateTime: currentDate, latitude: latitude, longitude: longitude));
    ;
  }

  @override
  Future<bool> clearLandingPageDB() {
    return _userLocationDataDBSource.clearLandingPageDB();
  }
}
