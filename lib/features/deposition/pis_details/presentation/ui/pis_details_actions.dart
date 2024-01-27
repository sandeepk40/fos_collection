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

  Future<void> onDepositPayInSlipTap(BuildContext context,
      PISDetailsState state, bool isHaveRejectedPIS) async {
    if (isHaveRejectedPIS) {
      _showErrorDialog(context);
    } else {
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

  void _showErrorDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return CustomDialogBoxWidget(
            title: context
                .dispositionAndDepositionLocalization.rejectedPISErrorTitle,
            primaryButtonTitle:
                context.dispositionAndDepositionLocalization.rectifyNow,
            image: AppAsset.document_failed,
            isCloseButtonVisible: true,
            onCloseButtonClick: () {
              Navigator.pop(context);
            },
            onPrimaryButtonClick: () {
              Navigator.pop(context);
            },
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: context.dispositionAndDepositionLocalization
                      .rejectedPISErrorMessage,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
          );
        });
  }
}
