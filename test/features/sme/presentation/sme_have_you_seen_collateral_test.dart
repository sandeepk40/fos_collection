import 'package:flutter_test/flutter_test.dart';
import "package:fos_collection/features/sme/features/disposition/sme_record_ptp/presentation/bloc/sme_record_ptp_bloc.dart";
import "package:fos_collection/features/sme/features/disposition/sme_record_ptp/presentation/ui/components/sme_have_you_seen_collateral_widget.dart";
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart';

import "../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(() {
    builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
  });

  testGoldens('SmeHaveYouSeenCollateralWidget - Seen = Yes', (tester) async {
    final mockState = SmeRecordPtpDataState(
      recordPtpEntity: RecordPtpEntity(
        selectedVehicleSeenOption: 'Yes',
        // Add other mock data if needed for child widgets to render correctly
      ),
    );

    builder.addScenario(
      'Seen Collateral - Yes',
      SmeHaveYouSeenCollateralWidget(state: mockState),
    );

    await tester.pumpWidgetBuilder(
      builder.build(),
      wrapper: collectionMaterialWidgetWrapper(),
    );

    await screenMatchesGolden(
        tester, 'sme_have_you_seen_collateral_widget_yes');
  });
}