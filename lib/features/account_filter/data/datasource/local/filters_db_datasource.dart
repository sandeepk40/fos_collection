// import 'package:fos_collection/core/utils/realm_helper.dart';

import '../../model/master_filter_response_model.dart';

abstract class FiltersDbDataSource {
  void saveFilterMap(List<FilterData>? filterData);
  List<FilterData>? fetchFilterMap();
}

class FiltersDbDataSourceImpl extends FiltersDbDataSource {
   //late Realm realm;

   /*FiltersDbDataSourceImpl([Realm? realmObject]) {
     //realm = realmObject ?? RealmHelper().openRealm();
    }*/

  @override
  List<FilterData>? fetchFilterMap() {
    // TODO: implement fetchFilterMap
    throw UnimplementedError();
  }

  @override
  void saveFilterMap(List<FilterData>? filterData) {

  }
}
