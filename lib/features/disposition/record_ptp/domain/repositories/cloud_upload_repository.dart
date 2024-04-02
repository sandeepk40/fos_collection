import "package:network/repository/models/result.dart";

import "../entities/record_ptp_entity.dart";

abstract class CloudUploadRepository {
  Future<Result> uploadMediaToS3(RecordPtpEntity recordPtpMomEntity);
}
