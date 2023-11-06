import "package:realm/realm.dart";

part "allocated_accounts_filters_db.g.dart";

@RealmModel()
class _AllocatedAccountsFilterDB {
  @PrimaryKey()
  late String type;

  late List<String> values;
  late String typeDisplayName;
  late bool multiSelect;
  late int displayOrder;
}