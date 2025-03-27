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

  LinkedHashMap<String, List<TableCell>> getVehicleDetails( {bool isOffline = false}) {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kRCNoSerialNo] = [TableCell(cellText: serialNumber ?? ""),
      TableCell(cellText: "")];
    data[kMakeAndModel] = [TableCell(cellText: makeAndModel ?? ""),
      TableCell(cellText: "")];
    data[kRCUpdated] = [
      TableCell(cellText: ((rcUpdated ?? false) ? kYes : kNo)),
      TableCell(cellText: ((rcUpdated ?? false) ? " " : kVehicleRcUpdate),
        isHyperLink: isOffline ? false : true,)];
    data[kColorOfVehicle] = [TableCell(cellText: vehicleColor ?? ""),
      TableCell(cellText: "")];
    data[kManufacturingYear] = [
      TableCell(cellText: vehicleManufacturingYear ?? ""),
      TableCell(cellText: "")
    ];
    return data;
  }
}
