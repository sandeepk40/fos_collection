import "package:realm/realm.dart";

part "user_info_data_db.g.dart";
@RealmModel()
class _UserInfoDataDB {
  @PrimaryKey()
  late String empCode;
  late String name;
  late String designationCode;
  late String branchCode;
  late String mailId;
  late String mobileNo;
  late String reportingTo;
  late String verticalCode;
}
