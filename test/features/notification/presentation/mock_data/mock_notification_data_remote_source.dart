import "dart:convert";

import "package:database/collection/notifications/tables/collections_notifications_db.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/notifications/data/datasource/remote/notifications_api.dart";
import "package:fos_collection/features/notifications/data/model/notifications_response_model.dart";
import "package:fos_collection/features/notifications/presentation/ui/notification_listing_screen_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../account_details/mock_data/mock_account_details_remote_data_source.dart";

final getNotificationsAPIResponse = json.decode(
    '''{"status":"success","data":[{"notification-type":"ABM_ACM_SR_VISIT","notification-data":[{"srVisitStatus":"Supervisor self visit","srVisitActDate":"2024-05-24","loanaccountnumber":"1159803","notificationid":1159803,"notificationdatetime":"2024-05-23T17:36:19.08764278","allocateduser":"100005596","username":"Somineni Balachandar","contactno":"9629152052","notificationsubtype":"ABM_ACM_SR_VISIT"},{"srVisitStatus":"Supervisor joint visit","srVisitActDate":"2024-05-24","loanaccountnumber":"001000000039","notificationid":1000000039,"notificationdatetime":"2024-05-23T17:36:19.087649791","allocateduser":"100005760","username":"Gopinath Chilukuri","notificationsubtype":"ABM_ACM_SR_VISIT"},{"srVisitStatus":"Supervisor joint visit","srVisitActDate":"2024-05-24","loanaccountnumber":"1159589","notificationid":1159589,"notificationdatetime":"2024-05-23T17:36:19.087651778","allocateduser":"100005760","username":"Gopinath Chilukuri","notificationsubtype":"ABM_ACM_SR_VISIT"},{"srVisitStatus":"Supervisor joint visit","srVisitActDate":"2024-05-24","loanaccountnumber":"1159589","notificationid":115958988,"notificationdatetime":"2024-05-23T17:36:19.087651778","allocateduser":"100005761","username":"Bala","notificationsubtype":"ABM_ACM_SR_VISIT"},{"srVisitStatus":"Supervisor self visit","srVisitActDate":"2024-05-24","loanaccountnumber":"1159794","notificationid":1159794,"notificationdatetime":"2024-05-23T17:36:19.087653453","allocateduser":"100005769","username":"fos user","notificationsubtype":"ABM_ACM_SR_VISIT"}]},{"notification-type":"FE_SR_VISIT","notification-data":[{"srVisitStatus":"FE Revisit","srVisitActDate":"2024-05-24","loanaccountnumber":"3796636","notificationid":3796636,"notificationdatetime":"2024-05-23T17:37:53.942352492","allocateduser":"100005596","notificationsubtype":"FE_SR_VISIT"},{"srVisitStatus":"FE Revisit","srVisitActDate":"2024-05-24","loanaccountnumber":"37966","notificationid":3796639,"notificationdatetime":"2024-05-23T17:37:53.942352492","allocateduser":"100005599","notificationsubtype":"FE_SR_VISIT"},{"srVisitStatus":"Supervisor joint visit","srVisitActDate":"2024-05-24","loanaccountnumber":"379699","notificationid":3796677,"notificationdatetime":"2024-05-23T17:37:53.942352492","allocateduser":"100005580","notificationsubtype":"FE_SR_VISIT"},{"srVisitStatus":"Supervisor joint visit","srVisitActDate":"2024-05-24","loanaccountnumber":"37969633","notificationid":37966771234,"notificationdatetime":"2024-05-23T17:37:53.942352492","allocateduser":"100005581","notificationsubtype":"FE_SR_VISIT"}]},{"notification-type":"NACH_NOTIFICATIONS","notification-data":[{"loanaccountnumber":"7652625","notificationid":1,"allocatedUser":"100005925","nachstatus":"Declined","notificationdatetime":"2024-05-15T13:00:51Z"}]}]}''');

final getNotificationsAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockNotificationsSuccessApi extends Mock implements NotificationsApi {
  @override
  Future<NotificationsResponseModel> fetchNotifications() async {
    final value =
        NotificationsResponseModel.fromJson(getNotificationsAPIResponse);
    return Future.value(value);
  }
}

class MockNotificationsNoDataApi extends Mock implements NotificationsApi {
  @override
  Future<NotificationsResponseModel> fetchNotifications() async {
    final value =
        NotificationsResponseModel.fromJson(getNotificationsAPINoDataResponse);
    return Future.value(value);
  }
}

