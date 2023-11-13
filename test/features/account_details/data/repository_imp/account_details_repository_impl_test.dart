import "package:dio/dio.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/account_details/data/repository_imp/account_details_repository_impl.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart";
import "package:network/repository/models/result.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart"
    as borrower_details;

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {
  MockAccountDetailsApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockAccountDetailsApi mockAccountDetailsApi;
  late AccountDetailsRepositoryImpl accountDetailsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockAccountDetailsApi = MockAccountDetailsApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        accountDetailsRepositoryImpl = AccountDetailsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            accountDetailsApi: mockAccountDetailsApi)
      });

  group("Account Details", () {
    List<CoBorrowerEntity> listOfCoBorrower = [];
    CoBorrowerEntity coBorrowerGuarantorEntity =
        CoBorrowerEntity(
      firstName: "Vipin",
      middleName: "",
      lastName: "Patel",
      mobileNumber: "9056784234",
      title: "CoBorrower/Guarantor",
    );
    listOfCoBorrower.add(coBorrowerGuarantorEntity);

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
          currentAddress: AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          permanentAddress: AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          officeAddress: AddressEntity(
              addressLine1: "Hinjewadi Block-3",
              addressLine2: "HInjewadi",
              city: "Pune",
              state: "Maharashtra"),
          segment: "",
          segmentSubType: ""),
      coBorrowerEntity: listOfCoBorrower,
      guarantorEntity: listOfCoBorrower,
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
        loanAccountNumber: "",
        coBorrowers: [
          CoBorrowers(
            firstName: "",
            middleName: "",
            mobileNumber: "",
            lastName: "",
            currentAddress: Address(
                state: "", addressLine2: "", addressLine1: "", city: ""),
            permanentAddress: Address(
                state: "", addressLine2: "", addressLine1: "", city: ""),
          )
        ],
        primaryBorrower: PrimaryBorrower(
            firstName: "",
            mobileNumber: "",
            middleName: "",
            altMobileNumber: "",
            lastName: "",
            clusterId: "",
            permanentAddress: Address(
                state: "", addressLine2: "", addressLine1: "", city: ""),
            segmentSubType: "",
            segment: "",
            officeAddress: Address(
                state: "", addressLine2: "", addressLine1: "", city: ""),
            isIndividual: true,
            photo: "",
            currentAddress: Address(
                state: "", addressLine2: "", addressLine1: "", city: ""),
            fatherName: "",
            representativeName: "",
            representativeMobileNo: "",
            representativeDesignation: "",
            officePhoneNo: "",
            placeOfBusinessAddress: Address(
                state: "", addressLine2: "", addressLine1: "", city: ""),
            registeredAddress: Address(
                state: "", addressLine2: "", addressLine1: "", city: ""),
            representativeEmail: "",
            constitution: "",
            entityName: ""),
      );
      dataList.add(responseModel);
      var response = AccountDetailsResponseModel(
          status: "success",
          accountData: AccountData(accountDetails: dataList));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAccountDetailsApi.fetchAccountDetails(hpaNumber: ""))
          .thenAnswer((_) => Future.value(response));

      Result<AccountDetailsEntity> result =
          await accountDetailsRepositoryImpl.fetchAccountDetails(
              accountDetailsRequestModel:
                  AccountDetailsRequestModel(hpaNumber: "")); //Assert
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
  });
}
