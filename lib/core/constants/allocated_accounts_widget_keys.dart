import "package:flutter/material.dart";

class AllocatedAccountsWidgetKeys {
  static final searchResultBackKey = Key("search_result_back_key");
  static final mainSearchKey = Key("main_search_key");
  static final searchResultKey = Key("search_results_key");
  static final noDataFoundKey = Key("no_data_found_key");
  static final filterChipKey = Key("filter_chip_key");
  static final sortChipKey = Key("sort_chip_key");
  static final sortFilterByFEKey = Key("filter_by_fe_sort_key");
  static final filterAndSortKey = Key("filter_and_sort_key");
  static final mainFilterKey = Key("main_filter_key");
  static final subFilterCheckBoxKey = Key("sub_filter_checkbox_key");
  static final subFilterRadioBoxKey = Key("sub_filter_radio_key");
  static final applyFilterKey = Key("apply_filter_key");
  static final clearAllFilterKey = Key("clear_all_filter_key");
  static final closeFilterKey = Key("close_filter_key");
  static final accountCardKey = Key("account_card_key");
  static final accountKebabMenuKey = GlobalKey();
}

class ViewPayInSlipWidgetKeys {
  static final chipFilter = Key("chip_filter");
  static final loadingIndicator = Key("loading_indicator");
  static final scaffold = Key("scaffold");
  static final listview = Key("listview");
}

class BankBranchDepositionWidgetKeys {
  static final backButton = Key("back_button");
  static final ackSlip = Key("ack_slip");
}

class AttachmentsWidgetKeys {
  static final scaffold = Key("scaffold");
}

class CollectPaymentWidgetKeys {
  static final scaffold = Key("scaffold");
  static final submitButton = Key("submit_button");
  static final dynamicQr = Key("dynamic_qr");
  static final successAlert = Key("success_alert");
  static final totalOverdueAmount = Key("total_overdue_amount");
  static final showAmountInfoView = Key("show_amount_info_view");
}

class PaymentScreenWidgetKeys {
  static final scaffold = Key("scaffold");
  static final accountCardKey = Key("account_card_key");
  static final sendPaymentButton = Key("send_payment_button");
  static final collectPaymentButton = Key("collect_payment_button");
}

class UnBatchedDepositionWidgetKeys {
  static final dialogKey = Key("dialog_key");
}

class AccountDetailWidgetKeys {
  static final floatingButtonKey =
      ValueKey("floating_action_button_scroll_to_top");
}

class PerformanceDetailsWidgetKeys {
  static final performanceBackKey = Key("performance_back_key");
}

class AddContactWidgetKeys {
  static final scaffold = Key("k_add_contact_scaffold");
  static final verifyButton = Key("k_verify");
  static final numberTextField = Key("k_number_TextField");
}

class AddContactOtpWidgetKeys {
  static final scaffold = Key("k_add_contact_otp_scaffold");
  static final backButton = Key("k_back_button");
  static final verifyButton = Key("k_verify");
  static final numberTextField = Key("k_number_TextField");
}
