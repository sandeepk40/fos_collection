import 'package:fos_collection/features/accounts/data/model/account_listing_response_model.dart';
import 'package:network/endpoints/common/error_response.dart';

class AccountListingResponseModel {
  String status = '';
  AccountListingDetailsModel? data;
  ErrorResponse? errorResponse;

  AccountListingResponseModel(
      {required this.status, this.data, this.errorResponse});

  AccountListingResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = AccountListingDetailsModel.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class AccountListingDetailsModel {
  List<AccountListingItemModel> account = [];
  int? totalCount;

  AccountListingDetailsModel({
    required this.account,
    this.totalCount,
  });

  AccountListingDetailsModel.fromJson(dynamic json) {
    if (json['allocatedAccounts'] != null) {
      account = [];
      json['allocatedAccounts'].forEach((v) {
        account.add(AccountListingItemModel.fromJson(v));
      });
    }
    totalCount = json['totalCount'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['allocatedAccounts'] = account.map((v) => v.toJson()).toList();
    map['totalCount'] = totalCount;
    return map;
  }
}
