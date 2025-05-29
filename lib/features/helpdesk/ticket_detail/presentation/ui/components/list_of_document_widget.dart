import "package:flutter/material.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../common/attachments_viewer/attachment_view_screen.dart";
import "../../../../../disposition/history_details/presentation/ui/components/attachment_widget.dart";
import "../../../../helpdesk/helpdesk_constants.dart";
import "../../../data/model/ticket_detail_response_model.dart";

class ListOfDocumentWidget extends StatelessWidget {
  final List<Attachments> ticketdetailList;
  const ListOfDocumentWidget({super.key, required this.ticketdetailList});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: ticketdetailList
            .map(
              (value) => AttachmentWidget(
                imageName: value.name ?? "",
                imagePath: value.attachmentUrl ?? "",
                onTapAttachment: (imageName, imagePath) {
                  if (collectionGlobalNavigatorKey.currentState == null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          settings: RouteSettings(name: AppRouteNames.attachmentViewerScreen),
                          builder: (context) => AttachmentViewerScreen(
                                fileType:
                                    imageName.contains(HelpdeskConstants.kPdf)
                                        ? FileType.pdf
                                        : FileType.image,
                                base64Data: imagePath,
                                fileName: imageName,
                              )),
                    );
                  }

                  collectionGlobalNavigatorKey.currentState
                      ?.push(MaterialPageRoute(
                        settings: RouteSettings(name: AppRouteNames.attachmentViewerScreen),
                        builder: (context) {
                    return AttachmentViewerScreen(
                      fileType: imageName.contains(HelpdeskConstants.kPdf)
                          ? FileType.pdf
                          : FileType.image,
                      base64Data: imagePath,
                      fileName: imageName,
                    );
                  }));
                },
              ),
            )
            .toList());
  }
}
