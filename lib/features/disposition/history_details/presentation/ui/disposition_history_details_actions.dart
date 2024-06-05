import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/disposition_history_details_bloc.dart";

class DispositionHistoryDetailsActions {
  DispositionHistoryDetailsActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void openAttachmentScreenView(
      FileType fileType, String base64Data, String fileName) {
    fileType == FileType.image
        ? collectionGlobalNavigatorKey.currentState?.push(PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                AttachmentViewerScreen(
                  isTransparentImageView: true,
                  fileType: fileType,
                  base64Data: base64Data,
                  fileName: fileName,
                ),
            opaque: false,
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            }))
        : collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
            return AttachmentViewerScreen(
              fileType: fileType,
              base64Data: base64Data,
              fileName: fileName,
            );
          }));
    ;
  }
}
