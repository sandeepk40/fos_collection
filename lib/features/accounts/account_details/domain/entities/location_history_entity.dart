import "dart:collection";
import "package:flutter/material.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../presentation/ui/components/table_widget.dart" as table;

class LocationHistoryEntity {
  LocationHistoryDetailsEntity? lastVisitedAddress;
  LocationHistoryDetailsEntity? lastReceiptGenerationAddress;

  LocationHistoryEntity(
      {this.lastVisitedAddress, this.lastReceiptGenerationAddress});

  LinkedHashMap<String, List<table.TableCell>> locationHistoryDetails(
      BuildContext context) {
    LinkedHashMap<String, List<table.TableCell>> data = LinkedHashMap();
    data[kLastVisitAddressTitle] = [
      table.TableCell(
          cellText: context.allocatedAccountLocalization.viewOnMap,
          isHyperLink: true)
    ];
    data[kLastReceiptGeneratedAddressTitle] = [
      table.TableCell(
          cellText: context.allocatedAccountLocalization.viewOnMap,
          isHyperLink: true)
    ];
    return data;
  }
}

class LocationHistoryDetailsEntity {
  String? contactAddress;
  double? latitude;
  double? longitude;

  LocationHistoryDetailsEntity(
      {this.contactAddress, this.latitude, this.longitude});
}
