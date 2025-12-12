import "dart:developer";
import "dart:ffi";

import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/non_customer_visit/non_customer_visit_db_datasource.dart";
import "package:database/collection/non_customer_visit/tables/non_customer_visit_db.dart";
import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/non_customer_visit_entity.dart";
import "../../domain/repository/non_customer_visit_repository.dart";
import "../../non_customer_visit_constants.dart";
import "../data_source/non_customer_visit_api.dart";
import "../model/non_customer_visit_request_model.dart";
import "../model/non_customer_visit_response_model.dart";

class NonCustomerVisitRepositoryImpl extends NonCustomerVisitRepository {
  final NonCustomerVisitDbDataSource nonCustomerVisitDbDataSource;
  late final NonCustomerVisitApi _nonCustomerVisitApi;
  final NetworkConnectivityInfo networkInfo;

  late OutboundSyncEventDBSource _dataSource;

  NonCustomerVisitRepositoryImpl({
    required this.nonCustomerVisitDbDataSource,
    required this.networkInfo,
    OutboundSyncEventDBSource? dataSource,
    NonCustomerVisitApi? nonCustomerVisitApi,
  }) {
    _nonCustomerVisitApi = nonCustomerVisitApi ??
        NonCustomerVisitApi(CollectionNetworkClient().dio);
    _dataSource = dataSource ??
        OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  final MasterDatabaseConnector _masterDatabaseConnector =
      MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);

  @override
  Future<Result<bool>> getNonCustomerVisit({
    required String visitType,
    required String visitLocationName,
    required String address,
    required String loanAccountNumber,
    required double latitude,
    required double longitude,
    required DateTime visitDate,
  }) async {
    if (await networkInfo.isInternetAvailable() == false) {
      try {
        final visit = NonCustomerVisitDB(
          ObjectId().toString(), // unique id
          visitType: visitType,
          visitLocationName: visitLocationName,
          address: address,
          loanAccountNumber: loanAccountNumber,
          latitude: latitude,
          longitude: longitude,
          dateTime: visitDate,
        );
        bool response = await _dataSource.addNonCustomerVisit(dbModel: visit);

        if (response == true) {
          return Result.success(true);
        }
      } catch (e) {
        return Result.apiFailure(e);
      }
    }
    NonCustomerVisitResponseModel response =
        await _nonCustomerVisitApi.getNonCustomerVisit(
      requestValues: NonCustomerVisitRequestModel.toJson(
        visitType: visitType,
        visitLocationName: visitLocationName,
        address: visitType != NonCustomerVisitConstants.kBranch ? address : "",
        loanAccountNumber: loanAccountNumber,
        latitude: latitude,
        longitude: longitude,
        visitDate: formatDateTime(visitDate),
      ),
    );

    switch (checkResponseStatus(response.status.toLowerCase())) {
      case APIStatus.success:
        return Result.success(true);

      case APIStatus.failure:
        return Result.failure(response.errorResponse);
    }
  }

  String formatDateTime(DateTime dt) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final y = dt.year.toString();
    final m = twoDigits(dt.month);
    final d = twoDigits(dt.day);
    final h = twoDigits(dt.hour);
    final min = twoDigits(dt.minute);
    final s = twoDigits(dt.second);

    return "$y-$m-$d" + "T" + "$h:$min:$s";
  }

  @override
  List<String> searchBranches(String searchText) {
    try {
      final branches = _masterDatabaseConnector.queryBranchMaster();

      final filtered = branches.where((branch) {
        final name = (branch.name ?? "").toLowerCase();
        final code = (branch.code ?? "").toLowerCase();
        final q = searchText.toLowerCase();

        return name.contains(q) || code.contains(q);
      }).toList();

      return filtered.map((e) => "${e.code} - ${e.name}").toList();
    } catch (e) {
      return [];
    }
  }
}
