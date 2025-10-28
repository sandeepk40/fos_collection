import "package:flutter/cupertino.dart";

class DispositionHistoryWidgetKeys {
  static final scaffold = Key("scaffold");
  static final searchWidget = Key("search_widget");
  static final chipList = Key("chipList");
  static final listRecord = Key("list_records");
  static final ptpHistory = Key("ptp_history");
  static final allMom = Key("all_mom");
  static final failureSnakbar = Key("snackbar");
}

class DispositionHistoryDetailsWidgetKeys {
  static final scaffold = Key("scaffold");
  static final ptpfields = Key("ptp_fields");
  static final loader = Key("loader");
  static final snackbar = Key("snackbar");
  static final noDataFound = Key("no_data_found");
}

class RecordPTPWidgetKeys {
  static final scaffold = Key("k_record_ptp_mom_scaffold");
  static final backButton = Key("k_back_button");
  static final modeOfContactWidgetKey = Key("k_ModeOfContactWidget");
  static final dispositionWidgetKey = Key("k_disposition_drop_down");
  static final personContactedWidgetKey = Key("k_person_contact_drop_down");
  static final amountWidgetKey = Key("k_amount_field");
  static final ptpDateWidgetKey = Key("k_ptp_date");
  static final timeWidgetKey = Key("k_time");
  static final addressWidgetKey = Key("k_address");
  static final commentsWidgetKey = Key("k_comments");
  static final submitWidgetKey = Key("k_submit_button");
  static final popUpWidgetKey = Key("k_DialogBoxWidget_OnSubmit");
  static final subDispositionWidgetKey = Key("k_sub_disposition_drop_down");
  static final contactNumberWidgetKey = Key("k_contact_number_widget");
  static final bottomSheetContactNumberWidgetKey =
      Key("k_bottom_sheet_contact_gesture_detect");
  static final contactNumberListItemTappedWidgetKey =
      Key("k_contact_number_list_item_tapped");
  static final haveYouSeenVehicleWidgetKey = Key("k_have_you_seen_vehicle");
  static final haveYouSeenCollateralWidgetKey = Key("k_have_you_seen_collateral");
}
