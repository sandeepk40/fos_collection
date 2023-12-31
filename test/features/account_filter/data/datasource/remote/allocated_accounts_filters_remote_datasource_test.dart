import "dart:convert";

import "package:fos_collection/core/error/collection_exception.dart";
import "package:fos_collection/features/accounts/account_filter/data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:fos_collection/features/accounts/account_filter/data/model/allocated_accounts_filters_response_model.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";
import "package:dio/dio.dart";

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late AllocatedAccountsFiltersRemoteDataSource dataSourceImpl;
  setUp(() {
    mockDio = MockDio();
    dataSourceImpl = AllocatedAccountsFiltersDataSourceImpl(mockDio);
  });

  String jsonString = """
  {
  "status": "success",
  "data": {
    "filterData": [
      {
        "Type": "CollectionStatus",
        "values": [
          "New Allocations",
          "Open PTP",
          "Broken PTP",
          "Follow Up",
          "NPA by Definition (NBD)",
          "Fully Paid",
          "Partially Paid",
          "Unpaid for this month",
          "Last 2 months no movement",
          "Last 3 months no movement",
          "Supervisor Visit Needed"
        ],
        "TypeDisplayName": "Collection Status",
        "multiSelect": true,
        "DisplayOrder": 1
      },
      {
        "Type": "sortBy",
        "values": [
          "Due date (Ascending)",
          "Due day (Ascending)",
          "Ageing (High to low)",
          "Total Overdue Amount (High to low)"
        ],
        "TypeDisplayName": "Sort by",
        "multiSelect": false,
        "DisplayOrder": 7
      },
      {
        "Type": "Ageing",
        "values": [
          "0",
          "1",
          "2",
          "3",
          "4-12",
          "13-18",
          "18+"
        ],
        "TypeDisplayName": "Ageing",
        "multiSelect": true,
        "DisplayOrder": 2
      },
      {
        "Type": "Rollrate",
        "values": [
          "Forward flow",
          "Rollback",
          "Normal flow",
          "Stabilized"
        ],
        "TypeDisplayName": "Roll Rate",
        "multiSelect": true,
        "DisplayOrder": 3
      },
      {
        "Type": "Actions",
        "values": [
          "Pre-Approved settlement offer",
          "Settlement approved",
          "Legal initiated",
          "NACH Active",
          "Non Starter",
          "30+6 Month on Book",
          "AIC"
        ],
        "TypeDisplayName": "Actions",
        "multiSelect": true,
        "DisplayOrder": 4
      },
      {
        "Type": "frequencyOfPayments",
        "values": [
          "Monthly",
          "Quarterly",
          "Half-yearly"
        ],
        "TypeDisplayName": "Frequency of payments",
        "multiSelect": true,
        "DisplayOrder": 5
      },
      {
        "Type": "RiskRating",
        "values": [
          "Very Low Risk",
          "Low Risk",
          "Medium Risk",
          "High Risk",
          "Very High Risk"
        ],
        "TypeDisplayName": "Risk Rating",
        "multiSelect": true,
        "DisplayOrder": 6
      }
    ]
  }
}
  """;

  test("fetchFilterMap: success", () async {
    // Arrange
    final data = json.decode(jsonString);
    final mockResponse =
        Response(data: data, requestOptions: RequestOptions(), statusCode: 200);
    when(() => mockDio.get(any()))
        .thenAnswer((_) => Future.value(mockResponse));

    // Act
    var result = await dataSourceImpl.fetchFilterMap();
    // Expect
    expect(result.length, 7);
    expect(result[0].type, "CollectionStatus");
    expect(result[1].type, "Ageing");
    expect(result[2].type, "Rollrate");
    expect(result[3].type, "Actions");
    expect(result[4].type, "frequencyOfPayments");
    expect(result[5].type, "RiskRating");
    expect(result[6].type, "sortBy");
  });

  test("fetchFilterMap: failure case", () async {
    // Arrange
    final data = json.decode(jsonString);
    final mockResponse =
        Response(requestOptions: RequestOptions(), statusCode: 400);
    when(() => mockDio.get(any()))
        .thenAnswer((_) => Future.value(mockResponse));
    try {
      // Act
      await dataSourceImpl.fetchFilterMap();
    } catch (err) {
      // Expect
      expect(err, BadRequestFailure());
    }
  });

  test("model to map", () {
    // Arrange
    var object = AllocatedAccountsFiltersResponseModel(
        status: "success",
        accountFilterData: AllocatedAccountFilterData(filterData: [
          FilterData(
            type: "CollectionStatus",
            values: [],
            typeDisplayName: "",
            multiSelect: false,
            displayOrder: 1,
          )
        ]),
    );
    // Act
    Map response = object.toJson();
    // Expect
    expect(response["status"], "success");
    expect((response["data"]as AllocatedAccountFilterData).filterData?.length, 1);
    expect((response["data"]as AllocatedAccountFilterData).filterData?.first.type,
        "CollectionStatus");
  });
}
