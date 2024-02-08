import "dart:typed_data";

import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_pdfview/flutter_pdfview.dart";

import "../bloc/attachments_bloc.dart";

class PdfViewWidget extends StatelessWidget {
  const PdfViewWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttachmentsBloc, AttachmentsDataState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Column(
          children: [
            if (state.status == AttachmentsDataStateStatus.fileCreated) ...[
              Expanded(
                child: PDFView(
                  filePath: state.filePath ?? "",
                  enableSwipe: true,
                  swipeHorizontal: false,
                  autoSpacing: true,
                  pageFling: true,
                  pageSnap: true,
                  defaultPage: 0,
                  fitPolicy: FitPolicy.BOTH,
                  preventLinkNavigation: false,
                  // if set to true the link is handled in flutter
                  onRender: (_pages) {},
                  onError: (error) {
                    debugPrint(error.toString());
                  },
                  onPageError: (page, error) {
                    debugPrint('$page: ${error.toString()}');
                  },
                  onViewCreated: (PDFViewController pdfViewController) {
                    //_controller.complete(pdfViewController);
                  },
                  onLinkHandler: (String? uri) {},
                  onPageChanged: (int? page, int? total) {
                    debugPrint('page change: $page/$total');
                  },
                ),
              )
            ],
          ],
        );
      },
    );
  }
}
