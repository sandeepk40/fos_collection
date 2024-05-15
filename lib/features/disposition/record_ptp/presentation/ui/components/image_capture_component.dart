import "dart:io";
import "package:path/path.dart";
import "package:mime/mime.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dotted_border/dotted_border.dart";
import "package:file_picker/file_picker.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "fc_capture_options.dart";

class ImageCaptureWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final List<XFile> imageList;
  final Function(List<XFile>) onCaptureSuccess;
  final Function(List<XFile>) onImageDeleted;
  final Function()? onImageDownload;
  late ImageSource imageSource;
  final bool isCameraOnly;
  final String? toolTiptext;
  final bool? isImageMandatory;
  final bool isFileUpload;
  final bool isMultipleImageRequired;
  final ImagePicker _picker = ImagePicker();
  final Widget? leadingTitleWidget;
  final EdgeInsets? contentPaddingTitleWidget;
  final bool isMaxSingleImageTextRequired;

  ImageCaptureWidget(
      {Key? key,
      required this.title,
      required this.subTitle,
      required this.imageList,
      required this.onCaptureSuccess,
      required this.onImageDeleted,
      this.onImageDownload,
      this.toolTiptext = "",
      this.isImageMandatory = false,
      this.isFileUpload = false,
      this.isCameraOnly = false,
      this.isMultipleImageRequired = true,
      this.leadingTitleWidget,
      this.isMaxSingleImageTextRequired = false,
      this.contentPaddingTitleWidget})
      : super(key: key);

  void _setImageFileListFromFile(XFile? value) {
    if (value != null) {
      //imageList.add(value);
      onCaptureSuccess(_addImage(value));
    }
  }

  List<XFile> _addImage(XFile? value) {
    List<XFile> tempList = [];
    tempList.addAll(imageList);
    if (value != null) {
      tempList.add(value);
    }
    return tempList;
  }

  List<XFile> _removeImage(int index) {
    List<XFile> tempList = [];
    tempList.addAll(imageList);
    tempList.removeAt(index);
    return tempList;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        imageList.isNotEmpty == true
            ? ImageGalleryWidget(
                imageList,
                title,
                subTitle,
                isCameraOnly: isCameraOnly,
                isMultipleImageRequired: isMultipleImageRequired,
                onImageDownload: onImageDownload,
                onImageButtonPressed: (context, imageSource) =>
                    _onImageButtonPressed(context, imageSource!),
                _showBottomSheet, (index) {
                //imageList.removeAt(index);
                onImageDeleted(_removeImage(index));
              },
                leadingTitleWidget: leadingTitleWidget,
                contentPaddingTitleWidget: contentPaddingTitleWidget)
            : DottedBorder(
                dashPattern: [6, 6],
                color: AppColors.primaryBackgroundGrey,
                strokeWidth: Constants.kSize2,
                borderType: BorderType.RRect,
                radius: Radius.circular(Constants.kPadding8),
                child: ClipRRect(
                    child: EmptyCaptureWidget(
                  title,
                  isFileUpload: isFileUpload,
                  _showBottomSheet,
                  toolTiptext,
                  isCameraOnly: isCameraOnly,
                  onImageButtonPressed: (context, imageSource) =>
                      _onImageButtonPressed(context, imageSource!),
                  isImageMandatory: isImageMandatory,
                  isMaxSingleImageTextRequired: isMaxSingleImageTextRequired,
                )),
              ),
      ],
    );
  }

  Future<String?> _showBottomSheet(BuildContext context) async {
    List<String> options = [
      context.dispositionAndDepositionLocalization.cameraText,
      context.dispositionAndDepositionLocalization.galleryText,
      context.dispositionAndDepositionLocalization.pdfText
    ];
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
                        if (option.contains(context
                            .dispositionAndDepositionLocalization.pdfText)) {
                          _onPdfCapturePressed();
                        } else {
                          imageSource = option.contains(context
                                  .dispositionAndDepositionLocalization
                                  .cameraText)
                              ? ImageSource.camera
                              : ImageSource.gallery;
                          _onImageButtonPressed(context, imageSource);
                        }
                      })),
            ));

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
          print("After comppressed ${(await pickedFile?.length())! / 1000}");
        }

        _setImageFileListFromFile(pickedFile);
      } catch (e) {
        debugPrint(e.toString());
      }
    }
  }

  Future<void> _onPdfCapturePressed() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ["pdf"],
    );
    if (result != null) {
      File file = File(result.files.single.path!);
      _setImageFileListFromFile(XFile(file.path,
          name: basename(file.path), mimeType: lookupMimeType(file.path)));
    } else {
      // User canceled the picker
    }
  }
}

class ImageGalleryWidget extends StatelessWidget {
  final List<XFile> imageList;
  final String title;
  final String subTitle;
  final bool? isCameraOnly;
  final bool isMultipleImageRequired;
  final Function(BuildContext, ImageSource? imageSource)? onImageButtonPressed;
  final Function(BuildContext) onCaptureImageCLicked;
  final Function(int index) onImageDeleted;
  final Function()? onImageDownload;
  final Widget? leadingTitleWidget;
  final EdgeInsets? contentPaddingTitleWidget;

