import "dart:io";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import '../bloc/attachments_bloc.dart';

class ImageViewWidget extends StatelessWidget {
  const ImageViewWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttachmentsBloc, AttachmentsDataState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        PaintingBinding.instance.imageCache.clear();
        return Center(
          child: state.filePath != null
              ? Image.file(
                  File(state.filePath ?? ""),
                  fit: BoxFit.cover,
                  key: UniqueKey(),
                )
              : IgnorePointer(),
        );
      },
    );
  }
}
