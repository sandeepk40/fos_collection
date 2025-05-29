import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_adjusted_receipt_entity.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "../../../bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "../../../cancel_pay_in_slip/presentation/bloc/cancel_pis_bloc.dart";
import "../../../cancel_pay_in_slip/presentation/ui/cancel_pay_in_slip_screen.dart";
import "../../../remove_receipt_error/presentation/bloc/remove_error_receipts_bloc.dart";
import "../../../remove_receipt_error/presentation/ui/remove_error_receipts_screen.dart";
import "../../../view_pay_in_slip/presentation/bloc/view_pay_in_slip_bloc.dart";
import "../../../view_pay_in_slip/presentation/ui/view_pay_in_slip_screen.dart";
import "../../../report_error_on_receipt/presentation/bloc/report_error_on_receipt_bloc.dart";
import "../../../report_error_on_receipt/presentation/ui/report_error_on_receipt_screen.dart";
import "../bloc/deposition_bloc.dart";

class UnbatchedDepositionActions {
  UnbatchedDepositionActions();

  Future<void> onReportErrorKebabMenuTap(BuildContext ctx) async {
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
        ctx.read<DepositionBloc>().add(
              OnTapDepositionChipFilterTypeEvent(
                depositionChipFilterType:
                    DepositionChipFilterType.receiptsWithError,
              ),
            );
        ctx.read<DepositionBloc>().add(GetDepositionUnBatchedPaymentsEvent(
            navigateTo: DepositionNavigatePage.unBatchedDepositionScreen));
      }
    });
  }

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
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

  Future<void> onCancelPISKebabMenuTap(context) async {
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

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> navigateToBankBranchDeposition(BuildContext context,
      {required DepositionDataState state,
      required double totalAmountSelectedReceipts}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.bankBranchDepositionScreen),
          builder: (pageRouteContext) {
      return BankBranchDepositionScreen(
        bankBranchDepositionEntity: BankBranchDepositionEntity(
            payInSlipNo: state.rejectedPisDetailsEntity?.payInSlipNo ?? "",
            paymentMode: state.rejectedPisDetailsEntity?.paymentMode ?? "",
            totalNoOfReceipts: state.selectedReceiptsToRectify?.length ?? 0,
            payInSlipAmount: totalAmountSelectedReceipts,
            receiptDetails:
                state.rejectedPisDetailsEntity?.receiptDataEntity ?? [],
            placeOfDepositType: PlaceOfDepositType.bank,
            listAckPisEntity:
                state.rejectedPisDetailsEntity?.listAckPisEntity ?? [],
            isRectify: true,
            selectedBankDetailEntity: MappedBankDetailEntity(
              branchName: state.rejectedPisDetailsEntity?.branchName,
              tcCode: state.rejectedPisDetailsEntity?.tcCode,
              branchKey: state.rejectedPisDetailsEntity?.branchCode,
            ),
            reason: state.rejectedPisDetailsEntity?.reason,
            reasonType: state.rejectedPisDetailsEntity?.reasonType,
            isCashCollectedOffline:
                state.rejectedPisDetailsEntity?.isCashCollectedOffline ?? false,
            toBeAdjustedReceipt: state.toBeAdjustedReceipts
                ?.map(
                  (e) => BankBranchAdjustedReceiptEntity(
                      receiptAmount: e.receiptAmount, receiptNo: e.receiptNo),
                )
                .toList()),
      );
    })).then((value) {
      if (value != null && value as bool) {
        BlocProvider.of<DepositionBloc>(context)
            .add(DepositionResetDataEvent());
        BlocProvider.of<DepositionBloc>(context)
            .add(GetDepositionUnBatchedPaymentsEvent());
      }
    });
  }

  Future<void> navigateToAttachmentViewerScreen({
    required BuildContext context,
    required DepositionDataState state,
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
      context.read<DepositionBloc>().add(DepositionResetStateEvent());
    });
  }
}
