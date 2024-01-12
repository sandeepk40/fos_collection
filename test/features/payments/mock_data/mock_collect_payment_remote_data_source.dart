import "dart:convert";
import "package:database/master/master_database_connector.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:dio/dio.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "package:fos_collection/features/data_sync/outbound/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/repositories/record_ptp_repository.dart";
import "package:fos_collection/features/payment/data/datasource/remote/collect_payment_api.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_res_model.dart";
import "package:fos_collection/features/payment/data/model/receipt_number_res_model.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_enum.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:fos_collection/features/payment/domain/repositories/payment_repository.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/payment_screen_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:retrofit/dio.dart";

import "../../common/testable_widget_wrapper.dart";

final collectPaymentSubmitResponse =
    json.decode('''{"status":"success","data":{"receiptNumbers":{
    "AUTOFIN":["123354"],
    "FINNONE":["645654"]
    }}}''');

AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
    accountName: "Balram",
    loanAccountNumber: "LOREM123456354",
    amount: "10000",
    dDate: "23 Sep 2023",
    caseType: CaseType.PD,
    ccReferred: true,
    openingDPD: "10",
    currentDPD: "20",
    riskRatingColor:
        CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
            .riskTypeColor,
    riskRatingText:
        CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
            .riskTypeText,
    allocatedUser: true);

final receiptNumberResponse =
    json.decode('''{"status":"success","data":{"message":"success"}}''');



class MockCollectPaymentApi extends Mock implements CollectPaymentApi {
  @override
  Future<HttpResponse<CollectPaymentResponseModel>> submitPayment(
      {required int? idempotencyId,
      required Map<String, dynamic> requestValues}) async {
    final value =
        CollectPaymentResponseModel.fromJson(collectPaymentSubmitResponse);
    return Future.value(HttpResponse(
      value,
      Response(requestOptions: RequestOptions()),
    ));
  }
}

CollectPaymentFieldChangeEvent getCollectionFieldChangeEvent(){
  return CollectPaymentFieldChangeEvent(
      selectField: CollectPaymentEnum.contact,
      denominationList: [
        DenominationEntity("500", 1, 500)
      ],
      contactNumberEntity: ContactNumberEntity(id:1,phoneNumber: "1234566789",type: "",isContactNumberValid: true),
      transactionList: [
        TransactionType("Installment amount", 100, null),
        TransactionType("Insurance", 200, "MLS"),
      ]);
}

RecordPtpEntity getRecordPtpEntity({required String type}){
  return RecordPtpEntity(
    allocatedAccountEntity: AllocatedAccountEntity(
      accountName: "Balram",
      accountType: kAutofin,
      loanAccountNumber: "LOREM123456354",
      amount: "10000",
      dDate: "23 Sep 2023",
      caseType: CaseType.PD,
      ccReferred: true,
      openingDPD: "10",
      currentDPD: "20",
      riskRatingColor:
      CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeColor,
      riskRatingText:
      CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
          .riskTypeText,
    ),
    selectSubDispositionEntity: SubDispositionDataOfflineModelEntity(
        type, "", "", 0, false, false, false),
  );
}

class MockCollectPaymentBloc extends Mock implements CollectPaymentBloc {
  MockCollectPaymentBloc(
      {RecordPtpRepository? recordPtpMomRepository,
      PaymentRepository? paymentRepository});
}

class MockDio extends Mock implements Dio {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockAllocatedAccountsDbDataSourceImpl extends Mock
    implements AllocatedAccountsDbDataSourceImpl {}

class MockMasterDatabaseConnector extends Mock
    implements MasterDatabaseConnector {}

class MockPTPMOMMasterDataRepository extends Mock
    implements PTPMOMMasterDataRepository {}

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockOutboundSyncEventDBSourceImpl extends Mock
    implements OutboundSyncEventDBSourceImpl {}

class MockFileHandler extends Mock implements FileHandler {
  @override
  final FileSystem fileSystem;

  MockFileHandler({required this.fileSystem});
}

class MockPaymentScreenActions extends Mock implements PaymentScreenActions {

  @override
  Future<void> openAccountDetailsScreen(BuildContext context, {required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(accountDetailsScreen);
  }

  @override
  Future<void> openRaiseTicketScreen(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }
  @override
  Future<void> openRecordPtpScreen(BuildContext context, {bool? isSendPayment, bool? isCollectPayment, required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }
}

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {
  @override
  Future<ReceiptNumberResponseModel> getReceiptNumbers({String? accountType}) {
    final value = ReceiptNumberResponseModel.fromJson(receiptNumberResponse);
    return Future.value(value);
  }
}
