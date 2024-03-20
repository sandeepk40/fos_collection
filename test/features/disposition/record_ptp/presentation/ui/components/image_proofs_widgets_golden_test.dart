import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/death_certificate_image_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fir_image_copy_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/image_proof_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/insurance_claim_form_image_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/vehicle_image_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/vehicle_insurance_image_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/vehicle_with_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP Image Proof Widget",
    (tester) async {
      builder
        ..addScenario(
          "Death Certificate Image Widget",
          DeathCertificateImageWidget(
            selectedDeathCertificateImages: [],
          ),
        )
        ..addScenario(
          "Insurance Claim Image Widget",
          InsuranceClaimFormImageWidget(
            selectedInsuranceClaimFormImages: [],
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "image_proof_widget_golden_test");
    },
  );

  testGoldens(
    "Record PTP Image Proof Widget",
    (tester) async {
      builder
        ..addScenario(
          "Vehicle Insurance  Image Widget",
          VehicleInsuranceImageWidget(
            selectedVehicleInsuranceImages: [],
          ),
        )
        ..addScenario(
          "FIR Image Widget",
          FIRImageCopyWidget(
            selectedFIRImages: [],
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "fir_vehicle_insurance_widget_golden_test");
    },
  );

  testGoldens(
    "Record PTP Image Proof Widget",
    (tester) async {
      builder
        ..addScenario(
          " Vehicle Proof Image Widget",
          VehicleImageWidget(
            state: RecordPtpDataState(),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "vehicle_image_widget_golden_test");
    },
  );

  testGoldens(
    "Record PTP Image Proof Widget",
    (tester) async {
      builder
        ..addScenario(
          " Image Proof Widget",
          ImageProofWidget(
            selectedProofOfImages: [],
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "image_proof_golden_test");
    },
  );
}
