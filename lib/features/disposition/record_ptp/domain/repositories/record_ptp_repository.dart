import "package:network/repository/models/result.dart";
import "../entities/customer_traceable_entity.dart";
import "../entities/media_upload_entity.dart";
import "../entities/media_upload_request_entity.dart";
import "../entities/record_ptp_entity.dart";
import "../../data/model/record_ptp_response_model.dart";
import "../entities/supervisor_visit_entity.dart";

abstract class RecordPtpRepository {
  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpEntity? recordPtpEntity});
  Future<Result<SuperVisorVisitEntity>> getSuperVisorVisitDetails(
      {String? hpaNumber});
  Future<Result<CustomerTraceableEntity>> getCustomerTraceableDetails(
      {String? hpaNumber, String? dispositionType, String? contactMode});
  Future<Result<void>> offlineRestriction();
  Future<bool> checkOnline();
  Future<Result<MediaUploadEntity>> getMediaUploadDetails(
      {MediaUploadRequestEntity? mediaUploadRequestEntity});
}
