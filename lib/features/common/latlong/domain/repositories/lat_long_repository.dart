import "package:network/repository/models/result.dart";

abstract class LatLongRepository {
  Future<Result<dynamic>> fetchLatLong({required String address});
}
