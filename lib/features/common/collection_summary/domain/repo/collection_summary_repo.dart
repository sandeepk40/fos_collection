import "package:network/repository/models/result.dart";

abstract class CollectionSummaryRepo {
  Future<Result<bool>> refreshTeamsData();
}
