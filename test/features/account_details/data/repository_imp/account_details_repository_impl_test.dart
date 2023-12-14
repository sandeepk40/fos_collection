import "package:dio/dio.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/payment_history_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/account_details/data/model/payment_history_response_model.dart";
import "package:fos_collection/features/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/account_details/data/repository_imp/payment_history_repository_impl.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/guarantor_entity.dart";
import "package:network/repository/models/result.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart"
    as borrower_details;

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {
  MockAccountDetailsApi(MockDio mockDio);
}

class MockOnlineCallApi extends Mock implements OnlineCallApi {
  MockOnlineCallApi(MockDio mockDio);
}

class MockPaymentHistoryApi extends Mock implements PaymentHistoryApi {
  MockPaymentHistoryApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockAccountDetailsApi mockAccountDetailsApi;
  late MockOnlineCallApi onlineCallApi;
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late PaymentHistoryRepositoryImpl paymentHistoryRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockPaymentHistoryApi mockPaymentHistoryApi;
  String hpaNo = "1234";

  setUp(() => {
        mockDio = MockDio(),
        mockAccountDetailsApi = MockAccountDetailsApi(mockDio),
        mockPaymentHistoryApi = MockPaymentHistoryApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          accountDetailsApi: mockAccountDetailsApi,
          onlineCallApi: MockOnlineCallApi(mockDio),
          paymentHistoryApi: mockPaymentHistoryApi,
        ),
        paymentHistoryRepositoryImpl = PaymentHistoryRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            paymentHistoryApi: mockPaymentHistoryApi)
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

    AccountDetailsEntity accountDetailsEntity = AccountDetailsEntity(
      isOffline: false,
      customerDetailsEntity: CustomerDetailsEntity(
          photo: "",
          clusterId: "CI001",
          firstName: "Sachin",
          lastName: "Saxena",
          middleName: ""),
      borrowerDetailsEntity: borrower_details.BorrowerDetailsEntity(
          isIndividual: true,
          borrowerTitle: "Basic Profile",
          firstName: "Sachin",
          middleName: "",
          lastName: "Saxena",
          fatherName: "",
          mobileNumber: "9067588345",
          altMobileNumber: "7786745673",
          currentAddress: ContactAddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          permanentAddress: ContactAddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          officeAddress: ContactAddressEntity(
              addressLine1: "Hinjewadi Block-3",
              addressLine2: "HInjewadi",
              city: "Pune",
              state: "Maharashtra"),
          segment: "",
          segmentSubType: ""),
      coBorrowerEntity: listOfCoBorrower,
      guarantorEntity: listOfGuarantor,
    );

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
      final result = await accountDetailsRepositoryImpl.fetchAccountDetails(
          accountDetailsRequestModel: null);
      expect(result.status, Status.Failure);
    });

    test("Payment History Success Status", () async {
      var expectedResponse = PaymentHistoryResponseModel(
          status: "success", paymentHistoryData: [PaymentHistoryData()]);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPaymentHistoryApi.fetchPaymentHistory(hpaNumber: hpaNo))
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
      final result = await paymentHistoryRepositoryImpl.fetchPaymentHistory(
          hpaNumber: null);
      expect(result.status, Status.Failure);
    });
  });
}
