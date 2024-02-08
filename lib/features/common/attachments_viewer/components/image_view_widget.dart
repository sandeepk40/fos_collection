import "dart:io";
import "dart:typed_data";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../bloc/attachments_bloc.dart";

class ImageViewWidget extends StatelessWidget {
  const ImageViewWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttachmentsBloc, AttachmentsDataState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Center(
          child: Image.file(
            File(state.filePath ?? ""),
            fit: BoxFit.cover,
            alignment: Alignment.center,
            repeat: ImageRepeat.repeat,
          ),
        );
      },
    );
  }
}