class MockNotificationsFailureApi extends Mock implements NotificationsApi {
  @override
  Future<NotificationsResponseModel> fetchNotifications() async {
    final value = NotificationsResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {
  @override
  Future<AccountDetailsResponseModel> fetchAccountDetails(
      {String? hpaNumber}) async {
    final value =
        AccountDetailsResponseModel.fromJson(accountDetailsSuccessResponse);
    return Future.value(value);
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockNotificationListingScreenActions extends Mock
    implements NotificationListingScreenActions {
  @override
  Future<void> navigateToAccountDetailsScreen(
      {required String loanAccountNumber,
      bool paymentHistoryExpand = false}) async {}

  @override
  Future<void> navigateToDispositionHistoryScreen(
      {required String loanAccountNumber}) async {}

  @override
  Future<void> navigateToAllocatedAccountsScreen(
      {required String loanAccountNumber}) async {}

  @override
  Future<void> navigateToHelpDeskScreen({required String ticketId}) async {}

  @override
  Future<void> navigateToLinkedLoanScreen(
      {required AccountDetailsEntity accountDetailsEntity}) async {}

  @override
  Future<void> navigateToLinkedLoanScreenWithPreSelectedValues(
      {required AccountDetailsEntity accountDetailsEntity,
      required String preSelectedSearch}) async {}

  @override
  Future<void> navigateToLinkedLoanScreenWithPreSelectedValuesList(
      {required AccountDetailsEntity accountDetailsEntity,
      required List<String> preSelectedCategories}) async {}

  @override
  Future<void> navigateToPISDetailsScreen({required String pisNumber}) async {}
}

List<CollectionsNotificationsDB> getNotificationsDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f957",
        notificationType: "SR_VISIT_COMPLETE",
        notificationId: 1000000039,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "001000000039",
        srVisitStatus: "Supervisor review completed",
        srVisitActDate: "2024-05-15"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "SR_VISIT_COMPLETE",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        srVisitStatus: "Supervisor joint visit",
        srVisitActDate: "2024-05-15"),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getSRVisitStatusDB1() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "SR_VISIT_COMPLETE",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        srVisitStatus: "Supervisor joint visit",
        srVisitActDate: "2024-05-15"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "SR_VISIT_COMPLETE",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        srVisitStatus: "Supervisor self visit",
        srVisitActDate: "2024-05-15"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "SR_VISIT_COMPLETE",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        srVisitStatus: "FE Revisit",
        srVisitActDate: "2024-05-15"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "SR_VISIT_COMPLETE",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        srVisitStatus: "Auto Closed – Received Payment",
        srVisitActDate: "2024-05-15")
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getABMACMSRVisitDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "ABM_ACM_SR_VISIT",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        srVisitStatus: "Supervisor self visit",
        srVisitActDate: "2024-05-15"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "ABM_ACM_SR_VISIT",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        srVisitStatus: "Supervisor joint visit",
        srVisitActDate: "2024-05-15")
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getNACHTypeDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "NACH_NOTIFICATIONS",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        nachStatus: "Success"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "NACH_NOTIFICATIONS",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        nachStatus: "Pending"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "NACH_NOTIFICATIONS",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        nachStatus: "Declined")
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getAllocatedUserDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "allocationuser",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333"),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getHelpDeskDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "HELPDESK",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333"),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getReceiptWithErrorDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: "RECEIPT_WITH_ERROR",
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333"),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getDispositionLinkedLoanNotificationTypeDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kCustomerInJail),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kVehicleSeizedByGovt),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kCustomerWantsToSettle),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kCustomerExpired),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kCanNotPayVehicleTheftStolen),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kVehicleAccident),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kCustomerAndVehicleNotTraceable),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDispositionLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kCustomerNotTraceableAndVehicleTraceable),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getAccountLinkedLoanNotificationTypeDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kAccountLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kContactAdded),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kAccountLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kContactUpdated),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kAccountLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kAddressAdded),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kAccountLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        subDisposition: kAddressUpdated),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB>
    getDatamartLinkedLoanNotificationTypeWithNPADB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDatamartLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kNPA),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDatamartLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kPNPA),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDatamartLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kRepossession),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDatamartLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kLegal),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getDatamartLinkedLoanNotificationTypeDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDatamartLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kRepossession),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kDatamartLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kLegal),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getPaymentLinkedLoanNotificationTypeDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kPaymentLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kNPA),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kPaymentLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        notificationSubtype: kNonNPA),
  ];
  return notificationDB;
}

List<CollectionsNotificationsDB> getRejectedPisNotificationTypeDB() {
  List<CollectionsNotificationsDB> notificationDB = [
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kRejectedPisNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        pisNumber: "12333"),
    CollectionsNotificationsDB("66596585dfabd150dcd7f958",
        notificationType: kPaymentLinkedLoanNotificationType,
        notificationId: 1000000049,
        notificationTime: DateTime.now(),
        isNotificationRead: false,
        loanAccountNumber: "12333",
        pisNumber: "12222"),
  ];
  return notificationDB;
}
