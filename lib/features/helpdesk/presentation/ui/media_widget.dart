import "dart:io";

import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

class MediaWidget extends StatefulWidget {
  final Function(int,List<XFile>) onDeleted;
  final List<XFile> files;

  const MediaWidget(this.files, {Key? key, required this.onDeleted}) : super(key: key);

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
        itemCount: widget.files.length ?? 0,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(Constants.kSize1, Constants.kSize1, Constants.kSize1, Constants.kSize15),
                child: GestureDetector(
                  onTap: (){
                    widget.onDeleted(index,widget.files);
                  },
                  child: Align(
                    child: Icon(Icons.more_horiz),
                    alignment: Alignment.topRight,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Image.file(File(widget.files[index].path)),
              )
            ],
          );
        });
  }
}
