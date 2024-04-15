import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/add_contact_request_model.dart";
void main() {
  group("AddContactRequestModel Test", () {
    test("Test JSON Serialization", () {
      final model = AddContactRequestModel(
        isAddContact: true,
        isPrimaryNumber: true,
        phoneType: "mobile",
        contactType: "personal",
        phoneNumber: "1234567890",
        alternateCount: 2,
        isPrimaryAddress: true,
        cifNumber: "CIF123",
        accountDetailId: 1,
        cityId: 1,
        city: "New York",
        countryId: 1,
        country: "USA",
        source: "app",
        stateId: 1,
        state: "New York",
        zipCode: "10001",
        addressLine1: "123 Main St",
        addressLine2: "",
        addressLine3: "",
        addressType: "home",
      );
      final json = model.toJson();
      expect(json["phoneNumber"], "1234567890");
    });
    test("Test JSON Deserialization", () {
      final json = {
        "isAddContact": true,
        "isPrimaryNumber": true,
        "phoneType": "mobile",
        "contactType": "personal",
        "phoneNumber": "1234567890",
        "alternateCount": 2,
        "isPrimaryAddress": true,
        "cifNumber": "CIF123",
        "accountDetailId": 1,
        "cityId": 1,
        "city": "New York",
        "countryId": 1,
        "country": "USA",
        "source": "app",
        "stateId": 1,
        "state": "New York",
        "zipCode": "10001",
        "addressLine1": "123 Main St",
        "addressLine2": "",
        "addressLine3": "",
        "addressType": "home"
      };
      final model = AddContactRequestModel.fromJson(json);
      expect(model.phoneNumber, "1234567890");
    });
    test("Test Constructor Initialization", () {
      final model = AddContactRequestModel(
        isAddContact: true,
        isPrimaryNumber: true,
        phoneType: "mobile",
        contactType: "personal",
        phoneNumber: "1234567890",
        alternateCount: 2,
        isPrimaryAddress: true,
        cifNumber: "CIF123",
        accountDetailId: 1,
        cityId: 1,
        city: "New York",
        countryId: 1,
        country: "USA",
        source: "app",
        stateId: 1,
        state: "New York",
        zipCode: "10001",
        addressLine1: "123 Main St",
        addressLine2: "",
        addressLine3: "",
        addressType: "home",
      );
      expect(model.phoneNumber, "1234567890");
    });

    test("Test Inequality", () {
      final model1 = AddContactRequestModel(
        isAddContact: true,
        isPrimaryNumber: true,
        phoneType: "mobile",
        contactType: "personal",
        phoneNumber: "1234567890",
        alternateCount: 2,
        isPrimaryAddress: true,
        cifNumber: "CIF123",
        accountDetailId: 1,
        cityId: 1,
        city: "New York",
        countryId: 1,
        country: "USA",
        source: "app",
        stateId: 1,
        state: "New York",
        zipCode: "10001",
        addressLine1: "123 Main St",
        addressLine2: "",
        addressLine3: "",
        addressType: "home",
      );
      final model2 = AddContactRequestModel(
        isAddContact: true,
        isPrimaryNumber: true,
        phoneType: "mobile",
        contactType: "personal",
        phoneNumber: "1234567890",
        alternateCount: 3,
        isPrimaryAddress: true,
        cifNumber: "CIF123",
        accountDetailId: 1,
        cityId: 1,
        city: "New York",
        countryId: 1,
        country: "USA",
        source: "app",
        stateId: 1,
        state: "New York",
        zipCode: "10001",
        addressLine1: "123 Main St",
        addressLine2: "",
        addressLine3: "",
        addressType: "home",
      );
      expect(model1, isNot(equals(model2)));
    });
  });
}