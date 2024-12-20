import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_pdfview/flutter_pdfview.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/common/attachments_viewer/presentation/bloc/attachments_bloc.dart";
import "package:fos_collection/features/common/attachments_viewer/presentation/components/pdf_view_widget.dart";
import "package:mocktail/mocktail.dart";

import "../testable_widget_wrapper.dart";
import "mockdata/mock_attachments_data_source.dart";

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
  });

  testWidgets("Create File Event PDF", (WidgetTester tester) async {
    final AttachmentsBloc attachmentsBloc =
        AttachmentsBloc(fileHandler: MockFileHandlerAttachments());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AttachmentsBloc>(
        create: (_) => attachmentsBloc
          ..add(CreateFileEvent(
              fileName: "attachment_pdf.pdf",
              base64Data: "",
              byteData: [],
              fileType: FileType.pdf)),
        child: PdfViewWidget(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(PDFView), findsOneWidget);
    PDFView pdfViewWidget =
        find.byType(PDFView).first.evaluate().single.widget as PDFView;
    pdfViewWidget.onError!("");
    pdfViewWidget.onLinkHandler!("");
    pdfViewWidget.onPageChanged!(0, 0);
    pdfViewWidget.onPageError!(0, "");
    pdfViewWidget.onRender!(0);
    // pdfViewWidget.onViewCreated!(PDFViewController());
  });
}
