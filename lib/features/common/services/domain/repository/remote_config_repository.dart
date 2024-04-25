import "package:network/repository/models/result.dart";

import "../entity/remote_config_entity.dart";

abstract class RemoteConfigRepository {
   Future<Result<bool>> storeRemoteConfigData();
   Future<RemoteConfigEntity> getRemoteConfigData();
}
