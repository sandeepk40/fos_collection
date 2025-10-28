import 'package:flutter_test/flutter_test.dart';
import "package:fos_collection/features/sme/features/disposition/sme_record_ptp/presentation/bloc/sme_record_ptp_bloc.dart";
import "package:fos_collection/features/sme/features/disposition/sme_record_ptp/presentation/ui/components/sme_death_certificate_image_widget.dart";
import 'package:golden_toolkit/golden_toolkit.dart';

import 'package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart';
import "package:image_picker/image_picker.dart";
import "../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;
  var xFile = XFile("test/resources/test_image.png");
  setUp(() {
    builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
  });

  testGoldens('SmeDeathCertificateImageWidget - with no images', (tester) async {
    final mockState = SmeRecordPtpDataState(
      recordPtpEntity: RecordPtpEntity(
        selectedDeathCertificateImages: [],
      ),
    );

    builder.addScenario(
      'Death Certificate - Empty',
      SmeDeathCertificateImageWidget(state: mockState),
    );

    await tester.pumpWidgetBuilder(
      builder.build(),
      wrapper: collectionMaterialWidgetWrapper(),
    );

    await screenMatchesGolden(tester, 'sme_death_certificate_image_widget_empty');
  });

  testGoldens('SmeDeathCertificateImageWidget - with images', (tester) async {
    final mockState = SmeRecordPtpDataState(
      recordPtpEntity: RecordPtpEntity(
        selectedDeathCertificateImages: [
         xFile
        ],
      ),
    );

    builder.addScenario(
      'Death Certificate - With Images',
      SmeDeathCertificateImageWidget(state: mockState),
    );

    await tester.pumpWidgetBuilder(
      builder.build(),
      wrapper: collectionMaterialWidgetWrapper(),
    );

    await screenMatchesGolden(tester, 'sme_death_certificate_image_widget_with_images');
  });
}