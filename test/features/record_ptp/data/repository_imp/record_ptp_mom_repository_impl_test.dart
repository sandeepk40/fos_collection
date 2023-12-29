import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/utils/file_handler.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/data_sync/outbound/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/data_sync/outbound/data/models/collect_payment_db.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";

import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRecordPtpMomApi extends Mock implements RecordPtpApi {
  MockRecordPtpMomApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockFileHandler extends Mock implements FileHandler {}

void main() {
  late MockRecordPtpMomApi mockRecordPtpMomApi;
  late RecordPtpMomRepositoryImpl recordPtpMomRepositoryImpl;
  late MockOutboundSyncEventDBSource mockOutboundSyncEventDBSource;
  late MockFileHandler mockFileHandler;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  String hpaNumber = "123";
  String success = "success";
  String failure = "failure";
  RecordPtpEntity recordPtpEntity = RecordPtpEntity();

  setUp(() => {
        mockDio = MockDio(),
        mockRecordPtpMomApi = MockRecordPtpMomApi(mockDio),
        mockOutboundSyncEventDBSource = MockOutboundSyncEventDBSource(),
        mockFileHandler = MockFileHandler(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        recordPtpMomRepositoryImpl = RecordPtpMomRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            dataSource: mockOutboundSyncEventDBSource,
            fileHandler: mockFileHandler,
            recordPtpMomApi: mockRecordPtpMomApi)
      });

  //TODO: Need to Fix
  group("Record PTP MOM", () {
    /*
  test("Network Status when connected", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isConnected();
      expect(result, equals(false));
    });

    test("searchAccountDetailsHpaNumber Success Response", () async {
      List<AccountDetailsData> dataList = [];
      var responseModel = AccountDetailsData(
          loanAccountNumber: "5740871",
          coBorrowers: [
            CoBorrowers(
              firstName: "",
              middleName: "",
              lastName: "",
            )
          ],
          guarantors: [
            Guarantors(firstName: "", contactAddress: [
              Address(
                  type: kPermanentAddressType,
                  city: "",
                  state: "",
                  addressLine2: "",
                  addressLine1: "")
            ], contactNumber: [
              ContactNumber(type: kPrimaryNumber, phoneNumber: "")
            ]),
          ],
          primaryBorrower: PrimaryBorrower(
              firstName: "",
              middleName: "",
              lastName: "",
              clusterId: "",
              segmentSubType: "",
              segment: "",
              isIndividual: true,
              photo: "",
              fatherName: "",
              representativeName: "",
              representativeDesignation: "",
              representativeEmail: "",
              constitution: "",
              entityName: ""),
          bureauHistory: BureauHistory(
              productType: "",
              offUsDefaultDate: "",
              offUsDefaultDPD: 0,
              offUsLastPaymentAmount: 0.0,
              offUsLastPaymentDate: "",
              suitFiledAndWilfulDefaulter: false,
              writtenOff: true,
              bureauContactDetails: [
                ContactNumber(type: kPrimaryNumber, phoneNumber: "")
              ],
              bureauAddress: [
                Address(
                    type: kPermanentAddressType,
                    city: "",
                    state: "",
                    addressLine2: "",
                    addressLine1: "")
              ]),
          linkedLoanDetails: [
            LinkedLoanDetails(
                businessLine: "",
                amountOverdue: 0.0,
                noOfAccounts: 0,
                npcBdDlCaseCount: 0)
          ],
          loanDetails: LoanDetails(
            loanAccountNumber: "",
            aic: 0.0,
            amountCollectedTillDate: 0.0,
            amountFinanced: 0.0,
            cashHandlingCharges: 0.0,
            chequeReturnCharges: 0.0,
            collectionPropensity: "",
            contractStatus: "",
            contractType: "",
            currentDPD: "",
            deliquencyString: "",
            disposalLossDate: "",
            dueDate: "",
            dueDay: "",
            frequency: "",
            futureSOH: 0.0,
            instalmentType: "",
            legalCharges: 0.0,
            lineOfBusiness: "",
            loanAmount: 0.0,
            loanDate: "",
            loanRate: "0.0",
            loanTenure: 0,
            nextInstallmentAmount: 0.0,
            nextInstallmentDate: "",
            noOfInstallments: 0,
            noOfInstallmentsPaid: 0,
            npaCategory: "",
            openingDPD: "",
            peakAgeing: 0,
            totalOverdue: 0.0,
            vehicleReleaseCharges: 0.0,
            repaymentSchedule: [
              RepaymentSchedule(
                  installmentAmount: 0.0, installmentDate: "", installmentNo: 0)
            ],
          ),
          vehicleDetails: VehicleDetails(
              rcUpdated: true,
              serialNumber: "",
              vehicleColour: "",
              vehicleManufacturingYear: 0));
      dataList.add(responseModel);
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockAccountDetailsApi.fetchAccountDetails(hpaNumber: hpaNumber))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(
              status: success,
              accountData: AccountData(accountDetails: dataList))));
      Result<RecordPtpHpaSearchEntity> result = await recordPtpMomRepositoryImpl
          .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber);
      expect(result.status, Status.Success);
    });

    test(
        "searchAccountDetailsHpaNumber Success Response with empty account details",
        () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockAccountDetailsApi.fetchAccountDetails(hpaNumber: hpaNumber))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(
              status: success, accountData: AccountData(accountDetails: []))));
      Result<RecordPtpHpaSearchEntity> result = await recordPtpMomRepositoryImpl
          .searchAccountDetailsHpaNumber(hpaNumber: hpaNumber);
      expect(result.status, Status.Failure);
    });

    test("searchAccountDetailsHpaNumber Failure Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(
              status: failure,
              accountData: AccountData(),
              errorResponse: ErrorResponse("", [""]))));
      Result<RecordPtpHpaSearchEntity> result = await recordPtpMomRepositoryImpl
          .searchAccountDetailsHpaNumber(hpaNumber: "");
      expect(result.status, Status.Failure);
    });

    test("searchAccountDetailsHpaNumber Failure noInternetConnection Response",
        () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(AccountDetailsResponseModel(
              status: failure,
              accountData: AccountData(),
              errorResponse: ErrorResponse("", [""]))));
      Result<RecordPtpHpaSearchEntity> result = await recordPtpMomRepositoryImpl
          .searchAccountDetailsHpaNumber(hpaNumber: "");
      expect(result.status, Status.Failure);
    });

    test("RecordPtpMom Idempotent Success Response ", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockRecordPtpMomApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition"))
          .thenAnswer((_) => Future.value(RecordPtpIdempotentIdResponseModel(
              status: success,
              data: RecordPtpIdempotentIdResponseData(idempotenetId: 0))));

      when(() => mockRecordPtpMomApi.recordPtp(
              idempotencyId: 0, requestValues: recordPtpEntity.toJson()))
          .thenAnswer((_) => Future.value(RecordPtpResponseModel(
              status: success, recordPtpMomResponseData: null)));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Success);
    });

    test("RecordPtpMom Failure Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi
              .recordPtp(idempotencyId: 0, requestValues: {}))
          .thenAnswer((_) => Future.value(RecordPtpResponseModel(
              status: failure,
              recordPtpMomResponseData: RecordPtpMomResponseData())));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Failure);
    });

    test("RecordPtpMom Failure noInternetConnection Response", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));

      Result<RecordPtpResponseModel> result = await recordPtpMomRepositoryImpl
          .recordPtpMom(recordPtpEntity: recordPtpEntity);
      expect(result.status, Status.Failure);
    });*/

    test("RecordPtpMom offlineRestriction Success Response ", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      Result<dynamic> result =
          await recordPtpMomRepositoryImpl.offlineRestriction();
      expect(result.status, Status.Success);
    });

    test(
        "RecordPtpMom offlineRestriction Failure Response "
        "with error code ER001", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockOutboundSyncEventDBSource.unSyncCollectPayments())
          .thenAnswer((_) => [
                CollectPaymentDB("1"),
                CollectPaymentDB("2"),
                CollectPaymentDB("3"),
                CollectPaymentDB("4"),
                CollectPaymentDB("5"),
                CollectPaymentDB("6"),
                CollectPaymentDB("7"),
                CollectPaymentDB("8")
              ]);

      Result<dynamic> result =
          await recordPtpMomRepositoryImpl.offlineRestriction();
      expect(result.status, Status.Failure);
    });

    test(
        "RecordPtpMom offlineRestriction Failure Response "
        "with error code ER002", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockOutboundSyncEventDBSource.unSyncCollectPayments())
          .thenAnswer((_) => [
                CollectPaymentDB("1", totalTransactionAmount: 300001),
              ]);
      Result<dynamic> result =
          await recordPtpMomRepositoryImpl.offlineRestriction();
      expect(result.status, Status.Failure);
    });
  });
}
