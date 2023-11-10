import "package:realm/realm.dart";
part "ptp_mom_vehicle_with_data_db.g.dart";

@RealmModel()
class _vehicleWithDataDB {
  @PrimaryKey()
  late String id;

  late String name;
}
