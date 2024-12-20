import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/common/attachments_viewer/presentation/bloc/attachments_bloc.dart";
import "package:fos_collection/features/common/attachments_viewer/presentation/components/transparent_image_view_widget.dart";
import "package:mocktail/mocktail.dart";

import "../testable_widget_wrapper.dart";
import "mockdata/mock_attachments_data_source.dart";

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
  });

  testWidgets("Create File Event Image", (WidgetTester tester) async {
    final AttachmentsBloc attachmentsBloc =
        AttachmentsBloc(fileHandler: MockFileHandlerAttachments());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AttachmentsBloc>(
        create: (_) => attachmentsBloc
          ..add(CreateFileEvent(
              fileName: "attachment_img.img",
              base64Data: "",
              byteData: [],
              fileType: FileType.image)),
        child: TransparentImageViewWidget(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.text("attachment_img.img"), findsOneWidget);
    await tester.tap(find.byType(IconButton).first);
  });
}
