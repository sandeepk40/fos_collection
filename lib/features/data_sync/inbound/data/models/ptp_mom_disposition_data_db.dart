import "package:realm/realm.dart";
part "ptp_mom_disposition_data_db.g.dart";

@RealmModel()
class _PTPMOMDispositionDataDB {
  @PrimaryKey()
  late String id;

  late String name;
  late String actionCode;
  late List<_PTPMOMSubDispositionDataDB> subDispositionData;
}

@RealmModel()
class _PTPMOMSubDispositionDataDB {
  @PrimaryKey()
  late String id;
  late String name;
  late String actionCode;
  late String contactMode;
  late int autoFollowupDays;
  late bool autoFollowupUnpaid;
  late bool autoFollowupMonthEnd;
  late bool enableSupervisorFlag;
}
