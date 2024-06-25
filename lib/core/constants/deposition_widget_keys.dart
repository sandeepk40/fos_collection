import "package:flutter/material.dart";

class UnBatchedDepositionWidgetKeys {
  static final dialogKey = Key("dialog_key");
  static final errorDialogKey = Key("error_dialog_key");
  static final showLoaderKey = Key("k_showLoader_ImageViewWidget");
  static final currentReceiptsView = Key("current_receipts_view");
  static final rejectedReceiptsView = Key("rejected_receipts_view");
  static final unBatchedReceiptsView = Key("unbatched_receipts_view");
}

class ViewPayInSlipWidgetKeys {
  static final chipFilter = Key("chip_filter");
  static final loadingIndicator = Key("loading_indicator");
  static final scaffold = Key("scaffold");
  static final listview = Key("listview");
}

class CancelPayInSlipWidgetKeys {
  static final loadingIndicator = Key("loading_indicator");
  static final backButton = Key("back_button");
  static final selectAllCheckbox = Key("select_all_checkbox");
}

class ReportErrOnReceiptWidgetKeys {
  static final backButton = Key("back_button");
  static final showLoader = Key("k_showLoader_ImageViewWidget");
  static final recentReceiptView = Key("recent_receipt_view");
  static final rejectedReceiptsView = Key("rejected_receipts_view");
}

class BankBranchDepositionWidgetKeys {
  static final bankBranchScaffold =
      Key("bank_branch_deposition_screen_scaffold");
  static final snackBar = Key("snackbarview_bank_branch_deposition");
  static final backButton = Key("back_button");
  static final ackSlip = Key("ack_slip");
  static final dialogKey = Key("CustomDialogBoxWidget");
  static final loaderKey = ValueKey("k_showLoader_ImageViewWidget");
  static final addAckCardWidget = ValueKey("add_ack_card_widget");
}

class RemoveErrReceiptsWidgetKeys {
  static final loadingIndicator = Key("loading_indicator");
  static final backButton = Key("back_button");
  static final selectAllCheckbox = Key("select_all_checkbox");
  static final cashListview = Key("cash_receipts_listview");
  static final chequeListview = Key("cheque_receipts_listview");
  static final ddListview = Key("dd_receipts_listview");
}
