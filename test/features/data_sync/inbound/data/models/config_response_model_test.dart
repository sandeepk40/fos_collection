import "dart:convert";

import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/config_response_model.dart";

void main() {
  test("ConfigResponseModel.fromJson() converts JSON correctly", () {
    // Arrange
    final jsonString = '''
    {
      "status": "success",
      "data": [
        {
          "configName": "config1",
          "configValues": [
            {
              "value": "value1",
              "isChildPresent": true,
              "children": [
                {"value": "childValue1", "isChildPresent": false, "children": null}
              ]
            }
          ]
        }
      ],
      "errorCode": "200",
      "errorResponse": null
    }
    ''';

    // Act
    final configResponseModel =
        ConfigResponseModel.fromJson(jsonDecode(jsonString));

    // Assert
    expect(configResponseModel.status, "success");
    expect(configResponseModel.errorCode, "200");
    expect(configResponseModel.errorResponse, null);

    expect(configResponseModel.data!.length, 1);
    expect(configResponseModel.data![0].configName, "config1");

    expect(configResponseModel.data![0].configValues!.length, 1);
    expect(configResponseModel.data![0].configValues![0].value, "value1");
    expect(configResponseModel.data![0].configValues![0].isChildPresent, true);

    expect(configResponseModel.data![0].configValues![0].children!.length, 1);
    expect(configResponseModel.data![0].configValues![0].children![0].value,
        "childValue1");
    expect(
        configResponseModel
            .data![0].configValues![0].children![0].isChildPresent,
        false);
  });

  test("ConfigResponseModel.toJson() converts object to JSON correctly", () {
    // Arrange
    final configResponseModel = ConfigResponseModel(
      status: "success",
      data: [
        ConfigResponseData(
          configName: "config1",
          configValues: [
            ConfigResponseDataValue(
              value: "value1",
              isChildPresent: true,
              children: [
                ConfigResponseDataValue(
                  value: "childValue1",
                  isChildPresent: false,
                )
              ],
            )
          ],
        )
      ],
      errorCode: "200",
    );

    // Act
    final jsonString = configResponseModel.toJson();

    // Assert
    expect(jsonString["status"], "success");
    expect(jsonString["errorCode"], "200");
    expect(jsonString["errorResponse"], null);

    expect(jsonString["data"].length, 1);
    expect(jsonString["data"][0]["configName"], "config1");

    expect(jsonString["data"][0]["configValues"].length, 1);
    expect(jsonString["data"][0]["configValues"][0]["value"], "value1");
    expect(jsonString["data"][0]["configValues"][0]["isChildPresent"], true);

    expect(jsonString["data"][0]["configValues"][0]["children"].length, 1);
    expect(jsonString["data"][0]["configValues"][0]["children"][0]["value"],
        "childValue1");
    expect(
        jsonString["data"][0]["configValues"][0]["children"][0]
            ["isChildPresent"],
        false);
  });
}
