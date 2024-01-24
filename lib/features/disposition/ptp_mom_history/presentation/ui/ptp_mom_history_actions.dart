import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/ptp_mom_history_bloc.dart";

class PtpMomHistoryActions {
  PtpMomHistoryActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void onTapSearchHpa(BuildContext context, {String hpaNumber = ""}) {
    BlocProvider.of<PtpMomHistoryBloc>(context).add(
      PtpMomHistoryApiEvent(hpaNumber: hpaNumber, isSearch: true),
    );
  }

  void onTapPtpMomHistoryFilter(
      BuildContext context, PtpMomHistoryFilterType ptpMomHistoryFilterType) {
    BlocProvider.of<PtpMomHistoryBloc>(context).add(
      OnTapPtpMomChipFilterTypeEvent(
        ptpMomHistoryFilterType: ptpMomHistoryFilterType,
      ),
    );
  }
}
