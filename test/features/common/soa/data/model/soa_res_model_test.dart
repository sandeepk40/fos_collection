import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/soa/data/model/soa_res_model.dart";

void main() {
  group("JSON Serialization and Deserialization Tests", () {
    test("SOAResponseModel serialization", () {
      final model = SOAResponseModel(
        status: "success",
        data: SOAResponseDataModel(
          status: "active",
          contractNo: "12345",
          fromDate: "2024-04-23",
          afcRate: "5.0",
        ),
        errorCode: "0",
        errorResponse: null,
      );
      final json = model.toJson();
      expect(json, isA<Map>());
    });
    test("SOAResponseModel deserialization", () {
      final json = {
        "status": "success",
        "data": {
          "status": "active",
          "contractNo": "12345",
          "fromDate": "2024-04-23",
          "afcRate": "5.0",
        },
        "errorCode": "0",
        "errorResponse": null,
      };
      final model = SOAResponseModel.fromJson(json);
      expect(model, isA<SOAResponseModel>());
    });
    test("SOAResponseDataModel serialization", () {
      final dataModel = SOAResponseDataModel(
        status: "active",
        contractNo: "12345",
        fromDate: "2024-04-23",
        afcRate: "5.0",
      );
      final json = dataModel.toJson();
      expect(json, isA<Map>());
    });
    test("SOAResponseDataModel deserialization", () {
      final json = {
        "status": "active",
        "contractNo": "12345",
        "fromDate": "2024-04-23",
        "afcRate": "5.0",
      };
      final dataModel = SOAResponseDataModel.fromJson(json);
      expect(dataModel, isA<SOAResponseDataModel>());
    });
  });
}