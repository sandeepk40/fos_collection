import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/visit_proof_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP Visit Proof Widget",
    (tester) async {
      builder
        ..addScenario(
          "Visit Proof Widget",
          VisitProofWidget(
            state: RecordPtpDataState(
                recordPtpEntity: RecordPtpEntity(
                    selectVehicleWithEntity:
                        ConfigurationsDataCommonEntity("Factory photo"))),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "visit_proof_golden_widget");
    },
  );
}
