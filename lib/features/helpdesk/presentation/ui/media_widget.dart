import "dart:io";

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

import "../../../../core/constants/app_strings.dart";

class MediaWidget extends StatefulWidget {
  final Function(int, List<XFile>) onDeleted;
  final List<XFile> files;

  const MediaWidget(this.files, {Key? key, required this.onDeleted})
      : super(key: key);

  @override
  State<MediaWidget> createState() => _MediaWidgetState();
}

class _MediaWidgetState extends State<MediaWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: widget.files.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: Constants.kSize8,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: Constants.kSize40, top: Constants.kSize15),
                  child: GestureDetector(
                    onTap: () {
                      showAlert(index);
                    },
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Icon(Icons.more_horiz),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: (widget.files[index].mimeType == kImageMime ||
                      widget.files[index].mimeType == "" ||
                      widget.files[index].mimeType == kPNGMime) ? Image.file(
                      File(widget.files[index].path)) : Container(
                    width: double.infinity,
                    height: Constants.kSize150,
                    child:Container(
                      margin: const EdgeInsets.all(Constants.kSize38),
                      padding: const EdgeInsets.all(Constants.kSize10),
                      decoration: BoxDecoration(border: Border.all()), //       <--- BoxDecoration here
                      child: Center(
                        child: Text(
                          widget.files[index].mimeType == kPDFMime ? kPDF : kTIFF,
                          style: TextStyle(fontSize: 30.0,color: AppColors.primaryDarkBlack),
                        ),
                      ),
                    ),),
                )
              ],
            ),
          );
        });
  }

  Future<void> showAlert(int index) async {
    showDialog(context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(kDeleteDialog),
            actions: [
              ElevatedButton(onPressed: () {
                deleteItem(index);
                Navigator.of(context).pop();
              }, child: const Text(kYes))
            ],
          );
        }
    );
  }

  void deleteItem(int index) {
    widget.onDeleted(index, widget.files);
  }
}
