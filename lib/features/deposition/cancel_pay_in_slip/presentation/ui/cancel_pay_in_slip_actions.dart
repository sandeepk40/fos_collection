import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../pis_details/data/model/pis_details_request_model.dart";
import "../../../pis_details/presentation/bloc/pis_details_bloc.dart";
import "../../../pis_details/presentation/ui/pis_details_screen.dart";
import "../../../view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";

class CancelPayInSlipActions {
  CancelPayInSlipActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void onBackButtonTap({bool reloadPage = false}) {
    collectionGlobalNavigatorKey.currentState?.pop(reloadPage);
  }

  Future<void> onPayInSlipCardTap(
      ViewPayInSlipEntity viewPayInSlipEntity) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.pISDetailsScreen),
        builder: (context) {
          return BlocProvider(
            create: (context) => PISDetailsBloc()
              ..add(
                GetPISDetailsEvent(
                  pisDetailsRequestModel: PISDetailsRequestModel(
                      payInSlipNo: viewPayInSlipEntity.payInSlipNo),
                ),
              ),
            child: PISDetailsScreen(viewPayInSlipEntity: viewPayInSlipEntity),
          );
        },
      ),
    );
  }
}
