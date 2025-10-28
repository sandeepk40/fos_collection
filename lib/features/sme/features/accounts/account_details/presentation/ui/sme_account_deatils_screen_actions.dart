import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/constants/app_route.dart";
import "../../../../disposition/sme_record_ptp/presentation/ui/sme_record_ptp_screen.dart";
import "../../data/model/sme_account_details_request_model.dart";
import "../bloc/sme_account_details_bloc.dart";

class SmeAccountDetailsScreenActions {
  SmeAccountDetailsScreenActions();

  Future<void>? recordPTPButtonTapped(
      {required BuildContext context,
      required String hpaNumber,
      required bool allocatedToCurrentUser,
      required String customerEmail}) {
    return collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
            builder: (context) {
              return SmeRecordPtpPage(
                hpaNumber: hpaNumber,
                isAllocatedUser: allocatedToCurrentUser,
              );
            }))
        .then((value) {
      context.read<SmeAccountDetailsBloc>().add(GetAccountDetailsEvent(
          customerEmail: customerEmail,
          accountDetailsRequestModel:
              SmeAccountDetailsRequestModel(hpaNumber: hpaNumber)));
    });
  }

  Future<void> navigateToRecordPTP(String hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
        builder: (context) {
          return SmeRecordPtpPage(hpaNumber: hpaNumber);
        }));
  }
}
