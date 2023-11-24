import "dart:io";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dotted_border/dotted_border.dart";
import "package:flutter/foundation.dart";
import 'package:flutter/material.dart';
import "package:image_picker/image_picker.dart";
import "../../../../../core/constants/app_strings.dart";
import "fc_capture_options.dart";

class ImageCaptureWidget extends StatefulWidget {
  final String title;
  final String subTitle;
  final List<XFile> imageList;
  final Function(List<XFile>) onCaptureSuccess;
  final Function(List<XFile>) onImageDeleted;
  late ImageSource imageSource;
  final bool isCameraOnly;
  final String? toolTiptext;
  final bool? isImageMandatory;

  ImageCaptureWidget(
      {Key? key,
      required this.title,
      required this.subTitle,
      required this.imageList,
      required this.onCaptureSuccess,
      required this.onImageDeleted,
      this.toolTiptext = "",
      this.isImageMandatory = false,
      this.isCameraOnly = false})
      : super(key: key);

  @override
  State<ImageCaptureWidget> createState() => _ImageCaptureWidgetState();
}

class _ImageCaptureWidgetState extends State<ImageCaptureWidget> {
  void _setImageFileListFromFile(XFile? value) {
    if (value != null) {
      widget.imageList.add(value);
      widget.onCaptureSuccess?.call(widget.imageList);
    }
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
        widget.imageList.isNotEmpty == true
            ? ImageGalleryWidget(
                widget.imageList,
                widget.title,
                widget.subTitle,
                isCameraOnly: widget.isCameraOnly,
                onImageButtonPressed: (context, imageSource) =>
                    _onImageButtonPressed(context, imageSource!),
                _showBottomSheet, (index) {
                widget.imageList.removeAt(index);
                widget.onImageDeleted(widget.imageList);
              })
            : DottedBorder(
                dashPattern: [6, 6],
                color: AppColors.primaryBackgroundGrey,
                strokeWidth: Constants.kSize2,
                borderType: BorderType.RRect,
                radius: Radius.circular(Constants.kPadding8),
                child: ClipRRect(
                    child: EmptyCaptureWidget(
                        widget.title, _showBottomSheet, widget.toolTiptext,
                        isCameraOnly: widget.isCameraOnly,
                        onImageButtonPressed: (context, imageSource) =>
                            _onImageButtonPressed(context, imageSource!))),
              ),
      ],
    );
  }

  Future<String?> _showBottomSheet(BuildContext context) async {
    List<String> options = [kCamera, kGallery];
    String? result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(Constants.kPadding14)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.3,
        minChildSize: 0.2,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => SafeArea(
            child: FcCaptureOptionsWidget(
                listOptions: options,
                onOptionSelection: (option) {
                  widget.imageSource = option.contains(kCamera)
                      ? ImageSource.camera
                      : ImageSource.gallery;
                  _onImageButtonPressed(context, widget.imageSource);
                })),
      ),
    );

    return result;
  }

  Future<void> _onImageButtonPressed(
      BuildContext context, ImageSource imageSource) async {
    if (context.mounted) {
      try {
        final XFile? pickedFile = await _picker.pickImage(
          source: imageSource,
          maxWidth: Constants.kSize500,
          maxHeight: Constants.kSize500,
          imageQuality: Constants.kSize80.ceil(),
        );
        if (kDebugMode) {
          print(
              'After comppressed ${(await pickedFile?.length())! / 1000 ?? 0}');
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
  final List<XFile> imageList;
  final String title;
  final String subTitle;
  final bool? isCameraOnly;
  final Function(BuildContext, ImageSource? imageSource)? onImageButtonPressed;
  final Function(BuildContext) onCaptureImageCLicked;
  final Function(int index) onImageDeleted;

  ImageGalleryWidget(this.imageList, this.title, this.subTitle,
      this.onCaptureImageCLicked, this.onImageDeleted,
      {super.key, this.isCameraOnly, this.onImageButtonPressed});

  @override
  State<ImageGalleryWidget> createState() => _ImageGalleryWidgetState();
}

class _ImageGalleryWidgetState extends State<ImageGalleryWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.imageList.length < 2
            ? Card(
                elevation: Constants.kElevation4,
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        widget.title,
                        style: AppFonts.georamaRegular14,
                      ),
                      trailing: kebabMenuButton(
                          key: GlobalKey(),
                          popList: [kDelete],
                          onItemSelected: (value) {
                            if (widget.imageList.isNotEmpty) {
                              widget.onImageDeleted(0);
                            }
                          }),
                    ),
                    Container(
                      width: double.infinity,
                      height: Constants.kSize128,
                      // decoration: BoxDecoration(
                      //   image: DecorationImage(
                      //     image: FileImage(
                      //       File(widget.imageList[0].path),
                      //     ),
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                      child: ClipRRect(
                        child: Image.memory(
                          File(widget.imageList[0].path).readAsBytesSync() ??
                              Uint8List(0),
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(
                        height: Constants.kPadding40,
                        child: Center(
                          child: Text(
                            widget.imageList[0].name,
                            style: AppFonts.georamaRegular16,
                          ),
                        )),
                  ],
                ))
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: widget.imageList.length,
                shrinkWrap: true,
                physics: ScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Card(
                      elevation: Constants.kElevation4,
                      child: Wrap(
                        children: [
                          Row(children: [
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.all(Constants.kPadding8),
                                child: Text(
                                  widget.title,
                                  style: AppFonts.georamaRegular12,
                                ),
                              ),
                            ),
                            kebabMenuButton(
                                key: GlobalKey(),
                                popList: [kDelete],
                                onItemSelected: (value) {
                                  setState(() {
                                    widget.onImageDeleted(index);
                                  });
                                }),
                          ]),
                          Container(
                            width: double.infinity,
                            height: Constants.kSize70,
                            // decoration: BoxDecoration(
                            //   image: DecorationImage(
                            //     image: FileImage(
                            //       File(widget.imageList[index].path),
                            //     ),
                            //     fit: BoxFit.cover,
                            //   ),
                            // ),
                            child: ClipRRect(
                              child: Image.memory(
                                File(widget.imageList[index].path)
                                        .readAsBytesSync() ??
                                    Uint8List(0),
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          ButtonBar(
                            children: [
                              Text(
                                widget.imageList[index].name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          )
                        ],
                      ));
                }),
        SizedBox(
          height: Constants.kPadding16,
        ),
        GestureDetector(
          onTap: () {
            if (widget.isCameraOnly!) {
              widget.onImageButtonPressed!(context, ImageSource.camera);
            } else {
              widget.onCaptureImageCLicked(context);
            }
          },
          child: widget.imageList.length < 4
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(Constants.kPadding8),
                      child: Icon(
                        FOSIcons.camera_icon,
                        size: Constants.kPadding18,
                        color: AppColors.secondaryBlue,
                      ),
                    ),
                    Text(
                      widget.subTitle,
                      style: TextStyle(
                          color: Colors.lightBlue,
                          fontFamily: AppFonts.georamaMedium12.fontFamily,
                          fontSize: AppFonts.georamaRegular16.fontSize),
                    )
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(Constants.kPadding4),
                      child: Icon(
                        FOSIcons.error_icon,
                        size: Constants.kPadding18,
                        color: AppColors.darkErrorRed,
                      ),
                    ),
                    SizedBox(width: Constants.kPadding8),
                    Expanded(
                      child: Text(
                        kUploadMax4Images,
                        style: TextStyle(
                            color: AppColors.darkErrorRed,
                            fontFamily: AppFonts.georamaMedium12.fontFamily,
                            fontSize: AppFonts.georamaRegular16.fontSize),
                      ),
                    )
                  ],
                ),
        )
      ],
    );
  }
}

