import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/data/model/ticket_detail_update_request_model.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/data/repository_impl/ticket_detail_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../datasource/ticket_detail_data_source.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  late TicketDetailRepositoryImpl mockTicketRepositoryImpl;
  late MockTicketDetailApi mockTicketDetailSuccessApi;
  late MockTicketDetailApiFailure mockTicketDetailFailureApi;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  setUp(() => {
        mockTicketDetailSuccessApi = MockTicketDetailApi(),
        mockTicketDetailFailureApi = MockTicketDetailApiFailure(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
      });
  group("get ticket details", () {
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
    test("Get Ticket Details Response success", () async {
      mockTicketRepositoryImpl = TicketDetailRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          ticketDetailApi: mockTicketDetailSuccessApi);

      when(() => mockTicketDetailSuccessApi.getTicketDetail(ticketId: 123));
      final result =
          await mockTicketRepositoryImpl.fetchTicketDetail(ticketId: 123);

      expect(result.status, Status.Success);
    });
    test("Get Ticket Details Response failure", () async {
      mockTicketRepositoryImpl = TicketDetailRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          ticketDetailApi: mockTicketDetailFailureApi);

      when(() => mockTicketDetailFailureApi.getTicketDetail(ticketId: 123));
      final result =
          await mockTicketRepositoryImpl.fetchTicketDetail(ticketId: 123);

      expect(result.status, Status.Failure);
    });
    test("Update Ticket Details Response on Success Response", () async {
      mockTicketRepositoryImpl = TicketDetailRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          ticketDetailApi: mockTicketDetailSuccessApi);
      when(() => mockTicketDetailSuccessApi.updateTicketDetail(
          ticketDetailUpdateRequestModel: TicketDetailUpdateRequestModel(
              uploadTicketAttachmentsList: [], description: "ASdfdf"),
          ticketId: "123"));
          
      final result = await mockTicketRepositoryImpl.updateTicketDetailData(
          ticketId: "123",
          ticketDetailUpdateRequestModel: TicketDetailUpdateRequestModel(
              uploadTicketAttachmentsList: [], description: "Asdffd"));
      expect(result.status, Status.Success);
    });

    test("Update Ticket Details Response on Failure Response", () async {
      mockTicketRepositoryImpl = TicketDetailRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          ticketDetailApi: mockTicketDetailFailureApi);
      when(() => mockTicketDetailFailureApi.updateTicketDetail(
          ticketDetailUpdateRequestModel: TicketDetailUpdateRequestModel(
              uploadTicketAttachmentsList: [], description: ""),
          ticketId: "123"));

      final result = await mockTicketRepositoryImpl.updateTicketDetailData(
          ticketId: "123",
          ticketDetailUpdateRequestModel: TicketDetailUpdateRequestModel(
              uploadTicketAttachmentsList: [], description: ""));
              
      expect(result.status, Status.Failure);
    });
  });
}
