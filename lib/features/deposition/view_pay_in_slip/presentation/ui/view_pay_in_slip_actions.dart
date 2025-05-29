import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../pis_details/data/model/pis_details_request_model.dart";
import "../../../pis_details/presentation/bloc/pis_details_bloc.dart";
import "../../../pis_details/presentation/ui/pis_details_screen.dart";
import "../bloc/view_pay_in_slip_bloc.dart";

class ViewPayInSlipActions {
  ViewPayInSlipActions();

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

  Future<void> onViewPayInSlipCardTap(
      ViewPayInSlipLoadedState state, int index) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.pISDetailsScreen),
        builder: (context) {
          return BlocProvider(
            create: (context) => PISDetailsBloc()
              ..add(
                GetPISDetailsEvent(
                  pisDetailsRequestModel: PISDetailsRequestModel(
                      payInSlipNo: state.viewPayInSlips[index].payInSlipNo),
                ),
              ),
            child: PISDetailsScreen(
                viewPayInSlipEntity: state.viewPayInSlips[index],
                isRejectedPIS:
                    (state.pisTypeCount[ViewPayInSlipType.rejected] ?? 0) > 0),
          );
        },
      ),
    );
  }
}
