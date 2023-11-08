import "package:realm/realm.dart";
part "ptp_mom_disposition_data_db.g.dart";
//part "ptp_mom_person_contact_data_db.g.dart";
//part "ptp_mom_vehicle_with_data_db.g.dart";

@RealmModel()
class _PTPMOMDispositionDataDB {
  @PrimaryKey()
  late String id;

  late String name;
  late List<_PTPMOMSubDispositionDataDB> subDispositionData;
}

@RealmModel()
class _PTPMOMSubDispositionDataDB {
  @PrimaryKey()
  late String id;

  late String name;
  late String contactMode;
}

/*
@RealmModel()
class _PersonContactDataDB {
  @PrimaryKey()
  late String id;

  late String name;
}

@RealmModel()
class _vehicleWithDataDB {
  @PrimaryKey()
  late String id;

  late String name;
}
*/
