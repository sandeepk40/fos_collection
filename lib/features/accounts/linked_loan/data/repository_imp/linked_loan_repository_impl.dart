import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/linked_loan_repository.dart";
import "../datasource/remote/linked_loan_filter_api.dart";

class LinkedLoanRepositoryImpl extends LinkedLoanRepository {
  final NetworkConnectivityInfo networkInfo;

  LinkedLoanRepositoryImpl({
    required this.networkInfo,
    LinkedLoanFilterApi? linkedLoanFilterApi,
  }) {
    LinkedLoanFilterApi(
      CollectionNetworkClient().dio,
    );
  }

  @override
  Future<Result<LinkedLoanEntity>> fetchLinkedLoans() {
    // TODO: implement fetchLinkedLoans
    throw UnimplementedError();
  }
}
