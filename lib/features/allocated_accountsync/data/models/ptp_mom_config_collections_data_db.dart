
import "package:realm/realm.dart";
part "ptp_mom_config_collections_data_db.g.dart";

@RealmModel()
class _PTPMOMConfigCollectionsDataDB {
  @PrimaryKey()
  late String id;

  late List<_ConfigurationsResponseListDataDB>? configListData;
}
@RealmModel()
class _ConfigurationsResponseListDataDB {
  @PrimaryKey()
  late String id;

  late String configName;
  late List<String>? configValues;
}
