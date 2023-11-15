import "dart:collection";
import "../../../../core/constants/app_strings.dart";
import "../../presentation/ui/components/table_widget.dart";

class CollateralDetailsEntity {
  String? serialNumber;
  bool? rcUpdated;
  String? vehicleColor;
  String? vehicleManufacturingYear;

  CollateralDetailsEntity(
      {this.serialNumber,
      this.rcUpdated,
      this.vehicleColor,
      this.vehicleManufacturingYear});

  LinkedHashMap<String, List<TableCell>> getVehicleDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kRCNoSerialNo] = [TableCell(cellText: serialNumber ?? "")];
    data[kRCUpdated] = [
      TableCell(cellText: ((rcUpdated ?? false) ? kYes : kNo))
    ];
    data[kColorOfVehicle] = [TableCell(cellText: vehicleColor ?? "")];
    data[kManufacturingYear] = [
      TableCell(cellText: vehicleManufacturingYear ?? "")
    ];
    return data;
  }
}
