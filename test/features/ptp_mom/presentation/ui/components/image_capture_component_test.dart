import "package:dls/assets/constants.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/image_capture_component.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:image_picker/image_picker.dart";

void main() {
  var builder;
  var builderGrid;
  var xFile = XFile("test/resources/test_image.png");
  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
      builderGrid = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1);
    },
  );

  Widget buildImageCaptureComponent(List<XFile> selectedVehicleImages) {
    return Padding(
      padding: EdgeInsets.all(Constants.kPadding20),
      child: ImageCaptureWidget(
        title: kVehicleImage,
        subTitle: kCaptureAdditionalVehicleImages,
        imageList: selectedVehicleImages,
        onCaptureSuccess: (imageList) {},
        onImageDeleted: (imageList) {},
        subTitle: "",
      ),
    );
  }

  testGoldens(
    "Image Capture Component",
    (tester) async {
      builder
        ..addScenario(
          "Image Capture Without List",
          buildImageCaptureComponent([]),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "image_capture_component_golden_test");
    },
  );

  testGoldens(
    "Image Captures Component With List",
    (tester) async {
      builderGrid
        ..addScenario(
          "Image Capture With List",
          buildImageCaptureComponent([xFile, xFile]),
        );
      await tester.pumpWidgetBuilder(builderGrid.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "image_capture_component_list_golden_test");
    },
  );

  testGoldens(
    "Image Captures Component With Single Image",
    (tester) async {
      builderGrid
        ..addScenario(
          "Image Capture With Single Image",
          buildImageCaptureComponent([xFile]),
        );
      await tester.pumpWidgetBuilder(builderGrid.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "image_capture_component_single_image_golden_test");
    },
  );

  testGoldens(
    "Image Captures Component With More than 4 Images",
    (tester) async {
      final builder = DeviceBuilder()
        ..overrideDevicesForAllScenarios(devices: [
          Device(name: 'Phone XS', size: Size(375, 800)),
        ])
        ..addScenario(
          widget: SafeArea(
              child: Scaffold(
            body: Container(
              child: Column(
                children: [
                  buildImageCaptureComponent([xFile, xFile, xFile, xFile]),
                ],
              ),
            ),
          )),
        );
      await tester.pumpDeviceBuilder(builder);
      await screenMatchesGolden(
          tester, "image_capture_component_more_than_4_images_golden_test");
    },
  );

  group('Bottomsheet Open', () {
    // wrapping needs to happen outside of testGolden's
    setUp(() {
      expect(debugDisableShadows, isTrue,
          reason: 'debugDisableShadows should always be true before test');
    });
    tearDown(() {
      expect(debugDisableShadows, isTrue,
          reason: 'debugDisableShadows should always be true after test');
    });
    GoldenToolkit.runWithConfiguration(
      () => {
        testGoldens('Empty Widget Capture Golden Test',
            (WidgetTester tester) async {
          await loadAppFonts();
          // await tester.awaitImages();
          final builder = DeviceBuilder()
            ..overrideDevicesForAllScenarios(devices: [
              Device.phone,
              // Device.iphone11,
              // Device.tabletPortrait,
              // Device.tabletLandscape,
            ])
            ..addScenario(
              widget: SafeArea(
                child: Scaffold(
                    body: Column(
                  children: [buildImageCaptureComponent([])],
                )),
              ),
              onCreate: (scenarioWidgetKey) async {
                final finder = find.descendant(
                  of: find.byKey(scenarioWidgetKey),
                  matching: find.byKey(const Key('onEmptyImageCapture')),
                );
                expect(finder, findsOneWidget);
                await tester.tap(finder);
                await tester.pump();
              },
            );
          await tester.pumpDeviceBuilder(builder);
          await screenMatchesGolden(
              tester, "image_capture_empty_capture_widget_golden_test");
          expect(debugDisableShadows, isFalse,
              reason: 'debugDisableShadows should be false during test');
        })
      },
      config: GoldenToolkit.configuration.copyWith(enableRealShadows: true),
    );
  });
}
