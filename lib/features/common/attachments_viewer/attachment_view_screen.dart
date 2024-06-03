import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../core/collection_enums.dart";
import "../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../core/utils/secure_screen_helper.dart";
import 'presentation/bloc/attachments_bloc.dart';
import 'presentation/components/image_view_widget.dart';
import 'presentation/components/pdf_view_widget.dart';
import 'presentation/components/transparent_image_view_widget.dart';

class AttachmentViewerScreen extends StatefulWidget {
  final FileType fileType;
  final String base64Data;
  final String fileName;
  final bool? isTransparentImageView;

  const AttachmentViewerScreen(
      {Key? key,
      required this.fileType,
      required this.base64Data,
      this.isTransparentImageView = false,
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
    return Container(
      child: Scaffold(
          backgroundColor: (widget.isTransparentImageView == true)
              ? Colors.black.withOpacity(0.8)
              : null,
          key: AttachmentsWidgetKeys.scaffold,
          appBar: (widget.isTransparentImageView == true)
              ? null
              : AppBarFullScreenWidget(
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
                        fileName: widget.fileName,
                        base64Data: widget.base64Data,
                        byteData: [],
                        fileType: widget.fileType)),
                  child: PdfViewWidget(),
                )
              : BlocProvider(
                  create: (context) => AttachmentsBloc()
                    ..add(CreateFileEvent(
                        fileName: widget.fileName,
                        base64Data: widget.base64Data,
                        byteData: [],
                        fileType: widget.fileType)),
                  child: (widget.isTransparentImageView == true)
                      ? TransparentImageViewWidget()
                      : ImageViewWidget(),
                )),
    );
  }

  @override
  void dispose() {
    if (widget.fileName.contains("Stat Card -")) {
      SecureScreenHelper.instance.disable();
    }
    super.dispose();
  }
}
