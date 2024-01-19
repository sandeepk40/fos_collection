import "package:dls/assets/app_asset.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";

class PaymentScreenActions {
  PaymentScreenActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> openRaiseTicketScreen(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> openAccountDetailsScreen(BuildContext context,
      {required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.accountDetails),
        builder: (context) {
          return AccountDetailsScreen(
            hpaNumber: allocatedAccountEntity.loanAccountNumber,
            contactNumbers: [],
            customerEmail: allocatedAccountEntity.customerEmail ?? "",
          );
        }));
  }

  Future<void> openRecordPtpScreen(BuildContext context,
      {bool? isSendPayment,
      bool? isCollectPayment,
      required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return BlocProvider(
        create: (context) => RecordPtpBloc()
          ..add(GetAllocatedAccountEvent(
              hpaNumber: allocatedAccountEntity.loanAccountNumber,
              isAllocatedUser: allocatedAccountEntity.allocatedUser ?? true,
              isSendPaymentLinkStatus: isSendPayment,
              isCollectPaymentStatus: isCollectPayment)),
        child: RecordPtpScreen(),
      );
    }));
  }

  void showCallInProgressDialog(String message, BuildContext context) {
    showDialog(
      useRootNavigator: false,
      context: context,
      builder: (BuildContext context) {
        return DialogBoxWidget(
          image: AppAsset.circular_loader,
          title: message,
          subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [],
              )),
        );
      },
      barrierDismissible: false,
    );
  }

}
