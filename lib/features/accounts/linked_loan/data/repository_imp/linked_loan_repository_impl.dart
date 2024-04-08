import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../account_filter/data/model/allocated_accounts_filters_response_model.dart";
import "../../../../../core/components/filter/domain/category_entity.dart";
import "../../domain/entities/linked_loan_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/linked_loan_repository.dart";
import "../datasource/remote/linked_loan_filter_api.dart";

class LinkedLoanRepositoryImpl extends LinkedLoanRepository {
  late final LinkedLoanFilterApi _linkedLoanFilterApi;
  final NetworkConnectivityInfo networkInfo;

  LinkedLoanRepositoryImpl({
    required this.networkInfo,
    LinkedLoanFilterApi? linkedLoanFilterApi,
  }) {
    _linkedLoanFilterApi = linkedLoanFilterApi ??
        LinkedLoanFilterApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<LinkedLoanEntity>> fetchLinkedLoans() {
    // TODO: implement fetchLinkedLoans
    throw UnimplementedError();
  }

  @override
  Future<Result<List<CategoryEntity>>> fetchLinkedLoansFilterData() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      AllocatedAccountsFiltersResponseModel response =
          await _linkedLoanFilterApi.fetchLinkedLoansFilterData();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.filterData != null) {
            List<CategoryEntity> mainFilterList = <CategoryEntity>[];
            response.filterData?.forEach((element) {
              List<SubCategoryEntity> subCategories = <SubCategoryEntity>[];
              if (element.values?.isNotEmpty ?? true) {
                element.values?.forEach((filterOptions) {
                  subCategories.add(SubCategoryEntity(name: filterOptions));
                });
                if (element.type?.isNotEmpty ?? true) {
                  bool multiSelect = element.multiSelect ?? true;
                  int viewType = 0;
                  if (!multiSelect) {
                    viewType = 2;
                  }
                  mainFilterList.add(CategoryEntity(
                      name: element.typeDisplayName ?? "",
                      type: element.type ?? "",
                      subCategories: subCategories,
                      order: element.displayOrder ?? 0,
                      viewType: viewType));
                }
              }
            });
            mainFilterList.sort((a, b) => a.order.compareTo(b.order));
            return Result.success(mainFilterList);
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
