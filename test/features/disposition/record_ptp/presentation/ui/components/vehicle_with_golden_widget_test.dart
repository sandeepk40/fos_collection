import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/please_mention_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/vehicle_image_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/vehicle_with_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP Vehicle with Widget",
    (tester) async {
      builder
        ..addScenario(
          "Vehicle with Widget",
          VehicleWithWidget(
            state: RecordPtpDataState(
                recordPtpEntity: RecordPtpEntity(
                    selectVehicleWithEntity:
                        ConfigurationsDataCommonEntity("Customer"))),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "vehicle_with_golden_widget");
    },
  );
}
