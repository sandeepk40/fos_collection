import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/payment_link_screen.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../accounts/account_details/presentation/ui/view_soa_screen.dart";
import "../../../../common/soa/component/bloc/soa_bloc.dart";
import "../../../../payment/presentation/bloc/collect_payment_bloc.dart";
import "../../../../payment/presentation/ui/collect_payment_screen.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../bloc/payment_link_bloc.dart";
import "../bloc/payment_link_event.dart";
import "../bloc/record_ptp_bloc.dart";

class RecordPtpScreenActions {
  RecordPtpScreenActions();

  Future<void> viewSOANavigation(
      {required BuildContext context,
      required String hpaNumber,
      required String userID}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (buildContext) {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(
                  value: BlocProvider.of<RecordPtpBloc>(context)),
              BlocProvider<SOABloc>(
                create: (BuildContext context) => SOABloc(),
              ),
            ],
            child: ViewSOAScreen(contractNo: hpaNumber, empCode: userID),
          );
        },
      ),
    );
  }

  Future<void> paymentLinkANavigation(RecordPtpEntity recordPtpEntity) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => PaymentLinkBloc()
            ..add(InitialPaymentLinkEvent(recordPtpEntity: recordPtpEntity)),
          child: PaymentLinkScreen(),
        ),
      ),
    );
  }

  Future<void> collectPaymentNavigation(BuildContext context) async {
    RecordPtpEntity? recordPtpEntity =
        context.read<RecordPtpBloc>().recordPtpMomEntity;
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => CollectPaymentBloc()
            ..add(InitialCollectPaymentEvent(recordPtpEntity: recordPtpEntity)),
          child: CollectPaymentScreen(),
        ),
      ),
    );
  }
}
