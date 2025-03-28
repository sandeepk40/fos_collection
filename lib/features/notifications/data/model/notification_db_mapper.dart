import "package:realm/realm.dart";

import "package:database/collection/notifications/tables/collections_notifications_db.dart";
import "../../../../core/constants/app_strings.dart";
import "notifications_response_model.dart";

class NotificationDbMapper {
  List<CollectionsNotificationsDB> transformNotifications(
      List<NotificationsData> receivedNotifications) {
    List<CollectionsNotificationsDB> notificationDBDataList = [];
    List<String?>? notificationCategories = receivedNotifications
        .map((notification) => notification.notificationsType)
        .toSet()
        .toList();
    if (notificationCategories.isNotEmpty) {
      for (var element in notificationCategories) {
        if (element?.isNotEmpty == true) {
          List<NotificationsData> categorisedNotifications =
              receivedNotifications
                  .where((notification) =>
                      notification.notificationsType == element)
                  .toList();
          if (element == kReceiptWithErrorNotificationType ||
              element == kReceiptWithErrorAbmAcmNotificationType ||
              element == kRejectedPisForAbmAcmNotificationType ||
              element == kSupervisorVisitAbmAcmNotificationType ||
              element == kNACHNotificationType ||
              element == kRejectedPisNotificationType ||
              element == kSuperVisorVisitNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    srVisitStatus: data.srVisitStatus,
                    srVisitActDate: data.srVisitActDate,
                    notificationId: data.notificationId,
                    notificationTime:
                        data.notificationDateTime ?? DateTime.now().toLocal(),
                    notificationType: element,
                    loanAccountNumber: data.loanAccountNumber,
                    loanAccounts: [data.loanAccountNumber],
                    isNotificationRead: false,
                    receiptNumber: data.receiptNo,
                    errorReportedDate: data.errorReportedDate,
                    userName: data.userName,
                    noOfReceipts: data.noOfReceipts,
                    contactNo: data.contactNo,
                    pisNumber: data.pisNumber,
                    rejectedDate: data.rejectedDate,
                    nachStatus: data.nachStatus,
                    nachMode: data.nachMode,
                    allocateduser: data.allocateduser,
                  ),
                );
              }
            }
          } else if (element == kHelpdeskNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    ticketid: data.ticketid,
                    allocateduser: data.allocateduser,
                    ticketstatus: data.ticketstatus,
                    isNotificationRead: false,
                    receiptNumber: data.receiptNo,
                  ),
                );
              }
            }
          } else if (element == kFocuCustomerNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(ObjectId().toString(),
                      notificationTime: data.notificationDateTime,
                      notificationType: element,
                      notificationTitle: data.notificationtitle,
                      notificationSubtype: data.notificationSubtype,
                      loanAccountNumber: data.loanAccountNumber,
                      allocateduser: data.allocateduser,
                      isNotificationRead: false),
                );
              }
            }
          } else if (element == kDispositionLinkedLoanNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    isNotificationRead: false,
                    subDisposition: data.subDisposition,
                    loanAccountNumber: data.loanAccountNumber,
                  ),
                );
              }
            }
          } else if (element == kPaymentLinkedLoanNotificationType ||
              element == kDatamartLinkedLoanNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    isNotificationRead: false,
                    notificationSubtype: data.notificationSubtype,
                    loanAccountNumber: data.loanAccountNumber,
                  ),
                );
              }
            }
          } else if (element == kAccountLinkedLoanNotificationType) {
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                notificationDBDataList.add(
                  CollectionsNotificationsDB(
                    ObjectId().toString(),
                    notificationTime: data.notificationDateTime,
                    notificationType: element,
                    isNotificationRead: false,
                    notificationSubtype: data.notificationSubtype,
                    loanAccountNumber: data.loanAccountNumber,
                    addressOrContactType: data.addressOrContactType,
                  ),
                );
              }
            }
          } else if (element == kFESRVisitNotificationType) {
            List<NotificationsListData> categorisedClubbedSelfNotification = [];
            List<NotificationsListData> categorisedClubbedJointNotification =
                [];
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                if (data.srVisitStatus == kFESelfNotificationSubType) {
                  categorisedClubbedSelfNotification.add(data);
                } else if (data.srVisitStatus ==
                    kSupervisorJointNotificationSubType) {
                  categorisedClubbedJointNotification.add(data);
                }
              }
              if (categorisedClubbedSelfNotification.isNotEmpty) {
                notificationDBDataList.add(
                    _getSelfAndJointVisitNotificationsData(
                        categorisedClubbedNotification:
                            categorisedClubbedSelfNotification,
                        notificationType: element ?? ""));
                categorisedClubbedSelfNotification.clear();
              }
              if (categorisedClubbedJointNotification.isNotEmpty) {
                notificationDBDataList.add(
                    _getSelfAndJointVisitNotificationsData(
                        categorisedClubbedNotification:
                            categorisedClubbedJointNotification,
                        notificationType: element ?? ""));
                categorisedClubbedJointNotification.clear();
              }
            }
          } else if (element == kABMACMSRVisitNotificationType) {
            List<NotificationsListData> categorisedClubbedSelfNotification = [];
            List<NotificationsListData>
                categorisedClubbedJointNotificationList = [];
            List<NotificationsListData>
                categorisedClubbedJointNotificationFilterList = [];
            for (var item in categorisedNotifications) {
              for (NotificationsListData data
                  in (item.notificationsListData ?? [])) {
                if (data.srVisitStatus == kSupervisorSelfNotificationSubType) {
                  categorisedClubbedSelfNotification.add(data);
                } else if (data.srVisitStatus ==
                    kSupervisorJointNotificationSubType) {
                  categorisedClubbedJointNotificationList.add(data);
                }
              }
              if (categorisedClubbedSelfNotification.isNotEmpty) {
                notificationDBDataList.add(
                    _getSelfAndJointVisitNotificationsData(
                        categorisedClubbedNotification:
                            categorisedClubbedSelfNotification,
                        notificationType: element ?? ""));
                categorisedClubbedSelfNotification.clear();
              }
              if (categorisedClubbedJointNotificationList.isNotEmpty) {
                List<String> allocatedUserWithMultipleEntries =
                    categorisedClubbedJointNotificationList
                        .map((e) => e.allocateduser ?? "")
                        .toSet()
                        .toList();

                for (var allocatedUser in allocatedUserWithMultipleEntries) {
                  for (var data in categorisedClubbedJointNotificationList) {
                    if (allocatedUser == data.allocateduser) {
                      categorisedClubbedJointNotificationFilterList.add(data);
                    }
                  }

                  notificationDBDataList.add(
                      _getSelfAndJointVisitNotificationsData(
                          categorisedClubbedNotification:
                              categorisedClubbedJointNotificationFilterList,
                          notificationType: element ?? ""));

                  categorisedClubbedJointNotificationFilterList.clear();
                }
              }
            }
          } else {
            List<NotificationsListData> categorisedClubbedNotification = [];
            for (var element in categorisedNotifications) {
              element.notificationsListData?.forEach((element) {
                categorisedClubbedNotification.add(element);
              });
            }

            notificationDBDataList.add(
              CollectionsNotificationsDB(
                ObjectId().toString(),
                notificationTime: _getMostUpdatedNotificationTime(
                    categorisedClubbedNotification),
                notificationType: element,
                loanAccounts:
                    _getLoanAccounts(categorisedClubbedNotification) ?? [],
                isNotificationRead: false,
              ),
            );
          }
        }
      }
    }
    return notificationDBDataList;
  }

  CollectionsNotificationsDB _getSelfAndJointVisitNotificationsData(
      {required List<NotificationsListData> categorisedClubbedNotification,
      required String notificationType}) {
    return CollectionsNotificationsDB(
      ObjectId().toString(),
      notificationTime:
          _getMostUpdatedNotificationTime(categorisedClubbedNotification),
      notificationType: notificationType,
      notificationSubtype:
          categorisedClubbedNotification.first.srVisitStatus ?? "",
      notificationId: categorisedClubbedNotification.first.notificationId,
      loanAccounts: _getLoanAccounts(categorisedClubbedNotification) ?? [],
      userName: categorisedClubbedNotification.first.userName ?? "",
      navigateTo: kAllocatedAccountsScreen,
      srVisitStatus: categorisedClubbedNotification.first.srVisitStatus ?? "",
      isNotificationRead: false,
    );
  }

  DateTime _getMostUpdatedNotificationTime(
      List<NotificationsListData> notificationList) {
    DateTime currentDate =
        notificationList.last.notificationDateTime ?? DateTime.now().toLocal();
    currentDate = DateTime(currentDate.year, currentDate.month, currentDate.day,
        currentDate.hour, currentDate.minute);
    return currentDate;
  }

  Iterable<String?>? _getLoanAccounts(
      List<NotificationsListData> notificationsData) {
    return notificationsData.map((data) => data.loanAccountNumber);
  }
}
