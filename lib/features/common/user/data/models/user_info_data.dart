import "package:realm/realm.dart";
part "user_info_data.g.dart";
@RealmModel()
class _UserInfoData {
  @PrimaryKey()
  late String empCode;
  late String name;
  late String designationCode;
  late String branchCode;
  late String emailId;
  late String mobileNo;
  late String reportingTo;
  late String userRole;
}
