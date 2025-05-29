import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../history_details/presentation/bloc/disposition_history_details_bloc.dart";
import "../../../history_details/presentation/ui/disposition_history_details_screen.dart";
import "../bloc/disposition_history_bloc.dart";

class DispositionHistoryActions {
  DispositionHistoryActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> onTapPtpMomHistoryCard(
      BuildContext context, String hpaNumber, String refrenceNumber) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.dispositionHistoryDetailsScreen),
          builder: (context) {
      return BlocProvider(
        create: (context) => DispositionHistoryDetailsBloc()
          ..add(IntialDataHistoryDetailsEvent(
              hpaNumber: hpaNumber, refrenceNumber: refrenceNumber)),
        child: DispositionHistoryDetailsScreen(),
      );
    }));
  }

  void onTapSearchHpa(BuildContext context, {String hpaNumber = ""}) {
    BlocProvider.of<DispositionHistoryBloc>(context).add(
      DispositionHistoryApiEvent(hpaNumber: hpaNumber, isSearch: true),
    );
  }

  void onTapPtpMomHistoryFilter(BuildContext context,
      DispositionHistoryFilterType ptpMomHistoryFilterType) {
    BlocProvider.of<DispositionHistoryBloc>(context).add(
      OnTapDispositionHistoryChipFilterTypeEvent(
        dispositionHistoryFilterType: ptpMomHistoryFilterType,
      ),
    );
  }
}
