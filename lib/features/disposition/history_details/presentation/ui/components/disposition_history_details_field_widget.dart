import "package:dls/assets/constants.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../common/attachments_viewer/attachment_view_screen.dart";

import "../../../../../helpdesk/helpdesk/helpdesk_constants.dart";
import "../../../domain/entities/disposition_history_field_entity.dart";
import "../../bloc/disposition_history_details_bloc.dart";
import "attachment_widget.dart";

class DispositionHistoryDetailsFieldWidget extends StatelessWidget {
  List<DispositionHistoryFieldEntity>? attachments;
  String? fieldValue;
  String fieldKey;

  DispositionHistoryDetailsFieldWidget(
      {Key? key, this.attachments, required this.fieldKey, this.fieldValue})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.only(top: Constants.kSize20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fieldKey,
              style: AppFonts.georamaSemiBold14,
            ),
            attachments == null
                ? Padding(
                    padding: const EdgeInsets.only(top: Constants.kPadding5),
                    child: Text(
                      fieldValue ?? "",
                      style: AppFonts.georamaRegular14,
                    ),
                  )
                : Padding(
                    padding: EdgeInsets.only(top: Constants.kSize5),
                    child: ListView.builder(
                      padding: EdgeInsets.all(0.0),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: attachments?.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(top: Constants.kSize5),
                          child: AttachmentWidget(
                            onTapAttachment: (imageName, documentVersionId) {
                              BlocProvider.of<DispositionHistoryDetailsBloc>(
                                      context)
                                  .add(
                                AttachmentDownloadApiEvent(
                                    fileType: imageName
                                            .contains(HelpdeskConstants.kPdf)
                                        ? FileType.pdf
                                        : FileType.image,
                                    fileName: imageName,
                                    documentVersionId: documentVersionId),
                              );
                            },
                            imageName: attachments![index].name,
                            imagePath: attachments![index].documentVersionId,
                          ),
                        );
                      },
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
