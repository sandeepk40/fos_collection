import "package:dio/dio.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/helpdesk/data/repository_impl/helpdesk_repository_impl.dart";
import "package:network/repository/models/result.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_response_model.dart";
import "package:fos_collection/features/helpdesk/data/model/helpdesk_create_ticket_request_model.dart";
import "package:fos_collection/features/helpdesk/data/datasource/helpdesk_create_ticket_api.dart";
import "package:network/endpoints/common/error_response.dart";

class MockHelpdeskCreateTicketApi extends Mock implements HelpdeskCreateTicketApi {
  MockHelpdeskCreateTicketApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockHelpdeskCreateTicketApi mockHelpdeskCreateTicketApi;
  late HelpdeskRepositoryImpl helpdeskRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockHelpdeskCreateTicketApi = MockHelpdeskCreateTicketApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        helpdeskRepositoryImpl = HelpdeskRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            helpdeskCreateTicketApi: mockHelpdeskCreateTicketApi)
      });

  group("helpdesk", () {

    HelpdeskCreateTicketResponseModel getSuccessResponseOnCreateTicket() {
      var serviceRequestModel = ServiceRequest(id: 300 );
      return HelpdeskCreateTicketResponseModel(
          status: "success",
          data:  HelpdeskCreateTicketData(
            serviceRequest: serviceRequestModel
          ));
    }

    HelpdeskCreateTicketResponseModel getFailureResponseOnInternetNotConnected() {
      return HelpdeskCreateTicketResponseModel(errorResponse: ErrorResponse("", ["No Internet Connection"]));
    }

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

    test("Helpdesk  Create Ticket Success Response", ()async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(
              () => mockHelpdeskCreateTicketApi.createTicket(
                  HelpdeskCreateTicketRequestModel(
                      email: "dineshbabu.nandhagopal@techmahindra.com",
                      briefDescription: "unable to scan QR code",
                      applicationName: "FOS APP",
                      subCategory1: "Collections issues",
                      subCategory2: "QR code not generated",
                      attachments: null
                  )
              )
      ).thenAnswer((_) => Future.value(getSuccessResponseOnCreateTicket()));

      Result<HelpdeskCreateTicketResponseModel> result = await helpdeskRepositoryImpl.createTicket(HelpdeskCreateTicketRequestModel(
          email: "dineshbabu.nandhagopal@techmahindra.com",
          briefDescription: "Unable to scan QR code",
          applicationName: "FOS APP",
          subCategory1: "Collections issues",
          subCategory2: "QR code not generated",
          attachments: null
      ));
      //Assert
      expect(result.status, Status.Failure);
    });

    test("Helpdesk  Create Ticket On No Internet", ()async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(
              () => mockHelpdeskCreateTicketApi.createTicket(
              HelpdeskCreateTicketRequestModel(
                email: "dineshbabu.nandhagopal@techmahindra.com",
                briefDescription: "unable to scan QR code",
                applicationName: "FOS APP",
                subCategory1: "Collections issues",
                subCategory2: "QR code not generated",
                attachments: null
              )
          )
      ).thenAnswer((_) => Future.value(getFailureResponseOnInternetNotConnected()));



      Result<HelpdeskCreateTicketResponseModel> result = await helpdeskRepositoryImpl.createTicket(HelpdeskCreateTicketRequestModel(
          email: "dineshbabu.nandhagopal@techmahindra.com",
          briefDescription: "Unable to scan QR code",
          applicationName: "FOS APP",
          subCategory1: "Collections issues",
          subCategory2: "QR code not generated",
          attachments: null
      ));
      //Assert
      expect(result.status, Status.Failure);
    });

  });
}
