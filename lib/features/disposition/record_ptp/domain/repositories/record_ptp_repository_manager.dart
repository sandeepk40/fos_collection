import "package:network/repository/models/result.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../entities/consumed_limit_entity.dart";
import "../entities/customer_traceable_entity.dart";
import "../entities/linked_loan_account_details_entity.dart";
import "../entities/record_ptp_entity.dart";
import "../../data/model/record_ptp_response_model.dart";
import "../entities/supervisor_visit_entity.dart";

abstract class RecordPtpRepositoryManager {
  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpEntity? recordPtpEntity});

  Future<Result<SuperVisorVisitEntity>> getSuperVisorVisitDetails(
      {String? hpaNumber,
      String? srVisitReqStat,
      String? srVisitStatusDspDate,
      String? srVisitStatusExpDate});

  Future<Result<CustomerTraceableEntity>> getCustomerTraceableDetails(
      {String? hpaNumber, String? dispositionType, String? contactMode});

  Future<Result<void>> offlineRestriction();

  Future<bool> checkOnline();

  Future<bool> addAddressAllocatedAccountDb(
      String hpaNumber, List<AddressEntity>? addressEntity);

  Future<Result<ConsumedLimitEntity>> getConsumedLimit(
      {required String clusterId, required String receiptDate, String? amount});

  Future<Result<LinkedLoanAccountDetailsEntity>> checkLinkedLoan(
      {String? clusterId, String? userIds});

  int getLinkedLoanCountFromDB({String? hpaNumber, String? clusterId});
}
