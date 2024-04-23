import "package:fos_collection/features/common/collection_summary/data/model/refresh_collection_summary_response_model.dart";
import "package:test/test.dart";

void main() {
  group("RefreshCollectionsSummaryResponseModel", () {
    test("fromJson creates a valid instance", () {
      final Map<String, dynamic> json = {
        "status": "Success",
        "errorCode": "200",
        "errorResponse": {
          "errorMessage": "Error message",
        },
      };

      final model = RefreshCollectionsSummaryResponseModel.fromJson(json);

      expect(model.status, equals("Success"));
      expect(model.errorCode, equals("200"));
    });

    test("toJson returns a valid map", () {
      final model = RefreshCollectionsSummaryResponseModel(
        status: "Success",
        errorCode: "200",
      );

      final json = model.toJson();

      expect(json["status"], equals("Success"));
      expect(json["errorCode"], equals("200"));
    });
  });
}
