import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../account_details/domain/entities/account_details_entity.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";
import "../bloc/linked_loan_bloc.dart";

class LinkedLoanScreenActions {
  Future<void> navigateToAccountDetailScreen(BuildContext context,
      {String? hpaNumber,
      List<ContactNumberEntity>? contactNumbers,
      String? userName}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.accountDetails),
        builder: (context) {
          return AccountDetailsScreen(
            hpaNumber: hpaNumber ?? "",
            contactNumbers: contactNumbers ?? [],
            userName: userName,
            customerEmail: "",
            contactAddresses: [],
          );
        },
      ),
    );
  }

  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber,
      {AccountDetailsEntity? accountDetailsEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
        builder: (context) {
          return RecordPtpPage(
            hpaNumber: hpaNumber ?? "",
            isAllocatedUser: false,
          );
        },
      ),
    ).then((value) => context.read<LinkedLoanBloc>().add(
        FetchLinkedLoanEvent(accountDetailsEntity ?? AccountDetailsEntity())));
  }

  Future<void> onPaymentButtonTap(BuildContext context, String? hpaNumber,
      {AccountDetailsEntity? accountDetailsEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
        builder: (context) {
          return RecordPtpPage(
              hpaNumber: hpaNumber ?? "",
              isAllocatedUser: false,
              isSendPaymentLinkStatus: false,
              isCollectPaymentStatus: true);
        },
      ),
    ).then((value) => context.read<LinkedLoanBloc>().add(
        FetchLinkedLoanEvent(accountDetailsEntity ?? AccountDetailsEntity())));
  }
}
