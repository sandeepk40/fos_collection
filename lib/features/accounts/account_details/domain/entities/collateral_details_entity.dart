import "dart:collection";
import "../../../../../core/constants/app_strings.dart";
import "../../presentation/ui/components/table_widget.dart";

class CollateralDetailsEntity {
  String? serialNumber;
  String? makeAndModel;
  bool? rcUpdated;
  String? vehicleColor;
  String? vehicleManufacturingYear;

  CollateralDetailsEntity(
      {this.serialNumber,
      this.makeAndModel,
      this.rcUpdated,
      this.vehicleColor,
      this.vehicleManufacturingYear});

  LinkedHashMap<String, List<TableCell>> getVehicleDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kRCNoSerialNo] = [TableCell(cellText: serialNumber ?? "")];
    data[kMakeAndModel] = [TableCell(cellText: makeAndModel ?? "")];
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
