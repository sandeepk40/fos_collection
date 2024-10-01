import "dart:io";

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";

class MediaWidget extends StatelessWidget {
  final Function(int, List<XFile>) onDeleted;
  final List<XFile> fileList;

  const MediaWidget(this.fileList, {Key? key, required this.onDeleted})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: fileList.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white,
            elevation: Constants.kSize8,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: Constants.kSize40, top: Constants.kSize15),
                  child: InkWell(
                    key: const Key("gesture_detector"),
                    onTap: () {
                      showAlert(index, context);
                    },
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Icon(
                        Icons.more_horiz,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(Constants.kSize15),
                  child: (fileList[index].mimeType == kImageMime ||
                          fileList[index].mimeType == "" ||
                          fileList[index].mimeType == null ||
                          fileList[index].mimeType == kPNGMime)
                      ? Image.file(File(fileList[index].path))
                      : Container(
                          width: double.infinity,
                          height: Constants.kSize150,
                          child: Container(
                            margin: const EdgeInsets.all(Constants.kSize38),
                            padding: const EdgeInsets.all(Constants.kSize10),
                            decoration: BoxDecoration(
                                border: Border
                                    .all()), //       <--- BoxDecoration here
                            child: Center(
                              child: Text(
                                fileList[index].mimeType == kPDFMime
                                    ? kPDF
                                    : kTIFF,
                                style: TextStyle(
                                    fontSize: 30.0,
                                    color: AppColors.primaryDarkBlack),
                              ),
                            ),
                          ),
                        ),
                )
              ],
            ),
          );
        });
  }

  Future<void> showAlert(int index, BuildContext buildContext) async {
    showDialog(
        context: buildContext,
        builder: (BuildContext context) {
          return AlertDialog(
            key: const Key("delete_item_alert"),
            title: Text(context.dispositionAndDepositionLocalization
                .doYouWantToDeleteThisItemText),
            actions: [
              ElevatedButton(
                  onPressed: () {
                    deleteItem(index);
                    Navigator.of(context).pop();
                  },
                  child: const Text(kYes))
            ],
          );
        });
  }

  void deleteItem(int index) {
    onDeleted(index, fileList);
  }
}
