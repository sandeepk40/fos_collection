import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/user/user_account_database_connector.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:dio/dio.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/payment_history_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/payment_history_response_model.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/data/repository_imp/payment_history_repository_impl.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/guarantor_entity.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";

import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

import "../../../collection_dashboard/presentation/bloc/home_screen_bloc_test.dart";

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {
  MockAccountDetailsApi(MockDio mockDio);
}

class MockOnlineCallApi extends Mock implements OnlineCallApi {
  MockOnlineCallApi(MockDio mockDio);
}

class MockPaymentHistoryApi extends Mock implements PaymentHistoryApi {
  MockPaymentHistoryApi(MockDio mockDio);
}

class MockAllocatedAccountsDbDataSourceImpl extends Mock
    implements AllocatedAccountsDbDataSourceImpl {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockUserInfoDataDBSourceImpl extends Mock
    implements UserAccountDatabaseConnectorImpl {}

void main() {
  late MockAccountDetailsApi mockAccountDetailsApi;
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late PaymentHistoryRepositoryImpl paymentHistoryRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockAllocatedAccountsDbDataSourceImpl mockAllocatedAccountsDbDataSource;
  late AllocatedAccountsDbDataSource mockAccountListingDbDataSource;
  late MockDio mockDio;
  late MockPaymentHistoryApi mockPaymentHistoryApi;
  late MockUserInfoRepository mockUserInfoRepository;
  String hpaNo = "1234";
  late UserAccountDatabaseConnector userInfoDataDBSource;

  setUp(() => {
        mockDio = MockDio(),
        mockAccountDetailsApi = MockAccountDetailsApi(mockDio),
        mockPaymentHistoryApi = MockPaymentHistoryApi(mockDio),
        mockUserInfoRepository = MockUserInfoRepository(),
        mockAllocatedAccountsDbDataSource =
            MockAllocatedAccountsDbDataSourceImpl(),
        mockAccountListingDbDataSource =
            MockAllocatedAccountsDbDataSourceImpl(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        userInfoDataDBSource = MockUserInfoDataDBSourceImpl(),
        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
          accountListingDbDataSource: mockAllocatedAccountsDbDataSource,
          networkInfo: mockNetworkConnectivityInfo,
          accountDetailsApi: mockAccountDetailsApi,
        ),
        paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            paymentHistoryApi: mockPaymentHistoryApi,
            userInfoDataDBSource: userInfoDataDBSource,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource)
      });

  group("Account Details", () {
    List<CoBorrowerEntity> listOfCoBorrower = [];
    List<GuarantorEntity> listOfGuarantor = [];
    CoBorrowerEntity coBorrowerGuarantorEntity = CoBorrowerEntity(
      firstName: "Vipin",
      middleName: "",
      lastName: "Patel",
      mobileNumber: "9056784234",
      title: "CoBorrower/Guarantor",
    );

    GuarantorEntity guarantorEntity = GuarantorEntity(
      firstName: "Vipin",
      middleName: "",
      lastName: "Patel",
      mobileNumber: "9056784234",
      title: "CoBorrower/Guarantor",
    );

    listOfCoBorrower.add(coBorrowerGuarantorEntity);
    listOfGuarantor.add(guarantorEntity);

    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //Assert
      expect(result, equals(false));
    });

    test("Account Details Success Response", () async {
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
              bureauAsOnDate: "",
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
          linkedLoanDetails: [LinkedLoanDetails()],
          loanDetails: LoanDetails(
            loanAccountNumber: "",
            aic: 0.0,
            amountCollectedTillDate: 0.0,
            amountFinanced: 0.0,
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
            repaymentSchedule: [RepaymentSchedule()],
          ),
          vehicleDetails: VehicleDetails(
              rcUpdated: true,
              serialNumber: "",
              vehicleColour: "",
              vehicleManufacturingYear: 0),
          locationHistory: LocationHistory(
              lastVisitedAddress: LocationHistoryDetails(),
              lastReceiptGenerationAddress: LocationHistoryDetails()));
      dataList.add(responseModel);
      var response = AccountDetailsResponseModel(
          status: "success",
          accountData: AccountData(accountDetails: dataList));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockAccountDetailsApi.fetchAccountDetails(hpaNumber: "5740871"))
          .thenAnswer((_) => Future.value(response));

      Result<AccountDetailsEntity> result =
          await accountDetailsRepositoryImpl.fetchAccountDetails(
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: "5740871")); //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Failure Status", () async {
      var expectedResponse = AccountDetailsResponseModel(
          status: "failure", accountData: AccountData(accountDetails: []));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAccountDetailsApi.fetchAccountDetails())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result = await accountDetailsRepositoryImpl.fetchAccountDetails();
      expect(result.status, Status.Failure);
    });

    test("Payment History Success Status", () async {
      var expectedResponse =
          PaymentHistoryResponseModel(status: "success", paymentHistoryData: [
        PaymentHistoryData(paymentHistory: [
          PaymentsData(
              mobileNo: "",
              paymentMode: "",
              receiptNo: "",
              amount: 0.0,
              paymentDate: "",
              paymentId: 0,
              denominationList: [],
              ifscCode: "",
              instrumentDate: "",
              instrumentNo: "",
              transactionDetails: [])
        ])
      ]);
      UserInfoEntity userInfoEntity = UserInfoEntity(branchCode: "");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockUserInfoRepository.getUserInfo())
          .thenAnswer((_) => Future.value(userInfoEntity));
      when(() => mockPaymentHistoryApi.fetchPaymentHistory(
              hpaNumber: hpaNo, agentBranchCode: userInfoEntity.branchCode))
          .thenAnswer((_) => Future.value(expectedResponse));

      final result = await paymentHistoryRepositoryImpl.fetchPaymentHistory(
          hpaNumber: hpaNo);
      expect(result.status, Status.Success);
    });

    test("Payment History Failure Status", () async {
      var expectedResponse =
          PaymentHistoryResponseModel(status: kFail, paymentHistoryData: []);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPaymentHistoryApi.fetchPaymentHistory())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result = await paymentHistoryRepositoryImpl.fetchPaymentHistory();
      expect(result.status, Status.Failure);
    });

    test("Payment History Offline", () async {
      Map<String, String?>? query = {};
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockAllocatedAccountsDbDataSource
          .fetchAccountListing(0, AllocatedAccountsConstants.kPageSize, query,
              searchText: hpaNo)).thenAnswer((_) => [
            AllocatedAccountDB(
              "",
              DateTime.now(),
              paymentHistoryDataDB:
                  PaymentHistoryDataDB("123", paymentHistory: [
                PaymentHistoryDB(ObjectId(), receiptNo: "12"),
              ]),
            ),
          ]);

      final result = await paymentHistoryRepositoryImpl.fetchPaymentHistory(
          hpaNumber: hpaNo);
      expect(result.status, Status.Success);
    });
  });
}
