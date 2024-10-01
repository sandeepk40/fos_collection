import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/presentation/ui/component/media_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:image_picker/image_picker.dart";
import "package:fos_collection/core/constants/app_strings.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<XFile> files = [];
  var file1 = XFile("", name: "", mimeType: kPDFMime);
  var file2 = XFile("", name: "", mimeType: kTIFFMime);
  files.add(file1);
  files.add(file2);

  testGoldens(
    "Media Widget",
    (tester) async {
      builder
        ..addScenario(
          "Media Widget with PDF and TIFF Mime data",
          Flexible(
            child: SizedBox(
              height: 450,
              width: 320,
              child: MediaWidget(onDeleted: (values, files) {}, files),
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "media_widget_golden_test");
    },
  );
}
