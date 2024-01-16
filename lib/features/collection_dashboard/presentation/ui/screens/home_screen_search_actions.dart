import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";

class HomeScreenSearchActions {
  HomeScreenSearchActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.pop(context);
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return BlocProvider(
        create: (context) => RecordPtpBloc()
          ..add(GetAllocatedAccountEvent(
              hpaNumber: hpaNumber, isAllocatedUser: false)),
        child: RecordPtpScreen(),
      );
    }));
  }

  Future<void> onPaymentButtonTap(
      BuildContext context, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.pop(context);
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) {
          return BlocProvider(
            create: (context) => RecordPtpBloc()
              ..add(GetAllocatedAccountEvent(
                  hpaNumber: hpaNumber,
                  isAllocatedUser: false,
                  isSendPaymentLinkStatus: false,
                  isCollectPaymentStatus: true)),
            child: RecordPtpScreen(),
          );
        },
      ),
    );
  }
}
