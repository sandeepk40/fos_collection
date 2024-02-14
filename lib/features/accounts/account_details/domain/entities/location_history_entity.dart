class LocationHistoryEntity {
  LocationHistoryDetailsEntity? lastVisitedAddress;
  LocationHistoryDetailsEntity? lastReceiptGenerationAddress;

  LocationHistoryEntity(
      {this.lastVisitedAddress, this.lastReceiptGenerationAddress});
}

class LocationHistoryDetailsEntity {
  String? contactAddress;
  double? latitude;
  double? longitude;

  LocationHistoryDetailsEntity(
      {this.contactAddress, this.latitude, this.longitude});
}
