import "../../../../../core/collection_enums.dart";
import "../../../unbatched_deposition/data/model/deposition_response_model.dart";
import "../../../unbatched_deposition/domain/entities/deposition_entity.dart";
import "../../domain/entities/bank_branch_ack_pis_entity.dart";
import "../../domain/entities/mapped_bank_detail_entity.dart";
import "../../../pis_details/data/model/pis_details_response_model.dart";
import "../../../pis_details/domain/entities/pis_details_entity.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class DepositionEntityMapper {
  static DepositionEntity mapDepositionListEntity(
      DepositionData? depositionData) {
    return DepositionEntity(
        rejectedPisDetailsEntity: PISDetailsEntity(
          placeOfDeposit: depositionData?.rejectedPis?.placeOfDeposit,
          pisCreationDate: depositionData?.rejectedPis?.pisCreationDate,
          payInSlipNo: depositionData?.rejectedPis?.payInSlipNo,
          imgSlip: depositionData?.rejectedPis?.imgSlip,
          imgSlipName: depositionData?.rejectedPis?.imgSlipName,
          totalAmount: depositionData?.rejectedPis?.totalAmount,
          paymentMode: depositionData?.rejectedPis?.paymentMode,
          status: depositionData?.rejectedPis?.status,
          reason: depositionData?.rejectedPis?.reason,
          reasonType: depositionData?.rejectedPis?.reasonType,
          receiptDataEntity: depositionData?.rejectedPis?.receiptDetails
              ?.map((e) => ReceiptDataEntity(
                  accountType: e.accountType,
                  receiptDate: e.receiptDate,
                  customerName: e.customerName,
                  branch: e.branch,
                  receiptAmount: e.receiptAmount,
                  receiptNo: e.receiptNo,
                  hpaNo: e.hpaNo))
              .toList(),
          listBankBranchAckPisEntity:
              depositionData?.rejectedPis?.bankDetailsWithAckSlipModel
                  ?.map(
                    (e) => BankBranchAckPisEntity(
                        acknowledgementSlipName: e.acknowledgementSlipName,
                        acknowledgementSlip: e.acknowledgementSlip,
                        selectedMappedBankDetailEntity: MappedBankDetailEntity(
                            branchKey: e.bankCode,
                            branchName: e.bankName,
                            tcCode: e.tcCode)),
                  )
                  .toList(),
        ),
        unBatchedPaymentEntity:
            mapUnBatchedPaymentEntity(depositionData?.unbatchedPayments));
  }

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

  static UnBatchedPaymentEntity mapUnBatchedPaymentEntity(
      UnbatchedDepositionData? unBatchedPayments) {
    return UnBatchedPaymentEntity(
      selectedFilterType: DepositionChipFilterType.cash,
      cashListDetails: unBatchedPayments?.cashOnlineList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: unBatchedPayments?.cashOnlineList
                  ?.map((e) => ReceiptDataEntity(
                      receiptNo: e.receiptNo,
                      branch: e.branch,
                      hpaNo: e.hpaNo,
                      customerName: e.customerName,
                      receiptAmount: e.receiptAmount,
                      accountType: e.accountType,
                      receiptDate: e.receiptDate,
                      errorReportedDate: e.errorReportedDate,
                      hasError: e.hasError))
                  .toList(),
              totalAmount: unBatchedPayments?.totalOnlineCashAmount,
              totalReceipts: unBatchedPayments?.totalOnlineCashReceipts)
          : null,
      cashOfflineListDetails: unBatchedPayments?.cashOfflineList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: unBatchedPayments?.cashOfflineList
                  ?.map((e) => ReceiptDataEntity(
                      receiptNo: e.receiptNo,
                      branch: e.branch,
                      hpaNo: e.hpaNo,
                      customerName: e.customerName,
                      receiptAmount: e.receiptAmount,
                      accountType: e.accountType,
                      receiptDate: e.receiptDate,
                      errorReportedDate: e.errorReportedDate,
                      hasError: e.hasError))
                  .toList(),
              totalAmount: unBatchedPayments?.totalOfflineCashAmount,
              totalReceipts: unBatchedPayments?.totalOfflineCashReceipts)
          : null,
      dDListDetails: unBatchedPayments?.dDList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: unBatchedPayments?.dDList
                  ?.map(
                    (e) => ReceiptDataEntity(
                        receiptNo: e.receiptNo,
                        branch: e.branch,
                        hpaNo: e.hpaNo,
                        customerName: e.customerName,
                        receiptAmount: e.receiptAmount,
                        accountType: e.accountType,
                        receiptDate: e.receiptDate,
                        errorReportedDate: e.errorReportedDate,
                        hasError: e.hasError),
                  )
                  .toList(),
              totalAmount: unBatchedPayments?.totalDDAmount,
              totalReceipts: unBatchedPayments?.totalDDReceipts)
          : null,
      chequeListDetails: unBatchedPayments?.chequeList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: unBatchedPayments?.chequeList
                  ?.map(
                    (e) => ReceiptDataEntity(
                        receiptNo: e.receiptNo,
                        branch: e.branch,
                        hpaNo: e.hpaNo,
                        customerName: e.customerName,
                        receiptAmount: e.receiptAmount,
                        receiptDate: e.receiptDate,
                        accountType: e.accountType,
                        errorReportedDate: e.errorReportedDate,
                        hasError: e.hasError),
                  )
                  .toList(),
              totalAmount: unBatchedPayments?.totalChequeAmount,
              totalReceipts: unBatchedPayments?.totalChequeReceipts)
          : null,
    );
  }
}