class EmptyCaptureWidget extends StatelessWidget {
  final String title;
  final String? toolTipText;
  final bool? isCameraOnly;
  final bool? isImageMandatory;
  final Function(BuildContext) onCaptureImageCLicked;
  final Function(BuildContext, ImageSource? imageSource)? onImageButtonPressed;

  EmptyCaptureWidget(this.title, this.onCaptureImageCLicked, this.toolTipText,
      {super.key,
      this.isCameraOnly,
      this.onImageButtonPressed,
      this.isImageMandatory});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(Constants.kBorderRadius8),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: title,
                      style: AppFonts.georamaSemiBold12,
                    ),
                    if (isImageMandatory ?? false) ...[
                      TextSpan(
                        text: kStar,
                        style: AppFonts.georamaSemiBold12.copyWith(
                            color: context.getColor(AppColor.primary_red)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Tooltip(
              textStyle: AppFonts.georamaRegular12,
              decoration:
                  BoxDecoration(color: AppColors.primaryBackgroundWhite),
              message: toolTipText,
              triggerMode: TooltipTriggerMode.tap,
              height: Constants.kSize60,
              padding: EdgeInsets.all(Constants.kPadding20),
              verticalOffset: Constants.kSize5,
              preferBelow: false,
              child: Icon(
                color: context.getColor(AppColor.secondary_blue),
                FOSIcons.info_blue,
                size: Constants.kPadding26,
              ),
            )
          ],
        ),
        Divider(
          color: context.getColor(AppColor.primary_light_grey1),
          thickness: 1,
          height: 1,
        ),
        Padding(
          padding: const EdgeInsets.only(top: Constants.kElevation20),
          child: Icon(
            FOSIcons.camera_icon,
            size: Constants.kPadding26,
          ),
        ),
        TextButton(
          key: ValueKey('onEmptyImageCapture'),
          onPressed: () {
            if (isCameraOnly!) {
              onImageButtonPressed!(context, ImageSource.camera);
            } else {
              onCaptureImageCLicked(context);
            }
          },
          child: Text(
            kAdd,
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
