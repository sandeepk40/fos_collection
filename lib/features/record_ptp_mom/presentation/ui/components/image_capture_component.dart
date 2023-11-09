import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/foundation.dart";
import 'package:flutter/material.dart';
import "package:image_picker/image_picker.dart";

class ImageCaptureWidget extends StatefulWidget {
  final String title;
  List<XFile> imageList = [];

  Function() onCaptureImageClicked;

  ImageCaptureWidget(this.title, this.onCaptureImageClicked, {super.key});

  @override
  State<ImageCaptureWidget> createState() => _ImageCaptureWidgetState();
}

class _ImageCaptureWidgetState extends State<ImageCaptureWidget> {
  List<XFile>? _mediaFileList;

  void _setImageFileListFromFile(XFile? value) {
    _mediaFileList = value == null ? null : <XFile>[value];
  }

  final ImagePicker _picker = ImagePicker();

  dynamic _pickImageError;
  late BuildContext context;
  String? _retrieveDataError;

  @override
  Widget build(BuildContext context) {
    this.context = context;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        widget.imageList.isEmpty
            ? EmptyCaptureWidget(
                widget.title,_onImageButtonPressed)
            : ImageGalleryWidget(widget.imageList)
      ],
    );
  }

  Future<void> _onImageButtonPressed() async {
    debugPrint("on click ");
    if (this.context.mounted) {
      try {
        final XFile? pickedFile = await _picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 500,
          maxHeight: 500,
          imageQuality: 80,
        );
        if (kDebugMode) {
          print('After comppressed ${await pickedFile?.length() ?? 0}');
          // print('After comppressed ${  Utils().getFileSizeString( await pickedFile?.length() as int )}');
        }
        setState(() {
          _setImageFileListFromFile(pickedFile);
        });
      } catch (e) {
        setState(() {
          _pickImageError = e;
        });
      }
    }
  }
}

class ImageGalleryWidget extends StatefulWidget {
  const ImageGalleryWidget(List<XFile> imageList, {super.key});

  @override
  State<ImageGalleryWidget> createState() => _ImageGalleryWidgetState();
}

class _ImageGalleryWidgetState extends State<ImageGalleryWidget> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class EmptyCaptureWidget extends StatelessWidget {
  final String title;
  Function() onCaptureImageCLicked;
  EmptyCaptureWidget(this.title, this.onCaptureImageCLicked, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0, bottom: 8, right: 8),
              child: Text(
                title,
                style: AppFonts.georamaRegular12,
              ),
            ),
            Icon(
              FOSIcons.whatsapp_icon,
              size: 20,
            )
          ],
        ),
        Divider(
          color: context.getColor(AppColor.primary_light_grey1),
          thickness: 1,
          height: 1,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Icon(FOSIcons.camera_icon, size: 36,),
        ),
        TextButton(
          onPressed: () {
            debugPrint("on click ");

            onCaptureImageCLicked;},
          child: Text(
            "Add",
            style: TextStyle(
                color: Colors.lightBlue,
                fontFamily: AppFonts.georamaMedium12.fontFamily,
                fontSize: AppFonts.georamaRegular16.fontSize),
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: Constants.kElevation20,
        )
      ],
    );
  }
}
