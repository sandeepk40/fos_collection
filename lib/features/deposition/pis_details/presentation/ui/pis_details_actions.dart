import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "../../../cancel_pay_in_slip/presentation/bloc/cancel_pis_bloc.dart";
import "../../../cancel_pay_in_slip/presentation/ui/cancel_pay_in_slip_screen.dart";
import "../../../remove_receipt_error/presentation/bloc/remove_error_receipts_bloc.dart";
import "../../../remove_receipt_error/presentation/ui/remove_error_receipts_screen.dart";
import "../../../report_error_on_receipt/presentation/bloc/report_error_on_receipt_bloc.dart";
import "../../../report_error_on_receipt/presentation/ui/report_error_on_receipt_screen.dart";
import "../../../unbatched_deposition/presentation/bloc/deposition_bloc.dart";
import "../../../unbatched_deposition/presentation/ui/unbatched_deposition_screen.dart";
import "../../../view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "../../../view_pay_in_slip/presentation/ui/view_pay_in_slip_screen.dart";
import "../bloc/pis_details_bloc.dart";
import "../bloc/pis_details_state.dart";

class PISDetailsActions {
  PISDetailsActions();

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

  Future<void> onDepositPayInSlipTap(
      BuildContext context, PISDetailsState state) async {
    if (state.pisDetailsEntity != null) {
      collectionGlobalNavigatorKey.currentState?.push(
        MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.bankBranchDepositionScreen),
          builder: (context) {
            final bankBranchDepositionEntity = BankBranchDepositionEntity(
              payInSlipNo: state.pisDetailsEntity?.payInSlipNo ?? "",
              paymentMode: state.pisDetailsEntity?.paymentMode ?? "",
              totalNoOfReceipts:
                  state.pisDetailsEntity?.receiptDataEntity?.length ?? 0,
              payInSlipAmount: state.pisDetailsEntity?.totalAmount ?? 0.0,
              receiptDetails: state.pisDetailsEntity?.receiptDataEntity ?? [],
              isRectify: false,
              isCashCollectedOffline:
                  state.pisDetailsEntity?.isCashCollectedOffline ?? false,
            );
            return BankBranchDepositionScreen(
              bankBranchDepositionEntity: bankBranchDepositionEntity,
            );
          },
        ),
      );
    }
  }

  Future<void> navigateToDepositionScreen({
    bool isFromNotification = false,
    required BuildContext context,
    required PISDetailsState state,
  }) async {
    if (state.rectifyPisEntity != null) {
      if (isFromNotification) {
        collectionGlobalNavigatorKey.currentState?.push(
          MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.depositionScreen),
            builder: (context) {
              return BlocProvider(
                create: (context) => DepositionBloc()
                  ..add(FromRectifyClickEvent(
                      rectifyPisEntity: state.rectifyPisEntity,
                      pisDetailsEntity: state.pisDetailsEntity)),
                child: DepositionScreen(isFromNotification: true),
              );
            },
          ),
        );
      } else {
        context.read<DepositionBloc>().add(
            FromRectifyClickEvent(rectifyPisEntity: state.rectifyPisEntity));
      }
    }
  }

  Future<void> onReportErrorKebabMenuTap(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.reportErrorOnReceiptScreen),
          builder: (context) {
      return BlocProvider(
        create: (context) =>
            ReportErrorOnReceiptBloc()..add(GetReportErrorOnReceiptsEvent()),
        child: ReportErrorOnReceiptScreen(),
      );
    })).then((value) {
      if (value != null && (value is bool)) {
        BlocProvider.of<DepositionBloc>(context).add(
            GetDepositionUnBatchedPaymentsEvent(
                depositionChipFilterType:
                    DepositionChipFilterType.receiptsWithError,
                navigateTo: DepositionNavigatePage.unBatchedDepositionScreen));
      }
    });
  }

  Future<void> onViewPISKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.viewPayInSlip),
        builder: (context) {
          return BlocProvider(
            create: (context) =>
                ViewPayInSlipBloc()..add(GetViewPaySlipEvent()),
            child: ViewPayInSlipScreen(),
          );
        },
      ),
    );
  }

  Future<void> onCancelPISKebabMenuTap(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.cancelPayInSlipScreen),
        builder: (context) {
          return BlocProvider(
            create: (context) => CancelPISBloc()..add(GetPISListEvent()),
            child: CancelPayInSlipScreen(),
          );
        },
      ),
    ).then((value) {
      if (value as bool) {
        BlocProvider.of<DepositionBloc>(context).add(
            GetDepositionUnBatchedPaymentsEvent(
                navigateTo: DepositionNavigatePage.unBatchedDepositionScreen));
      }
    });
  }

  Future<void> onRemoveErrReceiptsKebabMenuTap(context) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.removeErrorReceiptsScreen),
        builder: (context) {
          return BlocProvider(
            create: (context) =>
                RemoveErrorReceiptsBloc()..add(GetErrorReceiptsEvent()),
            child: RemoveErrorReceiptsScreen(),
          );
        },
      ),
    ).then((value) {
      if (value as bool) {
        BlocProvider.of<DepositionBloc>(context).add(
            GetDepositionUnBatchedPaymentsEvent(
                navigateTo: DepositionNavigatePage.unBatchedDepositionScreen));
      }
    });
  }

  Future<void> onCloseOrOkayButtonTap(
      BuildContext mainContext, BuildContext pisDetailScreenContext) async {
    Navigator.pop(mainContext);
    pisDetailScreenContext
        .read<DepositionBloc>()
        .add(DepositionResetDataEvent());
    pisDetailScreenContext
        .read<DepositionBloc>()
        .add(GetDepositionUnBatchedPaymentsEvent());
  }

  Future<void> navigateToAttachmentViewerScreen({
    required BuildContext context,
    required PISDetailsState state,
  }) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) {
          return AttachmentViewerScreen(
              fileType: state.docType ?? FileType.pdf,
              base64Data: state.receiptPDFData ?? "",
              fileName: state.fileName ?? "");
        },
      ),
    ).then((value) {
      context.read<PISDetailsBloc>().add(PISResetStateEvent());
    });
    ;
  }
}
