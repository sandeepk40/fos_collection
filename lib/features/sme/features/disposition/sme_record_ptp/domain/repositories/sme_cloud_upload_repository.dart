import "package:network/repository/models/result.dart";

import "../../../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";

abstract class SmeCloudUploadRepository {
  Future<Result> uploadMediaToSmeDms(RecordPtpEntity recordPtpMomEntity);
}
