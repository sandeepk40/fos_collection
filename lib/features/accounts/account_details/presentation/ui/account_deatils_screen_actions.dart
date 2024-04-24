import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../data/model/account_details_request_model.dart";
import "../bloc/account_details_bloc.dart";

class AccountDetailsScreenActions {
  AccountDetailsScreenActions();

  Future<void>? recordPTPButtonTapped(
      {required BuildContext context,
      required String hpaNumber,
      required bool allocatedToCurrentUser,
      required List<ContactNumberEntity> listContactNumber,
      required String customerEmail}) {
    return collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(
        hpaNumber: hpaNumber,
        isAllocatedUser: allocatedToCurrentUser,
      );
    })).then((value) {
      context.read<AccountDetailsBloc>().add(GetAccountDetailsEvent(
          listContactNumbers: listContactNumber,
          customerEmail: customerEmail,
          accountDetailsRequestModel:
              AccountDetailsRequestModel(hpaNumber: hpaNumber)));
    });
  }

  Future<void>? collectPaymentButtonTapped(
      {required BuildContext context,
      required String hpaNumber,
      required bool allocatedToCurrentUser,
      required bool isCollectPaymentStatus}) {
    return collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(
        hpaNumber: hpaNumber ?? "",
        isAllocatedUser: allocatedToCurrentUser ?? true,
        isCollectPaymentStatus: true,
      );
    })).then((value) {
      context.read<AccountDetailsBloc>().add(GetBatteryLevelAccDetailsEvent());
    });
  }

  Future<void>? paymentLinkButtonTapped(
      {required BuildContext context,
      required String hpaNumber,
      required bool allocatedToCurrentUser,
      required bool isSendPaymentLinkStatus}) {
    return collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(
        hpaNumber: hpaNumber ?? "",
        isAllocatedUser: allocatedToCurrentUser,
        isSendPaymentLinkStatus: true,
      );
    })).then((value) {
      context.read<AccountDetailsBloc>().add(GetBatteryLevelAccDetailsEvent());
    });
  }

  Future<void> navigateToRecordPTP(String hpaNumber) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(hpaNumber: hpaNumber);
    }));
  }
}
