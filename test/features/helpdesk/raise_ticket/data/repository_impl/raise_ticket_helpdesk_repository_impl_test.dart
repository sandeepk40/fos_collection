import "package:dio/dio.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/datasource/raise_helpdesk_ticket_api.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/model/helpdesk_create_ticket_request_model.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/model/helpdesk_create_ticket_response_model.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/data/repository_impl/raise_ticket_helpdesk_repository_impl.dart";
import "package:network/repository/models/result.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/endpoints/common/error_response.dart";

class MockHelpdeskCreateTicketApi extends Mock
    implements RaiseHelpdeskTicketApi {
  MockHelpdeskCreateTicketApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockHelpdeskCreateTicketApi mockHelpdeskCreateTicketApi;
  late RaiseTicketHelpdeskRepositoryImpl helpdeskRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockHelpdeskCreateTicketApi = MockHelpdeskCreateTicketApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        helpdeskRepositoryImpl = RaiseTicketHelpdeskRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            helpdeskCreateTicketApi: mockHelpdeskCreateTicketApi)
      });

  group("helpdesk", () {
    HelpdeskCreateTicketResponseModel getSuccessResponseOnCreateTicket() {
      return HelpdeskCreateTicketResponseModel(
          status: "success",
          data: HelpdeskCreateTicketData(
              serviceRequest: ServiceRequest(id: 400)));
    }

    HelpdeskCreateTicketResponseModel
        getFailureResponseOnInternetNotConnected() {
      return HelpdeskCreateTicketResponseModel(
          errorResponse: ErrorResponse("", ["No Internet Connection"]));
    }

    HelpdeskCreateTicketResponseModel getFailureResponseOnCreateTicket() {
      return HelpdeskCreateTicketResponseModel(status: "failure");
    }

    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isInternetAvailable();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isInternetAvailable();
      //Assert
      expect(result, equals(false));
    });

    test("Helpdesk  Create Ticket Success Response", () async {
      var requestModel = HelpdeskCreateTicketRequestModel(
          email: "mathivanan.t1@techmahindra.com",
          briefDescription: "unable to scan QR code",
          applicationName: "FOS APP",
          subCategory1: "Collections issues",
          subCategory2: "QR code not generated");
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockHelpdeskCreateTicketApi.createTicket(requestModel))
          .thenAnswer((_) => Future.value(getSuccessResponseOnCreateTicket()));

      final result = await helpdeskRepositoryImpl.createTicket(requestModel);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Helpdesk  Create Ticket On No Internet", () async {
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockHelpdeskCreateTicketApi.createTicket(
          HelpdeskCreateTicketRequestModel(
              email: "dineshbabu.nandhagopal@techmahindra.com",
              briefDescription: "unable to scan QR code",
              applicationName: "FOS APP",
              subCategory1: "Collections issues",
              subCategory2: "QR code not generated"))).thenAnswer(
          (_) => Future.value(getFailureResponseOnInternetNotConnected()));

      Result<HelpdeskCreateTicketResponseModel> result =
          await helpdeskRepositoryImpl.createTicket(
              HelpdeskCreateTicketRequestModel(
                  email: "dineshbabu.nandhagopal@techmahindra.com",
                  briefDescription: "Unable to scan QR code",
                  applicationName: "FOS APP",
                  subCategory1: "Collections issues",
                  subCategory2: "QR code not generated"));
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Helpdesk  Create Ticket Failure Response", () async {
      var requestModel = HelpdeskCreateTicketRequestModel(
          email: "mathivanan.t1@techmahindra.com",
          briefDescription: "unable to scan QR code",
          applicationName: "FOS APPLICATION", // Note: intentional Error
          subCategory1: "Collections issues",
          subCategory2: "QR code not generated");
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockHelpdeskCreateTicketApi.createTicket(requestModel))
          .thenAnswer((_) => Future.value(getFailureResponseOnCreateTicket()));

      final result = await helpdeskRepositoryImpl.createTicket(requestModel);
      //Assert
      expect(result.status, Status.Failure);
    });

    test(
        "Helpdesk  Create Ticket Failure Response API failure, failure => Api Error",
        () async {
      // Arrange
      var requestModel = HelpdeskCreateTicketRequestModel(
          email: "mathivanan.t1@techmahindra.com",
          briefDescription: "unable to scan QR code",
          applicationName: "FOS APPLICATION", // Note: intentional Error
          subCategory1: "Collections issues",
          subCategory2: "QR code not generated");
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockHelpdeskCreateTicketApi.createTicket(requestModel))
          .thenAnswer((_) => throw Exception("Api Error"));
      final result = await helpdeskRepositoryImpl.createTicket(requestModel);
      //Assert
      expect(result.status, Status.Failure);
    });
  });
}
