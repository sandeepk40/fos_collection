final class QuickUtilitiesModel {
  QuickUtilitiesModel({required this.menu, this.title = "", this.badgeCount});

  final String title;
  final QuickUtilMenu menu;
  final String? badgeCount;
}

enum QuickUtilMenu { feTracking, account, rollRate, calendar, focusCustomer }
