class ContactAddressEntity {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;
  String? type;

  ContactAddressEntity(
      {this.addressLine1, this.addressLine2, this.city, this.state, this.type});

  String address() {
    return "${addressLine1 ?? ""}, ${addressLine2 ?? ""}, ${city ?? ""}, ${state ?? ""}";
  }
}
