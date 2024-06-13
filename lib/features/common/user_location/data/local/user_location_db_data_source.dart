import "package:database/collection/user_location/tables/user_location_data.dart";
import "package:database/collection/user_location/user_location_db_source_impl.dart";

import "../../../../../core/constants/app_constants.dart";

abstract class UserLocationDbDataSource {
  Future<bool> storeUserLocationData(
      {required double latitude,
      required double longitude,
      required DateTime currentDate});
}

class UserLocationDbDataSourceImpl extends UserLocationDbDataSource {
  late UserLocationDataDBSource _userLocationDataDBSource;
  UserLocationDbDataSourceImpl(
      {UserLocationDataDBSource? userLocationDataDBSource}) {
    _userLocationDataDBSource = userLocationDataDBSource ??
        UserLocationDataDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<bool> storeUserLocationData(
      {required double latitude,
      required double longitude,
      required DateTime currentDate}) async {
    //NOTE: Requirement changes as per COL-2150 so we need drop this method.
    return true;
    // return _userLocationDataDBSource.storeUserLocationData(UserLocationData(
    //     dateTime: currentDate, latitude: latitude, longitude: longitude));
  }
}
