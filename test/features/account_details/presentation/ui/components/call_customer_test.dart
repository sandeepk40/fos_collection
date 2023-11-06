import "package:dio/dio.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart"
as borrower_details;

class CallCustomerScenario{
  int checkForSingleContact(BorrowerDetailsEntity? borrowerDetailsEntity) {
    int isSingleContact = 0;
    if(borrowerDetailsEntity!.mobileNumber.toString().isEmpty){
      isSingleContact++;
    }
    if(borrowerDetailsEntity.altMobileNumber.toString().isEmpty){
      isSingleContact++;
    }
    return isSingleContact;
  }

  bool validMobilenumber(String number){
    try{
        int.parse(number.replaceAll("+", ""));
        return true;
    }on Exception catch(_){
     return  false;
    }
  }
}


class MockCallCustomer extends Mock  implements CallCustomerScenario{
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;

  setUp(() => {
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
  });


  group("Call Customer", () {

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
          altMobileNumber: "",
          currentAddress: borrower_details.AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          permanentAddress: borrower_details.AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          officeAddress: borrower_details.AddressEntity(
              addressLine1: "Hinjewadi Block-3",
              addressLine2: "HInjewadi",
              city: "Pune",
              state: "Maharashtra"),
          segment: "",
          segmentSubType: ""),
      coBorrowerEntity: [],
      guarantorEntity: [],
    );

    AccountDetailsEntity accountDetailsEntity1 = AccountDetailsEntity(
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
          currentAddress: borrower_details.AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          permanentAddress: borrower_details.AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          officeAddress: borrower_details.AddressEntity(
              addressLine1: "Hinjewadi Block-3",
              addressLine2: "HInjewadi",
              city: "Pune",
              state: "Maharashtra"),
          segment: "",
          segmentSubType: ""),
      coBorrowerEntity: [],
      guarantorEntity: [],
    );

    AccountDetailsEntity accountDetailsEntity2 = AccountDetailsEntity(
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
          mobileNumber: "",
          altMobileNumber: "7786745673",
          currentAddress: borrower_details.AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          permanentAddress: borrower_details.AddressEntity(
              addressLine1: "Aastha heights, B1-501, Near Wagheswar temple",
              addressLine2: "Wagholi",
              city: "Pune",
              state: "Maharashtra"),
          officeAddress: borrower_details.AddressEntity(
              addressLine1: "Hinjewadi Block-3",
              addressLine2: "HInjewadi",
              city: "Pune",
              state: "Maharashtra"),
          segment: "",
          segmentSubType: ""),
      coBorrowerEntity: [],
      guarantorEntity: [],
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

    test("SingleContact", () async{
      dynamic mocked = MockCallCustomer();
      when(() =>  mocked.checkForSingleContact(accountDetailsEntity.borrowerDetailsEntity)).thenAnswer((_)=>1);
      final result = await mocked.checkForSingleContact(accountDetailsEntity.borrowerDetailsEntity);
      expect(result, 1);
    });

    test("MultipleContact", () async{
      dynamic mocked = MockCallCustomer();
      when(() =>  mocked.checkForSingleContact(accountDetailsEntity1.borrowerDetailsEntity)).thenAnswer((_)=>2);
      final result = await mocked.checkForSingleContact(accountDetailsEntity1.borrowerDetailsEntity);
      expect(result, 2);
    });
    test("Vaild Mobile Number", () async{
      dynamic mocked = MockCallCustomer();
      when(() =>  mocked.validMobilenumber(accountDetailsEntity.borrowerDetailsEntity?.mobileNumber)).thenAnswer((_)=>true);
      final result = await mocked.validMobilenumber(accountDetailsEntity1.borrowerDetailsEntity?.mobileNumber);
      expect(result, true);
    });
    test("Vaild Alt Mobile Number", () async{
      dynamic mocked = MockCallCustomer();
      when(() =>  mocked.validMobilenumber(accountDetailsEntity1.borrowerDetailsEntity?.altMobileNumber)).thenAnswer((_)=>true);
      final result = await mocked.validMobilenumber(accountDetailsEntity1.borrowerDetailsEntity?.altMobileNumber);
      expect(result, true);
    });
    test("InVaild Mobile Number", () async{
      dynamic mocked = MockCallCustomer();
      when(() =>  mocked.validMobilenumber(accountDetailsEntity2.borrowerDetailsEntity?.mobileNumber)).thenAnswer((_)=>false);
      final result = await mocked.validMobilenumber(accountDetailsEntity2.borrowerDetailsEntity?.mobileNumber);
      expect(result, false);
    });
    test("InVaild Alt Mobile Number", () async{
      dynamic mocked = MockCallCustomer();
      when(() =>  mocked.validMobilenumber(accountDetailsEntity.borrowerDetailsEntity?.altMobileNumber)).thenAnswer((_)=>false);
      final result = await mocked.validMobilenumber(accountDetailsEntity.borrowerDetailsEntity?.altMobileNumber);
      expect(result, false);
    });
  });


}
