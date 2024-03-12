import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/collection_enums.dart";
import "../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../core/utils/secure_screen_helper.dart";
import "bloc/attachments_bloc.dart";
import "components/image_view_widget.dart";
import "components/pdf_view_widget.dart";

class AttachmentViewerScreen extends StatefulWidget {
  final FileType fileType;
  final String base64Data;
  final String fileName;

  const AttachmentViewerScreen(
      {Key? key,
      required this.fileType,
      required this.base64Data,
      required this.fileName})
      : super(key: key);

  @override
  State<AttachmentViewerScreen> createState() => _AttachmentViewerScreenState();
}

class _AttachmentViewerScreenState extends State<AttachmentViewerScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.fileName.contains("Stat Card -")) {
      SecureScreenHelper.instance.enable();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: AttachmentsWidgetKeys.scaffold,
        appBar: AppBarFullScreenWidget(
          titleWidget: Text(
            widget.fileName,
            style: AppFonts.georamaMedium16,
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          leadingIcon: IconButton(
            key: ValueKey("k_back_button"),
            icon: Icon(
              FOSIcons.back_icon,
              size: Constants.kSize16,
              color: Colors.black,
              semanticLabel: "backButton",
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        body: widget.fileType == FileType.pdf
            ? BlocProvider(
                create: (context) => AttachmentsBloc()
                  ..add(CreateFileEvent(
                      base64Data: widget.base64Data,
                      byteData: [],
                      fileType: widget.fileType)),
                child: PdfViewWidget(),
              )
            : BlocProvider(
                create: (context) => AttachmentsBloc()
                  ..add(CreateFileEvent(
                      base64Data: widget.base64Data,
                      byteData: [],
                      fileType: widget.fileType)),
                child: ImageViewWidget(),
              ));
  }

  @override
  void dispose() {
    if (widget.fileName.contains("Stat Card -")) {
      SecureScreenHelper.instance.disable();
    }
    super.dispose();
  }
}
