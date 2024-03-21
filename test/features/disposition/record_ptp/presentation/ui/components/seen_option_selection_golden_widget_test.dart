import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/followup_date_calendar_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/have_you_seen_fir_copy_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/have_you_seen_insurance_claim_form_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/have_you_seen_vehicle_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP Seen Option Selection Widget",
    (tester) async {
      builder
        ..addScenario(
          "Have you seen FIR Copy Yes",
          HaveYouSeenFIRCopyWidget(
            selectedFIRImages: [],
            selectedSeenFIROption: "Yes",
          ),
        )
        ..addScenario(
          "Have you seen FIR Copy No",
          HaveYouSeenFIRCopyWidget(
            selectedFIRImages: [],
            selectedSeenFIROption: "No",
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "fir_seen_selection_golden_widget");
    },
  );

  testGoldens(
    "Record PTP Seen Option Selection Widget",
    (tester) async {
      builder
        ..addScenario(
          "Have you seen Insurance Claim Yes",
          HaveYouSeenInsuranceClaimFormWidget(
            selectedInsuranceClaimFormImages: [],
            selectedSeenInsuranceClaimOption: "Yes",
          ),
        )
        ..addScenario(
          "Have you seen Insurance Claim No",
          HaveYouSeenInsuranceClaimFormWidget(
            selectedInsuranceClaimFormImages: [],
            selectedSeenInsuranceClaimOption: "No",
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "insurance_claim_selection_golden_widget");
    },
  );

  testGoldens(
    "Record PTP Seen Option Selection Widget",
    (tester) async {
      builder
        ..addScenario(
          "Have you seen Vehicle Yes",
          HaveYouSeenVehicleWidget(
              state: RecordPtpDataState(
                  recordPtpEntity: RecordPtpEntity(
                      selectedVehicleSeenOption: "Yes",
                      selectedVehicleImages: []))),
        )
        ..addScenario(
          "Have you seen Vehicle No",
          HaveYouSeenVehicleWidget(
              state: RecordPtpDataState(
                  recordPtpEntity: RecordPtpEntity(
                      selectedVehicleSeenOption: "No",
                      selectedVehicleImages: []))),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "have_seen_vehicle_golden_widget");
    },
  );
}
