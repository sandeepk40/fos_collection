import "package:flutter/material.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";

class DispositionHistoryDetailsActions {
  DispositionHistoryDetailsActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void openAttachmentScreenView(
      FileType fileType, String base64Data, String fileName) {
    fileType == FileType.image
        ? collectionGlobalNavigatorKey.currentState?.push(PageRouteBuilder(
            settings: RouteSettings(name: AppRouteNames.attachmentViewerScreen),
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
            ?.push(MaterialPageRoute(
              settings: RouteSettings(name: AppRouteNames.attachmentViewerScreen),
              builder: (context) {
            return AttachmentViewerScreen(
              fileType: fileType,
              base64Data: base64Data,
              fileName: fileName,
            );
          }));
    ;
  }
}
