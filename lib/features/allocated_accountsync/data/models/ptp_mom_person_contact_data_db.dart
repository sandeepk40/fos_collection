import "package:realm/realm.dart";
part "ptp_mom_person_contact_data_db.g.dart";

@RealmModel()
class _PersonContactDataDB {
  @PrimaryKey()
  late String id;

  late String name;
}
