import "dart:core";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";

void main() {
  group("CallStatusResponseModel", () {
    test("fromJson creates a valid CallStatusResponseModel instance", () {
      // Arrange
      final Map<String, dynamic> json = {
        "status": "success",
        "data": {
          "message": "Knowlarity info",
          "status": "STARTED",
          "callId": "29918d9b-dc13-4db1-902c-e752d3b663c2",
        },
      };

      // Act
      final result = CallStatusResponseModel.fromJson(json);

      // Assert
      expect(result.status, "success");
      expect(result.data?.message, "Knowlarity info");
      expect(result.data?.status, "STARTED");
      expect(result.data?.callId, "29918d9b-dc13-4db1-902c-e752d3b663c2");
    });

    test("toJson converts CallStatusResponseModel to a valid JSON", () {
      // Arrange
     var dataModel= CallStatusDetailsResponseModel(
        message: "Knowlarity info",
        status: "STARTED",
        callId: "29918d9b-dc13-4db1-902c-e752d3b663c2",
      ).toJson();
      final model = CallStatusResponseModel(
        status: "success",
        data: CallStatusDetailsResponseModel(
          message: "Knowlarity info",
          status: "STARTED",
          callId: "29918d9b-dc13-4db1-902c-e752d3b663c2",
        ),
      );

      // Act
      final result = model.toJson();

      // Assert

      expect(result["status"], "success");
      expect(result["data"], isA<CallStatusDetailsResponseModel>());
      expect(result["data"].message, "Knowlarity info");
      expect(result["data"].status, "STARTED");
      expect(result["data"].callId, "29918d9b-dc13-4db1-902c-e752d3b663c2");
    });

    // Add more positive test cases for different scenarios

    test("fromJson handles null values gracefully", () {
      // Arrange
      final Map<String, dynamic> json = {
        "status": null,
        "data": null,
      };

      // Act
      final result = CallStatusResponseModel.fromJson(json);

      // Assert
      expect(result.status, isNull);
      expect(result.data, isNull);
    });

    // Add more edge cases and error cases
  });

  group("CallStatusDetailsResponseModel", () {
    test("fromJson creates a valid CallStatusDetailsResponseModel instance", () {
      // Arrange
      final Map<String, dynamic> json = {
        "message": "Knowlarity info",
        "status": "STARTED",
        "callId": "29918d9b-dc13-4db1-902c-e752d3b663c2",
      };

      // Act
      final result = CallStatusDetailsResponseModel.fromJson(json);

      // Assert
      expect(result.message, "Knowlarity info");
      expect(result.status, "STARTED");
      expect(result.callId, "29918d9b-dc13-4db1-902c-e752d3b663c2");
    });

    test("toJson converts CallStatusDetailsResponseModel to a valid JSON", () {
      // Arrange
      final model = CallStatusDetailsResponseModel(
        message: "Knowlarity info",
        status: "STARTED",
        callId: "29918d9b-dc13-4db1-902c-e752d3b663c2",
      );

      // Act
      final result = model.toJson();

      // Assert
      expect(result["message"], "Knowlarity info");
      expect(result["status"], "STARTED");
      expect(result["callId"], "29918d9b-dc13-4db1-902c-e752d3b663c2");
    });

    // Add more positive test cases for different scenarios

    test("fromJson handles null values gracefully", () {
      // Arrange
      final Map<String, dynamic> json = {
        "message": null,
        "status": null,
        "callId": null,
      };

      // Act
      final result = CallStatusDetailsResponseModel.fromJson(json);

      // Assert
      expect(result.message, isNull);
      expect(result.status, isNull);
      expect(result.callId, isNull);
    });

    // Add more edge cases and error cases
  });
}
