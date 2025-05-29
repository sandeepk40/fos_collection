import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "../../../view_pay_in_slip/presentation/ui/view_pay_in_slip_screen.dart";

class BankBranchDepositionActions {
  BankBranchDepositionActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> onCloseOrOkButtonTapFromCustomDialog(
      {required BuildContext context,
      required bool? isFromRectification}) async {
    Navigator.pop(context);
    if (isFromRectification ?? false) {
      collectionGlobalNavigatorKey.currentState?.pop(true);
    } else {
      collectionGlobalNavigatorKey.currentState?.pushAndRemoveUntil(
          MaterialPageRoute(
              settings: RouteSettings(name: AppRouteNames.viewPayInSlip),
              builder: (context) {
                return BlocProvider(
                    create: (context) =>
                        ViewPayInSlipBloc()..add(GetViewPaySlipEvent()),
                    child: ViewPayInSlipScreen());
              }),
          (route) => route.isFirst);
    }
  }
}
