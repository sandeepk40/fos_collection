import "dart:collection";
import "../../../../../core/constants/app_strings.dart";
import "../../presentation/ui/components/table_widget.dart";

class LocationHistoryEntity {
  LocationHistoryItemEntity? lastVisitedAddress;
  LocationHistoryItemEntity? lastReceiptGenerationAddress;

  LinkedHashMap<String, List<TableCell>> locationHistoryDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kLastVisitAddressTitle] = [
      TableCell(cellText: kViewOnMap, isHyperLink: true)
    ];
    data[kLastReceiptGeneratedAddressTitle] = [
      TableCell(cellText: kViewOnMap, isHyperLink: true)
    ];
    return data;
  }
}

class LocationHistoryItemEntity {
  String? contactAddress;
  double? latitude;
  double? longitude;

  LocationHistoryItemEntity(
      {this.contactAddress, this.latitude, this.longitude});
}
