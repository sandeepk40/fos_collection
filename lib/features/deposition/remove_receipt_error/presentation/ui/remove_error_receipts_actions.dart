import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/remove_error_receipts_bloc.dart";

class RemoveErrorReceiptsActions {
  RemoveErrorReceiptsActions();
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
        builder: (context) {
          return RaiseATicketScreen();
        }));
  }

  void onBackButtonTap({bool reloadPage = false}) {
    collectionGlobalNavigatorKey.currentState?.pop(reloadPage);
  }

  Future<void> navigateToAttachmentViewerScreen({
    required BuildContext context,
    required RemoveErrorReceiptsState state,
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
      context.read<RemoveErrorReceiptsBloc>().add(RemoveErrorResetStateEvent());
    });
    ;
  }
}
