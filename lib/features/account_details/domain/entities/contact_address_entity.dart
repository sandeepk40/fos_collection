class ContactAddressEntity {
  String? addressLine1;
  String? addressLine2;
  String? city;
  String? state;
  String? type;
  bool? isAddressValid;

  ContactAddressEntity(
      {this.addressLine1,
      this.addressLine2,
      this.city,
      this.state,
      this.type,
      this.isAddressValid});

  String address() {
    return "${addressString(addressLine1)} ${addressString(addressLine2)} ${addressString(city)} ${addressString(state, delimiter: "")}";
  }

  String addressString(String? text, {String delimiter = ","}) {
    return text != null && text.isNotEmpty ? "$text$delimiter" : "";
  }
}
