import "../../domain/entities/bank_branch_ack_pis_entity.dart";
import "../../domain/entities/mapped_bank_detail_entity.dart";
import "../../../pis_details/data/model/pis_details_response_model.dart";
import "../../../pis_details/domain/entities/pis_details_entity.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class DepositionEntityMapper {
  static PISDetailsEntity mapPISDetailsEntity(PISData? pisDetailsData) {
    return PISDetailsEntity(
      placeOfDeposit: pisDetailsData?.placeOfDeposit,
      pisCreationDate: pisDetailsData?.pisCreationDate,
      payInSlipNo: pisDetailsData?.payInSlipNo,
      imgSlip: pisDetailsData?.imgSlip,
      imgSlipName: pisDetailsData?.imgSlipName,
      totalAmount: pisDetailsData?.totalAmount,
      paymentMode: pisDetailsData?.paymentMode,
      status: pisDetailsData?.status,
      reason: pisDetailsData?.reason,
      reasonType: pisDetailsData?.reasonType,
      branchName: pisDetailsData?.branchName,
      branchCode: pisDetailsData?.branchCode,
      isCashCollectedOffline: pisDetailsData?.isCashCollectedOffline,
      receiptDataEntity: pisDetailsData?.receiptDetails
          ?.map((e) => ReceiptDataEntity(
              accountType: e.accountType,
              receiptDate: e.receiptDate,
              customerName: e.customerName,
              branch: e.branch,
              receiptAmount: e.receiptAmount,
              receiptNo: e.receiptNo,
              hpaNo: e.hpaNo,
              status: e.status))
          .toList(),
      listBankBranchAckPisEntity: pisDetailsData?.bankDetailsWithAckSlipModel
          ?.map(
            (e) => BankBranchAckPisEntity(
              acknowledgementSlip: e.acknowledgementSlip,
              acknowledgementSlipName: e.acknowledgementSlipName,
              selectedMappedBankDetailEntity: MappedBankDetailEntity(
                  branchKey: e.bankCode,
                  branchName: e.bankName,
                  tcCode: e.tcCode),
            ),
          )
          .toList(),
    );
  }
}