  ImageGalleryWidget(this.imageList, this.title, this.subTitle,
      this.onCaptureImageCLicked, this.onImageDeleted,
      {super.key,
      this.isCameraOnly,
      this.onImageDownload,
      this.onImageButtonPressed,
      this.isMultipleImageRequired = true,
      this.leadingTitleWidget,
      this.contentPaddingTitleWidget});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        imageList.length < 2
            ? Card(
                color: AppColors.primaryWhite,
                elevation: Constants.kElevation4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: Column(
                  children: [
                    ListTile(
                      title: leadingTitleWidget != null
                          ? leadingTitleWidget
                          : Text(
                              title,
                              style: AppFonts.georamaRegular14,
                            ),
                      trailing: kebabMenuButton(
                          key: GlobalKey(),
                          popList: [
                            context.dispositionAndDepositionLocalization
                                .deleteText,
                            if (onImageDownload != null)
                              context.allocatedAccountLocalization.download
                          ],
                          onItemSelected: (value) {
                            if (imageList.isNotEmpty && value == 0) {
                              onImageDeleted(0);
                            }
                            if (onImageDownload != null && value == 1) {
                              onImageDownload!();
                            }
                          }),
                      contentPadding: contentPaddingTitleWidget ??
                          EdgeInsets.symmetric(horizontal: Constants.kSize16),
                    ),
                    Container(
                      width: double.infinity,
                      height: Constants.kSize128,
                      child: ClipRRect(
                        child: Image.memory(
                          File(imageList[0].path).readAsBytesSync(),
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            FOSIcons.assignment,
                            size: 60,
                            color: AppColors.primaryBlack,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                        height: Constants.kPadding40,
                        child: Center(
                          child: Text(
                            imageList[0].name,
                            style: AppFonts.georamaRegular16,
                          ),
                        )),
                  ],
                ))
            : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: imageList.length,
                shrinkWrap: true,
                physics: ScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Card(
                      margin: EdgeInsets.all(4),
                      color: context.getColor(AppColor.primary_white),
                      elevation: Constants.kElevation4,
                      child: Container(
                        child: Wrap(
                          children: [
                            Row(children: [
                              Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.all(Constants.kPadding8),
                                  child: Text(
                                    title,
                                    style: AppFonts.georamaRegular12,
                                  ),
                                ),
                              ),
                              kebabMenuButton(
                                  key: GlobalKey(),
                                  popList: [
                                    context.dispositionAndDepositionLocalization
                                        .deleteText
                                  ],
                                  onItemSelected: (value) {
                                    onImageDeleted(index);
                                  }),
                            ]),
                            Container(
                              width: double.infinity,
                              height: Constants.kSize70,
                              child: ClipRRect(
                                child: Image.memory(
                                  File(imageList[index].path).readAsBytesSync(),
                                  width: double.infinity,
                                  height: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: Constants.kPadding4),
                              child: Text(
                                imageList[index].name,
                                style: AppFonts.georamaRegular12,
                                overflow: TextOverflow.ellipsis,
                              ),
                            )
                          ],
                        ),
                      ));
                }),
        if (isMultipleImageRequired)
          SizedBox(
            height: Constants.kPadding16,
          ),
        if (isMultipleImageRequired)
          GestureDetector(
            onTap: () {
              if (imageList.length < kMaxFileLength) {
                if (isCameraOnly!) {
                  onImageButtonPressed!(context, ImageSource.camera);
                } else {
                  onCaptureImageCLicked(context);
                }
              }
            },
            child: imageList.length < kMaxFileLength
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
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
                        subTitle,
                        style: TextStyle(
                            color: Colors.lightBlue,
                            fontFamily: AppFonts.georamaMedium12.fontFamily,
                            fontSize: AppFonts.georamaRegular16.fontSize),
                      )
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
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
                          context.dispositionAndDepositionLocalization
                              .youCanUploadMax4ImagesText,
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
  final bool? isFileUpload;
  final Function(BuildContext) onCaptureImageCLicked;
  final Function(BuildContext, ImageSource? imageSource)? onImageButtonPressed;
  final bool isMaxSingleImageTextRequired;

  EmptyCaptureWidget(
    this.title,
    this.onCaptureImageCLicked,
    this.toolTipText, {
    super.key,
    this.isCameraOnly,
    this.isFileUpload,
    this.onImageButtonPressed,
    this.isImageMandatory,
    this.isMaxSingleImageTextRequired = false,
  });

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
              waitDuration: Duration(seconds: 5),
              preferBelow: false,
              child: isFileUpload ?? false
                  ? SizedBox()
                  : Icon(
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
          child: isFileUpload ?? false
              ? RotationTransition(
                  turns: AlwaysStoppedAnimation(
                      Constants.kSize32 / Constants.kSiz350),
                  child: Icon(
                    Icons.attach_file_outlined,
                    size: Constants.kPadding26,
                    color: AppColors.primaryDarkGrey,
                  ),
                )
              : Icon(
                  FOSIcons.camera_icon,
                  size: Constants.kPadding26,
                  color: context.getColor(AppColor.primary_black),
                ),
        ),
        TextButton(
          key: ValueKey("onEmptyImageCapture"),
          onPressed: () {
            if (isCameraOnly!) {
              onImageButtonPressed!(context, ImageSource.camera);
            } else {
              onCaptureImageCLicked(context);
            }
          },
          child: Text(
            context.dispositionAndDepositionLocalization.addText,
            style: TextStyle(
                color: Colors.lightBlue,
                fontFamily: AppFonts.georamaMedium12.fontFamily,
                fontSize: AppFonts.georamaRegular16.fontSize),
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: Constants.kElevation20,
        ),
        Visibility(
          visible: isMaxSingleImageTextRequired,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
                  context.dispositionAndDepositionLocalization
                      .youCanUploadMaxSingleImagesText,
                  style: TextStyle(
                      color: AppColors.darkErrorRed,
                      fontFamily: AppFonts.georamaMedium12.fontFamily,
                      fontSize: AppFonts.georamaRegular16.fontSize),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
