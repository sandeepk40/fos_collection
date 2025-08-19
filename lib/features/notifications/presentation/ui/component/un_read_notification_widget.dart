import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../domain/entities/notification_entity.dart";

class UnReadNotificationCardWidget extends StatelessWidget {
  final Function(NotificationEntity) onTap;
  final NotificationEntity item;
  const UnReadNotificationCardWidget(this.item, {Key? key, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: Constants.kSize15,
          right: Constants.kSize15,
          top: Constants.kSize5),
      child: GestureDetector(
        onTap: () => onTap(item),
        child: Card(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Constants.kSize10),
          ),
          color: context
              .getColor(AppColor.primary_white), // Set the card to transparent
          child: Container(
            decoration: BoxDecoration(
                color: context.getColor(item.isNotificationReadByUser ?? false
                    ? AppColor.primary_white
                    : AppColor.secondary_light_blue2),
                border: Border(
                  left: BorderSide(
                    color: context.getColor(
                        item.isNotificationReadByUser ?? false
                            ? AppColor.primary_white
                            : AppColor.secondary_blue),
                    width: Constants.kSize5,
                  ),
                )),
            child: Padding(
              padding: const EdgeInsets.all(Constants.kSize10),
              child: Wrap(
                runSpacing: Constants.kSize8,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "${_getReadableTitle(notificationEntity: item, context: context)}",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: context.getColor(AppColor.primary_black)),
                        ),
                      ),
                      Text(
                        item.notificationTime ?? "",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: context
                                .getColor(AppColor.primary_disabled_grey)),
                      ),
                    ],
                  ),
                  Text(
                    "${_getReadableContent(item.loanAccounts?.length ?? 0, context: context, notificationEntity: item)}",
                    style: TextStyle(
                        fontWeight: FontWeight.normal,
                        color: context.getColor(AppColor.primary_black)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String? _getReadableTitle(
      {required NotificationEntity notificationEntity,
      required BuildContext context}) {
    switch (notificationEntity.notificationType) {
      case kAllocatedAccountsNotificationType:
        return context.collectionCommonLocalization
            .newAllocatedAccountCaseNotificationHeader;

      case kCCReferredNotificationType:
        return context.collectionCommonLocalization.newCCCaseNotificationHeader;

      case kHelpdeskNotificationType:
        return context.collectionCommonLocalization.ticketHasBeenResolved;

      case kReceiptWithErrorNotificationType:
        return context
            .collectionCommonLocalization.receiptWithErrorNotificationHeader;

      case kReceiptWithErrorAbmAcmNotificationType:
        return "${context.collectionCommonLocalization.errorReceiptNotificationTitlePrefix} ${notificationEntity.userName} ${context.collectionCommonLocalization.errorReceiptNotificationTitlePrefix1} ${notificationEntity.noOfReceipts} ${context.collectionCommonLocalization.errorReceiptNotificationTitleSuffix}";

      case kRejectedPisForAbmAcmNotificationType:
        return "${context.collectionCommonLocalization.rejectedPisNotificationTitlePrefix} ${notificationEntity.pisNumber} ${context.collectionCommonLocalization.rejectedPisNotificationTitleSuffix}";

      case kDispositionLinkedLoanNotificationType:
        return _getSubDespositionTitle(
            notificationEntity.subDisposition, context);
      case kDatamartLinkedLoanNotificationType:
        return _getDataMartTitle(
            notificationEntity.notificationSubtype, context);

      case kPaymentLinkedLoanNotificationType:
        return _getPaymentMadeTitle(
            notificationEntity.notificationSubtype, context);

      case kFocuCustomerNotificationType:
        return notificationEntity.notificationTitle;

      case kAccountLinkedLoanNotificationType:
        return _getAccountChangeTitle(
            notificationEntity.notificationSubtype, context);

      case kSupervisorVisitAbmAcmNotificationType:
        return "${context.collectionCommonLocalization.supervisorVisitNotificationTitle}";

      case kNACHNotificationType:
        return _getNACHChangeTitle(context,
            nachStatus: notificationEntity.nachStatus,
            nachMode: notificationEntity.nachMode,
            loanAccountNumber: notificationEntity.loanAccountNumber);

      case kAssignTask:
        return notificationEntity.notificationTitle;

      case kFESRVisitNotificationType:
        return _getFESRVisitChangeTitle(context, notificationEntity);

      case kABMACMSRVisitNotificationType:
        return _getABMACMSRVisitChangeTitle(context, notificationEntity);

      case kRejectedPisNotificationType:
        return "${context.collectionCommonLocalization.rejectedPisNotificationHeaderPrefix} ${notificationEntity.pisNumber} ${context.collectionCommonLocalization.rejectedPisNotificationHeaderSuffix}";

      case kSuperVisorVisitNotificationType:
        return _getSuperVisorVisitChangeTitle(context, notificationEntity);
      default:
        return null;
    }
  }

  String? _getReadableContent(int count,
      {required BuildContext context,
      required NotificationEntity notificationEntity}) {
    switch (notificationEntity.notificationType) {
      case kAllocatedAccountsNotificationType:
        return "$count ${context.collectionCommonLocalization.newAllocatedAccountCaseNotificationBody}";

      case kCCReferredNotificationType:
        return "${context.collectionCommonLocalization.ccNotificationBodyPrefix} $count ${context.collectionCommonLocalization.ccNotificationBodySuffix}";
      case kHelpdeskNotificationType:
        return "${context.collectionCommonLocalization.helpdeskNotificationSubtitlePrefix} ${notificationEntity.ticketid} ${context.collectionCommonLocalization.helpdeskNotificationSubtitleSuffix}";

      case kFocuCustomerNotificationType:
        return notificationEntity.notificationSubtype;

      case kReceiptWithErrorNotificationType:
        int noOfDays =
            (notificationEntity.errorReportedDate?.isNotEmpty ?? false)
                ? DateTime.parse(notificationEntity.errorReportedDate!)
                    .difference(DateTime.now().toLocal())
                    .inDays
                    .abs()
                : 0;
        return "${context.collectionCommonLocalization.receiptErrorNotificationBodyPrefix} ${notificationEntity.receiptNo} ${context.collectionCommonLocalization.receiptErrorNotificationBodySuffix} $noOfDays ${context.collectionCommonLocalization.days}.";

      case kReceiptWithErrorAbmAcmNotificationType:
        return "${notificationEntity.userName} ${context.collectionCommonLocalization.errorReceiptNotificationContentPrefix} ${notificationEntity.noOfReceipts} ${context.collectionCommonLocalization.errorReceiptNotificationContentSuffix}";

      case kRejectedPisForAbmAcmNotificationType:
        return "${context.collectionCommonLocalization.rejectedPisNotificationTitlePrefix} ${notificationEntity.pisNumber} ${context.collectionCommonLocalization.rejectedPisNotificationContentPrefix} ${notificationEntity.userName} ${context.collectionCommonLocalization.rejectedPisNotificationContentPrefix1} ${DateTime.now().difference(DateTime.parse(notificationEntity.rejectedDate ?? "")).abs().inDays} ${context.collectionCommonLocalization.rejectedPisNotificationContentSuffix}";
      case kDispositionLinkedLoanNotificationType:
        return _getSubDespositionBody(
          subDesposition: notificationEntity.subDisposition,
          loanAccountNumber: notificationEntity.loanAccountNumber,
          context: context,
        );

      case kDatamartLinkedLoanNotificationType:
        return _getDataMartBody(
          notificationSubtype: notificationEntity.notificationSubtype,
          loanAccountNumber: notificationEntity.loanAccountNumber,
          context: context,
        );

      case kPaymentLinkedLoanNotificationType:
        return _getPaymentMadeBody(
          notificationSubtype: notificationEntity.notificationSubtype,
          loanAccountNumber: notificationEntity.loanAccountNumber,
          context: context,
        );

      case kAccountLinkedLoanNotificationType:
        return _getAccountChangeBody(
          notificationSubtype: notificationEntity.notificationSubtype,
          loanAccountNumber: notificationEntity.loanAccountNumber,
          addressOrContactType: notificationEntity.addressOrContactType,
          context: context,
        );
      case kSupervisorVisitAbmAcmNotificationType:
        return "${context.collectionCommonLocalization.supervisorVisitNotificationBodyPrefix} ${notificationEntity.loanAccountNumber} ${context.collectionCommonLocalization.supervisorVisitNotificationBodyPrefix1} ${notificationEntity.userName} ${context.collectionCommonLocalization.supervisorVisitNotificationBodySuffix}";
      case kNACHNotificationType:
        return _getNACHChangeBody(
          notificationSubtype: notificationEntity.nachStatus,
          loanAccountNumber: notificationEntity.loanAccountNumber,
          context: context,
        );
      case kFESRVisitNotificationType:
        return _getFESRVisitChangeBody(context, notificationEntity);
      case kAssignTask:
        return notificationEntity.notificationSubtype;

      case kABMACMSRVisitNotificationType:
        return _getABMACMSRVisitChangeBody(context, notificationEntity);

      case kRejectedPisNotificationType:
        return "${context.collectionCommonLocalization.rejectedPisNotificationBodyPrefix} ${notificationEntity.pisNumber} ${context.collectionCommonLocalization.rejectedPisNotificationBodySuffix}";
      case kSuperVisorVisitNotificationType:
        return _getSuperVisorVisitChangeBody(context, notificationEntity);
      default:
        return null;
    }
  }

  String? _getDataMartBody(
      {String? notificationSubtype,
      String? loanAccountNumber,
      required BuildContext context}) {
    switch (notificationSubtype) {
      case kNPA:
        return "${context.collectionCommonLocalization.npaNotificationBodyPrefix} $loanAccountNumber ${context.collectionCommonLocalization.npaNotificationBodySuffix}";

      case kPNPA:
        return "${context.collectionCommonLocalization.probableNPANotificationBodyPrefix} $loanAccountNumber ${context.collectionCommonLocalization.probableNPANotificationBodySuffix}";

      case kRepossession:
        return "${context.collectionCommonLocalization.repossessionNotificationBody} $loanAccountNumber";

      case kLegal:
        return "${context.collectionCommonLocalization.legalActionNotificationBody} $loanAccountNumber";

      default:
        return null;
    }
  }

  String? _getDataMartTitle(
    String? notificationSubtype,
    BuildContext context,
  ) {
    switch (notificationSubtype) {
      case kNPA:
        return context.collectionCommonLocalization.npaNotificationTitle;

      case kPNPA:
        return context
            .collectionCommonLocalization.probableNPANotificationTitle;

      case kRepossession:
        return context
            .collectionCommonLocalization.repossessionNotificationTitle;

      case kLegal:
        return context
            .collectionCommonLocalization.legalActionNotificationTitle;

      default:
        return null;
    }
  }

  String? _getPaymentMadeBody(
      {String? notificationSubtype,
      String? loanAccountNumber,
      required BuildContext context}) {
    switch (notificationSubtype) {
      case kNPA:
        return "${context.collectionCommonLocalization.paymentOnNPANotificationBody} $loanAccountNumber";

      case kNonNPA:
        return "${context.collectionCommonLocalization.paymentOnNonNPANotificationBody} $loanAccountNumber";

      default:
        return null;
    }
  }

  String? _getPaymentMadeTitle(
    String? notificationSubtype,
    BuildContext context,
  ) {
    switch (notificationSubtype) {
      case kNPA:
        return context
            .collectionCommonLocalization.paymentOnNPANotificationTitle;

      case kNonNPA:
        return context
            .collectionCommonLocalization.paymentOnNonNPANotificationTitle;

      default:
        return null;
    }
  }

  String? _getSubDespositionBody(
      {String? subDesposition,
      String? loanAccountNumber,
      required BuildContext context}) {
    switch (subDesposition) {
      case kCustomerInJail:
        return "${context.collectionCommonLocalization.customerJailNotificationBody} $loanAccountNumber";

      case kVehicleSeizedByGovt:
        return "${context.collectionCommonLocalization.vehicleSeizedGovNotificationBody} $loanAccountNumber";

      case kCustomerWantsToSettle:
        return "${context.collectionCommonLocalization.customerSettleNotificationBody} $loanAccountNumber";

      case kCustomerExpired:
        return "${context.collectionCommonLocalization.customerExpiredNotificationBody} $loanAccountNumber";

      case kCanNotPayVehicleTheftStolen:
        return "${context.collectionCommonLocalization.vehicleStolenNotificationBody} $loanAccountNumber";

      case kVehicleAccident:
        return "${context.collectionCommonLocalization.vehicleAccidentNotificationBody} $loanAccountNumber";

      case kCustomerAndVehicleNotTraceable:
        return "${context.collectionCommonLocalization.customerNotTraceNotificationBody} $loanAccountNumber";

      case kCustomerNotTraceableAndVehicleTraceable:
        return "${context.collectionCommonLocalization.vehicleTraceableNotificationBody} $loanAccountNumber";

      default:
        return null;
    }
  }

  String? _getSubDespositionTitle(
      String? subDesposition, BuildContext context) {
    switch (subDesposition) {
      case kCustomerInJail:
        return context
            .collectionCommonLocalization.customerJailNotificationTitle;

      case kVehicleSeizedByGovt:
        return context
            .collectionCommonLocalization.vehicleSeizedGovNotificationTitle;

      case kCustomerWantsToSettle:
        return context
            .collectionCommonLocalization.customerSettleNotificationTitle;

      case kCustomerExpired:
        return context
            .collectionCommonLocalization.customerExpiredNotificationTitle;

      case kCanNotPayVehicleTheftStolen:
        return context
            .collectionCommonLocalization.vehicleStolenNotificationTitle;

      case kVehicleAccident:
        return context
            .collectionCommonLocalization.vehicleAccidentNotificationTitle;

      case kCustomerAndVehicleNotTraceable:
        return context
            .collectionCommonLocalization.customerNotTraceNotificationTitle;

      case kCustomerNotTraceableAndVehicleTraceable:
        return context
            .collectionCommonLocalization.vehicleTraceableNotificationTitle;

      default:
        return null;
    }
  }

  String? _getAccountChangeBody({
    String? notificationSubtype,
    String? loanAccountNumber,
    String? addressOrContactType,
    required BuildContext context,
  }) {
    switch (notificationSubtype) {
      case kContactAdded:
        return "${context.collectionCommonLocalization.newAddressContactNotificationBodyPrefix} $addressOrContactType ${context.collectionCommonLocalization.contactAddedNotificationBodySuffix} $loanAccountNumber";

      case kContactUpdated:
        return "$addressOrContactType ${context.collectionCommonLocalization.contactUpdatedNotificationBody} $loanAccountNumber";

      case kAddressAdded:
        return "${context.collectionCommonLocalization.newAddressContactNotificationBodyPrefix} $addressOrContactType ${context.collectionCommonLocalization.addressAddedNotificationBodySuffix} $loanAccountNumber";

      case kAddressUpdated:
        return "$addressOrContactType ${context.collectionCommonLocalization.addressUpdatedNotificationBody} $loanAccountNumber";

      default:
        return null;
    }
  }

  String? _getAccountChangeTitle(
    String? notificationSubtype,
    BuildContext context,
  ) {
    switch (notificationSubtype) {
      case kContactAdded:
        return context
            .collectionCommonLocalization.contactAddUpdateNotificationTitle;

      case kContactUpdated:
        return context
            .collectionCommonLocalization.contactAddUpdateNotificationTitle;

      case kAddressAdded:
        return context
            .collectionCommonLocalization.addressAddUpdateNotificationTitle;

      case kAddressUpdated:
        return context
            .collectionCommonLocalization.addressAddUpdateNotificationTitle;

      default:
        return null;
    }
  }

  String? _getNACHChangeTitle(BuildContext context,
      {String? nachStatus, String? nachMode, String? loanAccountNumber}) {
    if ((nachStatus ?? "").isNotEmpty) {
      switch (nachStatus!.capitalizeWithLowercase()) {
        case kSuccessText:
          return "$nachMode ${context.collectionCommonLocalization.nachMandateSuccessHeader}";

        case kActive:
          return "$nachMode ${context.collectionCommonLocalization.nachMandateSuccessHeader}";

        case kDeclined:
          return "$nachMode ${context.collectionCommonLocalization.nachMandateDeclinedHeader} $loanAccountNumber";

        case kPending:
          return "$nachMode ${context.collectionCommonLocalization.nachMandatePendingHeader}";

        default:
          return null;
      }
    }
    return null;
  }

  String? _getNACHChangeBody({
    String? notificationSubtype,
    String? loanAccountNumber,
    required BuildContext context,
  }) {
    if ((notificationSubtype ?? "").isNotEmpty) {
      switch (notificationSubtype!.capitalizeWithLowercase()) {
        case kSuccessText:
          return "${context.collectionCommonLocalization.nachMandateSuccessBody} $loanAccountNumber";

        case kActive:
          return "${context.collectionCommonLocalization.nachMandateSuccessBody} $loanAccountNumber";

        case kDeclined:
          return "${context.collectionCommonLocalization.nachMandateDeclinedBodyPrefix} $loanAccountNumber ${context.collectionCommonLocalization.nachMandateDeclinedBodySuffix}";

        case kPending:
          return "${context.collectionCommonLocalization.nachMandatePendingBodyPrefix} $loanAccountNumber ${context.collectionCommonLocalization.nachMandatePendingBodySuffix}";

        default:
          return null;
      }
    }
    return null;
  }

  String? _getFESRVisitChangeTitle(
      BuildContext context, NotificationEntity notificationEntity) {
    switch (notificationEntity.srVisitStatus) {
      case kSupervisorJointNotificationSubType:
        return context.collectionCommonLocalization.fEJointNotificationHeader;
      case kFESelfNotificationSubType:
        return context.collectionCommonLocalization.fESelfNotificationHeader;
      default:
        return null;
    }
  }

  String? _getFESRVisitChangeBody(
      BuildContext context, NotificationEntity notificationEntity) {
    switch (notificationEntity.srVisitStatus) {
      case kSupervisorJointNotificationSubType:
        return "${context.collectionCommonLocalization.fEJointNotificationBodyPrefix} ${notificationEntity.loanAccounts?.length} ${context.collectionCommonLocalization.fEJointNotificationBodySuffix}";
      case kFESelfNotificationSubType:
        return "${context.collectionCommonLocalization.fESelfNotificationBodyPrefix} ${notificationEntity.loanAccounts?.length} ${context.collectionCommonLocalization.fESelfNotificationBodySuffix}";
      default:
        return null;
    }
  }

  String? _getABMACMSRVisitChangeTitle(
      BuildContext context, NotificationEntity notificationEntity) {
    switch (notificationEntity.srVisitStatus) {
      case kSupervisorJointNotificationSubType:
        return context
            .collectionCommonLocalization.abmAcmJointNotificationHeader;
      case kSupervisorSelfNotificationSubType:
        return context
            .collectionCommonLocalization.abmAcmSelfNotificationHeader;
      default:
        return null;
    }
  }

  String? _getABMACMSRVisitChangeBody(
      BuildContext context, NotificationEntity notificationEntity) {
    switch (notificationEntity.srVisitStatus) {
      case kSupervisorJointNotificationSubType:
        return "${context.collectionCommonLocalization.abmAcmJointNotificationBodyPrefix} ${notificationEntity.userName} ${context.collectionCommonLocalization.abmAcmJointNotificationBodyMiddle} ${notificationEntity.loanAccounts?.length} ${context.collectionCommonLocalization.abmAcmJointNotificationBodySuffix}";
      case kSupervisorSelfNotificationSubType:
        return "${context.collectionCommonLocalization.abmAcmSelfNotificationBodyPrefix} ${notificationEntity.loanAccounts?.length} ${context.collectionCommonLocalization.abmAcmSelfNotificationBodySuffix}";
      default:
        return null;
    }
  }

  String? _getSuperVisorVisitChangeTitle(
      BuildContext context, NotificationEntity notificationEntity) {
    switch (notificationEntity.srVisitStatus) {
      case kSupervisorJointNotificationSubType:
        return "${context.collectionCommonLocalization.superVisorJointVisitHeader}";
      case kFESelfNotificationSubType:
        return "${context.collectionCommonLocalization.superVisorFESelfHeader}";
      case kSupervisorSelfNotificationSubType:
        return "${context.collectionCommonLocalization.superVisorSelfVisitHeader}";
      case kAutoClosedReceivedPaymentNotificationSubType:
        return "${context.collectionCommonLocalization.autoClosedReceivedPaymentHeader}";
      case kSupervisorReviewCompletedNotificationSubType:
        return "${context.collectionCommonLocalization.supervisorReviewCompletedHeader}";
      default:
        return null;
    }
  }

  String? _getSuperVisorVisitChangeBody(
      BuildContext context, NotificationEntity notificationEntity) {
    switch (notificationEntity.srVisitStatus) {
      case kSupervisorJointNotificationSubType:
        if (notificationEntity.srVisitActDate != null &&
            notificationEntity.srVisitActDate.toString().trim().isNotEmpty) {
          return "${notificationEntity.loanAccountNumber} ${context.collectionCommonLocalization.superVisorJointVisitDateBody} ${notificationEntity.srVisitActDate}";
        } else {
          return "${notificationEntity.loanAccountNumber} ${context.collectionCommonLocalization.superVisorJointVisitBody}";
        }

      case kFESelfNotificationSubType:
        if (notificationEntity.srVisitActDate != null &&
            notificationEntity.srVisitActDate.toString().trim().isNotEmpty) {
          return "${notificationEntity.loanAccountNumber}  ${context.collectionCommonLocalization.superVisorFESelfDateBody} ${notificationEntity.srVisitActDate}";
        } else {
          return "${notificationEntity.loanAccountNumber} ${context.collectionCommonLocalization.superVisorFESelfBody}";
        }
      case kSupervisorSelfNotificationSubType:
        if (notificationEntity.srVisitActDate != null &&
            notificationEntity.srVisitActDate.toString().trim().isNotEmpty) {
          return "${notificationEntity.loanAccountNumber}  ${context.collectionCommonLocalization.superVisorSelfVisitDateBody} ${notificationEntity.srVisitActDate}";
        } else {
          return "${notificationEntity.loanAccountNumber} ${context.collectionCommonLocalization.superVisorSelfVisitBody}";
        }
      case kAutoClosedReceivedPaymentNotificationSubType:
        return "${notificationEntity.loanAccountNumber} ${context.collectionCommonLocalization.autoClosedReceivedPaymentBody}";
      case kSupervisorReviewCompletedNotificationSubType:
        return "${context.collectionCommonLocalization.supervisorReviewCompletedBodyPrefix} ${notificationEntity.loanAccountNumber}${context.collectionCommonLocalization.supervisorReviewCompletedBodySuffix}";
      default:
        return null;
    }
  }
}
