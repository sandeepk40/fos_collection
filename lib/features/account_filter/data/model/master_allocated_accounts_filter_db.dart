import 'package:realm/realm.dart';

part 'master_allocated_accounts_filter_db.g.dart';

@RealmModel()
class _MasterAllocatedAccountsFilterDB {
  @PrimaryKey()
  late String type;

  late List<String> values;
  late String typeDisplayName;
  late bool multiSelect;
  late int displayOrder;
}