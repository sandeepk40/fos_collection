import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "../bloc/pis_details_state.dart";

class PISDetailsActions {
  PISDetailsActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> onDepositPayInSlipTap(
      BuildContext context, PISDetailsState state) async {
    if (state.pisDetailsEntity != null) {
      collectionGlobalNavigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (context) {
            return BankBranchDepositionScreen(
              bankBranchDepositionEntity: BankBranchDepositionEntity(
                  payInSlipNo: state.pisDetailsEntity?.payInSlipNo ?? "",
                  paymentMode: state.pisDetailsEntity?.paymentMode ?? "",
                  totalNoOfReceipts:
                      state.pisDetailsEntity?.receiptDataEntity?.length ?? 0,
                  payInSlipAmount: state.pisDetailsEntity?.totalAmount ?? 0.0,
                  receiptDetails:
                      state.pisDetailsEntity?.receiptDataEntity ?? []),
            );
          },
        ),
      );
    }
  }
}
