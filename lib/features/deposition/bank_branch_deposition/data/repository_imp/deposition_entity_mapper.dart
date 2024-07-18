import "../../../../../core/collection_enums.dart";
import "../../../unbatched_deposition/data/model/deposition_response_model.dart";
import "../../../unbatched_deposition/domain/entities/deposition_entity.dart";
import "../../domain/entities/bank_branch_ack_pis_entity.dart";
import "../../../pis_details/data/model/pis_details_response_model.dart";
import "../../../pis_details/domain/entities/pis_details_entity.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../domain/entities/mapped_bank_detail_entity.dart";

class DepositionEntityMapper {
  static DepositionEntity mapDepositionListEntity(
      DepositionData? depositionData) {
    return DepositionEntity(
        rejectedPisDetailsEntity: PISDetailsEntity(
          placeOfDeposit: depositionData?.rejectedPis?.placeOfDeposit,
          pisCreationDate: depositionData?.rejectedPis?.pisCreationDate,
          payInSlipNo: depositionData?.rejectedPis?.payInSlipNo,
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
          branchName: depositionData?.rejectedPis?.branchName,
          branchCode: depositionData?.rejectedPis?.branchCode,
          tcCode: depositionData?.rejectedPis?.tcCode,
          noOfRejectedPIS: depositionData?.rejectedPis?.noOfRejectedPIS,
          bankDetailEntity: MappedBankDetailEntity(
              branchKey: depositionData?.rejectedPis?.branchCode,
              branchName: depositionData?.rejectedPis?.branchName,
              tcCode: depositionData?.rejectedPis?.tcCode),
          listAckPisEntity: depositionData?.rejectedPis?.ackSlipModel
              ?.map(
                (e) => AckPisEntity(
                    acknowledgementSlipName: e.acknowledgementSlipName,
                    acknowledgementSlip: e.acknowledgementSlip,
                    ackIndex: e.ackIndex),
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
      totalAmount: pisDetailsData?.totalAmount,
      paymentMode: pisDetailsData?.paymentMode,
      status: pisDetailsData?.status,
      reason: pisDetailsData?.reason,
      reasonType: pisDetailsData?.reasonType,
      branchName: pisDetailsData?.branchName,
      branchCode: pisDetailsData?.branchCode,
      tcCode: pisDetailsData?.tcCode,
      noOfRejectedPIS: pisDetailsData?.noOfRejectedPIS,
      bankDetailEntity: MappedBankDetailEntity(
          branchKey: pisDetailsData?.branchCode,
          branchName: pisDetailsData?.branchName,
          tcCode: pisDetailsData?.tcCode),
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
      listAckPisEntity: pisDetailsData?.ackSlipModel
          ?.map(
            (e) => AckPisEntity(
                acknowledgementSlip: e.acknowledgementSlip,
                acknowledgementSlipName: e.acknowledgementSlipName,
                ackIndex: e.ackIndex),
          )
          .toList(),
    );
  }

  static UnBatchedPaymentEntity mapUnBatchedPaymentEntity(
      UnbatchedDepositionData? unBatchedPayments) {
    UnBatchedPaymentTypeEntity? cashListDetails =
        unBatchedPayments?.cashOnlineList != null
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
            : null;

    UnBatchedPaymentTypeEntity? cashOfflineListDetails =
        unBatchedPayments?.cashOfflineList != null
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
            : null;

    UnBatchedPaymentTypeEntity? dDListDetails =
        unBatchedPayments?.dDList != null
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
            : null;

    UnBatchedPaymentTypeEntity? chequeListDetails =
        unBatchedPayments?.chequeList != null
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
            : null;
    return UnBatchedPaymentEntity(
        selectedFilterType: DepositionChipFilterType.cash,
        cashListDetails: cashListDetails,
        cashOfflineListDetails: cashOfflineListDetails,
        dDListDetails: dDListDetails,
        chequeListDetails: chequeListDetails,
        receiptsWithErrorDetails: _getReceiptsWithError(cashListDetails,
            cashOfflineListDetails, dDListDetails, chequeListDetails));
  }

  static UnBatchedPaymentTypeEntity? _getReceiptsWithError(cashListDetails,
      cashOfflineListDetails, dDListDetails, chequeListDetails) {
    Map<DepositionChipFilterType, List<ReceiptDataEntity>>? receiptsWithError =
        {};

    List<ReceiptDataEntity> cashList = _getReceiptsWithErrorSortedList([
      ...?cashListDetails?.paymentTypeList,
      ...?cashOfflineListDetails?.paymentTypeList,
    ]);
    List<ReceiptDataEntity> chequeList =
        _getReceiptsWithErrorSortedList(chequeListDetails?.paymentTypeList);
    List<ReceiptDataEntity> ddList =
        _getReceiptsWithErrorSortedList(dDListDetails?.paymentTypeList);
    if (cashList.isNotEmpty) {
      receiptsWithError[DepositionChipFilterType.cash] = cashList;
    }
    if (chequeList.isNotEmpty) {
      receiptsWithError[DepositionChipFilterType.cheque] = chequeList;
    }
    if (ddList.isNotEmpty) {
      receiptsWithError[DepositionChipFilterType.dD] = ddList;
    }
    return UnBatchedPaymentTypeEntity(
        receiptsWithError: receiptsWithError,
        totalReceipts: [...cashList, ...chequeList, ...ddList].length);
  }

  static List<ReceiptDataEntity> _getReceiptsWithErrorSortedList(
      List<ReceiptDataEntity>? receiptDataList) {
    List<ReceiptDataEntity>? sortedList = receiptDataList
        ?.where((element) => (element.hasError ?? false))
        .toList();
    sortedList?.sort((a, b) => DateTime.parse(a.errorReportedDate ?? "")
        .compareTo(DateTime.parse(b.errorReportedDate ?? "")));
    return sortedList ?? [];
  }
}
