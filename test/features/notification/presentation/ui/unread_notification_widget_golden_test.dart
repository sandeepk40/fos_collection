import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/notifications/domain/entities/notification_entity.dart";
import "package:fos_collection/features/notifications/presentation/ui/component/un_read_notification_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<NotificationEntity> notificationList = [];
  var value = NotificationEntity(
      isNotificationReadByUser: false,
      notificationContent: "8 $kNewAllocatedAccountCaseNotificationBody",
      notificationType: kCCReferredNotificationType,
      notificationTime: "06-Jan, 20:38",
      notificationTitle: kNewAllocatedAccountCaseNotificationHeader);
  notificationList.add(value);
  value = NotificationEntity(
      isNotificationReadByUser: true,
      notificationTime: "07-Jan, 08:38",
      notificationContent: "$kCCNotificationBodyPrefix 4 $kCCNotificationBodySuffix",
      notificationType: kAllocatedAccountsNotificationType,
      notificationTitle: kNewCCCaseNotificationHeader);
  notificationList.add(value);

  /*testGoldens(
    "Notification Row",
        (tester) async {
      builder
          ..addScenario(
          "Unread Notification",
          UnReadNotificationCardWidget(notificationList.first, onTap: (item){}))
       ..addScenario(
          "Read Notification",
           UnReadNotificationCardWidget(notificationList.last, onTap: (item){}));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "unread_notification_golden_test");
    },
  );*/
}
